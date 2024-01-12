From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Fri, 12 Jan 2024 10:37:53 +0000
Message-ID: <280279.rc1450215608@nixpkgs.nixlore.dev>
In-Reply-To: <280279.patch.e130791ad6e1@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev> <280279.patch.e130791ad6e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#discussion_r1450215608
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -144,7 +155,8 @@ stdenv.mkDerivation (finalAttrs: {
>          openexr
>          xercesc
>        ] ++ arrowDeps);
> -    in [
> +    in
> +    [

Sorry, this gets auto-intended all the time here.
