From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Sun, 12 May 2024 06:12:15 +0000
Message-ID: <309886.rc1597559822@nixpkgs.nixlore.dev>
In-Reply-To: <309886.patch.022ab91f56c9@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev> <309886.patch.022ab91f56c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#discussion_r1597559822
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    cp -r ${finalAttrs.desktopItem}/share/applications $out/usr/share
> +    install -Dm755 ${finalAttrs.bombsquadIcon} $out/usr/share/icons/hicolor/32x32/apps/bombsquad.png
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "BombSquad is a free, multiplayer, arcade-style game for up to eight players that combines elements of fighting games and first-person shooters (FPS)";

```suggestion
    description = "A free, multiplayer, arcade-style game for up to eight players that combines elements of fighting games and first-person shooters (FPS)";
```
