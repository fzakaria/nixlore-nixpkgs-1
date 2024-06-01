From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rofi-obsidian: 0.1.0 -> 0.1.5
Date: Sat, 01 Jun 2024 16:10:44 +0000
Message-ID: <316459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316459
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update rofi-obsidian to the latest version

## Description of changes

Changelog:

# Changelog

All notable changes to this project will be documented in this file.

## [0.1.5] - 2024-06-01

### 🚀 Features

- Add unique vault names
- Add configurable icon to be displayed next to vault entry

### 📚 Documentation

- Update install instruction with nix flake
- Add tags for the nixpkgs-unstable and crates.io version
- Add install instructions for nixpkgs

### ⚙️ Miscellaneous Tasks

- Add pre-commit
- Move rust stages to package and add typos lint
- Add colour highlight to shellHook
- *(cliff)* Exclude merge commits from being added to changelog
- Bump crate version

## [0.1.4] - 2024-05-24

### 🐛 Bug Fixes

- Handling arg passed by rofi
- Bad action argument
- Allow updates
- Changelogs should be correctly generated now

### 🎨 Styling

- Format flake

### ⚙️ Miscellaneous Tasks

- Add release system
- Add changelog generation
- Add verbose logging to git-cliff
- Add automatic crate publishing
- Update flake lock

### Bump

- Cargo version

## [0.1.2] - 2024-05-18

### 🚀 Features

- Add clap
- Implement config file and args

### 🐛 Bug Fixes

- Wrong license identifier
- Fix encoding not working
- Add a user friendly log when started outside of rofi

### ⚙️ Miscellaneous Tasks

- Update manifest to allow publishing
- Fix misc configurations
- Bump version to 0.1.1
- Apply clippy improvements and bump version
- Add nix-direnv support and nix-shell compat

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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/316459
base-commit: 2a1c56ca1f02e60e07ca538fb32e1d2f7f033864
