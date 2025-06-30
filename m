From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] theia-ide: init at 1.63.200
Date: Mon, 30 Jun 2025 18:53:48 +0000
Message-ID: <421273.rc2175693603@nixpkgs.nixlore.dev>
In-Reply-To: <421273.patch.f71a9bda920e@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev> <421273.patch.f71a9bda920e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273#discussion_r2175693603
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
> @@ -0,0 +1,305 @@
> [...]
> +    xorg.libXcomposite
> +    xorg.libXdamage
> +    xorg.libXext
> +    xorg.libXfixes
> +    xorg.libXrandr
> +    libgbm
> +    expat
> +    xorg.libxcb  # DONE ABOVE

```suggestion
    libX11  # DONE ABOVE
    libXcomposite
    libXdamage
    libXext
    libXfixes
    libXrandr
    libgbm
    expat
    libxcb  # DONE ABOVE
```
X libs are also at top-level inside `callPackage`, no need to prefix them with `xorg`
