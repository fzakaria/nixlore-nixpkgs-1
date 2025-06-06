From: "ChandlerSwift" <ChandlerSwift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] factorio, factorio-experimental: 2.0.{43,45} -> 2.0.55
Date: Fri, 06 Jun 2025 00:58:34 +0000
Message-ID: <414381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414381
X-GitHub-Login: ChandlerSwift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- [2.0.44](https://wiki.factorio.com/Version_history/2.0.0#2.0.44)
- [2.0.45](https://wiki.factorio.com/Version_history/2.0.0#2.0.45)
- [2.0.46](https://wiki.factorio.com/Version_history/2.0.0#2.0.46)
- [2.0.47](https://wiki.factorio.com/Version_history/2.0.0#2.0.47)
- [2.0.48](https://wiki.factorio.com/Version_history/2.0.0#2.0.48)
- [2.0.49](https://wiki.factorio.com/Version_history/2.0.0#2.0.49)
- [2.0.50](https://wiki.factorio.com/Version_history/2.0.0#2.0.50)
- [2.0.51](https://wiki.factorio.com/Version_history/2.0.0#2.0.51)
- [2.0.52](https://wiki.factorio.com/Version_history/2.0.0#2.0.52)
- [2.0.53](https://wiki.factorio.com/Version_history/2.0.0#2.0.53)
- [2.0.54](https://wiki.factorio.com/Version_history/2.0.0#2.0.54)
- [2.0.55](https://wiki.factorio.com/Version_history/2.0.0#2.0.55)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/414381
base-commit: a8dd47d56f789f58f8a7c4d6e5e1f0e20d06bdf0
