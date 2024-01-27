From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-edit: 0-unstable-2024-01-12 -> 0-unstable-2024-01-19
Date: Sat, 27 Jan 2024 02:17:37 +0000
Message-ID: <282064.rc1468280179@nixpkgs.nixlore.dev>
In-Reply-To: <282064.patch.209b3dd0d8cf@nixpkgs.nixlore.dev>
References: <282064@nixpkgs.nixlore.dev> <282064.patch.209b3dd0d8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282064#discussion_r1468280179
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
> @@ -54,13 +57,16 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    glib
> +    gtk3
>      xorg.libX11
>      libinput
> +    libglvnd
>      fontconfig
>      freetype
> +    xorg.libX11

```suggestion
```

Already on line 62.
