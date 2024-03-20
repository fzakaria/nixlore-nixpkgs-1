From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jnv: init at 0.1.2
Date: Wed, 20 Mar 2024 15:35:40 +0000
Message-ID: <297476.rc1532316089@nixpkgs.nixlore.dev>
In-Reply-To: <297476.patch.623abc9470a2@nixpkgs.nixlore.dev>
References: <297476@nixpkgs.nixlore.dev> <297476.patch.623abc9470a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297476#discussion_r1532316089
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jn/jnv/package.nix b/pkgs/by-name/jn/jnv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +, autoconf
> +, automake
> +, clang
> +, libclang
> +, libtool
> +}:
> +rustPlatform.buildRustPackage rec
> +{

Please read CONTRIBUTING.md before marking *Fits CONTRIBUTING.md*

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax
