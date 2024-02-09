From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Fri, 09 Feb 2024 14:12:33 +0000
Message-ID: <286948.rc1484374643@nixpkgs.nixlore.dev>
In-Reply-To: <286948.patch.53e0c3e9fa06@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.patch.53e0c3e9fa06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1484374643
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -130,19 +130,19 @@ let
> [...]
>      };
>      "cuda12.2-3.12" = fetchurl {
>        url = "https://storage.googleapis.com/jax-releases/cuda12/jaxlib-${version}+cuda12.cudnn89-cp312-cp312-manylinux2014_x86_64.whl";
> -      hash = "sha256-kXJ6bUwX+QybqYPV9Kpwv+lhdoGEFRr4+1T0vfXoWRo=";
> +      hash = "sha256-LSnZHaUga/8Z65iKXWBnZDk4yUpNykFTu3vukCchO6Q=";
>      };
>      "cuda11.8-3.9" = fetchurl {
>        url = "https://storage.googleapis.com/jax-releases/cuda11/jaxlib-${version}+cuda11.cudnn86-cp39-cp39-manylinux2014_x86_64.whl";

we'll also need to update the hashes for the `cuda11.8-*` series of keys
