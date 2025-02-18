From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openterface-qt: add udev rules for user access
Date: Tue, 18 Feb 2025 16:48:44 +0000
Message-ID: <379379.rc1960130766@nixpkgs.nixlore.dev>
In-Reply-To: <379379.patch.aad4c13c15b1@nixpkgs.nixlore.dev>
References: <379379@nixpkgs.nixlore.dev> <379379.patch.aad4c13c15b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379379#discussion_r1960130766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
> @@ -34,6 +46,8 @@ stdenv.mkDerivation (final: {
>      cp ./openterfaceQT $out/bin/
>      mkdir -p $out/share/pixmaps
>      cp ./images/icon_256.png $out/share/pixmaps/${final.pname}.png

That should not use pname here
