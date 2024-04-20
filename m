From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xorg.*: update, add update script
Date: Sat, 20 Apr 2024 04:22:20 +0000
Message-ID: <293704.rc1573145354@nixpkgs.nixlore.dev>
In-Reply-To: <293704.patch.2ab9d8c07815@nixpkgs.nixlore.dev>
References: <293704@nixpkgs.nixlore.dev> <293704.patch.2ab9d8c07815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293704#discussion_r1573145354
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -3135,34 +3135,14 @@ self: with self; {
>      };
>    })) {};
>  
> -  # THIS IS A GENERATED FILE.  DO NOT EDIT!
> -  xf86videonouveau = callPackage ({ stdenv, pkg-config, fetchurl, xorgproto, libdrm, udev, libpciaccess, xorgserver, testers }: stdenv.mkDerivation (finalAttrs: {

Ofborg is failing to eval because `xf86videonouveau` was removed
