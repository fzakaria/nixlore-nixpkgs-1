From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Tue, 23 Jan 2024 10:39:52 +0000
Message-ID: <280279.rc1463067947@nixpkgs.nixlore.dev>
In-Reply-To: <280279.rc1450215608@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev> <280279.rc1450215608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#discussion_r1463067947
X-GitHub-Login: imincik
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

Please remove all formatting changes or move them to separate commit. Thank you.
