From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: 0.8.7 -> 0.8.8
Date: Mon, 23 Jun 2025 17:29:06 +0000
Message-ID: <419302.rc2162115158@nixpkgs.nixlore.dev>
In-Reply-To: <419302.rc2162028175@nixpkgs.nixlore.dev>
References: <419302@nixpkgs.nixlore.dev> <419302.rc2162028175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419302#discussion_r2162115158
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-test-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-test-lib.nix
> @@ -56,6 +56,7 @@ mkDerivation {
>      text
>    ];
>    testToolDepends = [ tasty-discover ];
> +  doHaddock = false;

https://github.com/NixOS/nixpkgs/pull/419302/commits/e6ef81d433cb172b24d6905833b725d065b5e935

- I updated `update.sh`, ran it, and committed the changes. Other than some description changes, LGTM.
- I re-vendored the `postPatch`. This will make it easier to apply updates without checking out the upstream repository.
