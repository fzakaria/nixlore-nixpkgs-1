From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: set meta.mainProgram
Date: Thu, 18 Apr 2024 09:10:37 +0000
Message-ID: <291577.rc1570328608@nixpkgs.nixlore.dev>
In-Reply-To: <291577.rc1570143750@nixpkgs.nixlore.dev>
References: <291577@nixpkgs.nixlore.dev> <291577.rc1570143750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291577#discussion_r1570328608
X-GitHub-Login: SuperSandro2000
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

I don't think that is coming so soon, that we need to stop all efforts at making code readable.
