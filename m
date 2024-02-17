From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Sat, 17 Feb 2024 18:48:51 +0000
Message-ID: <277531.rc1493386617@nixpkgs.nixlore.dev>
In-Reply-To: <277531.patch.edd34bced4b7@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.patch.edd34bced4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1493386617
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +, systemd
> +, wayland
> +,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "xdg-desktop-portal-termfilechooser";
> +  version = "unstable-2021-07-14";

```suggestion
  version = "0.4.0-unstable-2021-07-14";
```
see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming and https://github.com/GermainZ/xdg-desktop-portal-termfilechooser/blob/main/meson.build#L4
