From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sat, 13 Jul 2024 17:30:14 +0000
Message-ID: <325630.rc1676864751@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1675563125@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1675563125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1676864751
X-GitHub-Login: daspk04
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

@SuperSandro2000 I have moved `itk_4_13` inside the `otb` folder.
