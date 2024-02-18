From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: unstable-2023-08-18 -> 0.5.0
Date: Sun, 18 Feb 2024 18:01:54 +0000
Message-ID: <289595.rc1493817026@nixpkgs.nixlore.dev>
In-Reply-To: <289595.patch.07cc28b7bccf@nixpkgs.nixlore.dev>
References: <289595@nixpkgs.nixlore.dev> <289595.patch.07cc28b7bccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289595#discussion_r1493817026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25813,6 +25813,8 @@ with pkgs;
>  
>    ## DEPRECATED, will be removed in a future release
>  
> +  eww-wayland = lib.warn "eww now can build for X11 and wayland simultaneously, so `eww-wayland` is deprecated, use the normal `eww` package instead." (callPackage ../applications/window-managers/eww {});

This must be in aliases.nix next to this file
