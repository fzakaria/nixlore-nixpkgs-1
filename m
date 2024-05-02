From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: enable `clad` for automatic differentiation and clean CMake flags
Date: Thu, 02 May 2024 22:40:42 +0000
Message-ID: <308497.rc1588501245@nixpkgs.nixlore.dev>
In-Reply-To: <308497.rc1588081529@nixpkgs.nixlore.dev>
References: <308497@nixpkgs.nixlore.dev> <308497.rc1588081529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308497#discussion_r1588501245
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -151,40 +151,18 @@ stdenv.mkDerivation rec {
> [...]
>      "-Dsqlite=OFF"
> -    "-Dssl=ON"
> -    "-Dtmva=ON"
>      "-Dtmva-pymva=OFF"
>      "-Dvdt=OFF"
> -    "-Dwebgui=ON"
> -    "-Dxml=ON"
> -    "-Dxrootd=ON"

Makes sense!
