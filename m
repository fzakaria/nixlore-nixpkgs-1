From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 28 Dec 2024 20:46:14 +0000
Message-ID: <368017.rc1898990809@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1897056329@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1897056329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1898990809
X-GitHub-Login: Pandapip1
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

Nope, but you should be able to create a symlink if needed.
