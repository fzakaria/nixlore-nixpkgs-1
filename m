From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/35] TEST DO NOT MERGE
Date: Tue, 27 Aug 2024 20:02:52 +0000
Message-ID: <337783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337783
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **haskellPackages: stackage LTS 22.31 -> LTS 22.33**
- **all-cabal-hashes: 2024-07-31T18:11:52Z -> 2024-08-19T17:17:03Z**
- **haskellPackages: regenerate package set based on current config**
- **agdaPackages._1lab: unstable-2024-03-07 -> unstable-2024-08-05**
- **haskellPackages.Cabal_3_{10_3,12_1}_0: use process 1.6.22.0**
- **haskellPackages.feedback: use safe-coloured-text-layout 0.2.0.1**
- **haskellPackages.ffmpeg-light: remove override**
- **haskellPackages.entropy: build with js backend**
- **agdaPackages.standard-library: 2.1 -> 2.1.1-rc2**
- **agdaPackages.agda-prelude: unstable-2023-10-04 -> unstable-2024-08-22**
- **haskellPackages.opencv{,-extra}: remove overrides**
- **haskell.ghc910: overrides for cabal-install and haskell-language-server.**
- **Override Cabal for cabal-install < 9.10.2.**
- **oama: add to haskell-updates Hydra jobset**
- **haskellPackages.weeder: restrict to < 2.9**
- **haskellPackages.shakespeare: 2.1.1 -> 2.1.0.1**
- **git-annex: update sha256 for 10.20240808**
- **haskellPackages.eventlog2html: drop upstreamed patches**
- **haskell.packages.ghc910.haskell-language-server: fix package**

## Description of changes

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/337783
base-commit: de4193d463d365bd0d4849994afcd7e482a5841c
