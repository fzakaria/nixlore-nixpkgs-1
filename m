From: "Dokkae6949" <Dokkae6949@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_insomnia_2023.5.8_=E2=86=92_8.6.1?=
Date: Mon, 12 Feb 2024 12:26:21 +0000
Message-ID: <288281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288281
X-GitHub-Login: Dokkae6949
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: insomnia
- Latest released version: 8.6.1

- Current version on the unstable channel: 2023.5.8
- Current version on the stable/release channel: 2023.5.8

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@markus1189 @babariviere @kashw2

-----

Note for maintainers: Please tag this issue in your PR.

As of right now the app crashes with the following log:
```
[2024-02-12 13:22:50.035] [info]  Running version 2023.5.8
[2024-02-12 13:22:50.066] [error] [electron client protocol] FAILED to set default protocol 'insomnia://'
[2024-02-12 13:22:50.096] [info]  [electron client protocol] the current executable is not the default protocol for 'insomnia://'
[2024-02-12 13:22:50.223] [info]  [electron client protocol] the default application set for 'insomnia://' is 'insomnia.desktop
'
[2024-02-12 13:22:50.341] [info]  [fix] Running database repairs
[2024-02-12 13:22:50.434] [info]  [db] Initialized DB at /home/kurisu/.config/Insomnia/insomnia.$TYPE.db
[2024-02-12 13:22:50.435] [info]  [db] Init responses DB
[2024-02-12 13:22:50.435] [info]  [db] Init websocket-responses DB
[2024-02-12 13:22:50.437] [info]  [localstorage] Initialized at /home/kurisu/.config/Insomnia/localStorage
[2024-02-12 13:22:50.460] [info]  [main] Loading file:///nix/store/crphb7widwm66cqagpa4flv6ikszp1jj-insomnia-2023.5.8/share/insomnia/resources/app.asar/index.html
[2024-02-12 13:22:50.471] [info]  [updater] Not supported on this platform linux
```
Turning off `updateAutomatically` in the config file (`insomnia.Settings.db`) also didn't seem to fix it, so
I assume that updating the package to the latest version will fix the issue (at least temporarily).

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288281
