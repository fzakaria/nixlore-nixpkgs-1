From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Fri, 12 Jul 2024 09:12:26 +0000
Message-ID: <325630.rc1675563125@nixpkgs.nixlore.dev>
In-Reply-To: <325630@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1675563125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itk_4_13/package.nix b/pkgs/by-name/it/itk_4_13/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  libtiff,
> +  libpng,
> +  libuuid,
> +  xz,
> +  vtk,
> +  zlib
> +}:
> +  # this ITK version is old and is only required for OTB package

If this package is very specfic to otb and uses custom patches from them, we should either work with overwrites or move it local to that package
