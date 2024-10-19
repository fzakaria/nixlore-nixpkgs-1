From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] froide-govplan: init at 0-unstable-2025-01-27
Date: Sat, 19 Oct 2024 11:41:34 +0000
Message-ID: <349750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349750
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Froide-Govplan](https://github.com/okfde/froide-govplan), a web application government planer. Used by the project [fragdenstaat.de/koalitionstracker](https://fragdenstaat.de/koalitionstracker)

Enable froide-govplan by adding following snippet to your system configuration:
```
services.froide-govplan.enable = true;
```
Follow further setup instructions [here](https://github.com/okfde/froide-govplan).

Depends on:

- https://github.com/NixOS/nixpkgs/pull/350187
- https://github.com/NixOS/nixpkgs/pull/350423
- https://github.com/NixOS/nixpkgs/pull/350697
- https://github.com/NixOS/nixpkgs/pull/350865
- https://github.com/NixOS/nixpkgs/pull/351208
- https://github.com/NixOS/nixpkgs/pull/351419
- https://github.com/NixOS/nixpkgs/pull/351620
- https://github.com/NixOS/nixpkgs/pull/351838
- https://github.com/NixOS/nixpkgs/pull/352059
- https://github.com/NixOS/nixpkgs/pull/352293
- https://github.com/NixOS/nixpkgs/pull/352544
- https://github.com/NixOS/nixpkgs/pull/352837
- https://github.com/NixOS/nixpkgs/pull/353106
- https://github.com/NixOS/nixpkgs/pull/353483
- https://github.com/NixOS/nixpkgs/pull/354163
- https://github.com/NixOS/nixpkgs/pull/355167
- https://github.com/NixOS/nixpkgs/pull/355390
- https://github.com/NixOS/nixpkgs/pull/355835
- https://github.com/NixOS/nixpkgs/pull/358429
- https://github.com/okfde/froide-govplan/pull/17
- https://github.com/okfde/froide-govplan/issues/18
- https://github.com/NixOS/nixpkgs/pull/361675
- https://github.com/okfde/froide/issues/923 (froide)
- https://github.com/okfde/froide-govplan/issues/20 (froide-govplan)
- https://github.com/xi/django-mfa3/issues/24
- https://github.com/NixOS/nixpkgs/pull/362045
- https://github.com/NixOS/nixpkgs/pull/362537
- https://github.com/okfde/froide/issues/893
- https://github.com/NixOS/nixpkgs/pull/363883
- https://github.com/okfde/froide-govplan/pull/21
- https://github.com/okfde/froide-govplan/issues/22
- https://github.com/okfde/froide-govplan/issues/23
- https://github.com/okfde/froide-govplan/issues/24

ToDo

- [x] configure database url to use socket instead of tcp
- [x] support defining secret_key
- [x] STATIC_ROOT not working
- [x] froide-govplan app needs to run as govplan user
- [x] use latest froide version (no downgrade)
- [x] after creating cms page, need to restart froide-govplan to circumvent namespace error
- [x] Add test

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/349750
base-commit: 8428be90e278e708f4c025a8e56324586ec56ab2
