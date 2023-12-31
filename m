From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frei0r: 1.8.0 -> 2.3.1
Date: Sun, 31 Dec 2023 14:43:21 +0000
Message-ID: <277934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277934
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Bump frei0r from 1.8.0 to 2.3.1.

Also get the source from Github since that's what the website links to now (instead of their own archive).

The changes aren't very interesting—most of these are just getting GitHub actions to work and build releases properly.

Changelogs:
- [v1.9.0](https://github.com/dyne/frei0r/releases/tag/v1.9.0): some plugin changes
- [v1.9.2](https://github.com/dyne/frei0r/releases/tag/v1.9.2): nothing interesting
- [v1.9.3](https://github.com/dyne/frei0r/releases/tag/v1.9.3): nothing interesting
- [v1.9.4](https://github.com/dyne/frei0r/releases/tag/v1.9.4): nothing interesting
- [v1.9.5](https://github.com/dyne/frei0r/releases/tag/v1.9.5): nothing interesting
- [v1.9.6](https://github.com/dyne/frei0r/releases/tag/v1.9.6): nothing interesting
- [v1.10.0](https://github.com/dyne/frei0r/releases/tag/v1.10.0): some fixes and plugin changes
- [v2.0.0](https://github.com/dyne/frei0r/releases/tag/v2.0.0): dropped automake support (doesn't matter to us), plugin changes
- [v2.1.0](https://github.com/dyne/frei0r/releases/tag/v2.1.0): nothing interesting
- [v2.2.0](https://github.com/dyne/frei0r/releases/tag/v2.2.0): nothing interesting
- [v2.3.0](https://github.com/dyne/frei0r/releases/tag/v2.3.0): fixes
- [v2.3.1](https://github.com/dyne/frei0r/releases/tag/v2.3.1): new filter, fixes

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/277934
base-commit: 5be2ce477a14eefe0ce37b3942c575ba80af1985
