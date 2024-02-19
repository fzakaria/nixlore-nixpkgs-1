From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Mon, 19 Feb 2024 05:30:52 +0000
Message-ID: <289684.c1951729686@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-1951729686
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are incorrect on all points.
> 
> For your first point, you're incorrect, you don't have to run bootstrap ever.

Ah I see, thank you for that information; then the following two points are moot and maybe wrvsrx can simplify the patch accordingly. However,

> For your first point, you're incorrect, you don't have to run bootstrap ever. I attempted to inform @wrvsrx in the linked upstream PR, but I was ignored and instead this patch is applied to NixOS which modifies the calibre build system.
> 
> For your second point, the bootstrap is NOT highly non-reproducible, since I extensively reworked the upstream build system to make it merely "minimally non-reproducible".
> 
> For your third point, it is a red herring because nix doesn't have to do random pulls from the internet if you use the non-git source.
> 
> > in this case, yes, nix intentionally make things harder, but it does so for good reasons: reproducibility.
> 
> No, the good reason is a misconception.

Is this _documented_ somewhere? Thank you for working on calibre for all of us for all these years, including the epic python3 migration. But please understand that I am only a stupid user and might have accidentally not followed a comment under a closed PR. In any case, thank you for clearing up the puzzles, at least for me. Hopefully wrvsrx can simplify the patch accordingly.
