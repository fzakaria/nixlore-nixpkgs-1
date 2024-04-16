From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Tue, 16 Apr 2024 08:05:49 +0000
Message-ID: <299589.c2058486088@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2058486088
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clang-offload-bundler` in `rocmPackages.llvm.openmp` also needs `rocmPackages.llvm.llvm` on it's path to even get there.

@GZGavinZhao do you happen to have a working version of those the patch for llvm/clang?
I saw in https://github.com/llvm/llvm-project/pull/67162 that you have https://github.com/GZGavinZhao/rocm-llvm-project/commit/c859f20831f33ebfba3fe2f7e8c56877f1b92ba9
