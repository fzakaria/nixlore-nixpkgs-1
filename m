From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] defold: init at 1.9.8
Date: Mon, 17 Mar 2025 23:09:24 +0000
Message-ID: <390803.rc1999822539@nixpkgs.nixlore.dev>
In-Reply-To: <390803.patch.785ee2d81731@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev> <390803.patch.785ee2d81731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803#discussion_r1999822539
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    install -Dm444 icon_256x256@2x.png $out/share/icons/hicolor/512x512/apps/defold.png
> +    install -Dm444 -t $out/share/applications $desktopItem/share/applications/Defold.desktop
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Defold is a completely free to use game engine for development of desktop, mobile and web games";

```suggestion
    description = "Game engine for development of desktop, mobile and web games";
```
