From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.20.0 -> 1.20.3
Date: Mon, 26 May 2025 16:27:30 +0000
Message-ID: <409904.rc2107630630@nixpkgs.nixlore.dev>
In-Reply-To: <409904.rc2107417446@nixpkgs.nixlore.dev>
References: <409904@nixpkgs.nixlore.dev> <409904.rc2107417446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409904#discussion_r2107630630
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "flatpak";
>      repo = "xdg-desktop-portal";
>      tag = finalAttrs.version;
> -    hash = "sha256-FHMa8fTr8qNEM5WptuMjMs/XOsvmFxi8pDaCrwJ3/ww=";
> +    hash = "sha256-ntTGEsk8GlXkp3i9RtF+T7jqnNdL2GVbu05d68WVTYc=";
>    };
>  
>    patches = [

Would `nixos/modules/config/xdg/portal.nix:          NIX_XDG_DESKTOP_PORTAL_DIR = "/run/current-system/sw/share/xdg-desktop-portal/portals";` have to be changed? Or is there an existing way to load those from somewhere else?
