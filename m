From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashgbx: init at 3.37
Date: Wed, 01 May 2024 23:53:33 +0000
Message-ID: <291763.rc1586930574@nixpkgs.nixlore.dev>
In-Reply-To: <291763.patch.c22f28f85a32@nixpkgs.nixlore.dev>
References: <291763@nixpkgs.nixlore.dev> <291763.patch.c22f28f85a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291763#discussion_r1586930574
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashgbx/package.nix b/pkgs/by-name/fl/flashgbx/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ''
> +      install -D FlashGBX/res/icon.png $out/share/icons/hicolor/256x256/apps/flashgbx.png
> +  '';
> +
> +  pyproject = true;
> +
> +  nativeBuildInputs = [
> +    python3Packages.setuptools

```suggestion
    python3Packages.setuptools
    copyDesktopItems
```
