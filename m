From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] geos: 3.11.2 -> 3.12.1
Date: Wed, 06 Dec 2023 14:43:02 +0000
Message-ID: <268130.rc1417436538@nixpkgs.nixlore.dev>
In-Reply-To: <268130.rc1417374659@nixpkgs.nixlore.dev>
References: <268130@nixpkgs.nixlore.dev> <268130.rc1417374659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268130#discussion_r1417436538
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
> @@ -10,23 +9,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "geos";
> -  version = "3.11.2";

Thank you @willcohen , I am planning to do exactly this. In addition, we need to provide shapely 1.8 built with GEOS 3.11 which can work for kikit.
