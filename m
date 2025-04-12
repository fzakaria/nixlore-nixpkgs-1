From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Sat, 12 Apr 2025 21:06:09 +0000
Message-ID: <398002.rc2040740820@nixpkgs.nixlore.dev>
In-Reply-To: <398002.patch.31f974a196be@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev> <398002.patch.31f974a196be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002#discussion_r2040740820
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netmdplusplus/package.nix b/pkgs/by-name/ne/netmdplusplus/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  lib,
> +  libgpg-error,
> +  libgcrypt,
> +  libusb1,
> +  stdenv,
> +  testers,
> +}:
> +stdenv.mkDerivation (finalAttrs: rec {

rec and finalAttrs provide the same functionality
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
