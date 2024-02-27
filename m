From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaxtyping: 0.2.25 -> 0.2.26
Date: Tue, 27 Feb 2024 02:08:12 +0000
Message-ID: <291421.rc1503541459@nixpkgs.nixlore.dev>
In-Reply-To: <291421.patch.881167e93f0d@nixpkgs.nixlore.dev>
References: <291421@nixpkgs.nixlore.dev> <291421.patch.881167e93f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291421#discussion_r1503541459
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
> @@ -28,12 +28,12 @@ let
> [...]
> -      hash = "sha256-+JqpI5xrM7o73LG6oMix88Jr5aptmWYjJQcqUNo7icg=";
> +      hash = "sha256-2QDTRNH2/9FPU5xrQx7yZRHwEWqj0PUNzcCuKwY4yNg=";
>      };
> 
>      postPatch = ''
>        substituteInPlace pyproject.toml \
> -        --replace "typeguard>=2.13.3,<3" "typeguard"
> +        --replace "typeguard==2.13.3" "typeguard"

could `pythonRelaxDepsHook` do this?
