From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Sat, 13 Jul 2024 10:52:05 +0000
Message-ID: <326675.rc1676805974@nixpkgs.nixlore.dev>
In-Reply-To: <326675.rc1676802826@nixpkgs.nixlore.dev>
References: <326675@nixpkgs.nixlore.dev> <326675.rc1676802826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326675#discussion_r1676805974
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
> @@ -1,12 +1,15 @@
> [...]
> +, sassc
> +, gnome-themes-extra
> +, gtk-engine-murrine
> +, colorVariants ? []
> +, sizeVariants ? []
> +, themeVariants ? []
> +, tweakVersions ? []
> +, iconVariants ? []

Oh nice: https://github.com/NixOS/nixfmt so just:
```
nixfmt <path-to-package.nix>
```
