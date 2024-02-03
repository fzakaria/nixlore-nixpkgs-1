From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Sat, 03 Feb 2024 21:50:58 +0000
Message-ID: <286125.rc1477131031@nixpkgs.nixlore.dev>
In-Reply-To: <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1477131031
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, lib, buildPythonPackage, pythonOlder, fetchFromGitHub, cmake, eigen
> +, ninja, scikit-build, python, pytestCheckHook, numpy, scipy, torch, jax, jaxlib

```suggestion
{ lib, buildPythonPackage, pythonOlder, fetchFromGitHub, cmake, eigen
, ninja, scikit-build, pytestCheckHook, numpy, scipy, torch, jax, jaxlib
```
