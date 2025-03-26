From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dioxionary: init at 1.1.4
Date: Wed, 26 Mar 2025 06:19:16 +0000
Message-ID: <390260.rc2013462778@nixpkgs.nixlore.dev>
In-Reply-To: <390260.rc2009351141@nixpkgs.nixlore.dev>
References: <390260@nixpkgs.nixlore.dev> <390260.rc2009351141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390260#discussion_r2013462778
X-GitHub-Login: JohnRTitor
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

It does take a bit more time to eval, but I would prefer if we just use it for good overridability's sake.
