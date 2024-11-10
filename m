From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmutils: init at 20230902
Date: Sun, 10 Nov 2024 19:12:33 +0000
Message-ID: <340184.rc1835762560@nixpkgs.nixlore.dev>
In-Reply-To: <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
References: <340184@nixpkgs.nixlore.dev> <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340184#discussion_r1835762560
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scmutils/package.nix b/pkgs/by-name/sc/scmutils/package.nix
> @@ -0,0 +1,68 @@
> +{
> +  stdenv,
> +  fetchurl,
> +  lib,
> +  mitschemeX11,
> +}:
> +stdenv.mkDerivation rec {

Please use `finalAttrs:` instead of `rec`.
