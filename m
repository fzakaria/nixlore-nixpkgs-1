From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-modules: keep things sorted
Date: Sat, 10 May 2025 07:24:17 +0000
Message-ID: <401492.rc2082993826@nixpkgs.nixlore.dev>
In-Reply-To: <401492.patch.63b7dbb9d56d@nixpkgs.nixlore.dev>
References: <401492@nixpkgs.nixlore.dev> <401492.patch.63b7dbb9d56d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401492#discussion_r2082993826
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -640,237 +648,237 @@ package-maintainers:
> [...]
> -  xgboost-haskell:                              [ aarch64-linux, armv7l-linux, platforms.darwin ]
> -  xmobar:                                       [ platforms.darwin ]
> -  xmonad-extras:                                [ platforms.darwin ]
> -  xmonad-volume:                                [ platforms.darwin ]
> -  xnobar:                                       [ platforms.darwin ]
> -  kmonad:                                       [ platforms.darwin ]
> -
> -supported-platforms:

Thanks for fixing the missing keep-sorted annotations here in 58c261918459cb6efd42c4cc575597a2ea99a831, @sternenseemann. I guess I was too focused on the rebuilds and confirming the changes in `configuration-common.nix` not causing changes (which we later removed again). Should have regenerated the hackage set instead.
