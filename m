From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: fix nix derivation for build scripts
Date: Sat, 09 Mar 2024 10:59:37 +0000
Message-ID: <290297.rc1518554734@nixpkgs.nixlore.dev>
In-Reply-To: <290297.patch.7e6f67dcb158@nixpkgs.nixlore.dev>
References: <290297@nixpkgs.nixlore.dev> <290297.patch.7e6f67dcb158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290297#discussion_r1518554734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -55,6 +59,7 @@ stdenvNoCC.mkDerivation rec {
>  
>    postPatch = ''
>      patchShebangs --build colloid/install.sh

This can be combined into one
