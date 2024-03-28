From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Thu, 28 Mar 2024 13:39:35 +0000
Message-ID: <298388.c2025214976@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2025214976
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mschwaig Thank you for the run! I haven't run `nixpkgs-review` yet because I'm still fixing `rocblas`. I realized I could set `gpuTargets` to only my GPU and I had been doing that to reduce the build time/memory requirement.

I had a fix for rocBLAS but it was really messy. I think I figured out a clean solution that requires just one short patch and no more `postPatch`. Currently building locally to verify.
