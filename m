From: "JBassett" <JBassett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jetbrains: 2025.1 -> 2025.1.2
Date: Thu, 08 May 2025 00:36:47 +0000
Message-ID: <405101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405101
X-GitHub-Login: JBassett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains: 2025.1 -> 2025.1.2

jetbrains.clion: 2025.1 -> 2025.1.1
jetbrains.datagrip: 2025.1 -> 2025.1.2
jetbrains.gateway: 2025.1 -> 2025.1.1
jetbrains.goland: 2025.1 -> 2025.1.1
jetbrains.idea-community: 2025.1 -> 2025.1.1.1
jetbrains.idea-ultimate: 2025.1 -> 2025.1.1.1
jetbrains.mps: 2024.3.2 -> 2025.1
jetbrains.phpstorm: 2025.1 -> 2025.1.1
jetbrains.pycharm-community: 2025.1 -> 2025.1.1
jetbrains.pycharm-professional: 2025.1 -> 2025.1.1
jetbrains.rider: 2025.1 -> 2025.1.2
jetbrains.ruby-mine: 2025.1 -> 2025.1.1
jetbrains.rust-rover: 2025.1 -> 2025.1.2
jetbrains.webstorm: 2025.1 -> 2025.1.1

jetbrains.plugins: update

Validated Ultimate with a multi module project with kotlin, python, and react.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/405101
base-commit: 464421efdc7445f9c5dc6efc6175d5932d351541
