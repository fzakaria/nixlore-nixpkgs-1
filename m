From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Mon, 07 Jul 2025 21:54:17 +0000
Message-ID: <422342.rc2191065919@nixpkgs.nixlore.dev>
In-Reply-To: <422342.patch.7b5b5fe515d4@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev> <422342.patch.7b5b5fe515d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#discussion_r2191065919
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -51,9 +50,8 @@ let
>  
>    packages = selectPackages haskellPackages ++ [ hoogleWithPackages' ];
>  
> -  isGhcjs = ghc.isGhcjs or false;
>    isHaLVM = ghc.isHaLVM or false;
> -  ghcCommand' = if isGhcjs then "ghcjs" else "ghc";
> +  ghcCommand' = "ghc";

I didn't check here, but I assume the same applies here as in the other comment.
