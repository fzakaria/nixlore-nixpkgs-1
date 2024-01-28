From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-graphics-compiler: 1.0.15136.4 -> 1.0.15610.11 and some of it's direct dependencies
Date: Sun, 28 Jan 2024 16:50:15 +0000
Message-ID: <283531.c1913657754@nixpkgs.nixlore.dev>
In-Reply-To: <283531@nixpkgs.nixlore.dev>
References: <283531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283531#issuecomment-1913657754
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 283531` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- rocmPackages.llvm.libclc
- rocmPackages_5.llvm.libclc

  4 packages built:

- intel-compute-runtime
- intel-compute-runtime.drivers
- intel-graphics-compiler
- opencl-clang
