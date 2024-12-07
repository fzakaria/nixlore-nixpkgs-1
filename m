From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rygel: add package option
Date: Sat, 07 Dec 2024 13:16:43 +0000
Message-ID: <355987.rc1874414996@nixpkgs.nixlore.dev>
In-Reply-To: <355987.rc1874406366@nixpkgs.nixlore.dev>
References: <355987@nixpkgs.nixlore.dev> <355987.rc1874406366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355987#discussion_r1874414996
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/rygel.nix b/nixos/modules/services/desktops/gnome/rygel.nix
> @@ -18,17 +24,19 @@
> [...]
>        };
> +
> +      package = lib.options.mkPackageOption pkgs "rygel" { };
>      };
>    };
>  
>    ###### implementation
>    config = lib.mkIf config.services.gnome.rygel.enable {

Fixed.
