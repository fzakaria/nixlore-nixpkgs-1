From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallrizz: init at 1.4.0
Date: Wed, 05 Nov 2025 18:24:44 +0000
Message-ID: <418368.rc2495659256@nixpkgs.nixlore.dev>
In-Reply-To: <418368.patch.69096c375232@nixpkgs.nixlore.dev>
References: <418368@nixpkgs.nixlore.dev> <418368.patch.69096c375232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418368#discussion_r2495659256
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wallrizz/package.nix b/pkgs/by-name/wa/wallrizz/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A terminal-based wallpaper manager that displays wallpapers in a grid, allowing users to select and set wallpapers while automatically customizing application color themes based on the chosen wallpaper. It also enables browsing and downloading wallpapers from a GitHub repository.";

description of such length better fits `meta.longDescription`, `meta.description` is for shorter sentences (under 120-150 chars, i guess)
```suggestion
    description = "Terminal based wallpaper and system theme manager";
    longDescription = "A terminal-based wallpaper manager that displays wallpapers in a grid, allowing users to select and set wallpapers while automatically customizing application color themes based on the chosen wallpaper. It also enables browsing and downloading wallpapers from a GitHub repository.";
```
the `description` is taken from the top of Wallrizz' readme
