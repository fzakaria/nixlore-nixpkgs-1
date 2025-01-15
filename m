From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docmost: init at 0.5.0
Date: Wed, 15 Jan 2025 16:10:32 +0000
Message-ID: <355762.rc1916938610@nixpkgs.nixlore.dev>
In-Reply-To: <355762.patch.8d607a3c67ce@nixpkgs.nixlore.dev>
References: <355762@nixpkgs.nixlore.dev> <355762.patch.8d607a3c67ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355762#discussion_r1916938610
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docmost/package.nix b/pkgs/by-name/do/docmost/package.nix
> @@ -0,0 +1,93 @@
> +{
> +  lib,
> +  callPackage,
> +  stdenv,
> +  fetchFromGitHub,
> +  nodejs,
> +  pnpm,

Most likely you need to change `pnpm` to `pnpm_9`. Since #371832, it points to `pnpm_10` instead of `pnpm_9`.
