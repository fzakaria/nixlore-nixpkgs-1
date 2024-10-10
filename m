From: "bmanuel" <bmanuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jfrog-cli: 2.56.1 -> 2.70.0, update go version
Date: Thu, 10 Oct 2024 14:30:11 +0000
Message-ID: <347746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347746
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/jfrog/jfrog-cli/releases/tag/v2.70.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.69.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.68.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.67.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.66.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.65.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.64.1
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.64.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.63.2
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.63.1
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.63.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.62.2
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.62.1
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.62.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.61.2
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.61.1
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.61.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.60.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.59.1
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.59.0
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.58.2
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.58.1
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.57.1
- https://github.com/jfrog/jfrog-cli/releases/tag/v2.57.0
- diff: https://github.com/jfrog/jfrog-cli/compare/v2.56.1...v2.70.0

The upstream repo has updated to use go 1.23, so we no longer need to update during build time. This was causing the automated version updates to fail.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/347746
base-commit: b53cf65876d5b5dd6fc8d0df3f3f3f185fee164a
