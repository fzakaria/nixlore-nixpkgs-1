From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Thu, 29 May 2025 21:42:37 +0000
Message-ID: <411842.rc2114795264@nixpkgs.nixlore.dev>
In-Reply-To: <411842.rc2114662564@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev> <411842.rc2114662564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#discussion_r2114795264
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  stdenv,
> +  fetchurl,
> +  rpmextract,
> +  libjpeg,
> +  cups,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "epson_201310w";

@pluiedev i think it's best not to do anything with that naming because it's going from upstream. i think the people who come to nixpkgs from other package repositories will search this package by that name. and it still can be found by "l120" query because it's mentioned in description.

https://aur.archlinux.org/packages/epson-inkjet-printer-201310w
