From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: init at 0.32.0
Date: Wed, 06 Dec 2023 08:42:55 +0000
Message-ID: <265288.rc1416928357@nixpkgs.nixlore.dev>
In-Reply-To: <265288.rc1416234887@nixpkgs.nixlore.dev>
References: <265288@nixpkgs.nixlore.dev> <265288.rc1416234887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265288#discussion_r1416928357
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5694,6 +5694,8 @@ with pkgs;
>  
>    hyprshade = python311Packages.callPackage ../applications/window-managers/hyprwm/hyprshade { };
>  
> +  hyprlandPlugins = recurseIntoAttrs (callPackage ../application/window-managers/hyprwm/hyprland/plugins.nix { });

good catch fixed
