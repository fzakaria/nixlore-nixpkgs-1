From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Wed, 18 Jun 2025 18:28:47 +0000
Message-ID: <417630.rc2155241578@nixpkgs.nixlore.dev>
In-Reply-To: <417630.rc2153831638@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.rc2153831638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2155241578
X-GitHub-Login: mhemeryck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr-cli/package.nix b/pkgs/by-name/st/structurizr-cli/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchzip,
> +  unzip,
> +  jre,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: rec {

The `version` and `pname` are used recursively, so I don't think I can remove this?
