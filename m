From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlx-overlay-s: init at 0.3.2
Date: Tue, 05 Mar 2024 00:34:09 +0000
Message-ID: <292657.rc1511978089@nixpkgs.nixlore.dev>
In-Reply-To: <292657.patch.0ac3540c1215@nixpkgs.nixlore.dev>
References: <292657@nixpkgs.nixlore.dev> <292657.patch.0ac3540c1215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292657#discussion_r1511978089
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlx-overlay-s/package.nix b/pkgs/by-name/wl/wlx-overlay-s/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +, openvr
> +, openxr-loader
> +, pipewire
> +, pkg-config
> +, shaderc
> +, wayland
> +, xorg
> +, # Wether to include programs used in default config

```suggestion
, # Whether to include programs used in default config
```
typo
