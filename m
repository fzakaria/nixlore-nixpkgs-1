From: "cospectrum" <cospectrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: configurable `LLVM_ENABLE_ASSERTIONS` flag
Date: Thu, 29 Aug 2024 00:23:14 +0000
Message-ID: <338065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338065
X-GitHub-Login: cospectrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

[LLVM_ENABLE_ASSERTIONS](https://llvm.org/docs/CMake.html#llvm-enable-assertions) variable can be turned `ON` in `Release` mode, and as far as I know, it's not the same as `CMAKE_BUILD_TYPE=Debug`. 
Feature can be implemented with backward compatibility in [libllvm](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/compilers/llvm/common/llvm/default.nix#L42).
This feature will allow you to use `LLVM` in both fast and safe mode.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338065
