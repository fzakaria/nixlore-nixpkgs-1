From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materialx: move to python3Packages
Date: Wed, 10 Jul 2024 07:42:07 +0000
Message-ID: <326041.rc1671784139@nixpkgs.nixlore.dev>
In-Reply-To: <326041.patch.c47cca363406@nixpkgs.nixlore.dev>
References: <326041@nixpkgs.nixlore.dev> <326041.patch.c47cca363406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326041#discussion_r1671784139
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -72,7 +72,7 @@
>    pkg-config,
>    potrace,
>    pugixml,
> -  python3Packages, # must use instead of python3.pkgs, see https://github.com/NixOS/nixpkgs/issues/211340

This needs to be reverted
