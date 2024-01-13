From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cook-cli: init at 0.7.1
Date: Sat, 13 Jan 2024 00:56:31 +0000
Message-ID: <280610.rc1451063288@nixpkgs.nixlore.dev>
In-Reply-To: <280610.rc1451047011@nixpkgs.nixlore.dev>
References: <280610@nixpkgs.nixlore.dev> <280610.rc1451047011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280610#discussion_r1451063288
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  buildNpmPackage,
> +  rustPlatform,
> +  pkg-config,
> +  openssl,
> +  darwin,

Unfortunately the rust project doesn't have feature flags, so the UI (it's a local web server) is a requirement to build the CLI.
