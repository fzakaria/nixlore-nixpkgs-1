From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: init at 1.9.1
Date: Tue, 01 Apr 2025 21:46:45 +0000
Message-ID: <395287.rc2023720450@nixpkgs.nixlore.dev>
In-Reply-To: <395287.rc2023669742@nixpkgs.nixlore.dev>
References: <395287@nixpkgs.nixlore.dev> <395287.rc2023669742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395287#discussion_r2023720450
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ormsgpack/default.nix b/pkgs/development/python-modules/ormsgpack/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cargo
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +    rustc
> +  ];
> +
> +  # requires nightly features (feature(portable_simd))
> +  RUSTC_BOOTSTRAP = true;

Done.
