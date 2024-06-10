From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: enable xdg.portal by default + use lib.mkDefault for enableWlrPortal
Date: Mon, 10 Jun 2024 14:03:32 +0000
Message-ID: <318759.rc1633311591@nixpkgs.nixlore.dev>
In-Reply-To: <318759.rc1633295098@nixpkgs.nixlore.dev>
References: <318759@nixpkgs.nixlore.dev> <318759.rc1633295098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318759#discussion_r1633311591
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -56,6 +56,7 @@ in
>        services.displayManager.sessionPackages = [ cfg.package ];
>  
>        xdg.portal = {
> +        enable = lib.mkDefault true;

I agree, and eval for some reason is failing?
