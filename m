From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Discover-overlay: init at 0.7.0
Date: Thu, 11 Apr 2024 20:49:53 +0000
Message-ID: <295938.rc1561671671@nixpkgs.nixlore.dev>
In-Reply-To: <295938.patch.21c9e6650e60@nixpkgs.nixlore.dev>
References: <295938@nixpkgs.nixlore.dev> <295938.patch.21c9e6650e60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295938#discussion_r1561671671
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discover-overlay/package.nix b/pkgs/by-name/di/discover-overlay/package.nix
> @@ -0,0 +1,44 @@
> +{ lib, python3, fetchFromGitHub, gtk3, gobject-introspection, wrapGAppsHook }:

```suggestion
{ lib, python3, fetchFromGitHub, gtk3, gobject-introspection, gtk-layer-shell, wrapGAppsHook }:
```
