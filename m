From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ysfx: init at 0-unstable-2022-07-31
Date: Sat, 10 Feb 2024 19:24:30 +0000
Message-ID: <287446.rc1485220028@nixpkgs.nixlore.dev>
In-Reply-To: <287446.patch.8a516b832451@nixpkgs.nixlore.dev>
References: <287446@nixpkgs.nixlore.dev> <287446.patch.8a516b832451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287446#discussion_r1485220028
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ys/ysfx/package.nix b/pkgs/by-name/ys/ysfx/package.nix
> @@ -0,0 +1,63 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
> +, freetype, juce, libX11, libXcursor, libXext, libXinerama, libXrandr, libglvnd
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ysfx";
> +  version = "2022-07-31";

Please read https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
```suggestion
  version = "0-unstable-2022-07-31";
```
