From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.0.0 -> 2.1.0
Date: Tue, 27 Aug 2024 10:54:27 +0000
Message-ID: <337405.rc1732614017@nixpkgs.nixlore.dev>
In-Reply-To: <337405.patch.3f4ecf8adcf1@nixpkgs.nixlore.dev>
References: <337405@nixpkgs.nixlore.dev> <337405.patch.3f4ecf8adcf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337405#discussion_r1732614017
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -1,31 +1,31 @@
> [...]
>    scipy,
> +  tensorflow-bin,
>    torch,
> -  jax,
> -  jaxlib,
> -  tensorflow,
> -  setuptools,
>  }:

The inputs should be sorted by order of apparition, not alphabetically.
[Example from the documentation](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function)
