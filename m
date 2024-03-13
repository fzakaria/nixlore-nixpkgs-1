From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portablemc: init at 4.3.0
Date: Wed, 13 Mar 2024 18:20:05 +0000
Message-ID: <295652.rc1523722762@nixpkgs.nixlore.dev>
In-Reply-To: <295652.patch.10d978b26098@nixpkgs.nixlore.dev>
References: <295652@nixpkgs.nixlore.dev> <295652.patch.10d978b26098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295652#discussion_r1523722762
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portablemc/package.nix b/pkgs/by-name/po/portablemc/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +let
> +  # Copied from the `prismlauncher` package
> +  runtimeLibs = [
> +    xorg.libX11
> +    xorg.libXext
> +    xorg.libXcursor
> +    xorg.libXrandr
> +    xorg.libXxf86vm

```suggestion
    libX11
    libXext
    libXcursor
    libXrandr
    libXxf86vm
```
