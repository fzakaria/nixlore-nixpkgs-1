From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove rec when using finalAttrs
Date: Fri, 06 Jun 2025 12:37:34 +0000
Message-ID: <414239.rc2132119303@nixpkgs.nixlore.dev>
In-Reply-To: <414239.patch.b8ade8b3a307@nixpkgs.nixlore.dev>
References: <414239@nixpkgs.nixlore.dev> <414239.patch.b8ade8b3a307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414239#discussion_r2132119303
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -52,12 +52,13 @@ let
> [...]
>      '';
>    };
> -in
> -stdenv.mkDerivation (finalAttrs: rec {
> -  pname = "isabelle";
> -  version = "2025";
>  
> +  version = "2025";

Why pull this out into a let?
