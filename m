From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marimo: 0.9.1 -> 0.9.9
Date: Fri, 01 Nov 2024 23:04:25 +0000
Message-ID: <348012.rc1826365007@nixpkgs.nixlore.dev>
In-Reply-To: <348012.rc1800765373@nixpkgs.nixlore.dev>
References: <348012@nixpkgs.nixlore.dev> <348012.rc1800765373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348012#discussion_r1826365007
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  pythonOlder,
> +  hatchling,
> +}:
> +let
> +  pname = "narwhals";

This PR now conflicts with master
