From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 11:24:50 +0000
Message-ID: <386368.rc1981206803@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1981183812@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1981183812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1981206803
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,271 @@
> [...]
> +          type = lib.types.nullOr lib.types.str;
> +          description = ''
> +            The title at the top of the screen.
> +          '';
> +        };
> +
> +        brandingColor = lib.mkOption {
> +          default = null;

I wrote the description wrong it's not in RRGGBB format.
