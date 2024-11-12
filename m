From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nanobind: reenable checks on x86_64-darwin
Date: Tue, 12 Nov 2024 20:36:37 +0000
Message-ID: <355191.rc1838739812@nixpkgs.nixlore.dev>
In-Reply-To: <355191.patch.30c9072b8d8d@nixpkgs.nixlore.dev>
References: <355191@nixpkgs.nixlore.dev> <355191.patch.30c9072b8d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355191#discussion_r1838739812
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -53,17 +53,18 @@ buildPythonPackage rec {
> [...]
> +  nativeCheckInputs =
> +    [
> +      pytestCheckHook
> +      numpy
> +      scipy
> +      torch
> +      jax
> +      jaxlib

jax/jaxlib have same issues as tensorflow
