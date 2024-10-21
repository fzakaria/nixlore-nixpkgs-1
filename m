From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] microsoft-edge: Mirror google-chrome derivation
Date: Mon, 21 Oct 2024 08:46:07 +0000
Message-ID: <347836.rc1808352996@nixpkgs.nixlore.dev>
In-Reply-To: <347836.rc1806895826@nixpkgs.nixlore.dev>
References: <347836@nixpkgs.nixlore.dev> <347836.rc1806895826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347836#discussion_r1808352996
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -0,0 +1,289 @@
> +{
> +  fetchurl,
> +  lib,
> +  makeWrapper,
> +  patchelf,
> +  stdenv,
> +  stdenvNoCC,

Removed the unused deps from chromes darwin build
