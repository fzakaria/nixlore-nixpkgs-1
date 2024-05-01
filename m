From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Wed, 01 May 2024 16:01:18 +0000
Message-ID: <307833.rc1586456082@nixpkgs.nixlore.dev>
In-Reply-To: <307833.rc1585951915@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.rc1585951915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1586456082
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  darwin,
> +  libX11,
> +  libXt,
> +  libGL,
> +  openimageio,
> +  imath,
> +  python3Packages,
> +  python3

actually this is just formated using the `nixfmt` formatter. Do you have a source/RFC/PR which suggest one formatter over the other?
