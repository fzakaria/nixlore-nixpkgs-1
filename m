From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: drop LLVM10
Date: Fri, 26 Jan 2024 03:34:02 +0000
Message-ID: <283913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283913
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

LLVM10 has no references -- drop it from nixpkgs.

nixpkgs-review x64 linux

24 packages removed:
clang (†10.0.1) clang-manpages (†10.0.1) clang-tools (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) compiler-rt-libc (†10.0.1) compiler-rt-libc (†10.0.1) libcxx (†10.0.1) libcxxabi (†10.0.1) libunwind (†10.0.1) lld (†10.0.1) lldb (†10.0.1) llvm (†10.0.1) llvm-binutils (†10.0.1) llvm-binutils-wrapper (†10.0.1) llvm-binutils-wrapper (†10.0.1) openmp (†10.0.1) stdenv-linux (†) stdenv-linux (†)

Nothing to be built.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

nixpkgs-review x64 darwin

24 packages removed:
clang (†10.0.1) clang-manpages (†10.0.1) clang-tools (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) clang-wrapper (†10.0.1) compiler-rt-libc (†10.0.1) compiler-rt-libc (†10.0.1) libcxx (†10.0.1) libcxxabi (†10.0.1) libunwind (†10.0.1) lld (†10.0.1) lldb (†10.0.1) llvm (†10.0.1) llvm-binutils (†10.0.1) llvm-binutils-wrapper (†10.0.1) llvm-binutils-wrapper (†10.0.1) openmp (†10.0.1) stdenv-darwin (†) stdenv-darwin (†)

Nothing to be built.

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283913
base-commit: 5f22982197c3df882dfc6496affd6138a5f0fbee
