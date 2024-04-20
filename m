From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Sat, 20 Apr 2024 23:59:30 +0000
Message-ID: <299589.c2067817935@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2067817935
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to a very new PR (4 days ago) llvm/llvm-project#88827, I managed to make compressed device binaries work for `vectoradd_hip.cpp`. Next week I will start cleaning up my work locally, try backporting the commit, and run tests on composable_kernel.
