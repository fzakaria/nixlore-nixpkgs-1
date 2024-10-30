From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rockbox-utility: 1.4.1 -> 1.5.1
Date: Wed, 30 Oct 2024 09:36:24 +0000
Message-ID: <352122.rc1822219853@nixpkgs.nixlore.dev>
In-Reply-To: <352122.rc1822153572@nixpkgs.nixlore.dev>
References: <352122@nixpkgs.nixlore.dev> <352122.rc1822153572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352122#discussion_r1822219853
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockbox-utility/package.nix b/pkgs/by-name/ro/rockbox-utility/package.nix
> @@ -1,74 +1,56 @@
> [...]
> +  withEspeak ? false,
>  }:
>  
> -stdenv.mkDerivation  rec {
> -  pname = "rockbox-utility";
> -  version = "1.4.1";
> +stdenv.mkDerivation rec {
> +  pname = "rbutil";

I was hoping this would fix `nixpkgs-update` which uses repology.org, where the package is called `rbutil`, but I don't know whether the package name or the attribute name prevails.
