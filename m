From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Fri, 29 Mar 2024 16:17:48 +0000
Message-ID: <298388.c2027440929@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2027440929
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tungsten842 You're right, though this PR doesn't make those changes, only the following:
- `gfx902`, `gfx909`, `gfx90c` -> `gfx900`
- `gfx101*` -> `gfx1010`
- `gfx103*` -> `gfx1030`

So I believe we should be in the safe zone.
