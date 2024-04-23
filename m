From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Tue, 23 Apr 2024 15:09:11 +0000
Message-ID: <305920.c2072631569@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2072631569
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you happen to know if compressed device binaries are in ROCm 6.1?

I don't think so. You can see from the commit details page that https://github.com/ROCm/llvm-project/commit/7e2823438e920d25364ff92b62ad90020c31bb59 is not part of the rocm-6.1.0 tag. And I don't see (de)compression being mentioned in the relevant source file `OffloadBundler.cpp` [here](https://github.com/ROCm/llvm-project/blob/rocm-6.1.0/clang/lib/Driver/OffloadBundler.cpp).
