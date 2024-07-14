From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-17
Date: Sun, 14 Jul 2024 13:18:27 +0000
Message-ID: <325656.rc1677134092@nixpkgs.nixlore.dev>
In-Reply-To: <325656.r2176653529@nixpkgs.nixlore.dev>
References: <325656@nixpkgs.nixlore.dev> <325656.r2176653529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325656#discussion_r1677134092
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30157,6 +30157,10 @@ with pkgs;
>  
>    dwm-status = callPackage ../applications/window-managers/dwm/dwm-status.nix { };
>  
> +  dwlb = callPackage ../by-name/dw/dwlb/package.nix {
> +    inherit pkg-config wayland wayland-protocols pixman fcft;
> +  };

Don't need this, by-name automatically callPackages
