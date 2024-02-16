From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot.uki: add tries option for automatic boot assessment
Date: Fri, 16 Feb 2024 22:06:46 +0000
Message-ID: <288277.rc1493026312@nixpkgs.nixlore.dev>
In-Reply-To: <288277.rc1490902599@nixpkgs.nixlore.dev>
References: <288277@nixpkgs.nixlore.dev> <288277.rc1490902599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288277#discussion_r1493026312
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/uki.nix b/nixos/modules/system/boot/uki.nix
> @@ -27,6 +27,18 @@ in
>          description = lib.mdDoc "Version of the image or generation the UKI belongs to";
>        };
>  
> +      tries = lib.mkOption {
> +        type = lib.types.nullOr lib.types.ints.unsigned;
> +        default = null;
> +        description = lib.mdDoc ''
> +          Number of boot attempts before this UKI is considered bad.

done :)
