From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pystemd: unbreak
Date: Fri, 02 May 2025 19:29:31 +0000
Message-ID: <403719.rc2072060135@nixpkgs.nixlore.dev>
In-Reply-To: <403719.patch.a719fb17be95@nixpkgs.nixlore.dev>
References: <403719@nixpkgs.nixlore.dev> <403719.patch.a719fb17be95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403719#discussion_r2072060135
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystemd/default.nix b/pkgs/development/python-modules/pystemd/default.nix
> @@ -8,20 +8,30 @@
> [...]
>    pkg-config,
> +  cython,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pystemd";
>    version = "0.13.2";
>    format = "setuptools";

We should probably update the package to use `pyproject = true;`
