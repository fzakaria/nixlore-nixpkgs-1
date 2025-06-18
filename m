From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace pname with string literal
Date: Wed, 18 Jun 2025 00:12:31 +0000
Message-ID: <416998.rc2153369783@nixpkgs.nixlore.dev>
In-Reply-To: <416998.patch.1750d6c2feac@nixpkgs.nixlore.dev>
References: <416998@nixpkgs.nixlore.dev> <416998.patch.1750d6c2feac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416998#discussion_r2153369783
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimix-icon-theme/package.nix b/pkgs/by-name/vi/vimix-icon-theme/package.nix
> @@ -13,7 +13,7 @@ let
>    pname = "vimix-icon-theme";
>  
>  in
> -lib.checkListOfEnum "${pname}: color variants"
> +lib.checkListOfEnum "vimix-icon-theme: color variants"

How about keep pname for checkListOfEnum likely https://github.com/NixOS/nixpkgs/pull/416998#discussion_r2149034674?
