From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: install proper session .desktop files for both xorg and wayland
Date: Mon, 10 Jun 2024 11:59:21 +0000
Message-ID: <316239.rc1633129730@nixpkgs.nixlore.dev>
In-Reply-To: <316239.patch.50643d3a98b2@nixpkgs.nixlore.dev>
References: <316239@nixpkgs.nixlore.dev> <316239.patch.50643d3a98b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316239#discussion_r1633129730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
> @@ -26,7 +26,7 @@ in
>        type = types.enum [ "x11" "wayland" ];
>        default = "x11";
>        description = ''
> -          Backend to use in qtile: `x11` or `wayland`.
> +          This option is deprecated. The qtile package now provides separate display sessions for both X11 and Wayland.

We should add an assetion or probably even better use mkRemovedOption
