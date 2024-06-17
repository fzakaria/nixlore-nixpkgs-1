From: "lcoogan" <lcoogan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Marked hledger-iadd not broken
Date: Mon, 17 Jun 2024 20:10:21 +0000
Message-ID: <319619.c2174336508@nixpkgs.nixlore.dev>
In-Reply-To: <319619@nixpkgs.nixlore.dev>
References: <319619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319619#issuecomment-2174336508
X-GitHub-Login: lcoogan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you!
> 
>     * Please change the commit message so it conforms with CONTRIBUTING.md, e.g. "haskellPackages.hledger-iadd: Remove broken flag"
> 
>     * Please remove hledger-iadd from the corresponding broken.yaml file.
> 
>     * Also the `hydraPlatforms = lib.platforms.none;` also needs to be removed.
> 
>     * Alternativey to manually editing hackage-packages.nix just change the broken.yaml file and then run the regenerate-hackage-packages.sh in the maintainers directory.

In which file do I remove `hydraPlatform = lib.platforms.none;` since the hackage2nix file isn't meant to be edited?
