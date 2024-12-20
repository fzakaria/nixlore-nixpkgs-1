From: "jljox" <jljox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_upbound:_0.36.1_->_0.36.2,_upbound-main:_0.37.0-0.r?= =?utf-8?q?c.0.38.g797e121_->=E2=80=A6?=
Date: Fri, 20 Dec 2024 10:29:26 +0000
Message-ID: <366766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366766
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**upbound: 0.36.1 -> 0.37.0**
**upbound-main: 0.37.0-0.rc.0.38.g797e121 -> 0.38.0-0.rc.0.29.g59359e0**

## Things done

- nixpkgs-review rev HEAD
```
nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
```
```
[nix-shell:~/.cache/nixpkgs-review/rev-668cc064223520d39b3519cb033bfc3f2d7ad030-2/results/upbound-aarch64-darwin/bin]$ ./up version
Client:
  Version:     v0.37.0
  Go Version:  go1.23.5
  Git Commit:  69d6a28
  OS/Arch:     darwin/arm64
Server:
  Crossplane Version:        v1.18.0-up.1
  Spaces Controller Version: Upbound Cloud Managed
```
```
[nix-shell:~/.cache/nixpkgs-review/rev-668cc064223520d39b3519cb033bfc3f2d7ad030-2/results/upbound-main-aarch64-darwin/bin]$ ./up version
Client:
  Version:     v0.38.0-0.rc.0.18.g79c71af
  Go Version:  go1.23.5
  Git Commit:  79c71af
  OS/Arch:     darwin/arm64
Server:
  Crossplane Version:        v1.18.0-up.1
  Spaces Controller Version: Upbound Cloud Managed
```
- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/366766
base-commit: a1e849ff441fa1315afa27e1fd18c791f61de06b
