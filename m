From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages with meta.license as string are always considered as free
Date: Sat, 25 Nov 2023 11:35:29 +0000
Message-ID: <269788.c1826287524@nixpkgs.nixlore.dev>
In-Reply-To: <269788@nixpkgs.nixlore.dev>
References: <269788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269788#issuecomment-1826287524
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you could explain what should be done with stringy licenses, like
- `teeworlds`'s ``"BSD-style, see `license.txt'"``
- `lambdabot`'s (really, `cabal2nix`'s) `"GPL"`
