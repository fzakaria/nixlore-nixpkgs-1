From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Wed, 10 Dec 2025 20:51:35 +0000
Message-ID: <376299.rc2608171509@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2607879244@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2607879244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2608171509
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -20,36 +20,37 @@ let
> [...]
> -      substituteInPlace node_modules/.bin/{vite,tsc} \
> -        --replace-fail "/usr/bin/env node" "${nodejs-slim_latest}/bin/node"
> -      runHook postConfigure
> -    '';
> +
>      buildPhase = ''
>        runHook preBuild
> +

The spaces are there for readability reasons. It's commonly throughout nixpkgs recently, which I don't have a specific reason to why we shouldn't use it.
