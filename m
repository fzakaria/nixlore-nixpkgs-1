From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 10 May 2025 16:29:28 +0000
Message-ID: <402112.rc2083234111@nixpkgs.nixlore.dev>
In-Reply-To: <402112.patch.e3f278b98da3@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.patch.e3f278b98da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2083234111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spandrel/default.nix b/pkgs/development/python-modules/spandrel/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-ZG2YFqlC5Z1WqrLckENTlS5X3uSyyz9Z9+pNwPsRofI=";
> +  };
> +
> +  pythonImportsCheck = [ "spandrel" ];
> +
> +  meta = {
> +    description = "library for loading and running pre-trained PyTorch models";

Descriptions should start with a capital letter
