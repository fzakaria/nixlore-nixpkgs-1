From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.1 -> 20.1.2
Date: Wed, 02 Apr 2025 15:50:40 +0000
Message-ID: <395507.c2773025704@nixpkgs.nixlore.dev>
In-Reply-To: <395507@nixpkgs.nixlore.dev>
References: <395507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395507#issuecomment-2773025704
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 395507`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- llvmPackages_20.mlir
- llvmPackages_20.mlir.dev

  :x: 4 packages failed to build:

- llvmPackages_20.libc-full
- llvmPackages_20.libc-full.dev
- wapiti
- wapiti.dist

  :white_check_mark: 63 packages built:

- bolt_20 (llvmPackages_20.bolt)
- bolt_20.dev (llvmPackages_20.bolt.dev)
- bpf-linker
- clang_20 (llvmPackages_20.clang, llvmPackages_20.libstdcxxClang)
- lld_20 (llvmPackages_20.lld)
- lld_20.dev (llvmPackages_20.lld.dev)
- lld_20.lib (llvmPackages_20.lld.lib)
- lldb_20 (llvmPackages_20.lldb)
- lldb_20.dev (llvmPackages_20.lldb.dev)
- llvmPackages_20.bintools
- llvmPackages_20.bintools-unwrapped
- llvmPackages_20.bintoolsNoLibc
- llvmPackages_20.clang-manpages
- llvmPackages_20.clang-tools
- llvmPackages_20.libclang (llvmPackages_20.clang-unwrapped)
- llvmPackages_20.libclang.dev (llvmPackages_20.clang-unwrapped.dev)
- llvmPackages_20.libclang.lib (llvmPackages_20.clang-unwrapped.lib)
- llvmPackages_20.libclang.python (llvmPackages_20.clang-unwrapped.python)
- llvmPackages_20.clangNoLibcNoRt (llvmPackages_20.clangNoCompilerRt)
- llvmPackages_20.clangNoCompilerRtWithLibc
- llvmPackages_20.clangNoLibc (llvmPackages_20.clangNoLibcWithBasicRt)
- llvmPackages_20.clangNoLibcxx (llvmPackages_20.clangWithLibcAndBasicRt)
- llvmPackages_20.clangUseLLVM
- llvmPackages_20.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_20.compiler-rt (llvmPackages_20.compiler-rt-libc)
- llvmPackages_20.compiler-rt.dev (llvmPackages_20.compiler-rt-libc.dev)
- llvmPackages_20.compiler-rt-no-libc
- llvmPackages_20.compiler-rt-no-libc.dev
- llvmPackages_20.libc (llvmPackages_20.libc-overlay)
- llvmPackages_20.libcxx
- llvmPackages_20.libcxx.dev
- llvmPackages_20.libcxxClang
- llvmPackages_20.libcxxStdenv
- llvm_20 (llvmPackages_20.llvm)
- llvm_20.dev (llvmPackages_20.llvm.dev)
- llvm_20.lib (llvmPackages_20.llvm.lib)
- llvm_20.python (llvmPackages_20.llvm.python)
- llvmPackages_20.libunwind
- llvmPackages_20.libunwind.dev
- llvmPackages_20.lldb-manpages
- llvmPackages_20.lldbPlugins.llef
- llvmPackages_20.llvm-manpages
- llvmPackages_20.openmp
- llvmPackages_20.openmp.dev
- llvmPackages_20.stdenv
- llvmPackages_20.tblgen
- mitmproxy (python312Packages.mitmproxy)
- mitmproxy.dist (python312Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy-linux
- python312Packages.mitmproxy-linux.dist
- python312Packages.mitmproxy-rs
- python312Packages.mitmproxy-rs.dist
- python313Packages.mitmproxy
- python313Packages.mitmproxy-linux
- python313Packages.mitmproxy-linux.dist
- python313Packages.mitmproxy-rs
- python313Packages.mitmproxy-rs.dist
- python313Packages.mitmproxy.dist
- tests.cc-wrapper.llvmTests.llvmPackages_20.clang
- tests.cc-wrapper.llvmTests.llvmPackages_20.libcxx
- tests.cc-wrapper.supported
