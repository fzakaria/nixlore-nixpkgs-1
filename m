From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Fix compiler-rt missing sanitizers when using useLLVM
Date: Mon, 29 Jul 2024 04:35:21 +0000
Message-ID: <297144.c2254925765@nixpkgs.nixlore.dev>
In-Reply-To: <297144@nixpkgs.nixlore.dev>
References: <297144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297144#issuecomment-2254925765
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
20 packages marked as broken and skipped:
bintoolsDualAs darwin.autoSignDarwinBinariesHook darwin.binutils darwin.binutils-unwrapped darwin.binutils-unwrapped.man darwin.binutils.man darwin.binutilsDualAs darwin.binutilsDualAs-unwrapped darwin.binutilsNoLibc darwin.binutilsNoLibc.man darwin.cctools darwin.cctools-llvm darwin.cctools-llvm.dev darwin.cctools-llvm.man darwin.cctools.dev darwin.cctools.gas darwin.cctools.man darwin.postLinkSignHook darwin.signingUtils macdylibbundler

8 packages failed to build:
citrix_workspace citrix_workspace_23_09_0 citrix_workspace_23_11_0 citrix_workspace_24_02_0 irods irods-icommands snapdragon-profiler upwork

44 packages built:
aapt apktool blackmagic-desktop-video diffoscope diffoscope.dist diffoscope.man discord discord-canary discord-development discord-ptb edgetpu-compiler feishu gnss-sdr gnuradio gnuradioPackages.osmosdr gnuradioPackages.osmosdr.dev gyroflow libcxx libcxx.dev libcxxStdenv llvmPackages_12.clangNoLibc llvmPackages_12.clangNoLibcxx llvmPackages_12.clangUseLLVM llvmPackages_12.clangWithLibcAndBasicRtAndLibcxx llvmPackages_12.compiler-rt-no-libc llvmPackages_12.compiler-rt-no-libc.dev llvmPackages_12.libcxx llvmPackages_12.libcxx.dev llvmPackages_12.libcxxClang llvmPackages_12.libcxxStdenv llvmPackages_12.libunwind llvmPackages_12.libunwind.dev maloader mdk-sdk ns-3 pocl premid python311Packages.pygccxml python311Packages.pygccxml.dist python312Packages.pygccxml python312Packages.pygccxml.dist sbt-with-scala-native teamspeak_client wrangler
```

I am not sure I did `nixpkgs-review` right, but this was my result. I think ti's a good result --- the things that did not build are unfree things with source code one needs to dowload manually. I think (once ofborg completes again) this is ready to be merged!
