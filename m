From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jaxlib-bin: update gpuSrcs keys to 12.4
Date: Thu, 29 Aug 2024 15:23:21 +0000
Message-ID: <338199.rc1736478583@nixpkgs.nixlore.dev>
In-Reply-To: <338199.patch.8da8f89d4877@nixpkgs.nixlore.dev>
References: <338199@nixpkgs.nixlore.dev> <338199.patch.8da8f89d4877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338199#discussion_r1736478583
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -143,19 +143,19 @@ let
> [...]
> +    "cuda12.4-3.11" = fetchurl {
>        url = "https://storage.googleapis.com/jax-releases/cuda12/jaxlib-${version}+cuda12.cudnn89-cp311-cp311-manylinux2014_x86_64.whl";
>        hash = "sha256-QO2WSOzmJ48VaCha596mELiOfPsAGLpGctmdzcCHE/o=";
>      };
> -    "cuda12.2-3.12" = fetchurl {
> +    "cuda12.4-3.12" = fetchurl {
>        url = "https://storage.googleapis.com/jax-releases/cuda12/jaxlib-${version}+cuda12.cudnn89-cp312-cp312-manylinux2014_x86_64.whl";
>        hash = "sha256-ixWMaIChy4Ammsn23/3cCoala0lFibuUxyUr3tjfFKU=";

You changed the url but not the `hash`?
