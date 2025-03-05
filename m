From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 12:01:36 +0000
Message-ID: <386368.rc1981272887@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1981180838@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1981180838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1981272887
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

Yea I agree, I think grub's centered option is centered-fit while Limine's is just centered without resizing or something like that
