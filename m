From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 8.2.1 -> 8.3.1
Date: Mon, 23 Sep 2024 08:51:44 +0000
Message-ID: <343874.rc1771000220@nixpkgs.nixlore.dev>
In-Reply-To: <343874.rc1770808706@nixpkgs.nixlore.dev>
References: <343874@nixpkgs.nixlore.dev> <343874.rc1770808706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343874#discussion_r1771000220
X-GitHub-Login: Steinhagen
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

In this case, should this be named 8.3.1 like the latest git release?
