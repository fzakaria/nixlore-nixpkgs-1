From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: adding StartupWMClass to .desktop file
Date: Thu, 15 Jan 2026 12:41:45 +0000
Message-ID: <407151.rc2694233162@nixpkgs.nixlore.dev>
In-Reply-To: <407151.rc2353851965@nixpkgs.nixlore.dev>
References: <407151@nixpkgs.nixlore.dev> <407151.rc2353851965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407151#discussion_r2694233162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -133,11 +143,8 @@ buildFHSEnv {
> [...]
>    extraInstallCommands = ''
>      mkdir -p $out/share/applications $out/share/icons/hicolor/scalable/apps
> -    install -m 444 -D ${plex-desktop}/meta/gui/plex-desktop.desktop $out/share/applications/plex-desktop.desktop
> -    substituteInPlace $out/share/applications/plex-desktop.desktop \
> -      --replace-fail \
> -      'Icon=''${SNAP}/meta/gui/icon.png' \
> -      'Icon=${plex-desktop}/meta/gui/icon.png'
> +    install -m 444 -D ${desktopItem}/share/applications/plex-desktop.desktop $out/share/applications/plex-desktop.desktop

Oh yeah, then we probably cannot use it
