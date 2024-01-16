From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-hyprland: 1.2.6 -> 1.3.1
Date: Tue, 16 Jan 2024 07:23:52 +0000
Message-ID: <278784.rc1453015725@nixpkgs.nixlore.dev>
In-Reply-To: <278784.rc1453014414@nixpkgs.nixlore.dev>
References: <278784@nixpkgs.nixlore.dev> <278784.rc1453014414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278784#discussion_r1453015725
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5709,6 +5709,8 @@ with pkgs;
>  
>    hyprland-protocols = callPackage ../applications/window-managers/hyprwm/hyprland-protocols { };
>  
> +  hyprlang = callPackage ../by-name/hy/hyprlang/package.nix { };
> +

Right, forgot.
