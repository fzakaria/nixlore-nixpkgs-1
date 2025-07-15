From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Tue, 15 Jul 2025 09:14:11 +0000
Message-ID: <422342.rc2206940684@nixpkgs.nixlore.dev>
In-Reply-To: <422342.rc2191063026@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev> <422342.rc2191063026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#discussion_r2206940684
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -489,7 +478,7 @@ let
>  
>    setupCommand = "./Setup";
>  
> -  ghcCommand' = if isGhcjs then "ghcjs" else "ghc";
> +  ghcCommand' = "ghc";
>    ghcCommand = "${ghc.targetPrefix}${ghcCommand'}";

No urgency for sure, but less indirection is easier to read.
