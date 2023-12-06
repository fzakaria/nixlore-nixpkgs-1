From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] geos: 3.11.2 -> 3.12.1
Date: Wed, 06 Dec 2023 14:00:16 +0000
Message-ID: <268130.rc1417374659@nixpkgs.nixlore.dev>
In-Reply-To: <268130.patch.f8fda4730fe9@nixpkgs.nixlore.dev>
References: <268130@nixpkgs.nixlore.dev> <268130.patch.f8fda4730fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268130#discussion_r1417374659
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
> @@ -10,23 +9,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "geos";
> -  version = "3.11.2";

Move the existing 3.11.2 to new `geos311` derivation.
