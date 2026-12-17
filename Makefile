# mametech SPCT-1000 のビルド手順
# 「make」だけで使い方を表示する

VERSION = $(shell node -p "require('./package.json').version")
ZIP     = SPCT-1000-v$(VERSION).zip
# 依存パッケージが入った時刻の目印（npmが作る）
DEPS    = node_modules/.package-lock.json

.DEFAULT_GOAL := help
.PHONY: help install check build dev all verify zip testpage clean
# 配布物の確認とzip作成が、ビルドより先に走らないようにする
.NOTPARALLEL:

help: ## この一覧を表示する
	@echo "mametech SPCT-1000 v$(VERSION)"
	@awk -F ':.*## ' '/^[a-z]+:.*## / { printf "  make %-9s %s\n", $$1, $$2 }' Makefile

# package-lock.json が変わったときだけ入れ直す
$(DEPS): package.json package-lock.json
	npm ci
	@touch $@

install: $(DEPS) ## 依存パッケージを入れる（ほかの手順からも自動で呼ばれる）

check: $(DEPS) ## 型チェックと単体テスト
	npm run typecheck
	npm test

build: $(DEPS) ## 配布用をビルドする → dist/
	npm run build
	@$(MAKE) --no-print-directory verify

dev: $(DEPS) ## 開発用をビルドする → dist-dev/
	npm run build:dev

all: check build dev ## チェックと、配布用・開発用のビルド

verify: ## dist/ の版と、開発用の処理が混ざっていないことを確かめる
	@v=$$(node -p "require('./dist/manifest.json').version") || exit 1; \
	if [ "$$v" != "$(VERSION)" ]; then \
		echo "エラー: dist/ は v$${v}、package.json は v$(VERSION) です。make build をしてください"; exit 1; \
	fi
	@if grep -rl localhost dist; then \
		echo "エラー: dist/ に開発用の処理（localhost）が入っています"; exit 1; \
	fi
	@echo "OK: dist/ は v$(VERSION)"

zip: check build ## チェックとビルドをして、配布用のzipを作る
	@if [ -n "$$(git status --porcelain)" ]; then \
		echo "注意: コミットしていない変更が入ります"; git status --short; \
	fi
	@rm -f "$(ZIP)"
	@tmp=$$(mktemp -d) && trap 'rm -rf "$$tmp"' EXIT && \
	cp -R dist/. "$$tmp/" && cp LICENSE "$$tmp/LICENSE.txt" && \
	(cd "$$tmp" && zip -qrX "$(CURDIR)/$(ZIP)" . -x '*.DS_Store')
	@unzip -tq "$(ZIP)"
	@echo "コミット: $$(git rev-parse --short HEAD)"
	@shasum -a 256 "$(ZIP)"

testpage: $(DEPS) ## テストページを起動する（http://localhost:5180/）
	npm run testpage

clean: ## dist/ と dist-dev/ を消す
	rm -rf dist dist-dev
