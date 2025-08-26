From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tiledb: 0.33.2 -> 0.34.0
Date: Tue, 26 Aug 2025 14:25:04 +0000
Message-ID: <422124.rc2301178525@nixpkgs.nixlore.dev>
In-Reply-To: <422124.rc2298840714@nixpkgs.nixlore.dev>
References: <422124@nixpkgs.nixlore.dev> <422124.rc2298840714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422124#discussion_r2301178525
X-GitHub-Login: YorikSar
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

This packaged used `nativeBuildInputs` for everything, so I've just added things in it. I can switch to `build-system` if that's the latest fashion.
