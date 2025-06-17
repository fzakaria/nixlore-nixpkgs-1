From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: 21.1.16 -> 21.1.17
Date: Tue, 17 Jun 2025 15:23:44 +0000
Message-ID: <417569.rc2152559819@nixpkgs.nixlore.dev>
In-Reply-To: <417569.patch.f342e99aaf8b@nixpkgs.nixlore.dev>
References: <417569@nixpkgs.nixlore.dev> <417569.patch.f342e99aaf8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417569#discussion_r2152559819
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -7518,7 +7518,7 @@ self: with self; {
>      }:
>      stdenv.mkDerivation (finalAttrs: {
>        pname = "xorg-server";
> -      version = "21.1.16";
> +      version = "21.1.17";
>        builder = ./builder.sh;
>        src = fetchurl {
>          url = "mirror://xorg/individual/xserver/xorg-server-21.1.16.tar.xz";

This still has "21.1.16" in it(?)
