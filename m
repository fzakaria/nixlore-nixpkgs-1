From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: init at 2.0.5
Date: Thu, 06 Jun 2024 22:49:00 +0000
Message-ID: <317309.rc1630360195@nixpkgs.nixlore.dev>
In-Reply-To: <317309.patch.7d429676efe6@nixpkgs.nixlore.dev>
References: <317309@nixpkgs.nixlore.dev> <317309.patch.7d429676efe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317309#discussion_r1630360195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    popd
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/{lib,share/pixmaps}
> +
> +    cp -r usr/lib/youtube-music-desktop-app/{locales,resources{,.pak}} $out/lib
> +    cp usr/share/pixmaps/youtube-music-desktop-app.png $out/share/pixmaps/${finalAttrs.pname}.png

```suggestion
    cp usr/share/pixmaps/youtube-music-desktop-app.png $out/share/pixmaps/ytmdesktop.png
```
that will be in any other case most likely wrong
