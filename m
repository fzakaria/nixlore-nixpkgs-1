From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitbox-bridge: add systemd service and udev rule for linux distributions
Date: Sat, 22 Mar 2025 18:16:29 +0000
Message-ID: <391415.rc2008831362@nixpkgs.nixlore.dev>
In-Reply-To: <391415.rc2008830364@nixpkgs.nixlore.dev>
References: <391415@nixpkgs.nixlore.dev> <391415.rc2008830364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391415#discussion_r2008831362
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -7,7 +7,7 @@
>    libudev-zero,
>  }:
>  
> -rustPlatform.buildRustPackage (finalAttrs: {
> +rustPlatform.buildRustPackage (finalAttrs: rec {

Nope, the rec is required for the src reference below.
