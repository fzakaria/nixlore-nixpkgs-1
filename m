From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: 3.3.21-unstable-2025-03-04 -> 3.3.24
Date: Wed, 11 Jun 2025 07:38:28 +0000
Message-ID: <415448.rc2139431238@nixpkgs.nixlore.dev>
In-Reply-To: <415448.patch.37b94e7967c3@nixpkgs.nixlore.dev>
References: <415448@nixpkgs.nixlore.dev> <415448.patch.37b94e7967c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415448#discussion_r2139431238
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
> @@ -32,13 +35,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "flaresolverr";
> -  version = "3.3.21-unstable-2025-03-04";
> +  inherit version;

and specify version as previously done.
