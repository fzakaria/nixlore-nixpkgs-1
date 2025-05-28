From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Wed, 28 May 2025 20:00:18 +0000
Message-ID: <411842.rc2112651907@nixpkgs.nixlore.dev>
In-Reply-To: <411842.patch.23b852ddd3bf@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev> <411842.patch.23b852ddd3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#discussion_r2112651907
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  stdenv,
> +  fetchurl,
> +  rpmextract,
> +  autoreconfHook,
> +  file,
> +  libjpeg,
> +  cups,
> +  ...

This is not necessary in a package definition
