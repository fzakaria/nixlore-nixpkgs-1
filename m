From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero-beta: 7.0.0-65 -> 7.0.0-83
Date: Tue, 21 May 2024 08:08:31 +0000
Message-ID: <313107.rc1607845102@nixpkgs.nixlore.dev>
In-Reply-To: <313107.patch.573f27b24c65@nixpkgs.nixlore.dev>
References: <313107@nixpkgs.nixlore.dev> <313107.patch.573f27b24c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313107#discussion_r1607845102
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
> @@ -2,104 +2,78 @@
> [...]
>  , gdk-pixbuf
>  , glib
> -, glibc
> +, gnome
> +, gsettings-desktop-schemas
>  , gtk3
> +, libGL
>  , libX11

Consider getting these under `xorg` instead of at the top level. For example, `libX11` should be `xorg.libX11`
