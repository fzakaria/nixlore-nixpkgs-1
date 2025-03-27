From: "ulic-youthlic" <ulic-youthlic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dioxionary: init at 1.1.4
Date: Thu, 27 Mar 2025 03:36:15 +0000
Message-ID: <390260.rc2015548210@nixpkgs.nixlore.dev>
In-Reply-To: <390260.rc2009351141@nixpkgs.nixlore.dev>
References: <390260@nixpkgs.nixlore.dev> <390260.rc2009351141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390260#discussion_r2015548210
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dioxionary/package.nix b/pkgs/by-name/di/dioxionary/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  fetchFromGitHub,
> +  pkg-config,
> +  openssl,
> +  installShellFiles,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +rustPlatform.buildRustPackage rec {

i will change to use `finalAttrs`. thanks.
