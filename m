From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: init at 0.0.29
Date: Mon, 17 Mar 2025 16:15:48 +0000
Message-ID: <375965.rc1999130677@nixpkgs.nixlore.dev>
In-Reply-To: <375965.rc1997563814@nixpkgs.nixlore.dev>
References: <375965@nixpkgs.nixlore.dev> <375965.rc1997563814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375965#discussion_r1999130677
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildNpmPackage rec {

Updated.
