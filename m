From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] futhark: mark not broken, add athas as maintainer
Date: Wed, 25 Oct 2023 04:15:18 +0000
Message-ID: <263232.rc1371120700@nixpkgs.nixlore.dev>
In-Reply-To: <263232.patch.4b653bdacf5d@nixpkgs.nixlore.dev>
References: <263232@nixpkgs.nixlore.dev> <263232.patch.4b653bdacf5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263232#discussion_r1371120700
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -112297,7 +112297,7 @@ self: {
>         license = lib.licenses.isc;
>         hydraPlatforms = lib.platforms.none;
>         mainProgram = "futhark";
> -       broken = true;
> +       maintainers = [ lib.maintainers.athas ];

This file is generated automatically.  Could you instead remove the package from `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml`, add yourself as a maintainer in `pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml`, and regenerated the package set using `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast`?
