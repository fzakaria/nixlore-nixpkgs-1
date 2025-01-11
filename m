From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Sat, 11 Jan 2025 10:09:25 +0000
Message-ID: <372614.rc1911958583@nixpkgs.nixlore.dev>
In-Reply-To: <372614.patch.d7e2aa02b98b@nixpkgs.nixlore.dev>
References: <372614@nixpkgs.nixlore.dev> <372614.patch.d7e2aa02b98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372614#discussion_r1911958583
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cura-appimage/package.nix b/pkgs/by-name/cu/cura-appimage/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    install -Dm644 ${appimageContents}/usr/share/icons/hicolor/128x128/apps/cura-icon.png $out/share/icons/hicolor/128x128/apps/cura-icon.png
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "3D printing software";
> +    homepage = "https://github.com/ultimaker/cura";

```suggestion
    homepage = "https://github.com/ultimaker/cura";
    changelog = "https://github.com/Ultimaker/Cura/releases/tag/${version}";
```
