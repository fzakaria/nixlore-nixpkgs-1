From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cinny-desktop
Date: Tue, 19 Nov 2024 21:49:42 +0000
Message-ID: <357406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357406
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build cinny-desktop

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/b8fly5g7gba7fnw1s83am9v1c5rgp3wd-source
source root is source/src-tauri
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/hrca7s044i3v9apn5w33mgxl36p7xird-cinny-desktop-4.2.3-vendor.tar.gz
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation cinny-desktop-4.2.3: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'tauri.conf.json')
substituteInPlace called without any files to operate on (files must come before options!)
```
## Additional context
This package doesn't seem to be checked by CI because of its security vuln in libolm. It seems they may be working towards fixing that, but for now, it is what it is I feel.

~~Also there seems to be an issue open for already existing problems with this package:~~ irrelevant issue

## Metadata

## Notify maintainers

@ryand56 @Qyriad

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357406
