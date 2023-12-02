From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyunpack: fix build
Date: Sat, 02 Dec 2023 10:23:24 +0000
Message-ID: <271611.rc1412777834@nixpkgs.nixlore.dev>
In-Reply-To: <271611.patch.e3a3e517080d@nixpkgs.nixlore.dev>
References: <271611@nixpkgs.nixlore.dev> <271611.patch.e3a3e517080d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271611#discussion_r1412777834
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyunpack/default.nix b/pkgs/development/python-modules/pyunpack/default.nix
> @@ -1,16 +1,18 @@
> [...]
> +, cabextract
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pyunpack";
>    version = "0.3";
> -  format = "setuptools";
> +  pyformat = true;

what is `pyformat`?  it doesn't seem to exist in nixpkgs.
