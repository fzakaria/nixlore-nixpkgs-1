From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camset: init at 0-unstable-2023-05-20
Date: Fri, 14 Feb 2025 17:29:46 +0000
Message-ID: <380744.rc1956500638@nixpkgs.nixlore.dev>
In-Reply-To: <380744.patch.7dd4c4c29ee9@nixpkgs.nixlore.dev>
References: <380744@nixpkgs.nixlore.dev> <380744.patch.7dd4c4c29ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380744#discussion_r1956500638
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camset/package.nix b/pkgs/by-name/ca/camset/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  makeDesktopItem,
> +  gobject-introspection,
> +  v4l-utils,
> +  wrapGAppsHook3,
> +  lib,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

This should work without `rec`.

```suggestion
python3Packages.buildPythonApplication {
```
