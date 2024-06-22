From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: 1.3.1 -> 1.3.2
Date: Sat, 22 Jun 2024 07:42:59 +0000
Message-ID: <319641.rc1649595430@nixpkgs.nixlore.dev>
In-Reply-To: <319641.patch.99b94acbf057@nixpkgs.nixlore.dev>
References: <319641@nixpkgs.nixlore.dev> <319641.patch.99b94acbf057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319641#discussion_r1649595430
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dsview/default.nix b/pkgs/applications/science/electronics/dsview/default.nix
> @@ -1,18 +1,20 @@
>  { stdenv, lib, fetchFromGitHub, pkg-config, cmake, wrapQtAppsHook
> -, libzip, boost, fftw, qtbase, qtwayland, qtsvg, libusb1
> +, libzip, boost, fftw, libusb1, qtbase, qtsvg, qtwayland
>  , python3, desktopToDarwinBundle
>  }:
>  
> +
> +

Don't add too many blank lines
