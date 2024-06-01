From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{hyprland, wayland-common}: disable wlr portal for hyprland, enable xdg autostart for all wayland compositors
Date: Sat, 01 Jun 2024 07:04:29 +0000
Message-ID: <315827.rc1623165859@nixpkgs.nixlore.dev>
In-Reply-To: <315827.patch.de7771888702@nixpkgs.nixlore.dev>
References: <315827@nixpkgs.nixlore.dev> <315827.patch.de7771888702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315827#discussion_r1623165859
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -70,6 +70,7 @@ in
>      (import ./wayland-session.nix {

This kind of import is not needed in a module system? You can just enable these configs in another option, like `wayland.wayland-session.enable`?
