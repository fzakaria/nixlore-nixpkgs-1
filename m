From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_19: 19.1.1 -> 19.1.3
Date: Tue, 05 Nov 2024 15:49:14 +0000
Message-ID: <352781.c2457538871@nixpkgs.nixlore.dev>
In-Reply-To: <352781@nixpkgs.nixlore.dev>
References: <352781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352781#issuecomment-2457538871
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Result of `nixpkgs-review pr 352781` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.VoiceOfFaust

  9 packages failed to build:

- emscriptenPackages.json_c
- emscriptenPackages.json_c.dev
- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.devdoc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc
- emscriptenPackages.zlib

  76 packages built:

- bolt_19 (llvmPackages_19.bolt)
- bolt_19.dev (llvmPackages_19.bolt.dev)
- bpf-linker
- clang_19 (llvmPackages_19.clang)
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
- lld_19 (llvmPackages_19.lld)
- lld_19.dev (llvmPackages_19.lld.dev)
- lld_19.lib (llvmPackages_19.lld.lib)
- lldb_19 (llvmPackages_19.lldb)
- lldb_19.dev (llvmPackages_19.lldb.dev)
- lldb_19.lib (llvmPackages_19.lldb.lib)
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
- llvm_19 (llvmPackages_19.libllvm)
- llvm_19.dev (llvmPackages_19.libllvm.dev)
- llvm_19.lib (llvmPackages_19.libllvm.lib)
- llvm_19.python (llvmPackages_19.libllvm.python)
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
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- tambura
