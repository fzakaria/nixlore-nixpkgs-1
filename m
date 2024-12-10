From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Tue, 10 Dec 2024 15:33:09 +0000
Message-ID: <348253.rc1878323811@nixpkgs.nixlore.dev>
In-Reply-To: <348253.rc1816376220@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev> <348253.rc1816376220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#discussion_r1878323811
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -48,32 +47,36 @@
>  let
>    python3Env = python3.withPackages
>      (ps: with ps; [
> -      appdirs
> +      # Dependencies listed in CMakeScripts/ConfigCPack.cmake, line starts with set(CPACK_DEBIAN_INKSCAPE-EXTENSIONS_PACKAGE_DEPENDS

I changed your command slightly to lower-case all the dependencies, otherwise both "Pillow" and "pillow" are in the output.
