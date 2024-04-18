From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: set meta.mainProgram
Date: Thu, 18 Apr 2024 07:20:32 +0000
Message-ID: <291577.rc1570143750@nixpkgs.nixlore.dev>
In-Reply-To: <291577.patch.f6ba649ddc6b@nixpkgs.nixlore.dev>
References: <291577@nixpkgs.nixlore.dev> <291577.patch.f6ba649ddc6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291577#discussion_r1570143750
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimage-run/default.nix b/pkgs/tools/package-management/appimage-run/default.nix
> @@ -1,4 +1,10 @@
> -{ appimageTools, buildFHSEnv, makeDesktopItem, extraPkgs ? pkgs: [], appimage-run-tests ? null }:
> +{ lib
> +, appimageTools
> +, buildFHSEnv
> +, makeDesktopItem
> +, extraPkgs ? pkgs: []
> +, appimage-run-tests ? null
> +}:

Nit: We'll have a big reformat soon anyways; there isn't much point in this.
