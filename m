From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdlauncher-carbon: init at 2.0.20
Date: Sun, 17 Nov 2024 17:47:50 +0000
Message-ID: <297096.rc1845548186@nixpkgs.nixlore.dev>
In-Reply-To: <297096.patch.19ddaceb6068@nixpkgs.nixlore.dev>
References: <297096@nixpkgs.nixlore.dev> <297096.patch.19ddaceb6068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297096#discussion_r1845548186
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdlauncher-carbon/package.nix b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      categories = [ "Game" ];
> +      keywords = [ "launcher" "mod manager" "minecraft" ];
> +      mimeTypes = [ "x-scheme-handler/gdlauncher" ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "A simple, yet powerful Minecraft custom launcher with a strong focus on the user experience";

```suggestion
    description = "Simple, yet powerful Minecraft custom launcher with a strong focus on the user experience";
```
