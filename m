From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.2p26 -> 5.2p32; add upstream fix for `pop_var_context` error
Date: Thu, 01 Aug 2024 16:32:30 +0000
Message-ID: <331540.rc1700486373@nixpkgs.nixlore.dev>
In-Reply-To: <331540.patch.b62cfa99c358@nixpkgs.nixlore.dev>
References: <331540@nixpkgs.nixlore.dev> <331540.patch.b62cfa99c358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331540#discussion_r1700486373
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -57,15 +57,12 @@ stdenv.mkDerivation rec {
>  
>    patches = upstreamPatches ++ [
>      ./pgrp-pipe-5.patch
> -    (fetchurl {
> -      name = "fix-static.patch";
> -      url = "https://cgit.freebsd.org/ports/plain/shells/bash/files/patch-configure?id=3e147a1f594751a68fea00a28090d0792bee0b51";
> -      sha256 = "XHFMQ6eXTReNoywdETyrfQEv1rKF8+XFbQZP4YoVKFk=";
> -    })

This patch is superseded by the new patch 27 from upstream.
