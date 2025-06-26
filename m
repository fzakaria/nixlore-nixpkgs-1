From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: init at latest
Date: Thu, 26 Jun 2025 12:12:33 +0000
Message-ID: <420119.rc2168919850@nixpkgs.nixlore.dev>
In-Reply-To: <420119.patch.15a2509ee3b3@nixpkgs.nixlore.dev>
References: <420119@nixpkgs.nixlore.dev> <420119.patch.15a2509ee3b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420119#discussion_r2168919850
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  fetchNpmDeps,
> +  nodejs,
> +  git,
> +}:
> +buildNpmPackage rec {

Optional: We could use `finalAttrs` pattern.
