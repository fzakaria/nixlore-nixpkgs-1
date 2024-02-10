From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrpc: 3.2.0 -> 3.3.0
Date: Sat, 10 Feb 2024 13:49:13 +0000
Message-ID: <286659.rc1485116165@nixpkgs.nixlore.dev>
In-Reply-To: <286659.rc1485046314@nixpkgs.nixlore.dev>
References: <286659@nixpkgs.nixlore.dev> <286659.rc1485046314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286659#discussion_r1485116165
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrpc/package.nix b/pkgs/by-name/ar/arrpc/package.nix
> @@ -1,41 +1,31 @@
>  { lib
>  , buildNpmPackage
>  , fetchFromGitHub
> -, fetchpatch
> -}:
> -
> -buildNpmPackage {
> +}: buildNpmPackage {

I can inherit it inside src, that's not exactly a problem. But I've went ahead with rec anyway.
