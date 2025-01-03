From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hyprfocus: fix build
Date: Fri, 03 Jan 2025 15:09:12 +0000
Message-ID: <370636.rc1901873639@nixpkgs.nixlore.dev>
In-Reply-To: <370636.patch.db3c2922ab7e@nixpkgs.nixlore.dev>
References: <370636@nixpkgs.nixlore.dev> <370636.patch.db3c2922ab7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370636#discussion_r1901873639
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix
> @@ -3,12 +3,13 @@
> [...]
> +  fetchpatch2,
>    nix-update-script,
>  }:
>  
>  mkHyprlandPlugin hyprland {
>    pluginName = "hyprfocus";
> -  version = "0-unstable-2024-10-09";
> +  version = "0-unstable-2024-11-09";

I decided to run `nix-update` on this to check if there is a new version (there wasn't) and it found this mistake
