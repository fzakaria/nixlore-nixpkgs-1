From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytensor: 2.26.3 -> 2.26.4
Date: Sun, 22 Dec 2024 20:46:29 +0000
Message-ID: <361595.rc1895053071@nixpkgs.nixlore.dev>
In-Reply-To: <361595.patch.acd3447f9fc9@nixpkgs.nixlore.dev>
References: <361595@nixpkgs.nixlore.dev> <361595.patch.acd3447f9fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361595#discussion_r1895053071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
> @@ -63,8 +65,9 @@ buildPythonPackage rec {
>      jax
>      jaxlib
>      numba
> -    pytestCheckHook
> +    pytest-benchmark

Do we really want to run benchmarks? They require lots of resources for not much benefits.
