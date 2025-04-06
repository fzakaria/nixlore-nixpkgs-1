From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.SubHandlesVia: 0.050000 -> 0.050002
Date: Sun, 06 Apr 2025 11:27:28 +0000
Message-ID: <396536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396536
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-30673.

https://metacpan.org/release/TOBYINK/Sub-HandlesVia-0.050002/source/Changes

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 396536`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rt

  :white_check_mark: 32 packages built:

- freecell-solver
- freecell-solver.dev
- freecell-solver.doc
- freecell-solver.man
- kdePackages.kpat
- kdePackages.kpat.debug
- kdePackages.kpat.dev
- kdePackages.kpat.devtools
- libsForQt5.kpat (plasma5Packages.kpat)
- perl538Packages.GnuPGInterface
- perl538Packages.GnuPGInterface.devdoc
- perl538Packages.MooXlate
- perl538Packages.MooXlate.devdoc
- perl538Packages.SubHandlesVia
- perl538Packages.SubHandlesVia.devdoc
- perl538Packages.TaskFreecellSolverTesting
- perl538Packages.TaskFreecellSolverTesting.devdoc
- perl538Packages.TestDataSplit
- perl538Packages.TestDataSplit.devdoc
- perl540Packages.GnuPGInterface
- perl540Packages.GnuPGInterface.devdoc
- perl540Packages.MooXlate
- perl540Packages.MooXlate.devdoc
- perl540Packages.SubHandlesVia
- perl540Packages.SubHandlesVia.devdoc
- perl540Packages.TaskFreecellSolverTesting
- perl540Packages.TaskFreecellSolverTesting.devdoc
- perl540Packages.TestDataSplit
- perl540Packages.TestDataSplit.devdoc
- pysolfc
- pysolfc.dist
- signing-party

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/396536
base-commit: 74a40410369a1c35ee09b8a1abee6f4acbedc059
