From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfn-changeset-viewer: init at 0.1.0
Date: Fri, 20 Jun 2025 05:41:19 +0000
Message-ID: <410231.rc2158093459@nixpkgs.nixlore.dev>
In-Reply-To: <410231.patch.d226c3fe88ac@nixpkgs.nixlore.dev>
References: <410231@nixpkgs.nixlore.dev> <410231.patch.d226c3fe88ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410231#discussion_r2158093459
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfn-changeset-viewer/package.nix b/pkgs/by-name/cf/cfn-changeset-viewer/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  gitUpdater,
> +  lib,
> +  versionCheckHook,

Nit: Prefer sorting inputs in the order of their apparition in the derivation (except `lib`, `stdenv`... which should remain at the very top).
