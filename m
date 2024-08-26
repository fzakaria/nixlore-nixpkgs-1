From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: 0.7.24 -> 0.7.28
Date: Mon, 26 Aug 2024 20:07:16 +0000
Message-ID: <335924.c2310991277@nixpkgs.nixlore.dev>
In-Reply-To: <335924@nixpkgs.nixlore.dev>
References: <335924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335924#issuecomment-2310991277
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/psm1j5l9f408k3f96bq8i2jx6qrcb1cm-antares-0.7.28-npm-deps.drv':
>          specified: sha256-3EeHLtqcEnWj70N3nlPHfztzmjVbzdb9f/va4GDRckc=
>             got:    sha256-ql7sJHym1QsPPtnndHFHCOeSUcYW51/5FevXGf4v/i4=
> ```
> 
> There [is still a hash mismatch](https://github.com/NixOS/nixpkgs/pull/335924/checks?check_run_id=29227116358). Also, it would have been better if the `fetchpatch` comment included a link to your unmerged [antares-sql/antares#853](https://github.com/antares-sql/antares/pull/853) PR. Just so it's clear you aren't trying to hide the fact the commit isn't /actually/ part of the repository yet (but rather GitHub's repository network).

I can't use the patch directly from the PR because the PR is going to be merged in develop branch in antares and not in master. So the patch is not applicable.
