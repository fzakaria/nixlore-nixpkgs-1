From: "pinarruiz" <pinarruiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [BUG] qt6.qtwebengine missing opus codecs
Date: Mon, 09 Dec 2024 15:04:16 +0000
Message-ID: <363604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363604
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Updated from `24.05` to `24.11` and `qutebrowser` stopped playing mp3 notification sounds, so i opened https://github.com/qutebrowser/qutebrowser/issues/8415 thinking the issue was with the browser itself, as others worked.
But as mentioned at https://github.com/qutebrowser/qutebrowser/issues/8415#issuecomment-2527857798 feels like the mp3 codec is missing:

![image](https://github.com/user-attachments/assets/c4e9ed73-6206-47ef-90df-481dacc0779e)

As far as i know it shoud be enabled by default: https://github.com/NixOS/nixpkgs/blob/e2605d0744c2417b09f8bf850dfca42fcf537d34/pkgs/development/libraries/qt-6/modules/qtwebengine.nix#L62

## Steps To Reproduce

Steps to reproduce the behavior:

Open google chat (from the gmail app), allow notifications and test notifications.
![image](https://github.com/user-attachments/assets/483c2c53-7a66-465b-8258-291b20313006)

## Expected behavior

The notification sound plays.

## Additional context

Please check https://github.com/qutebrowser/qutebrowser/issues/8415

## Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241205.4dc2fc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/5wvrlpfrwlmg24ywkybvidyzcvki6bwx-source`
 ```
## Notify maintainers

@milahu, @NickCao

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363604
