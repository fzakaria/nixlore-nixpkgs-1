From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Fri, 21 Jun 2024 17:45:33 +0000
Message-ID: <305920.c2183178759@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2183178759
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the reason I've been holding this a bit is ~~definitely not that I was busy~~ that upstream clr and comgr has introduced support for compressed device binaries (ROCm/clr@d0050ce309fafcdccb5c1d6773f5c2f6bdfc4151 and per the discussion in ROCm/llvm-project#65) that can be trivially cherry-picked (i.e. needs manual resolve but it's just Git being dumb) to the `6.1.x` branch. This and next week I'll try to rebase the compressed device binaries patches to the 6.1.2 ROCm LLVM and give 6.1.2 a shot to see if it resolves the build failures.
