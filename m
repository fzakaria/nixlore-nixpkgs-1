From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 1.8.6 -> 1.9.0
Date: Mon, 10 Feb 2025 00:06:37 +0000
Message-ID: <379858.rc1948275910@nixpkgs.nixlore.dev>
In-Reply-To: <379858.rc1948258570@nixpkgs.nixlore.dev>
References: <379858@nixpkgs.nixlore.dev> <379858.rc1948258570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379858#discussion_r1948275910
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -1,28 +1,27 @@
> [...]
> -  fetchurl,
> -  installShellFiles,
> -  testers,
> -  mas,
> -}:
> +{ lib, stdenvNoCC, fetchurl, libarchive, p7zip, testers, mas, }:
>  
>  stdenvNoCC.mkDerivation rec {

Please don’t hassle people about this kind of thing on unrelated PRs that don’t introduce new instances of patterns some people dislike.
