From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.12.3 -> 2.12.3-unstable-2023-12-14
Date: Fri, 29 Dec 2023 17:21:44 +0000
Message-ID: <277555.rc1438345080@nixpkgs.nixlore.dev>
In-Reply-To: <277555.rc1438342716@nixpkgs.nixlore.dev>
References: <277555@nixpkgs.nixlore.dev> <277555.rc1438342716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277555#discussion_r1438345080
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -34,16 +35,19 @@ in
>  let
>  libxml = stdenv.mkDerivation rec {
>    pname = "libxml2";
> -  version = "2.12.3";
> +  version = "2.12-unstable-2023-12-14";

Yes.  Fixed.
