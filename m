From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xanmod: update 2025-04-07
Date: Wed, 09 Apr 2025 13:14:56 +0000
Message-ID: <397318.rc2035348228@nixpkgs.nixlore.dev>
In-Reply-To: <397318.patch.86fa473c159c@nixpkgs.nixlore.dev>
References: <397318@nixpkgs.nixlore.dev> <397318.patch.86fa473c159c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397318#discussion_r2035348228
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -14,12 +14,12 @@ let
> [...]
>      lts = {
> -      version = "6.12.21";
> -      hash = "sha256-Zb/n+hLho94+6u5BHAmRYfit/kv1xlh/Tp39kI3kfjA=";
> +      version = "6.13.10";
> +      hash = "sha256-JuDf+60f9CJMB+WxIgzS/HU4D4kY1caKfBWxEriD6Bg=";
>      };
>      main = {
> -      version = "6.13.9";

main is 6.13.10
