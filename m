From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: unbreak on x86_64-darwin
Date: Mon, 22 Jan 2024 00:20:22 +0000
Message-ID: <282727.c1902820534@nixpkgs.nixlore.dev>
In-Reply-To: <282727@nixpkgs.nixlore.dev>
References: <282727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282727#issuecomment-1902820534
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 282727` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- pcsx2

  17 packages built:

- clang-tools_17
- clang_17 (llvmPackages_17.clang ,llvmPackages_17.libcxxClang)
- include-what-you-use
- llvmPackages_17.clangNoLibc
- llvmPackages_17.clangNoLibcxx
- llvmPackages_17.clangUseLLVM
- llvmPackages_17.compiler-rt (llvmPackages_17.compiler-rt-libc ,llvmPackages_17.compiler-rt-no-libc)
- llvmPackages_17.compiler-rt.dev (llvmPackages_17.compiler-rt-libc.dev)
- llvmPackages_17.libcxx
- llvmPackages_17.libcxx.dev
- llvmPackages_17.stdenv (llvmPackages_17.libcxxStdenv)
- llvmPackages_17.libcxxabi
- llvmPackages_17.libcxxabi.dev
- llvmPackages_17.libstdcxxClang
- llvmPackages_17.libunwind
- llvmPackages_17.libunwind.dev
- tests.cc-wrapper.llvmTests.llvmPackages_17.clang (tests.cc-wrapper.llvmTests.llvmPackages_17.libcxx)
