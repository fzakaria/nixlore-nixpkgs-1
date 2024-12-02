From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Mon, 02 Dec 2024 16:41:46 +0000
Message-ID: <325630.rc1866198681@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1846746975@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1846746975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1866198681
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/itk_4_13/package.nix b/pkgs/by-name/ot/otb/itk_4_13/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    ./itk-1-fftw-all.diff
> +    ./itk-2-itktestlib-all.diff
> +    ./itk-3-remove-gcc-version-debian-medteam-all.diff
> +  ];
> +
> +  # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_itk.cmake?ref_type=heads
> +  cmakeFlags = [
> +    "-DBUILD_TESTING=OFF"

Thanks @FliegendeWurst ! So I keep it as it is for now.
