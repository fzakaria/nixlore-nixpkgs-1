From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Wed, 13 Mar 2024 16:49:46 +0000
Message-ID: <294532.rc1523610018@nixpkgs.nixlore.dev>
In-Reply-To: <294532.rc1523100306@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev> <294532.rc1523100306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1523610018
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-custom/package.nix b/pkgs/by-name/pr/proton-ge-custom/package.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, writeScript
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {

runCommand is a drv. There should be nothing preventing you from giving it a meta or passthru fields.
