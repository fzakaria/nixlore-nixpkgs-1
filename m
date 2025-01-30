From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chip-ota-provider-app: init at 2024.7.2
Date: Thu, 30 Jan 2025 13:36:29 +0000
Message-ID: <377902.rc1935624940@nixpkgs.nixlore.dev>
In-Reply-To: <377902.patch.a027db8654ae@nixpkgs.nixlore.dev>
References: <377902@nixpkgs.nixlore.dev> <377902.patch.a027db8654ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377902#discussion_r1935624940
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chip-ota-provider-app/package.nix b/pkgs/by-name/ch/chip-ota-provider-app/package.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl, libnl, autoPatchelfHook, lib }:
> +
> +stdenv.mkDerivation rec {

use finalAttrs pattern
