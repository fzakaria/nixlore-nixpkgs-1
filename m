From: "ArkieSoft" <ArkieSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client-bin: init at 3.13.0
Date: Fri, 03 May 2024 01:15:31 +0000
Message-ID: <308426.rc1588587390@nixpkgs.nixlore.dev>
In-Reply-To: <308426.rc1588405406@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev> <308426.rc1588405406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426#discussion_r1588587390
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-client-bin/package.nix b/pkgs/by-name/ne/nextcloud-client-bin/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +, lib
> +, fetchurl
> +}:
> +
> +let
> +  inherit (stdenv) targetPlatform;
> +  ARCH = if targetPlatform.isArch64 then "arm64" else "x64";
> +in stdenv.mkDerivation (finalAttrs: {

Remove this bit per advice
