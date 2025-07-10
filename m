From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: fix deprecated api in vtk
Date: Thu, 10 Jul 2025 09:15:52 +0000
Message-ID: <417665.rc2197090384@nixpkgs.nixlore.dev>
In-Reply-To: <417665.rc2158788505@nixpkgs.nixlore.dev>
References: <417665@nixpkgs.nixlore.dev> <417665.rc2158788505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417665#discussion_r2197090384
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
>    patches =
>      [
>        ./add-missing-losslylosslessarray-in-TestTransferSyntax.patch
> +      ./fix-vtk-deprecated-api.patch

No, just make sure upstream has a chance to check the patch. You can attach the link here.
