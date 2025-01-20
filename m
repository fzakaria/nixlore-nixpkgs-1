From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.jax: 0.4.38 -> 0.5.0
Date: Mon, 20 Jan 2025 12:31:32 +0000
Message-ID: <374810.c2602306326@nixpkgs.nixlore.dev>
In-Reply-To: <374810@nixpkgs.nixlore.dev>
References: <374810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374810#issuecomment-2602306326
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Getting this failure on Darwin:
> > 
> > 
> > For `jax` itself ?
> 
> Yes. They have some integration tests I think?
> 
> I've also noticed that Jax test suite hogs a lot of memory (apparently my Linux builder with 20gb RAM is not enough) and swaps until it times out. I see this with the older version too. Perhaps on a related note, nanobind itself fails in test suite for me (on Darwin at least) because jaxlib leaks. Something is really wrong about jax/nanobind combination.

Yes, there might be some issues of this kind.
However, I am able to build `python312Packages.jax` just fine on the community builder.
Can you give it another go ?
