From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 28 Dec 2024 22:45:57 +0000
Message-ID: <368017.rc1899027716@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1897056329@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1897056329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1899027716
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

I see what the issue is now. I'll put together a PR to add that functionality to `makeDesktopItem`. For the time being, what you have is fine.
