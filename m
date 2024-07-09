From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Tue, 09 Jul 2024 23:13:32 +0000
Message-ID: <325630.rc1671341903@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1669273574@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1669273574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1671341903
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itk_4_13/package.nix b/pkgs/by-name/it/itk_4_13/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +      "-DITK_FORBID_DOWNLOADS=ON"
> +      "-DITK_USE_SYSTEM_LIBRARIES=ON" # finds common libraries e.g. hdf5, libpng, libtiff, libjpeg, zlib etc
> +#      "-DITK_USE_KWSTYLE=OFF"
> +#      "-DITK_USE_SYSTEM_EIGEN=OFF"
> +#      "-DITK_USE_SYSTEM_EXPAT=ON"
> +#      "-DITK_USE_SYSTEM_ZLIB=ON"
> +#      "-DITK_USE_SYSTEM_TIFF=ON"
> +#      "-DITK_USE_SYSTEM_PNG=ON"

Thanks @jackyliu16 ! 

I have removed all the unused lines.
