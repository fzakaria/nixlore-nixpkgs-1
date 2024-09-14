From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] responsively-app: init at 1.15.0
Date: Sat, 14 Sep 2024 09:33:59 +0000
Message-ID: <307444.rc1759705091@nixpkgs.nixlore.dev>
In-Reply-To: <307444@nixpkgs.nixlore.dev>
References: <307444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307444#discussion_r1759705091
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/responsively-desktop/package.nix b/pkgs/by-name/re/responsively-desktop/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/responsivelyapp.png \
> +      $out/share/icons/hicolor/512x512/apps/responsivelyapp.png
> +    substituteInPlace $out/share/applications/responsivelyapp.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +  '';
> +
> +  meta = {
> +    description = "A modified web browser that helps in responsive web development";

```suggestion
    description = "Modified web browser that helps in responsive web development";
```
