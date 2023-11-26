From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt 6 is unable to pick up plugins on non-NixOS
Date: Sun, 26 Nov 2023 03:21:01 +0000
Message-ID: <270028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270028
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Doing `nix profile install nixpkgs#qt6ct` doesn't make Qt 6 to use qt6ct despite `QT_QPA_PLATFORMTHEME=qt6ct` is set. Perhaps that's because https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0009-qtbase-qtpluginpath.patch is not ported to Qt 6.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `QT_QPA_PLATFORMTHEME=qt6ct`
2. `nix profile install nixpkgs#qt6ct`
3. Install & run any Qt 6 application

### Expected behavior
Application follows qt6ct settings

### Notify maintainers
@milahu @NIckCao

### Metadata

```console

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9-lqx1, NixOS, 23.11 (Tapir), 23.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/etc/static/nixpkgs`
```
(I'm reporting this for other person)

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270028
