From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dioxionary: init at 1.1.4
Date: Mon, 24 Mar 2025 01:53:05 +0000
Message-ID: <390260.rc2009351141@nixpkgs.nixlore.dev>
In-Reply-To: <390260.patch.a5c0bb2639b2@nixpkgs.nixlore.dev>
References: <390260@nixpkgs.nixlore.dev> <390260.patch.a5c0bb2639b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390260#discussion_r2009351141
X-GitHub-Login: 0xda157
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

using finalAttrs instead of rec is preferred
```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
