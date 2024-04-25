From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Thu, 25 Apr 2024 15:48:50 +0000
Message-ID: <298388.c2077617374@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2077617374
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mschwaig Comments added. Ideally I think we should be using `clr.gpuTargets` in all places, though that would be for another PR. Solus uses `gfx803;gfx900;gfx906;gfx908;gfx90a;gfx1010;gfx1030;gfx1100;gfx1101;gfx1102`, and the only package we had to [patch](https://github.com/getsolus/packages/blob/f9f4ad4f3fdd98a44a466f070d83271900f4cb82/packages/c/composable-kernel/package.yml#L49) was `composable_kernel`.
