From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderbg: init at 0-unstable-2024-11-26
Date: Thu, 05 Jun 2025 06:39:35 +0000
Message-ID: <413924.rc2128067333@nixpkgs.nixlore.dev>
In-Reply-To: <413924.patch.76781c7f6156@nixpkgs.nixlore.dev>
References: <413924@nixpkgs.nixlore.dev> <413924.patch.76781c7f6156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413924#discussion_r2128067333
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shaderbg/package.nix b/pkgs/by-name/sh/shaderbg/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +  meta = {
> +    description = "Live wallpaper program for Sway and other wlr-layer-shell supported compositors that renders shaders as wallpaper";
> +    homepage = "https://github.com/Mr-Pine/shaderbg";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ bokicoder ];
> +    mainProgram = "shaderbg";
> +    platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
Fixes evaluation.
