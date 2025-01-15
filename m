From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.2.6
Date: Wed, 15 Jan 2025 16:07:06 +0000
Message-ID: <353814.rc1916933536@nixpkgs.nixlore.dev>
In-Reply-To: <353814.patch.c7a00a0deafe@nixpkgs.nixlore.dev>
References: <353814@nixpkgs.nixlore.dev> <353814.patch.c7a00a0deafe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353814#discussion_r1916933536
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
> @@ -0,0 +1,85 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchpatch,
> +  gitUpdater,
> +  pnpm,

Most likely you need to change `pnpm` to `pnpm_9`. Since #371832, it points to `pnpm_10` instead of `pnpm_9`.
