From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.32.3 -> 3.34.0
Date: Thu, 09 Nov 2023 09:49:50 +0000
Message-ID: <264871.rc1387747453@nixpkgs.nixlore.dev>
In-Reply-To: <264871.rc1383913084@nixpkgs.nixlore.dev>
References: <264871@nixpkgs.nixlore.dev> <264871.rc1383913084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264871#discussion_r1387747453
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -156,8 +152,9 @@ in mkDerivation rec {
>    '';
>  
>    cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
>      "-DWITH_3D=True"
> -    "-DWITH_PDAL=TRUE"
> +    "-DWITH_PDAL=True"

@sikmir , thank you for this suggestion. I already noticed that in other PR. I'll try to implement it in other housekeeping PR for both QGIS packages together. Please merge if you are OK with this.
