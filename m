From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: init at 3.19.2.400
Date: Mon, 23 Dec 2024 02:29:38 +0000
Message-ID: <360662.rc1895170344@nixpkgs.nixlore.dev>
In-Reply-To: <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
References: <360662@nixpkgs.nixlore.dev> <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360662#discussion_r1895170344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +      --set EGL_PLATFORM x11 \
> +      --unset WAYLAND_DISPLAY \
> +      --set QT_QPA_PLATFORM xcb \
> +      --set QT_AUTO_SCREEN_SCALE_FACTOR 1 \
> +      --set QT_STYLE_OVERRIDE fusion \
> +      --set IBUS_USE_PORTAL 1 \
> +      --set XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb \
> +      --prefix LD_LIBRARY_PATH : $out/lib:$out/plugins:$out/resources:$out/translations:${xorg.libXext}/lib:${xorg.libXdamage}/lib:${opencv4WithoutCuda}/lib:${xorg.libXrandr}/lib \

Aren't the plugins/translations under lib?
