From: "Weathercold" <Weathercold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airi: init at 0.7.0
Date: Sun, 06 Jul 2025 06:18:29 +0000
Message-ID: <420632.rc2188046478@nixpkgs.nixlore.dev>
In-Reply-To: <420632.rc2187970342@nixpkgs.nixlore.dev>
References: <420632@nixpkgs.nixlore.dev> <420632.rc2187970342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420632#discussion_r2188046478
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airi-tamagotchi/package.nix b/pkgs/by-name/ai/airi-tamagotchi/package.nix
> @@ -0,0 +1,171 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  autoPatchelfHook,
> +  cargo-tauri,
> +  cudaPackages,

yes I was going to look into respecting cudaSupport. is it possible to build airi without CUDA?
