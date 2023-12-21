From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep: replace custom builder with hooks
Date: Thu, 21 Dec 2023 20:05:26 +0000
Message-ID: <275111.rc1434472204@nixpkgs.nixlore.dev>
In-Reply-To: <275111.rc1434293134@nixpkgs.nixlore.dev>
References: <275111@nixpkgs.nixlore.dev> <275111.rc1434293134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275111#discussion_r1434472204
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnustep/back/default.nix b/pkgs/desktops/gnustep/back/default.nix
> @@ -9,18 +10,19 @@
>  , libXmu
>  }:
>  
> -gsmakeDerivation rec {
> +mkDerivation (self: {

As in, it's unnecessary because at this point all it still does is add meta attrs?
