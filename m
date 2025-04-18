From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.jax[lib]: 0.5.3 -> 0.6.0
Date: Fri, 18 Apr 2025 20:22:03 +0000
Message-ID: <399406.rc2051080289@nixpkgs.nixlore.dev>
In-Reply-To: <399406.rc2049404470@nixpkgs.nixlore.dev>
References: <399406@nixpkgs.nixlore.dev> <399406.rc2049404470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399406#discussion_r2051080289
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/waymax/default.nix b/pkgs/development/python-modules/waymax/default.nix
> @@ -31,6 +31,20 @@ buildPythonPackage rec {
>      hash = "sha256-B1Rp5MATbEelp6G6K2wwV83QpINhOHgvAxb3mBN52Eg=";
>    };
>  
> +  # AttributeError: jax.tree_map was removed in JAX v0.6.0: use jax.tree.map (jax v0.4.25 or newer) or jax.tree_util.tree_map (any JAX version).

The version of `waymax` we currently have in `nixpkgs` corresponds to the latest commit of the `waymo-research/waymax` repo:
- https://github.com/waymo-research/waymax/commits/main/
- https://github.com/NixOS/nixpkgs/blob/7050a95124c3f14fc268650c31c72accbe909868/pkgs/development/python-modules/waymax/default.nix#L30
