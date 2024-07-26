From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Fri, 26 Jul 2024 22:45:31 +0000
Message-ID: <326623.rc1693660542@nixpkgs.nixlore.dev>
In-Reply-To: <326623.patch.7fb87169ef9e@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.patch.7fb87169ef9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693660542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdbuspp/package.nix b/pkgs/by-name/gd/gdbuspp/package.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchgit, meson, ninja, glib, cmake, pkg-config }:

```suggestion
{ lib, stdenv, fetchgit, meson, ninja, glib, cmake, pkg-config }:

```
