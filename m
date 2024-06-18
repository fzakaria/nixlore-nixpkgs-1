From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.color-operations: 0.1.3 -> 0.1.4
Date: Tue, 18 Jun 2024 00:54:29 +0000
Message-ID: <320527.rc1643591485@nixpkgs.nixlore.dev>
In-Reply-To: <320527.patch.235c5134de61@nixpkgs.nixlore.dev>
References: <320527@nixpkgs.nixlore.dev> <320527.patch.235c5134de61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320527#discussion_r1643591485
X-GitHub-Login: l0b0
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

Why reorder these? Especially away from a grouped + sorted order? The new order looks arbitrary.
