From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tiledb: 0.33.2 -> 0.34.0
Date: Thu, 28 Aug 2025 19:01:59 +0000
Message-ID: <422124.rc2308293787@nixpkgs.nixlore.dev>
In-Reply-To: <422124.rc2298840714@nixpkgs.nixlore.dev>
References: <422124@nixpkgs.nixlore.dev> <422124.rc2298840714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422124#discussion_r2308293787
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiledb/default.nix b/pkgs/development/python-modules/tiledb/default.nix
> @@ -12,72 +13,71 @@
> [...]
> +    hash = "sha256-/IW7O0ModRi+rLESH2bgE7xT5CYRY4/3UHynoVoHJAY=";
>    };
>  
>    nativeBuildInputs = [
>      cython
>      pybind11
>      setuptools-scm
> +    scikit-build-core

Ah, it's fine as-is for this PR. `build-system` is indeed the latest fashion :)
