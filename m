From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.1.2504161510 -> 0.1.2504251709; use `pnpm`
Date: Wed, 30 Apr 2025 22:01:38 +0000
Message-ID: <403137.rc2069540035@nixpkgs.nixlore.dev>
In-Reply-To: <403137.patch.0818337430c2@nixpkgs.nixlore.dev>
References: <403137@nixpkgs.nixlore.dev> <403137.patch.0818337430c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403137#discussion_r2069540035
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -1,24 +1,71 @@
>  {
>    lib,
> -  buildNpmPackage,
> +  stdenv,
>    fetchFromGitHub,
> +  nodejs_22, # Node ≥22 is required by codex-cli
> +  pnpm_10,
> +  makeWrapper,

Use makeBinaryWrapper?
