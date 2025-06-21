From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-firmware-utils: init at 2024.04.20
Date: Sat, 21 Jun 2025 11:22:41 +0000
Message-ID: <415414.rc2160010209@nixpkgs.nixlore.dev>
In-Reply-To: <415414.rc2152734142@nixpkgs.nixlore.dev>
References: <415414@nixpkgs.nixlore.dev> <415414.rc2152734142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415414#discussion_r2160010209
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix
> @@ -0,0 +1,24 @@
> +{
> +  buildGhidraExtension,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +buildGhidraExtension rec {

> Silly me, `finalAttrs` isn't a thing on non-`mkDerivation` builders.

This is now rectified in #418706, depending on which PR gets merged first I'll adjust the other one after.
