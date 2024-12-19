From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11] llvmPackages_19: 19.1.5 -> 19.1.6
Date: Thu, 19 Dec 2024 00:54:28 +0000
Message-ID: <366215.c2552550983@nixpkgs.nixlore.dev>
In-Reply-To: <366215@nixpkgs.nixlore.dev>
References: <366215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366215#issuecomment-2552550983
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed https://github.com/NixOS/nixpkgs/pull/366232 to fix darwin eval for nixpkgs-review. after building a number of the `*gram` packages. restarted with `--skip-package-regex '.*gram.*'` as they all vendor the same 1400 files, cause my Mac air to swap and take forever but built 64gram and materialgram. emscriptenPackages seem to have failed the last few updates https://github.com/NixOS/nixpkgs/pull/361678#issuecomment-2517802441

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 366215`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- magnetophonDSP.ConstantDetuneChorus

  :x: 9 packages failed to build:

- emscriptenPackages.json_c
- emscriptenPackages.json_c.dev
- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.devdoc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc
- emscriptenPackages.zlib

  :white_check_mark: 78 packages built:

- bolt_19
- bolt_19.dev
- bpf-linker
- cargo-llvm-cov
- clang_19
- emscripten
- faust
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- guitarix
- kapitonov-plugins-pack
- lld_19
- lld_19.dev
- lld_19.lib
- lldb_19
- lldb_19.dev
- lldb_19.lib
- llvmPackages_19.bintools
- llvmPackages_19.bintools-unwrapped
- llvmPackages_19.bintoolsNoLibc
- llvmPackages_19.clang-manpages
- llvmPackages_19.clang-tools
- llvmPackages_19.clang-unwrapped
- llvmPackages_19.clang-unwrapped.dev
- llvmPackages_19.clang-unwrapped.lib
- llvmPackages_19.clang-unwrapped.python
- llvmPackages_19.clangNoCompilerRt
- llvmPackages_19.clangNoCompilerRtWithLibc
- llvmPackages_19.clangNoLibc
- llvmPackages_19.clangNoLibcxx
- llvmPackages_19.clangUseLLVM
- llvmPackages_19.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_19.compiler-rt
- llvmPackages_19.compiler-rt-no-libc
- llvmPackages_19.compiler-rt-no-libc.dev
- llvmPackages_19.compiler-rt.dev
- llvmPackages_19.libclc
- llvmPackages_19.libclc.dev
- llvmPackages_19.libcxx
- llvmPackages_19.libcxx.dev
- llvmPackages_19.libcxxClang
- llvmPackages_19.libcxxStdenv
- llvmPackages_19.libllvm
- llvmPackages_19.libllvm.dev
- llvmPackages_19.libllvm.lib
- llvmPackages_19.libllvm.python
- llvmPackages_19.libunwind
- llvmPackages_19.libunwind.dev
- llvmPackages_19.lldb-manpages
- llvmPackages_19.lldbPlugins.llef
- llvmPackages_19.llvm-manpages
- llvmPackages_19.mlir
- llvmPackages_19.mlir.dev
- llvmPackages_19.openmp
- llvmPackages_19.openmp.dev
- llvmPackages_19.stdenv
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- tambura

---

### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- cargo-llvm-cov

  :x: 9 packages failed to build:

- emscriptenPackages.json_c
- emscriptenPackages.json_c.dev
- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.devdoc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc
- emscriptenPackages.zlib

  :white_check_mark: 55 packages built:

- bolt_19
- bolt_19.dev
- bpf-linker
- clang_19
- emscripten
- faust
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- lld_19
- lld_19.dev
- lld_19.lib
- lldb_19
- lldb_19.dev
- llvmPackages_19.bintools
- llvmPackages_19.bintools-unwrapped
- llvmPackages_19.bintoolsNoLibc
- llvmPackages_19.clang-manpages
- llvmPackages_19.clang-tools
- llvmPackages_19.clang-unwrapped
- llvmPackages_19.clang-unwrapped.dev
- llvmPackages_19.clang-unwrapped.lib
- llvmPackages_19.clang-unwrapped.python
- llvmPackages_19.clangNoCompilerRt
- llvmPackages_19.clangNoCompilerRtWithLibc
- llvmPackages_19.clangNoLibc
- llvmPackages_19.clangNoLibcxx
- llvmPackages_19.clangUseLLVM
- llvmPackages_19.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_19.compiler-rt
- llvmPackages_19.compiler-rt-no-libc
- llvmPackages_19.compiler-rt-no-libc.dev
- llvmPackages_19.compiler-rt.dev
- llvmPackages_19.libclc
- llvmPackages_19.libclc.dev
- llvmPackages_19.libcxx
- llvmPackages_19.libcxx.dev
- llvmPackages_19.stdenv (llvmPackages_19.libcxxStdenv)
- llvmPackages_19.libllvm
- llvmPackages_19.libllvm.dev
- llvmPackages_19.libllvm.lib
- llvmPackages_19.libllvm.python
- llvmPackages_19.libstdcxxClang
- llvmPackages_19.libunwind
- llvmPackages_19.libunwind.dev
- llvmPackages_19.lldb-manpages
- llvmPackages_19.lldbPlugins.llef
- llvmPackages_19.llvm-manpages
- llvmPackages_19.mlir
- llvmPackages_19.mlir.dev
- llvmPackages_19.openmp
- llvmPackages_19.openmp.dev
- mesonlsp
