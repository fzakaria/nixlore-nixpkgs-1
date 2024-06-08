From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphosis: init at 1.3
Date: Sat, 08 Jun 2024 18:46:48 +0000
Message-ID: <318199.rc1632089202@nixpkgs.nixlore.dev>
In-Reply-To: <318199.patch.d97160f3acba@nixpkgs.nixlore.dev>
References: <318199@nixpkgs.nixlore.dev> <318199.patch.d97160f3acba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318199#discussion_r1632089202
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphosis/package.nix b/pkgs/by-name/mo/morphosis/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    appstream
> +    blueprint-compiler
> +    desktop-file-utils
> +    gobject-introspection
> +    meson
> +    ninja
> +    pkg-config
> +    wrapGAppsHook

```suggestion
    wrapGAppsHook4
```
