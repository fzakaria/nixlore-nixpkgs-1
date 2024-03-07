From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Thu, 07 Mar 2024 12:21:37 +0000
Message-ID: <291897.rc1516065421@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1513464633@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1513464633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1516065421
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -2,12 +2,14 @@
> [...]
> +, libgpiod
>  , libjaylink
>  , libusb1
>  , pciutils
>  , pkg-config
>  , stdenv
> +, with_jlink ? true
> +, with_gpio ? true

I changed it to camelCase.
