From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/75] haskellPackages: update stackage and hackage
Date: Sat, 04 Nov 2023 19:02:22 +0000
Message-ID: <262645.c1793526089@nixpkgs.nixlore.dev>
In-Reply-To: <262645@nixpkgs.nixlore.dev>
References: <262645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262645#issuecomment-1793526089
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Thu, 2 Nov 2023, Dennis Gosnell wrote:

> Hey @thielema,
> 
> There is a build error in coinor-clp
>
>  *  https://hydra.nixos.org/build/239790474/nixlog/2
>  *  https://hydra.nixos.org/build/239790474
> 
> It looks like it could potentially be a real error?

Indeed. It looks like a problem in the COIN-OR/Clp C++ library.

I reported it to the library authors:
   https://list.coin-or.org/pipermail/clp/2023-November/001805.html

I have released a work-around in the Haskell bindings to Hackage. The 
tests of coinor-clp should work, again.
