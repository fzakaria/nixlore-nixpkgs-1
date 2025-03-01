From: "JBassett" <JBassett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jetbrains: 2024.3 -> 2024.3.6
Date: Sat, 01 Mar 2025 14:55:47 +0000
Message-ID: <386114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386114
X-GitHub-Login: JBassett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains: 2024.3 -> 2024.3.6

jetbrains.clion: 2024.3.3 -> 2024.3.4
jetbrains.datagrip: 2024.3.4 -> 2024.3.5
jetbrains.dataspell: 2024.3.1.1 -> 2024.3.2
jetbrains.goland: 2024.3.3 -> 2024.3.4
jetbrains.idea-community: 2024.3.3 -> 2024.3.4
jetbrains.idea-ultimate: 2024.3.3 -> 2024.3.4
jetbrains.mps: 2024.3 -> 2024.3.1
jetbrains.phpstorm: 2024.3.3 -> 2024.3.4
jetbrains.pycharm-community: 2024.3.3 -> 2024.3.4
jetbrains.pycharm-professional: 2024.3.3 -> 2024.3.4
jetbrains.rider: 2024.3.5 -> 2024.3.6
jetbrains.ruby-mine: 2024.3.2.1 -> 2024.3.4
jetbrains.rust-rover: 2024.3.4 -> 2024.3.5
jetbrains.webstorm: 2024.3.2.1 -> 2024.3.4

jetbrains.plugins: update

Validated Ultimate on a multi module kotlin, web, and python project.
I validated that rust-rover launches after my build fix but I don't have a good way to test further.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/386114
base-commit: 05ed073ffc3e8c56b266fbbb9328f168ee235500
