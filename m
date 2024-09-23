From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 8.2.1 -> 8.3.1
Date: Mon, 23 Sep 2024 07:14:07 +0000
Message-ID: <343874.rc1770870061@nixpkgs.nixlore.dev>
In-Reply-To: <343874.rc1770808706@nixpkgs.nixlore.dev>
References: <343874@nixpkgs.nixlore.dev> <343874.rc1770808706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343874#discussion_r1770870061
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -22,8 +22,8 @@ let
>    # base_version is of the form major.minor.patch
>    # vc_version is of the form YYMMDDCC
>    # version corresponds to the tag on GitHub
> -  base_version = "8.2.1";
> -  vc_version = "24030407";
> +  base_version = "8.3.1";

The latest GitHub tag is 8.3.1 though (and 8.3.2 claims to be an Android-specific fix)
