From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler_rt: Fix version tests for git
Date: Thu, 14 Nov 2024 04:15:15 +0000
Message-ID: <354471.c2475378753@nixpkgs.nixlore.dev>
In-Reply-To: <354471@nixpkgs.nixlore.dev>
References: <354471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354471#issuecomment-2475378753
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 354471` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- tests.cc-wrapper.llvmTests.llvmPackages_19.libcxx
- tests.cc-wrapper.supported

  12 packages built:

- llvmPackages_19.clangNoLibc (llvmPackages_19.clangNoLibcWithBasicRt)
- llvmPackages_19.clangNoLibcxx (llvmPackages_19.clangWithLibcAndBasicRt)
- llvmPackages_19.clangUseLLVM
- llvmPackages_19.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_19.compiler-rt-no-libc
- llvmPackages_19.compiler-rt-no-libc.dev
- llvmPackages_19.libcxx
- llvmPackages_19.libcxx.dev
- llvmPackages_19.libcxxClang
- llvmPackages_19.libcxxStdenv
- llvmPackages_19.libunwind
- llvmPackages_19.libunwind.dev
