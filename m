From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.jax[lib]: 0.5.3 -> 0.6.0
Date: Thu, 17 Apr 2025 17:41:29 +0000
Message-ID: <399406.rc2049404470@nixpkgs.nixlore.dev>
In-Reply-To: <399406.patch.81d5c7c96a64@nixpkgs.nixlore.dev>
References: <399406@nixpkgs.nixlore.dev> <399406.patch.81d5c7c96a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399406#discussion_r2049404470
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/waymax/default.nix b/pkgs/development/python-modules/waymax/default.nix
> @@ -31,6 +31,20 @@ buildPythonPackage rec {
>      hash = "sha256-B1Rp5MATbEelp6G6K2wwV83QpINhOHgvAxb3mBN52Eg=";
>    };
>  
> +  # AttributeError: jax.tree_map was removed in JAX v0.6.0: use jax.tree.map (jax v0.4.25 or newer) or jax.tree_util.tree_map (any JAX version).

This is fixed now internally and will be out in the next release.
