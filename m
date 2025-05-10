From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 10 May 2025 16:34:19 +0000
Message-ID: <402112.rc2083234796@nixpkgs.nixlore.dev>
In-Reply-To: <402112.patch.6a0b8a54a725@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.patch.6a0b8a54a725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2083234796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +    cp -r $src/api_server $out/
> +    cp -r $src/comfy $out/
> +    cp -r $src/comfy_api_nodes $out/
> +    cp -r $src/comfy_extras $out/
> +    cp -r $src/comfy_execution $out/
> +    cp -r $src/utils $out/
> +    cp $src/*.py $out/
> +    cp $src/requirements.txt $out/

Why do we need the requirements.txt?
