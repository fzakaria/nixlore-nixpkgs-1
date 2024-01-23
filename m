From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Tue, 23 Jan 2024 11:45:35 +0000
Message-ID: <280279.rc1463151591@nixpkgs.nixlore.dev>
In-Reply-To: <280279.patch.370afc7cced5@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev> <280279.patch.370afc7cced5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#discussion_r1463151591
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/tests.nix b/pkgs/development/libraries/gdal/tests.nix
> @@ -40,5 +40,16 @@ runCommand "${pname}-tests" { meta.timeout = 60; }
>  
>      ${gdal}/bin/gdalinfo ./test.tif
>  
> +    # test java bindings

I guess this test will fail if we build without Java by default.
