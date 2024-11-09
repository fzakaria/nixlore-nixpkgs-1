From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Catnap
Date: Sat, 09 Nov 2024 09:07:11 +0000
Message-ID: <354603.c2466138452@nixpkgs.nixlore.dev>
In-Reply-To: <354603@nixpkgs.nixlore.dev>
References: <354603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354603#issuecomment-2466138452
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) simply states:
> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.

Nothing specific about neofetch or anything like that — I mean, we already have fastfetch, pfetch, hyfetch, etc. and those are perfectly acceptable here. In my view it's simply a trade-off between how many packages we can maintain and how many people we can cater to — if it's so specialized that it could only be useful for less than a handful of people, AND it would incur a significant maintenance burden, then maybe we shouldn't have it here. Anything else is fine by me.
