From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: fix deprecated api in vtk
Date: Wed, 09 Jul 2025 08:57:07 +0000
Message-ID: <417665.rc2194460726@nixpkgs.nixlore.dev>
In-Reply-To: <417665.rc2158788505@nixpkgs.nixlore.dev>
References: <417665@nixpkgs.nixlore.dev> <417665.rc2158788505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417665#discussion_r2194460726
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
>    patches =
>      [
>        ./add-missing-losslylosslessarray-in-TestTransferSyntax.patch
> +      ./fix-vtk-deprecated-api.patch

I have sent a patch mail to upstream 3 weeks ago, however, upstream still not responding.
Here is the mail list: https://sourceforge.net/p/gdcm/mailman/gdcm-developers/?viewmonth=202506.
Did i made something wrong.
