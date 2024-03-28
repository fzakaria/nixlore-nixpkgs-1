From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elm: refactor file structure
Date: Thu, 28 Mar 2024 17:06:45 +0000
Message-ID: <299780.rc1543328370@nixpkgs.nixlore.dev>
In-Reply-To: <299780.patch.d546502c7ccd@nixpkgs.nixlore.dev>
References: <299780@nixpkgs.nixlore.dev> <299780.patch.d546502c7ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299780#discussion_r1543328370
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/ghc8_10/elm-instrument/default.nix b/pkgs/development/compilers/elm/packages/ghc8_10/elm-instrument/default.nix
> @@ -37,7 +27,7 @@ mkDerivation {
>      quickcheck-io split tasty tasty-golden tasty-hunit tasty-quickcheck
>      text
>    ];
> -  homepage = "https://elm-lang.org";
> +  homepage = "http://elm-lang.org";

what is the reason for this change? I think http version will redirect to https anyway.
