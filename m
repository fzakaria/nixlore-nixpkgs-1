From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Wed, 04 Jun 2025 14:48:50 +0000
Message-ID: <413932.c2940340456@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-2940340456
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have reproduced the problem on 6.12.30 from 25.05. That is https://github.com/NixOS/nixpkgs/commit/7282cb574e0607e65224d33be8241eae7cfe0979 (as in [`flake.lock`](https://github.com/komar007/komar-os/blob/145a120087f81d12c22873b26b7fda60193c807f/flake.lock#L251) from my config above.
However, I just updated nixpkgs source a few minutes ago and I cannot reproduce it any more on 6.12.31.

The specific version I am using now which I have confirmed to work correctly is https://github.com/NixOS/nixpkgs/commit/10d7f8d34e5eb9c0f9a0485186c1ca691d2c5922
