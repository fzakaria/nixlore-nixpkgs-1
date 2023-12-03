From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunvox: 2.1c -> 2.1.1c
Date: Sun, 03 Dec 2023 10:40:03 +0000
Message-ID: <271789.rc1413044729@nixpkgs.nixlore.dev>
In-Reply-To: <271789.rc1413009646@nixpkgs.nixlore.dev>
References: <271789@nixpkgs.nixlore.dev> <271789.rc1413009646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271789#discussion_r1413044729
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sunvox/default.nix b/pkgs/applications/audio/sunvox/default.nix
> @@ -13,11 +13,11 @@ let
> [...]
>    pname = "SunVox";
> -  version = "2.1c";
> +  version = "2.1.1c";
>  
>    src = fetchurl {
>      url = "https://www.warmplace.ru/soft/sunvox/sunvox-${version}.zip";
> -    sha256 = "sha256-yPVcbtlAVbO9uMsFlfZ51T408hA1VPJAI+R+Jdjcyjw=";
> +    sha256 = "sha256-LfBQ/f2X75bcqLp39c2tdaSlDm+E73GUvB68XFqiicw=";

To-be-fixed in https://github.com/NixOS/nixpkgs/pull/246544 along with abunch of other issues I have with the derivation, is it fine if this just bumps it to fix the build?
