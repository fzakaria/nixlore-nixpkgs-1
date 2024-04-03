From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Wed, 03 Apr 2024 05:04:10 +0000
Message-ID: <299589.c2033535786@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2033535786
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An option would be to cherry-pick https://github.com/llvm/llvm-project/commit/7e2823438e920d25364ff92b62ad90020c31bb59 to ROCm's LLVM.

Or maybe backport https://github.com/ROCm/composable_kernel/issues/1044 and https://github.com/ROCm/MIOpen/pull/2526. I've tried this a few months ago (https://github.com/GZGavinZhao/composable_kernel/commit/c8d9ac8eb68f710a41dc9151cd5e463febd49833) and I don't recall getting too much space improvement, but I could've mis-remembered since my original intention wasn't to save space.
