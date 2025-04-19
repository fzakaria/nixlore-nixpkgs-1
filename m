From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencamlib: init at 2023.01.11, and use in freecad
Date: Sat, 19 Apr 2025 21:03:46 +0000
Message-ID: <400063.rc2051579716@nixpkgs.nixlore.dev>
In-Reply-To: <400063.patch.b3c14f245671@nixpkgs.nixlore.dev>
References: <400063@nixpkgs.nixlore.dev> <400063.patch.b3c14f245671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400063#discussion_r2051579716
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opencamlib/default.nix b/pkgs/development/python-modules/opencamlib/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  python,
> +  scikit-build-core,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "opencamlib";
> +  version = "2023.01.11";
> +

use `pyproject = true;`  instead of `format="pyproject"`
