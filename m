From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.tensile: bypass warning from cc-wrapper
Date: Wed, 29 Jan 2025 13:30:55 +0000
Message-ID: <377629.rc1933886266@nixpkgs.nixlore.dev>
In-Reply-To: <377629.patch.74858c19390d@nixpkgs.nixlore.dev>
References: <377629@nixpkgs.nixlore.dev> <377629.patch.74858c19390d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377629#discussion_r1933886266
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/tensile/default.nix b/pkgs/development/rocm-modules/6/tensile/default.nix
> @@ -61,6 +62,12 @@ buildPythonPackage rec {
>      ROCM_PATH = rocminfo;
>    };
>  
> +  # TODO: remove this workaround once https://github.com/NixOS/nixpkgs/pull/323869
> +  # does not cause issues anymore, or at least replace it with a better orkaround

typo: orkaround 😉
