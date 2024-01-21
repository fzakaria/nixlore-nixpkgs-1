From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Sun, 21 Jan 2024 18:11:35 +0000
Message-ID: <277531.rc1461030432@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1460977004@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1460977004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1461030432
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix
> @@ -0,0 +1,79 @@
> [...]
> +{
> +  meta = {
> +    maintainers = [ lib.maintainers.soispha ];
> +  };
> +
> +  options.xdg.portal.termfilechooser = {
> +    enable = lib.mkEnableOption (lib.mdDoc ''
> +      Desktop portal for wlroots-based desktops

Because it's [based on `xdg-desktop-portal-wlr`](https://github.com/GermainZ/xdg-desktop-portal-termfilechooser/blob/main/README.md?plain=1#L6). It could work on non-wlr desktops, but I have no way to test this.
