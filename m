From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyprland: init at 1.4.1
Date: Mon, 23 Oct 2023 20:37:20 +0000
Message-ID: <263010.rc1369240093@nixpkgs.nixlore.dev>
In-Reply-To: <263010.r1693481862@nixpkgs.nixlore.dev>
References: <263010@nixpkgs.nixlore.dev> <263010.r1693481862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263010#discussion_r1369240093
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19850,6 +19850,8 @@ with pkgs;
>  
>    pqrs = callPackage ../development/tools/pqrs { };
>  
> +  pyprland = callPackage ../applications/window-managers/hyprwm/pyprland { };

please use `pkgs/by-name` hierarchy and remove this
