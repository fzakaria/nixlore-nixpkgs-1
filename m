From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{hyprland, wayland-common}: disable wlr portal for hyprland, enable xdg autostart for all wayland compositors
Date: Sun, 02 Jun 2024 19:52:20 +0000
Message-ID: <315827.rc1623642572@nixpkgs.nixlore.dev>
In-Reply-To: <315827.patch.de7771888702@nixpkgs.nixlore.dev>
References: <315827@nixpkgs.nixlore.dev> <315827.patch.de7771888702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315827#discussion_r1623642572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
> @@ -1,8 +1,8 @@
>  {
>    lib,
>    pkgs,
> -  xwayland ? true,
> -  wlr-portal ? true,
> +  enable-xwayland ? true,
> +  enable-wlr-portal ? true,

I would expect them to be named like this based on most other options we have

```
  enableXwayland ? true,
  enableWlrPortal ? true,
```
