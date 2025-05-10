From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 10 May 2025 18:09:43 +0000
Message-ID: <402112.rc2083260659@nixpkgs.nixlore.dev>
In-Reply-To: <402112.rc2083235341@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.rc2083235341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2083260659
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +  writeTextFile,
> +  fetchFromGitHub,
> +  stdenv,
> +  symlinkJoin,
> +  config,
> +  modelsPath ? "/var/lib/comfyui/models",
> +  inputPath ? "/var/lib/comfyui/input",
> +  outputPath ? "/var/lib/comfyui/output",

So just `/var/lib/comfyui/` would be configurable and the directories would be hardcoded relative to that? That would be more rigid than comfyui allows us but I can change it if that's a Nix limitation
