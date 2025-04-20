From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] Kernels updates for 2025-04-20
Date: Sun, 20 Apr 2025 09:39:00 +0000
Message-ID: <400305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400305
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `update.sh` in `pkgs/os-specific/linux/kernel`, the following packages were updated:

* linux_testing: 6.15-rc1 -> 6.15-rc2
* linux_6_14: 6.14.2 -> 6.14.3
* linux_6_13: 6.13.11 -> 6.13.12
* linux_6_12: 6.12.23 -> 6.12.24
* linux-rt_5_10: 5.10.234-rt127 -> 5.10.235-rt129
* linux-rt_5_15: 5.15.177-rt83 -> 5.15.179-rt84
* linux-rt_6_1: 6.1.128-rt49 -> 6.1.134-rt51
* linux-rt_6_6: 6.6.77-rt50 -> 6.6.87-rt54
* linux/hardened/patches/5.10: v5.10.235-hardened1 -> v5.10.236-hardened1
* linux/hardened/patches/5.15: v5.15.179-hardened1 -> v5.15.180-hardened1
* linux/hardened/patches/5.4: v5.4.291-hardened1 -> v5.4.292-hardened1
* linux/hardened/patches/6.1: v6.1.131-hardened1 -> v6.1.134-hardened1
* linux/hardened/patches/6.12: v6.12.19-hardened1 -> v6.12.23-hardened1
* linux/hardened/patches/6.13: v6.13.7-hardened1 -> v6.13.11-hardened1
* linux/hardened/patches/6.6: v6.6.83-hardened1 -> v6.6.87-hardened1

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/400305
base-commit: eb4231f3f0ccb677137a38f438fee4eb199ba3f1
