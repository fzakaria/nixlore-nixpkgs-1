From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `llvmPackages_12.compiler-rt` (darwin)
Date: Wed, 27 Nov 2024 14:29:07 +0000
Message-ID: <359591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359591
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build .#llvmPackages_12.compiler-rt --system aarch64-darwin` (or `x86_64-linux`)

on `master` ([f79630208453](https://github.com/NixOS/nixpkgs/commit/f79630208453fd557a8c32b62a7e2c7e9fb34636))

## Build log

Build Log
```
lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_4.S.o
[ 20%] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_1.S.o
[ 20%] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_2.S.o
[ 20%] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_3.S.o
[ 20%] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_2.S.o
[ 20%] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_4.S.o
[ 20%] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_1.S.o
[ 21%] Linking C static library libclang_rt.builtins_arm64_osx.a
Error running link command: no such file or directorymake[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/build.make:4382: lib/builtins/libclang_rt.builtins_arm64_osx.a] Error 2
make[1]: *** [CMakeFiles/Makefile2:1147: lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
## Additional context

Building on the darwin-build-box nix-community builder.

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/zsxayhwqsrhxyzs7qy7d8q671455gyzr-source`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359591
