From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_*: fix old llvm and lldb builds on Darwin
Date: Sat, 25 Nov 2023 23:28:54 +0000
Message-ID: <270007.c1826441960@nixpkgs.nixlore.dev>
In-Reply-To: <270007@nixpkgs.nixlore.dev>
References: <270007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270007#issuecomment-1826441960
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 270007` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- lldb_6
- lldb_6.dev
- lldb_6.lib

  24 packages built:

- llvmPackages_7.clang-polly-unwrapped
- llvmPackages_7.clang-polly-unwrapped.dev
- llvmPackages_7.clang-polly-unwrapped.lib
- llvmPackages_7.clang-polly-unwrapped.python
- llvmPackages_7.llvm-polly (llvmPackages_7.libllvm-polly)
- llvmPackages_7.llvm-polly.dev (llvmPackages_7.libllvm-polly.dev)
- llvmPackages_7.llvm-polly.lib (llvmPackages_7.libllvm-polly.lib)
- llvmPackages_7.llvm-polly.python (llvmPackages_7.libllvm-polly.python)
- llvmPackages_8.clang-polly-unwrapped
- llvmPackages_8.clang-polly-unwrapped.dev
- llvmPackages_8.clang-polly-unwrapped.lib
- llvmPackages_8.clang-polly-unwrapped.python
- llvmPackages_8.llvm-polly (llvmPackages_8.libllvm-polly)
- llvmPackages_8.llvm-polly.dev (llvmPackages_8.libllvm-polly.dev)
- llvmPackages_8.llvm-polly.lib (llvmPackages_8.libllvm-polly.lib)
- llvmPackages_8.llvm-polly.python (llvmPackages_8.libllvm-polly.python)
- llvmPackages_9.clang-polly-unwrapped
- llvmPackages_9.clang-polly-unwrapped.dev
- llvmPackages_9.clang-polly-unwrapped.lib
- llvmPackages_9.clang-polly-unwrapped.python
- llvmPackages_9.llvm-polly (llvmPackages_9.libllvm-polly)
- llvmPackages_9.llvm-polly.dev (llvmPackages_9.libllvm-polly.dev)
- llvmPackages_9.llvm-polly.lib (llvmPackages_9.libllvm-polly.lib)
- llvmPackages_9.llvm-polly.python (llvmPackages_9.libllvm-polly.python)
