From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix some more `sourceRoot`s
Date: Thu, 20 Mar 2025 09:16:27 +0000
Message-ID: <391287.rc2005132720@nixpkgs.nixlore.dev>
In-Reply-To: <391287.patch.992f59235337@nixpkgs.nixlore.dev>
References: <391287@nixpkgs.nixlore.dev> <391287.patch.992f59235337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391287#discussion_r2005132720
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/locale/package.nix b/pkgs/os-specific/darwin/apple-source-releases/locale/package.nix
> @@ -6,7 +6,7 @@
>    stdenvNoCC,
>  }:
>  
> -stdenvNoCC.mkDerivation {
> +stdenvNoCC.mkDerivation rec {

Here too
