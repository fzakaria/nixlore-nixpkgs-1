From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdd: init at 0.2.0
Date: Wed, 02 Jul 2025 08:59:56 +0000
Message-ID: <421426.rc2179518166@nixpkgs.nixlore.dev>
In-Reply-To: <421426.rc2179511411@nixpkgs.nixlore.dev>
References: <421426@nixpkgs.nixlore.dev> <421426.rc2179511411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421426#discussion_r2179518166
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdd/package.nix b/pkgs/by-name/jd/jdd/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: rec {

Fix in https://github.com/NixOS/nixpkgs/pull/421725
