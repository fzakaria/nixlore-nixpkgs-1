From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: 0.8.7 -> 0.8.8
Date: Mon, 23 Jun 2025 16:48:14 +0000
Message-ID: <419302.rc2162050837@nixpkgs.nixlore.dev>
In-Reply-To: <419302.rc2162028175@nixpkgs.nixlore.dev>
References: <419302@nixpkgs.nixlore.dev> <419302.rc2162028175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419302#discussion_r2162050837
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-test-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_8/elm-format/elm-format-test-lib.nix
> @@ -56,6 +56,7 @@ mkDerivation {
>      text
>    ];
>    testToolDepends = [ tasty-discover ];
> +  doHaddock = false;

hmm ok. It seems this ship already sailed. Can you then remove it from update.sh? We can just maitain this manually going forward. I just don't want to confuse people.
