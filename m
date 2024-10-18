From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pixelflasher: init at 7.11.1.0
Date: Fri, 18 Oct 2024 21:55:08 +0000
Message-ID: <336191.rc1807049184@nixpkgs.nixlore.dev>
In-Reply-To: <336191.rc1802443897@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev> <336191.rc1802443897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191#discussion_r1807049184
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  fetchFromGitHub,
> +  makeDesktopItem,
> +  makeWrapper,
> +  python311,
> +  stdenv,
> +  substituteAll,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

I don't think `buildPythonApplication` works with `pyinstaller`, but I'd love to be shown otherwise.
