From: "Lilacious" <Lilacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrapaper: init at 3.3.2
Date: Fri, 29 Mar 2024 23:28:22 +0000
Message-ID: <300104.rc1544950064@nixpkgs.nixlore.dev>
In-Reply-To: <300104.patch.256bec2353b2@nixpkgs.nixlore.dev>
References: <300104@nixpkgs.nixlore.dev> <300104.patch.256bec2353b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300104#discussion_r1544950064
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrapaper/package.nix b/pkgs/by-name/hy/hydrapaper/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    meson
> +    pandoc
> +    ninja
> +    glib
> +    pkg-config
> +    dbus
> +    appstream
> +    gtk3

```suggestion
    gtk4
    wrapGAppsHook
```
The dependency listed in the source repo is `gtk4`.
Include wrapGAppsHook to fix `ValueError: Namespace Gtk not available`.
