From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dts-lsp: init at 0.1.5-unstable-2025-03-24
Date: Wed, 21 May 2025 18:43:57 +0000
Message-ID: <408334.rc2100944096@nixpkgs.nixlore.dev>
In-Reply-To: <408334.patch.97a7e548054f@nixpkgs.nixlore.dev>
References: <408334@nixpkgs.nixlore.dev> <408334.patch.97a7e548054f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408334#discussion_r2100944096
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dts-lsp/package.nix b/pkgs/by-name/dt/dts-lsp/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage ({

You can remove the parenthesis around this attribute set
