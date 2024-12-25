From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Wed, 25 Dec 2024 19:38:50 +0000
Message-ID: <367229.rc1897458997@nixpkgs.nixlore.dev>
In-Reply-To: <367229.rc1896535375@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.rc1896535375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1897458997
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -141,9 +148,9 @@ let
> [...]
>  
> -  fish = stdenv.mkDerivation rec {
> +  fish = stdenv.mkDerivation (finalAttrs: {
>      pname = "fish";
> -    version = "3.7.1";
> +    version = "4.0b1";
>  
>      src = fetchurl {

Right, I'll have to check how that's done then.
