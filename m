From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Sun, 23 Jun 2024 10:08:48 +0000
Message-ID: <312900.rc1650036282@nixpkgs.nixlore.dev>
In-Reply-To: <312900.rc1640197491@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.rc1640197491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1650036282
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,54 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, makeWrapper, pkg-config, bash, gnome, libusb1, qt5, wget }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "IMSProg";

@h7x4 thank you for the link! @Aleksanaa thank you for the feedback, I adjusted accordingly.
