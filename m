From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mason: unbreak
Date: Mon, 13 Oct 2025 17:12:40 +0000
Message-ID: <425403.rc2426895686@nixpkgs.nixlore.dev>
In-Reply-To: <425403.rc2426826050@nixpkgs.nixlore.dev>
References: <425403@nixpkgs.nixlore.dev> <425403.rc2426826050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425403#discussion_r2426895686
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable.bin git -I nixpkgs=.
> +#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable.bin nixfmt git -I nixpkgs=.

> That doesn't sound right to me

You can read more about it in:
- https://github.com/NixOS/nixpkgs/pull/433588
- https://github.com/NixOS/nixpkgs/commit/b68cc636d3d150925699486e3122a1d8da4e4984
- https://github.com/NixOS/nixpkgs/pull/425068
