From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 11:11:34 +0000
Message-ID: <290715.rc1590281212@nixpkgs.nixlore.dev>
In-Reply-To: <290715.r2039653353@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.r2039653353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590281212
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +, nodePackages
> +, jq
> +, moreutils
> +, cacert
> +, makeSetupHook
> +}: let
> +  # The names of these attributes refer to the pnpm lockfile version
> +  pinnedVersions = {

Maybe this attrset could better reflect what it is about.. How about `lockfileVerPnpm`? or `lockVerPnpm`?
