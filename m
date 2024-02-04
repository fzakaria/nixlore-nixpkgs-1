From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/no-x-libs: add fastfetch
Date: Sun, 04 Feb 2024 19:04:12 +0000
Message-ID: <286341.rc1477422765@nixpkgs.nixlore.dev>
In-Reply-To: <286341.rc1477422001@nixpkgs.nixlore.dev>
References: <286341@nixpkgs.nixlore.dev> <286341.rc1477422001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286341#discussion_r1477422765
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -90,6 +92,16 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      "-DCMAKE_INSTALL_SYSCONFDIR=${placeholder "out"}/etc"
>      "-DENABLE_SYSTEM_YYJSON=YES"
> +  ] ++ lib.optionals x11Support [

Ups, fixed. Thanks!
