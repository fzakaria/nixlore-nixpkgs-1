From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.color-operations: 0.1.3 -> 0.1.4
Date: Tue, 18 Jun 2024 06:38:34 +0000
Message-ID: <320527.rc1643902791@nixpkgs.nixlore.dev>
In-Reply-To: <320527.rc1643591485@nixpkgs.nixlore.dev>
References: <320527@nixpkgs.nixlore.dev> <320527.rc1643591485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320527#discussion_r1643902791
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/color-operations/default.nix b/pkgs/development/python-modules/color-operations/default.nix
> @@ -1,14 +1,14 @@
> [...]
> +  fetchFromGitHub,
>    cython,
> -  oldest-supported-numpy,
>    setuptools,
> +  oldest-supported-numpy,
> +  colormath,
> +  pytestCheckHook,
> +  stdenv,

The order is the one recommended in the manual, i.e. the order of apparition in the derivation.
I added comments to highlight the categories.
