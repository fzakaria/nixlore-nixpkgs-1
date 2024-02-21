From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Wed, 21 Feb 2024 10:42:32 +0000
Message-ID: <286125.rc1497295965@nixpkgs.nixlore.dev>
In-Reply-To: <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1497295965
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -0,0 +1,54 @@
> +{ lib, buildPythonPackage, pythonOlder, fetchFromGitHub, cmake, eigen, ninja
> +, scikit-build, pytestCheckHook, numpy, scipy, torch, jax, jaxlib, tensorflow
> +, setuptools }:
> +buildPythonPackage rec {
> +  pname = "nanobind";
> +  version = "1.8.0";

Version [1.9.0](https://github.com/wjakob/nanobind/releases/tag/v1.9.0) is out and the derivation seems to work if only the hash is changed.
