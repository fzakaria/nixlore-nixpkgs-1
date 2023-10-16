From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ginkgo-hpc: init at 1.6.0
Date: Mon, 16 Oct 2023 02:58:52 +0000
Message-ID: <261155.c1763650274@nixpkgs.nixlore.dev>
In-Reply-To: <261155@nixpkgs.nixlore.dev>
References: <261155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261155#issuecomment-1763650274
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > To clarify a bit further; openmpi 5.0 requires pmix 5.0
> 
> I have been preparing openmpi-5.0 (https://github.com/markuskowa/nixpkgs/tree/openmpi-5.0), so once it is released, were are actually ready to update.
> 
> > As for the multiple PRs thing, normally I would but everything here's pretty tightly integrated with maybe the exception of kokkos only being needed for making examples.
> 
> The additions of rocm to ucc, ucx, and openmpi could be its own PR first, for example.

Looking through your commits, I think I see why pmix works on your branch. It's at 4.0, which apparently is good enough for openmpi 5.0. I still see no reason to get rid of pmix_5, but that's good to know.

>The additions of rocm to ucc, ucx, and openmpi could be its own PR first, for example.

This is indev right now anyway, so sure alright.
