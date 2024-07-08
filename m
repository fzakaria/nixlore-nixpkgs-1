From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypilot: init at 0.6.0
Date: Mon, 08 Jul 2024 07:51:07 +0000
Message-ID: <324602.rc1668153831@nixpkgs.nixlore.dev>
In-Reply-To: <324602.rc1667794923@nixpkgs.nixlore.dev>
References: <324602@nixpkgs.nixlore.dev> <324602.rc1667794923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324602#discussion_r1668153831
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  lib,
> +  pkgs,
> +  stdenv,
> +  fetchFromGitHub,
> +  python3Packages
> +}:
> +
> +python3Packages.buildPythonPackage rec {

Good point and thanks for the feedback @aos - in its current form, it really is an application.

I will modify as you suggest.
