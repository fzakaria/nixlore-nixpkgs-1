From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_19: 19.1.0-rc2 -> 19.1.0-rc3
Date: Wed, 21 Aug 2024 20:22:32 +0000
Message-ID: <336228.c2302948025@nixpkgs.nixlore.dev>
In-Reply-To: <336228@nixpkgs.nixlore.dev>
References: <336228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336228#issuecomment-2302948025
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336228` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- faust2alqt
- faust2alsa
- faust2jack
- faust2jaqt
- faust2sc

  3 packages failed to build:

- llvmPackages_19.lldb-manpages
- llvmPackages_19.openmp
- llvmPackages_19.openmp.dev

  44 packages built:

- bolt_19 (llvmPackages_19.bolt)
- bolt_19.dev (llvmPackages_19.bolt.dev)
- clang_19 (llvmPackages_19.clang ,llvmPackages_19.libcxxClang)
- emscripten
- faust (faust2)
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- lld_19 (llvmPackages_19.lld)
- lld_19.dev (llvmPackages_19.lld.dev)
- lld_19.lib (llvmPackages_19.lld.lib)
- lldb_19 (llvmPackages_19.lldb)
- lldb_19.dev (llvmPackages_19.lldb.dev)
- llvmPackages_19.clang-manpages
- llvmPackages_19.clang-tools
- llvmPackages_19.libclang (llvmPackages_19.clang-unwrapped)
- llvmPackages_19.libclang.dev (llvmPackages_19.clang-unwrapped.dev)
- llvmPackages_19.libclang.lib (llvmPackages_19.clang-unwrapped.lib)
- llvmPackages_19.libclang.python (llvmPackages_19.clang-unwrapped.python)
- llvmPackages_19.clangNoLibcNoRt (llvmPackages_19.clangNoCompilerRt)
- llvmPackages_19.clangNoCompilerRtWithLibc
- llvmPackages_19.clangNoLibc (llvmPackages_19.clangNoLibcWithBasicRt)
- llvmPackages_19.clangNoLibcxx (llvmPackages_19.clangWithLibcAndBasicRt)
- llvmPackages_19.clangUseLLVM
- llvmPackages_19.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_19.compiler-rt (llvmPackages_19.compiler-rt-libc ,llvmPackages_19.compiler-rt-no-libc)
- llvmPackages_19.compiler-rt.dev (llvmPackages_19.compiler-rt-libc.dev)
- llvmPackages_19.libcxx
- llvmPackages_19.libcxx.dev
- llvmPackages_19.stdenv (llvmPackages_19.libcxxStdenv)
- llvm_19 (llvmPackages_19.llvm)
- llvm_19.dev (llvmPackages_19.llvm.dev)
- llvm_19.lib (llvmPackages_19.llvm.lib)
- llvm_19.python (llvmPackages_19.llvm.python)
- llvmPackages_19.libstdcxxClang
- llvmPackages_19.libunwind
- llvmPackages_19.libunwind.dev
- llvmPackages_19.lldbPlugins.llef
- llvmPackages_19.llvm-manpages
- llvmPackages_19.mlir
- llvmPackages_19.mlir.dev
- tests.cc-wrapper.llvmTests.llvmPackages_19.clang (tests.cc-wrapper.llvmTests.llvmPackages_19.libcxx)

Is the OpenMP issue pre‐existing?
