From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] piped: init
Date: Wed, 15 Jan 2025 16:02:15 +0000
Message-ID: <326238.rc1916926248@nixpkgs.nixlore.dev>
In-Reply-To: <326238.patch.22f57d92cc75@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev> <326238.patch.22f57d92cc75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238#discussion_r1916926248
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piped-frontend/package.nix b/pkgs/by-name/pi/piped-frontend/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  nodejs,
> +  pnpm,

Most likely you need to change `pnpm` to `pnpm_9`. Since #371832, it points to `pnpm_10` instead of `pnpm_9`.
