From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sat, 13 Jul 2024 17:42:38 +0000
Message-ID: <325630.rc1676866928@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1675563259@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1675563259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1676866928
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itk_4_13/package.nix b/pkgs/by-name/it/itk_4_13/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  vtk,
> +  zlib
> +}:
> +  # this ITK version is old and is only required for OTB package
> +  # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_itk.cmake?ref_type=heads#L149
> +  stdenv.mkDerivation (finalAttrs: {
> +    pname = "itk";
> +    version = "4.13.3";

Thanks @SuperSandro2000, I have updated these.
