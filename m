From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocollage: init at 1.4.6
Date: Tue, 05 Mar 2024 09:42:57 +0000
Message-ID: <277980.rc1512505665@nixpkgs.nixlore.dev>
In-Reply-To: <277980.patch.f192b4b5848e@nixpkgs.nixlore.dev>
References: <277980@nixpkgs.nixlore.dev> <277980.patch.f192b4b5848e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277980#discussion_r1512505665
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocollage/package.nix b/pkgs/by-name/ph/photocollage/package.nix
> @@ -0,0 +1,51 @@
> +{ lib
> +, python3Packages
> +, fetchFromGitHub
> +, gettext
> +, gdk-pixbuf
> +, gobject-introspection
> +, wrapGAppsHook }:

Nit:

```suggestion
, wrapGAppsHook
}:
```
