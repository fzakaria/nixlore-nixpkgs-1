From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 10 May 2025 16:30:12 +0000
Message-ID: <402112.rc2083234209@nixpkgs.nixlore.dev>
In-Reply-To: <402112.patch.ed3a5dd0f53a@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.patch.ed3a5dd0f53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2083234209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  stdenv,
> +  fetchPypi,
> +  python3,
> +  buildPythonPackage,
> +}:
> +buildPythonPackage rec {
> +  pname = "comfyui-workflow-templates";
> +  version = "0.1.3";

Please set pyproject=true and explicitly set the build-system
