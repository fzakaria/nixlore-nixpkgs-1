From: "Micheal129" <Micheal129@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mission-center
Date: Sun, 24 Nov 2024 16:27:01 +0000
Message-ID: <358757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358757
X-GitHub-Login: Micheal129
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build mission center

## Build log

`nix-shell -p mission-center
this derivation will be built:
  /nix/store/jhr74v8dyzm38la54p98p521ap30ifhq-mission-center-0.6.2.drv
building '/nix/store/jhr74v8dyzm38la54p98p521ap30ifhq-mission-center-0.6.2.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/pdzy121sbx8zgpqjfbgjd12sx02yxb08-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
substituteInPlace called without any files to operate on (files must come before options!)
error: builder for '/nix/store/jhr74v8dyzm38la54p98p521ap30ifhq-mission-center-0.6.2.drv' failed with exit code 1;
       last 8 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/pdzy121sbx8zgpqjfbgjd12sx02yxb08-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > substituteInPlace called without any files to operate on (files must come before options!)`

Build Log
```
error: builder for '/nix/store/jhr74v8dyzm38la54p98p521ap30ifhq-mission-center-0.6.2.drv' failed with exit code 1;
       last 8 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/pdzy121sbx8zgpqjfbgjd12sx02yxb08-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > substituteInPlace called without any files to operate on (files must come before options!)
```
## Additional context

I am on unstable branch

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05beta710087.23e89b7da85c`

## Notify maintainers

  @GaetanLepage
  @getchoo

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358757
