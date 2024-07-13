From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Fix compiler-rt missing sanitizers when using useLLVM
Date: Sat, 13 Jul 2024 00:57:35 +0000
Message-ID: <297144.r2175961384@nixpkgs.nixlore.dev>
In-Reply-To: <297144@nixpkgs.nixlore.dev>
References: <297144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297144#pullrequestreview-2175961384
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages marked as broken and skipped:

- bintoolsDualAs
- darwin.autoSignDarwinBinariesHook
- darwin.binutils
- darwin.binutils-unwrapped
- darwin.binutils-unwrapped.man
- darwin.binutils.man
- darwin.binutilsDualAs
- darwin.binutilsDualAs-unwrapped
- darwin.binutilsNoLibc
- darwin.binutilsNoLibc.man
- darwin.cctools
- darwin.cctools-llvm
- darwin.cctools-llvm.dev
- darwin.cctools-llvm.man
- darwin.cctools.dev
- darwin.cctools.gas
- darwin.cctools.man
- darwin.postLinkSignHook
- darwin.signingUtils
- macdylibbundler
- ns-3

  42 packages failed to build:

- adoptopenjdk-icedtea-web
- betterbird
- betterbird-unwrapped
- betterbird-unwrapped.debug
- eyewitness
- firefox
- firefox-beta
- firefox-beta-unwrapped
- firefox-beta-unwrapped.debug
- firefox-beta-unwrapped.symbols
- firefox-devedition
- firefox-devedition-unwrapped
- firefox-devedition-unwrapped.debug
- firefox-devedition-unwrapped.symbols
- firefox-esr
- firefox-esr-115-unwrapped
- firefox-esr-115-unwrapped.debug
- firefox-esr-115-unwrapped.symbols
- firefox-esr-128
- firefox-esr-128-unwrapped
- firefox-esr-128-unwrapped.debug
- firefox-esr-128-unwrapped.symbols
- firefox-mobile
- firefox-unwrapped
- firefox-unwrapped.debug
- firefox-unwrapped.symbols
- firefoxpwa
- floorp
- floorp-unwrapped
- floorp-unwrapped.debug
- irods
- irods-icommands
- librewolf
- librewolf-unwrapped
- librewolf-unwrapped.debug
- pocl
- sitespeed-io
- slimerjs
- thunderbird
- thunderbird-unwrapped
- thunderbird-unwrapped.debug
- thunderbird-unwrapped.symbols

  30 packages built:

- aapt
- apktool
- diffoscope
- diffoscope.dist
- diffoscope.man
- feishu
- gnss-sdr
- gnuradio
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- libcxx
- libcxx.dev
- libcxxStdenv
- llvmPackages_12.clangNoLibc
- llvmPackages_12.clangNoLibcxx
- llvmPackages_12.clangUseLLVM
- llvmPackages_12.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_12.compiler-rt-no-libc
- llvmPackages_12.compiler-rt-no-libc.dev
- llvmPackages_12.libcxx
- llvmPackages_12.libcxx.dev
- llvmPackages_12.libcxxClang
- llvmPackages_12.libcxxStdenv
- llvmPackages_12.libunwind
- llvmPackages_12.libunwind.dev
- python311Packages.pygccxml
- python311Packages.pygccxml.dist
- python312Packages.pygccxml
- python312Packages.pygccxml.dist
- sbt-with-scala-native
