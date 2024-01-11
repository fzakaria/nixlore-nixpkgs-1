From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rover: 0.14.0 -> 0.22.0
Date: Thu, 11 Jan 2024 20:06:03 +0000
Message-ID: <280338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280338
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

https://github.com/apollographql/rover/blob/v0.22.0/CHANGELOG.md#0220---2023-12-13

There are self-reported breaking changes in the following intermediate versions:
- [0.16.0](https://github.com/apollographql/rover/blob/v0.22.0/CHANGELOG.md#0160---2023-06-15)
- [0.17.1](https://github.com/apollographql/rover/blob/v0.22.0/CHANGELOG.md#0171---2023-07-14)
- [0.18.0](https://github.com/apollographql/rover/blob/v0.22.0/CHANGELOG.md#0180---2023-08-10)

The upstream repository has been committing the schema file that was previously provided inline by the removed passage in the update script. The build-time logic that depended upon it was moved from `build.rs` to a `cargo-xtask` step as part of https://github.com/apollographql/rover/pull/1424 .

⚠️
**I have not tested this built binary against Apollo Router or any of their cloud offerings and am not really in a position to do so for the latter.**

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/280338
base-commit: 3680fef792863c8b7bf52f0d474a16319995eabd
