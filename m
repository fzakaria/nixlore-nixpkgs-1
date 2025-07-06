From: "kwaa" <kwaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airi: init at 0.7.0
Date: Sun, 06 Jul 2025 04:09:33 +0000
Message-ID: <420632.rc2187970342@nixpkgs.nixlore.dev>
In-Reply-To: <420632@nixpkgs.nixlore.dev>
References: <420632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420632#discussion_r2187970342
X-GitHub-Login: kwaa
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

Detecting `nixpkgs.config.cudaSupport` should be better.
