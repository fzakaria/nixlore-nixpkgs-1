From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Tue, 15 Jul 2025 08:48:48 +0000
Message-ID: <422342.rc2206876671@nixpkgs.nixlore.dev>
In-Reply-To: <422342.rc2191063026@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev> <422342.rc2191063026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#discussion_r2206876671
X-GitHub-Login: sternenseemann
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

I don't really see the urgency inlining them everywhere, though.
