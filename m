From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Thu, 11 Jan 2024 18:25:09 +0000
Message-ID: <280279.rc1449244141@nixpkgs.nixlore.dev>
In-Reply-To: <280279.patch.370afc7cced5@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev> <280279.patch.370afc7cced5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#discussion_r1449244141
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/tests.nix b/pkgs/development/libraries/gdal/tests.nix
> @@ -1,44 +1,57 @@
> -{ runCommand, gdal }:
> +{ runCommand, gdal, jdk }:
>  
>  let
>    inherit (gdal) pname version;
>  
>  in
> -runCommand "${pname}-tests" { meta.timeout = 60; }

Please avoid reformatting of whole file if not necessary.
