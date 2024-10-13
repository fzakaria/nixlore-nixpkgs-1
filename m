From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 23:37:45 +0000
Message-ID: <348193.rc1798624000@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1798445720@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1798445720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798624000
X-GitHub-Login: getchoo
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

I've kept the option but left a note about the GNOME portal being required for screencast support
