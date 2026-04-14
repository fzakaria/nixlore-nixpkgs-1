From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excalidraw-app: init at 0.18.0
Date: Tue, 14 Apr 2026 06:33:32 +0000
Message-ID: <421980.rc3077522911@nixpkgs.nixlore.dev>
In-Reply-To: <421980.rc2364517595@nixpkgs.nixlore.dev>
References: <421980@nixpkgs.nixlore.dev> <421980.rc2364517595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421980#discussion_r3077522911
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/excalidraw-app/package.nix b/pkgs/by-name/ex/excalidraw-app/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchYarnDeps,
> +  fetchFromGitHub,
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  nodejs,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Applied, thanks
