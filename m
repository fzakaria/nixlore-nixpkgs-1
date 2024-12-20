From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Fri, 20 Dec 2024 07:22:34 +0000
Message-ID: <357313.rc1893564347@nixpkgs.nixlore.dev>
In-Reply-To: <357313.rc1848637000@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.rc1848637000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1893564347
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines-core/default.nix b/pkgs/development/python-modules/outlines-core/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  build-system = [
> +    cargo
> +    rustPlatform.cargoSetupHook
> +    rustc
> +    setuptools-rust
> +    setuptools-scm
> +  ];

I think something went wrong while rebasing. Should be fixed now.
