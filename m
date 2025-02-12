From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odc-geo: init at 0.4.9
Date: Wed, 12 Feb 2025 14:44:09 +0000
Message-ID: <381418.rc1952793764@nixpkgs.nixlore.dev>
In-Reply-To: <381418.rc1952668590@nixpkgs.nixlore.dev>
References: <381418@nixpkgs.nixlore.dev> <381418.rc1952668590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381418#discussion_r1952793764
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/odc-geo/default.nix b/pkgs/development/python-modules/odc-geo/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  pyproj,
> +  numpy,
> +  matplotlib,
> +  rasterio,
> +  setuptools,
> +  shapely,
> +  tifffile,
> +  xarray,

Thanks for pointing this out. I think I missed to add it under optional dependencies, as I checked indeed it is an optional dependency so I have kept it. [c.f](https://github.com/opendatacube/odc-geo/blob/8b5c56fa8640f6a33bc05d3648e5fd16e7253a96/odc/geo/cog/_s3.py#L20)
