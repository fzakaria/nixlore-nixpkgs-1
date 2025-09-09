From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ersatz-jjy: init at 0.5
Date: Tue, 09 Sep 2025 21:02:17 +0000
Message-ID: <385114.rc2334799361@nixpkgs.nixlore.dev>
In-Reply-To: <385114.patch.9cdce5e86ee7@nixpkgs.nixlore.dev>
References: <385114@nixpkgs.nixlore.dev> <385114.patch.9cdce5e86ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385114#discussion_r2334799361
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ersatz-jjy/package.nix b/pkgs/by-name/er/ersatz-jjy/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  libjack2,
> +  pkg-config,
> +  portaudio,
> +  stdenv,
> +}:
> +stdenv.mkDerivation rec {

Consider using fixed-point arguments `finalAttrs` instead of the `rec` keyword.
