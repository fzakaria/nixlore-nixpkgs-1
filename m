From: "YaLTeR" <YaLTeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 19:24:17 +0000
Message-ID: <348193.rc1798515394@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1798445720@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1798445720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798515394
X-GitHub-Login: YaLTeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,73 @@
> [...]
> +          };
> +        };
> +
> +        xdg.portal = {
> +          enable = lib.mkDefault true;
> +
> +          configPackages = [ cfg.package ];
> +          extraPortals = [ cfg.portalPackage ];

Hey! I answered more in depth on Matrix; xdp-gnome isn't really required for anything other than the `xdp-gnome-screencast` feature (though, it may still be nice to have at the user's choice for things like the file chooser).
