From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: 0.8.7 -> 0.8.8
Date: Mon, 23 Jun 2025 16:34:55 +0000
Message-ID: <419302.rc2162028892@nixpkgs.nixlore.dev>
In-Reply-To: <419302.patch.dd23e181c8bf@nixpkgs.nixlore.dev>
References: <419302@nixpkgs.nixlore.dev> <419302.patch.dd23e181c8bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419302#discussion_r2162028892
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/avh4-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/avh4-lib.nix
> @@ -50,11 +49,11 @@ mkDerivation {
> [...]
>      relude
>      tasty
> -    tasty-hspec
>      tasty-hunit
>      text
>    ];
>    testToolDepends = [ tasty-discover ];
> +  doHaddock = false;

and here
