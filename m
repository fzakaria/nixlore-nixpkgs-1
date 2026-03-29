From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Sun, 29 Mar 2026 10:09:32 +0000
Message-ID: <390356.rc3005980786@nixpkgs.nixlore.dev>
In-Reply-To: <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3005980786
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    install -m755 -d $out/bin $out/share/applications $out/share/metainfo $out/share/gaiasky $out/share/icons/hicolor/scalable/apps $out/share/icons/hicolor/256x256/apps $out/share/man/man6
> +
> +    cp -r "releases/gaiasky-${finalAttrs.version}.${finalAttrs.version}"/* $out/share/gaiasky/
> +    install -m644 $out/share/gaiasky/gs_icon.svg $out/share/icons/hicolor/scalable/apps/gaiasky.svg
> +    install -m644 $out/share/gaiasky/gs_round_256.png $out/share/icons/hicolor/256x256/apps/gaiasky.png
> +    install -m644 $out/share/gaiasky/space.gaiasky.GaiaSky.metainfo.xml $out/share/metainfo/
> +    install -m644 $out/share/gaiasky/gaiasky.desktop $out/share/applications/
> +    install -m644 $out/share/gaiasky/gaiasky.6 $out/share/man/man6/

Use symlinks instead.
