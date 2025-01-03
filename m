From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.hanabi: init at 0-unstable-2024-12-01
Date: Fri, 03 Jan 2025 04:55:13 +0000
Message-ID: <366915.rc1901466582@nixpkgs.nixlore.dev>
In-Reply-To: <366915.patch.334649c6efc9@nixpkgs.nixlore.dev>
References: <366915@nixpkgs.nixlore.dev> <366915.patch.334649c6efc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366915#discussion_r1901466582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/hanabi/default.nix b/pkgs/desktops/gnome/extensions/hanabi/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    appstream-glib
> +    gettext
> +    glib
> +    gobject-introspection
> +    makeWrapper
> +    meson
> +    ninja
> +    nodePackages.nodejs

```suggestion
    nodejs
```
