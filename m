From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [24.11] otb: init at 9.0.0
Date: Sat, 01 Mar 2025 11:20:17 +0000
Message-ID: <386032.rc1976389476@nixpkgs.nixlore.dev>
In-Reply-To: <386032.rc1976380251@nixpkgs.nixlore.dev>
References: <386032@nixpkgs.nixlore.dev> <386032.rc1976380251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386032#discussion_r1976389476
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    swig
> +    which
> +  ];
> +
> +  # https://www.orfeo-toolbox.org/CookBook/CompilingOTBFromSource.html#native-build-with-system-dependencies
> +  # activates all modules and python by default
> +  cmakeFlags =
> +    optional enableFeatureExtraction "-DOTB_BUILD_FeaturesExtraction=ON"

Thanks @GaetanLepage !

I have applied the changes.
