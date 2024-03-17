From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_16: 2.16.2 -> 2.16.3
Date: Sun, 17 Mar 2024 15:48:08 +0000
Message-ID: <296670.c2002515258@nixpkgs.nixlore.dev>
In-Reply-To: <296670@nixpkgs.nixlore.dev>
References: <296670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296670#issuecomment-2002515258
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `nixd` builds fine with [d188578](https://github.com/NixOS/nixpkgs/commit/d1885787f6ab4c21b8ac0afcf994649ea7d78113) on x86_64-linux
> 
> Can you share an overlay you used?

I had prepared the same PR against nixpkgs, you just beat me in creating the PR. I just did `nix-build -K -A nixd` on my working copy. No overlay involved.
