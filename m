From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17.{clang,tblgen}: fix builds on aarch64
Date: Tue, 18 Feb 2025 04:56:04 +0000
Message-ID: <381163.c2664608129@nixpkgs.nixlore.dev>
In-Reply-To: <381163@nixpkgs.nixlore.dev>
References: <381163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381163#issuecomment-2664608129
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 381163`

---
### `aarch64-linux`

  :x: 40 packages failed to build:

- clang_17 (llvmPackages_17.clang, llvmPackages_17.libstdcxxClang)
- clipbuzz
- lldb_17 (llvmPackages_17.lldb)
- lldb_17.dev (llvmPackages_17.lldb.dev)
- llvmPackages_17.clang-tools
- llvmPackages_17.libclang (llvmPackages_17.clang-unwrapped)
- llvmPackages_17.libclang.dev (llvmPackages_17.clang-unwrapped.dev)
- llvmPackages_17.libclang.lib (llvmPackages_17.clang-unwrapped.lib)
- llvmPackages_17.libclang.python (llvmPackages_17.clang-unwrapped.python)
- llvmPackages_17.clangNoLibcNoRt (llvmPackages_17.clangNoCompilerRt)
- llvmPackages_17.clangNoCompilerRtWithLibc
- llvmPackages_17.clangNoLibc (llvmPackages_17.clangNoLibcWithBasicRt)
- llvmPackages_17.clangNoLibcxx (llvmPackages_17.clangWithLibcAndBasicRt)
- llvmPackages_17.clangUseLLVM
- llvmPackages_17.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_17.compiler-rt-no-libc
- llvmPackages_17.compiler-rt-no-libc.dev
- llvmPackages_17.libclc
- llvmPackages_17.libclc.dev
- llvmPackages_17.libcxx
- llvmPackages_17.libcxx.dev
- llvmPackages_17.libcxxClang
- llvmPackages_17.libcxxStdenv
- llvmPackages_17.libunwind
- llvmPackages_17.libunwind.dev
- llvmPackages_17.lldb-manpages
- llvmPackages_17.lldbPlugins.llef
- mlir_17 (llvmPackages_17.mlir)
- mlir_17.dev (llvmPackages_17.mlir.dev)
- llvmPackages_17.openmp
- llvmPackages_17.openmp.dev
- llvmPackages_17.stdenv
- ly
- mepo
- rivercarro
- tests.cc-wrapper.llvmTests.llvmPackages_17.clang
- tests.cc-wrapper.llvmTests.llvmPackages_17.libcxx
- tests.cc-wrapper.supported
- zig_0_12
- zig_0_12.doc

  :white_check_mark: 17 packages built:

- haskellPackages.llvm-codegen
- haskellPackages.llvm-codegen.doc
- lld_17 (llvmPackages_17.lld)
- lld_17.dev (llvmPackages_17.lld.dev)
- lld_17.lib (llvmPackages_17.lld.lib)
- llvmPackages_17.bintools
- llvmPackages_17.bintools-unwrapped
- llvmPackages_17.bintoolsNoLibc
- llvmPackages_17.clang-manpages
- llvmPackages_17.compiler-rt (llvmPackages_17.compiler-rt-libc)
- llvmPackages_17.compiler-rt.dev (llvmPackages_17.compiler-rt-libc.dev)
- llvm_17 (llvmPackages_17.llvm)
- llvm_17.dev (llvmPackages_17.llvm.dev)
- llvm_17.lib (llvmPackages_17.llvm.lib)
- llvm_17.python (llvmPackages_17.llvm.python)
- llvmPackages_17.llvm-manpages
- llvmPackages_17.tblgen
