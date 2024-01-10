From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.geopandas: 0.14.1 -> 0.14.2
Date: Wed, 10 Jan 2024 19:58:46 +0000
Message-ID: <279713.c1885626477@nixpkgs.nixlore.dev>
In-Reply-To: <279713@nixpkgs.nixlore.dev>
References: <279713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279713#issuecomment-1885626477
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Failed packages are failed on master as well.
> > 
> > 
> > Do you have some error messages ?
> 
> https://hydra.nixos.org/build/245903727 https://hydra.nixos.org/build/245897391 https://hydra.nixos.org/build/245898199

But these are plotnine, bsuite and rlax failures (which should be fixed by https://github.com/NixOS/nixpkgs/pull/275438).

What I was curious about where the `geopandas` failures reported in https://github.com/NixOS/nixpkgs/pull/279713#issuecomment-1882544177
