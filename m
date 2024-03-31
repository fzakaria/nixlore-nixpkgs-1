From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fontbakery: fix build failures
Date: Sun, 31 Mar 2024 03:14:45 +0000
Message-ID: <300400.rc1545530678@nixpkgs.nixlore.dev>
In-Reply-To: <300400.patch.768656bb8a45@nixpkgs.nixlore.dev>
References: <300400@nixpkgs.nixlore.dev> <300400.patch.768656bb8a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300400#discussion_r1545530678
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gflanguages/default.nix b/pkgs/development/python-modules/gflanguages/default.nix
> @@ -12,14 +12,14 @@
>  
>  buildPythonPackage rec {
>    pname = "gflanguages";
> -  version = "5.0.4";
> +  version = "0.5.17";
>    format = "setuptools";

Convert to a PEP517 build by using `pyproject = true` and `build-system`.
