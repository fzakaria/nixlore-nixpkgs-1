From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.doctest: fix build and tests on ghc 9.12
Date: Thu, 30 Jan 2025 08:37:49 +0000
Message-ID: <377911.rc1935210857@nixpkgs.nixlore.dev>
In-Reply-To: <377911.patch.7425afaef040@nixpkgs.nixlore.dev>
References: <377911@nixpkgs.nixlore.dev> <377911.patch.7425afaef040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377911#discussion_r1935210857
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
> @@ -57,6 +57,25 @@ self: super: {
> [...]
> +      # Not yet on hackage: https://github.com/sol/doctest/pull/462
> +      src = pkgs.fetchFromGitHub {
> +        owner = "sol";
> +        repo = "doctest";
> +        rev = "77373c5d84cd5e59ea86ec30b9ada874f50fad9e";
> +        hash = "sha256-nPfVDnHlKL2DYo9+IDKxA2AvRnjLQ8kr8YGHHD9APvM=";
> +      };
> +    })

This is likely to grow stale. I’d like to see either a patch or an assert.
