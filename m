From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrapaper: init at 3.3.2
Date: Mon, 01 Apr 2024 14:50:27 +0000
Message-ID: <300104.rc1546409214@nixpkgs.nixlore.dev>
In-Reply-To: <300104.patch.256bec2353b2@nixpkgs.nixlore.dev>
References: <300104@nixpkgs.nixlore.dev> <300104.patch.256bec2353b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300104#discussion_r1546409214
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrapaper/package.nix b/pkgs/by-name/hy/hydrapaper/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    meson
> +    pandoc
> +    ninja
> +    glib
> +    pkg-config
> +    dbus
> +    appstream
> +    gtk4

```suggestion
```

gtk4 is propagated by ~~wrapGApps4Hook~~ wrapGAppsHook4
