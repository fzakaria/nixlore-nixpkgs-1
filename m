From: "BastianAsmussen" <BastianAsmussen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-init: init at v1.3.0
Date: Tue, 03 Dec 2024 00:05:01 +0000
Message-ID: <356191.rc1866785760@nixpkgs.nixlore.dev>
In-Reply-To: <356191.rc1866623817@nixpkgs.nixlore.dev>
References: <356191@nixpkgs.nixlore.dev> <356191.rc1866623817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356191#discussion_r1866785760
X-GitHub-Login: BastianAsmussen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-init/package.nix b/pkgs/by-name/do/docker-init/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  stdenv,
> +  fetchurl,
> +  zstd,
> +  lib,
> +}:
> +stdenv.mkDerivation rec {

Hey, that seems like a good idea, I'll get on that.
