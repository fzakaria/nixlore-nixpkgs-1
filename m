From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Phoenix & Dove: init at 2025.02.21.1
Date: Sun, 09 Feb 2025 15:29:26 +0000
Message-ID: <380398.rc1948133123@nixpkgs.nixlore.dev>
In-Reply-To: <380398.patch.4cc6935210a5@nixpkgs.nixlore.dev>
References: <380398@nixpkgs.nixlore.dev> <380398.patch.4cc6935210a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380398#discussion_r1948133123
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dove/package.nix b/pkgs/by-name/do/dove/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  stdenvNoCC,
> +  nix-update-script,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "dove";
> +  version = "2025.02.01.1";
> +
> +  src = fetchzip {

Use fetchFromGitea.
