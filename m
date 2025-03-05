From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 11:31:40 +0000
Message-ID: <386368.rc1981225448@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1981180838@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1981180838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1981225448
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,271 @@
> [...]
> +      description = ''
> +        Force MBR detection to work even if the safety checks fail, use absolutely only if necessary!
> +      '';
> +    };
> +
> +    style = {
> +      wallpapers = lib.mkOption {
> +        default = [ ];

You might have missed [this](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/grub.nix#L706-L711)
