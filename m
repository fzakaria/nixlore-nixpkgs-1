From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypilot: init at 0.6.0
Date: Mon, 08 Jul 2024 11:45:44 +0000
Message-ID: <324602.rc1668478444@nixpkgs.nixlore.dev>
In-Reply-To: <324602.rc1667794923@nixpkgs.nixlore.dev>
References: <324602@nixpkgs.nixlore.dev> <324602.rc1667794923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324602#discussion_r1668478444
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

That's done now.
