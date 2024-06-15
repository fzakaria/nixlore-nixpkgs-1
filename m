From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Sat, 15 Jun 2024 00:31:17 +0000
Message-ID: <312900.rc1640560643@nixpkgs.nixlore.dev>
In-Reply-To: <312900.rc1640197491@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.rc1640197491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1640560643
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,54 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, makeWrapper, pkg-config, bash, gnome, libusb1, qt5, wget }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "IMSProg";

Not so much a norm, it's more of a convention (one of the bullet points further down): https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
