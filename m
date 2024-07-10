From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wavebox: 10.124.17-2 -> 10.127.10-2
Date: Wed, 10 Jul 2024 12:31:01 +0000
Message-ID: <324822.rc1672179743@nixpkgs.nixlore.dev>
In-Reply-To: <324822.patch.f6e2d3bece3d@nixpkgs.nixlore.dev>
References: <324822@nixpkgs.nixlore.dev> <324822.patch.f6e2d3bece3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324822#discussion_r1672179743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -1,94 +1,153 @@
> [...]
> -    libdrm
> -    mesa
> -    gtk4
> -    qt5.qtbase
> +  nativeBuildInputs = [ patchelf makeWrapper ];
> +  buildInputs = [
> +    # needed for GSETTINGS_SCHEMAS_PATH
> +    gsettings-desktop-schemas glib gtk3

```suggestion
    gsettings-desktop-schemas # needed for GSETTINGS_SCHEMAS_PATH
    glib
    gtk3
```
