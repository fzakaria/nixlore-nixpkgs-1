From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.fosphor: init at unstable-2024-03-23
Date: Mon, 15 Jan 2024 15:15:27 +0000
Message-ID: <280805.rc1452498319@nixpkgs.nixlore.dev>
In-Reply-To: <280805.patch.ac5f925c6cf9@nixpkgs.nixlore.dev>
References: <280805@nixpkgs.nixlore.dev> <280805.patch.ac5f925c6cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280805#discussion_r1452498319
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/fosphor/default.nix b/pkgs/development/gnuradio-modules/fosphor/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    gmp
> +    boost
> +    libGL
> +    opencl-headers
> +    ocl-icd
> +    freetype
> +    fftwFloat
> +  ] ++ lib.optionals enableQt [

Maybe we can condition this based on whether `gnuradio.hasFeature "gr-qtgui"`?
