# Privacy Policy / プライバシーポリシー

mametech SPCT-1000 (Chrome extension / Chrome拡張)

Last updated / 最終更新: 2026-12-17

[English](#english) | [日本語](#日本語)

## English

SPCT-1000 shows the level of a tab's audio and makes it sound like a cassette tape. Everything is processed on your device. The developer does not receive, collect, sell or share any of your data. There are no analytics, ads or accounts.

### What the extension handles

| Data | How it is used | Saved? | Sent to the developer? |
|---|---|---|---|
| Audio of the tab where you click the extension icon | Measured for the meter, processed by the tape simulator and played back, in real time | No | No |
| Song information the site gives to the browser (title, artist, album, artwork address, playback state) | Shown in the meter window | No | No |
| The playback actions the site registered for media keys (play, pause, previous, next) | Called when you press a button in the meter window | No | No |
| Your settings (tape, deck, adjustments, display language and which panels are open) | Restored the next time you open the meter | Yes, only in the extension's storage on your device | No |

The song information and playback actions come from Media Session, a standard browser feature. The extension does not read the text, forms, passwords or cookies of the page, or your browsing history.

### When it runs

- **Audio:** only in the tab where you click the extension icon, until you close the meter window
- **Song information and playback actions:** in the tab where you click the icon. Nothing runs in other tabs

When you install the extension, Chrome may say that it can "read and change all your data on all websites". Chrome shows this wording for the permission to capture a tab's audio (`tabCapture`). The extension uses it only as described above.

### Network access

The only network access the extension makes is loading the artwork image, from the HTTPS address the site provides, to show it in the meter window. As with any image on the web, the server hosting the image can see your IP address and basic browser information. The referrer is not sent, and the extension adds no information of its own.

Links on the ABOUT page open other websites only when you click them.

### Deleting your data

Removing the extension from Chrome deletes the saved settings.

### Limited Use

The extension's use of user data complies with the [Chrome Web Store User Data Policy](https://developer.chrome.com/docs/webstore/program-policies/policies), including the Limited Use requirements. Data is used only to provide the features described above. It is not used for advertising or credit decisions, and no person reads it.

### Changes and contact

Changes are published on this page, and the history is kept on GitHub. For questions, please open an [issue](https://github.com/mamemomonga/SPCT-1000/issues). Issues are public, so please do not include personal information.

## 日本語

SPCT-1000は、タブの音のレベルを表示し、カセットテープを通したような音にする拡張です。処理はすべてお使いの端末の中で行います。開発者が利用者のデータを受け取ること、集めること、販売や共有をすることはありません。アクセス解析、広告、アカウント登録もありません。

### 扱うデータ

| データ | 使いみち | 保存 | 開発者への送信 |
|---|---|---|---|
| 拡張のアイコンを押したタブの音声 | その場でレベルを測り、テープシミュレータで加工して鳴らす | しない | しない |
| サイトがブラウザに渡している曲の情報（曲名、アーティスト、アルバム、アートワークのアドレス、再生の状態） | メーターの窓に表示する | しない | しない |
| サイトがメディアキーのために登録している操作（再生、一時停止、前の曲、次の曲） | メーターの窓のボタンを押したときに呼ぶ | しない | しない |
| 設定（テープ、デッキ、調整の値、表示の言語、パネルの開閉） | 次に開いたときに元に戻す | 端末の中の、拡張の保存領域にだけ保存する | しない |

曲の情報と操作は、ブラウザ標準の機能であるMedia Sessionから受け取ります。ページの文章、入力欄、パスワード、Cookie、閲覧履歴は読みません。

### 動くとき

- **音声：** 拡張のアイコンを押したタブだけ。メーターの窓を閉じるまで
- **曲の情報と操作：** アイコンを押したタブ。ほかのタブでは何も動きません

インストールのときに、Chromeが「すべてのウェブサイト上にある自分の全データの読み取りと変更」と表示することがあります。これは、タブの音を取り込む権限（`tabCapture`）に対してChromeが出す文面です。拡張がこの権限を使うのは、上に書いた範囲だけです。

### 通信

拡張が行う通信は、アートワークの画像の読み込みだけです。サイトが渡しているHTTPSのアドレスから読み込み、メーターの窓に表示します。ウェブ上の画像を表示するときと同じように、画像を置いているサーバーには、IPアドレスとブラウザの基本的な情報が伝わります。リファラーは送らず、拡張が独自に情報を加えることもありません。

ABOUTのページのリンクは、押したときだけ外部のサイトを開きます。

### データの削除

Chromeから拡張を削除すると、保存した設定も消えます。

### 利用の制限

利用者のデータの扱いは、Limited Use（限定的な使用）の要件を含む[Chromeウェブストアのユーザーデータに関するポリシー](https://developer.chrome.com/docs/webstore/program-policies/policies)に従います。データは上に書いた機能のためだけに使います。広告や信用の判断には使わず、人が読むこともありません。

### 変更と連絡先

変更したときはこのページに載せます。変更の履歴はGitHubに残ります。ご質問は[Issue](https://github.com/mamemomonga/SPCT-1000/issues)へお寄せください。Issueは公開されるので、個人情報は書かないでください。
