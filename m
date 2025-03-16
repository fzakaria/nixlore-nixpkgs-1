From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: init at 0.0.29
Date: Sun, 16 Mar 2025 11:23:16 +0000
Message-ID: <375965.rc1997563814@nixpkgs.nixlore.dev>
In-Reply-To: <375965.patch.ebcb257f14c7@nixpkgs.nixlore.dev>
References: <375965@nixpkgs.nixlore.dev> <375965.patch.ebcb257f14c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375965#discussion_r1997563814
X-GitHub-Login: JohnRTitor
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

`finalAttrs` should be used, now that its support PR merged https://github.com/NixOS/nixpkgs/pull/390099#issuecomment-2727038583
