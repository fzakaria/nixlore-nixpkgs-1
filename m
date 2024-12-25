From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Wed, 25 Dec 2024 02:39:48 +0000
Message-ID: <368017.rc1897056329@nixpkgs.nixlore.dev>
In-Reply-To: <368017.patch.931f637cfa1b@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.patch.931f637cfa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1897056329
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/opengamepadui.nix b/nixos/modules/programs/opengamepadui.nix
> @@ -0,0 +1,295 @@
> [...]
> +
> +  gamescopeSessionFile =
> +    (pkgs.writeTextDir "share/wayland-sessions/opengamepadui.desktop" ''
> +      [Desktop Entry]
> +      Name=opengamepadui
> +      Comment=OpenGamepadUI Session
> +      Exec=${opengamepadui-gamescope}/bin/opengamepadui-gamescope
> +      Type=Application

Why not `makeDesktopItem`?
