From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 10 May 2025 16:29:08 +0000
Message-ID: <402112.rc2083234080@nixpkgs.nixlore.dev>
In-Reply-To: <402112.patch.e3f278b98da3@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.patch.e3f278b98da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2083234080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spandrel/default.nix b/pkgs/development/python-modules/spandrel/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pyproject = true;
> +
> +  buildInputs = [
> +    myTorch
> +    torchvision
> +    safetensors
> +    einops
> +    setuptools

setuptools is likely the build-system and should be moved to there
