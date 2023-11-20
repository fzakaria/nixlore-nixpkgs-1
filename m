From: "frlan" <frlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] homebank: 5.7.1 -> 5.7.2
Date: Mon, 20 Nov 2023 12:18:15 +0000
Message-ID: <268706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268706
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This MR upgrades Homebank to latest upstream release: 5.7.2

This also updates the project homepage, as there was an update.

ChangeLog:

 * bugfix: crash was possible when no file loaded and change to main chart
 * bugfix: lock icon for transaction sometime disapear due to column resize
 * bugfix: currency don't update due to wrong api url since 5.7
 * bugfix: HomeBank closes after leaving "preferences" menu with no file open.
 * bugfix: remove/sanitize GTK listview quicksearch
 * bugfix: category popoverlist shows subcat income standalone its expense parent
 * bugfix: manage categories add subcategory fail after a search
 * bugfix: assign edit cancel faultly persist the rule search
 * bugfix: App crashes when exporting a report after I delete a category that contained data
 * bugfix: ISO 8601 date format not respected when exporting to clipboard or CSV
 * bugfix: budget by time do not filter txn type exp/inc
 * bugfix: statistics report crash when opened with a too wide date range
 * wish  : count and show number of selected transactions when suppressing them

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268706
base-commit: f50d8ff8b7f3fa8ae8d796ffe9b3f3f44a074c9e
