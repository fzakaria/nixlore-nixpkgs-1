From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blender: cleanup
Date: Wed, 06 Mar 2024 03:33:06 +0000
Message-ID: <293514.rc1513771095@nixpkgs.nixlore.dev>
In-Reply-To: <293514.rc1513125284@nixpkgs.nixlore.dev>
References: <293514@nixpkgs.nixlore.dev> <293514.rc1513125284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293514#discussion_r1513771095
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,47 +1,108 @@
> [...]
> -, embree, gmp, libharu
> -, openpgl
> -, mesa
> -, runCommand
> -, callPackage
> +{
> +  Cocoa,
> +  CoreGraphics,

> This is not how we format argument lists.

As indicated in the commit message, this is intended to adhere to [the new, official style](https://github.com/NixOS/rfcs/blob/5d5eef7078284e5632d4eb11a06517681fff9aaf/rfcs/0166-nix-formatting.md) that is already used in some parts of nixpkgs (search for e.g. `  lib,` (two leading spaces)), and was formatted with the (at the time latest) nixfmt-rfc-style tool.

> The ordering is not just alphabetical either.

Could you elaborate?
