From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Thu, 29 May 2025 20:01:37 +0000
Message-ID: <411842.rc2114662564@nixpkgs.nixlore.dev>
In-Reply-To: <411842.patch.23b852ddd3bf@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev> <411842.patch.23b852ddd3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#discussion_r2114662564
X-GitHub-Login: pluiedev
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

I'm not super familiar with Epson printers, but wouldn't it make more sense to call this `epson_l120` or something like it, given this is the driver for that series of printers?
