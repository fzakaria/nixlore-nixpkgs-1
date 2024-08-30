From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensedigger: init at 0-unstable-2024-08-28
Date: Fri, 30 Aug 2024 10:34:14 +0000
Message-ID: <337896.rc1738392268@nixpkgs.nixlore.dev>
In-Reply-To: <337896.patch.fcbfdce5a80d@nixpkgs.nixlore.dev>
References: <337896@nixpkgs.nixlore.dev> <337896.patch.fcbfdce5a80d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337896#discussion_r1738392268
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/licensedigger/package.nix b/pkgs/by-name/li/licensedigger/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  fetchFromGitLab,
> +  stdenv,
> +  cmake,
> +  kdePackages,
> +  libsForQt5,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

You dont seem to be using finalattrs, am i missing something ?
