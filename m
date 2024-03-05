From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blender: cleanup
Date: Tue, 05 Mar 2024 16:24:23 +0000
Message-ID: <293514.rc1513125284@nixpkgs.nixlore.dev>
In-Reply-To: <293514.patch.c92e91b9f622@nixpkgs.nixlore.dev>
References: <293514@nixpkgs.nixlore.dev> <293514.patch.c92e91b9f622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293514#discussion_r1513125284
X-GitHub-Login: veprbl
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

This is not how we format argument lists. The ordering is not just alphabetical either.
