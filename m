From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typespec: init at 0.64.0
Date: Wed, 15 Jan 2025 16:14:11 +0000
Message-ID: <359016.rc1916955254@nixpkgs.nixlore.dev>
In-Reply-To: <359016.patch.0e80b9af0ff2@nixpkgs.nixlore.dev>
References: <359016@nixpkgs.nixlore.dev> <359016.patch.0e80b9af0ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359016#discussion_r1916955254
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typespec/package.nix b/pkgs/by-name/ty/typespec/package.nix
> @@ -0,0 +1,105 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  makeWrapper,
> +  nix-update-script,
> +  nodejs,
> +  pnpm,

Most likely you need to change `pnpm` to `pnpm_9`. Since #371832, it points to `pnpm_10` instead of `pnpm_9`.
