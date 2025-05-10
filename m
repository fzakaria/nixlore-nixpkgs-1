From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 10 May 2025 16:30:46 +0000
Message-ID: <402112.rc2083234294@nixpkgs.nixlore.dev>
In-Reply-To: <402112.patch.15d98ba484fb@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.patch.15d98ba484fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2083234294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchPypi,
> +  buildPythonPackage,
> +}:
> +buildPythonPackage rec {
> +  pname = "comfyui-frontend-package";
> +  version = "1.17.11";

Please also set pyproject here
