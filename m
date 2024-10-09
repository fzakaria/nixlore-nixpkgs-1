From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrpath: 0.16 -> 0.17
Date: Wed, 09 Oct 2024 18:39:58 +0000
Message-ID: <346921.rc1793995082@nixpkgs.nixlore.dev>
In-Reply-To: <346921.patch.12635d191870@nixpkgs.nixlore.dev>
References: <346921@nixpkgs.nixlore.dev> <346921.patch.12635d191870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346921#discussion_r1793995082
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/chrpath/default.nix b/pkgs/development/tools/misc/chrpath/default.nix
> @@ -1,14 +1,18 @@
> [...]
> +{ lib, stdenv, fetchurl, autoreconfHook }:
>  
>  stdenv.mkDerivation rec {
>    pname = "chrpath";
> -  version = "0.16";
> +  version = "0.17";
>  
>    src = fetchurl {

nit: can we use fetchFromGitea, otherwise LGTM.
