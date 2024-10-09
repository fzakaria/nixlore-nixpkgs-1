From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calyx-vpn
Date: Wed, 09 Oct 2024 23:42:21 +0000
Message-ID: <347620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347620
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *calyx-vpn*

### Build log

https://gist.github.com/RoGreat/69d09d51c7a4dd336495de8c0cc36ddb
```
 last 10 log lines:
 > Updating '/build/source/gui/i18n/main_zh_TW.qm'...
 >     Generated 77 translation(s) (77 finished and 0 unfinished)
 >     Ignored 3 untranslated source text(s)
 > [+] Now building Qml app with Qt qmake
 > [+] Using qmake in: /nix/store/4xk5njji85yszys9hg8v2mml7wp4y8k1-qtbase-5.15.14-dev/bin/qmake
 > Info: creating stash file /build/source/build/qt/.qmake.stash
 > Project MESSAGE: [qmake] VENDOR_PATH: providers
 > Cannot open /build/source/build/qt/gui_gui_qmlcache.qrc for writing.
 > Project ERROR: Unknown module(s) in QT: quickcontrols2
 > make: *** [Makefile:156: build_gui] Error 3
```
### Additional context

Looks related to recent `riseup-vpn` update #344549

### Notify maintainers

@vigneshpai2003
@cleeyv
@ju1m

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-zen1, NixOS, 24.11 (Vicuna), 24.11.20241006.c31898a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/rs4fjbnw4qx7ns2hzzrz2iz52va7vs5z-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347620
