From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-validator: 1.10 -> 1.16
Date: Wed, 17 Jan 2024 21:07:41 +0000
Message-ID: <280118.rc1456486475@nixpkgs.nixlore.dev>
In-Reply-To: <280118.rc1455757544@nixpkgs.nixlore.dev>
References: <280118@nixpkgs.nixlore.dev> <280118.rc1455757544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280118#discussion_r1456486475
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana-validator/default.nix b/pkgs/applications/blockchains/solana-validator/default.nix
> @@ -56,8 +61,22 @@ rustPlatform.buildRustPackage rec {
>      inherit hash;
>    };
>  
> -  # partly inspired by https://github.com/obsidiansystems/solana-bridges/blob/develop/default.nix#L29
> -  inherit cargoHash;
> +  # fix build with rust 1.70+

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-updates says a comment should accompany a patch. I like having a self-documenting name but I've been dinged by reviewers for the missing comment so usually just add both to expedite reviews but will accept either in changes i review.
