From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godotpcktool: init at 2.1
Date: Wed, 15 Jan 2025 01:39:16 +0000
Message-ID: <373836.rc1915836062@nixpkgs.nixlore.dev>
In-Reply-To: <373836.patch.80c35e346fe7@nixpkgs.nixlore.dev>
References: <373836@nixpkgs.nixlore.dev> <373836.patch.80c35e346fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373836#discussion_r1915836062
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godotpcktool/package.nix b/pkgs/by-name/go/godotpcktool/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  cmake,
> +}:
> +stdenv.mkDerivation rec {

Use the finalAttrs pattern
