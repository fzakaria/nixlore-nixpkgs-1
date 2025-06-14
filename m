From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: add desktop file
Date: Sat, 14 Jun 2025 02:53:45 +0000
Message-ID: <416364.rc2146390694@nixpkgs.nixlore.dev>
In-Reply-To: <416364.patch.df2b8f45c318@nixpkgs.nixlore.dev>
References: <416364@nixpkgs.nixlore.dev> <416364.patch.df2b8f45c318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416364#discussion_r2146390694
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uk/ukmm/package.nix b/pkgs/by-name/uk/ukmm/package.nix
> @@ -70,6 +73,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> +  postInstall = ''
> +    install -Dm444 assets/ukmm.png  $out/share/icons/hicolor/256x256/apps/ukmm.png
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "Breath of the Wild Mod Manager";

```suggestion
      name = "ukmm";
```

```
./results/ukmm-x86_64-linux/share/
├── applications
│   └── Breath of the Wild Mod Manager.desktop
└── icons
    └── hicolor
        └── 256x256
            └── apps
                └── ukmm.png
```

Oh wow
