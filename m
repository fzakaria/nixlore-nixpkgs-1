From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Sat, 07 Jun 2025 16:02:20 +0000
Message-ID: <413097.rc2133959791@nixpkgs.nixlore.dev>
In-Reply-To: <413097.rc2133857366@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev> <413097.rc2133857366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#discussion_r2133959791
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/get-nixos-module-maintainers.nix b/ci/eval/compare/get-nixos-module-maintainers.nix
> @@ -0,0 +1,55 @@
> [...]
> +  This script is a best-effort evaluation and makes no guarantee of being able to extract the maintainers from all files.
> +
> +  Usage:
> +
> +    ./ci/eval/compare/get-nixos-module-maintainers.nix --arg moduleFname nixos/modules/<SOME_MODULE>
> +  or
> +    ./ci/eval/compare/get-nixos-module-maintainers.nix --arg moduleFname nixos/modules/<SOME_MODULE> | jq '.maintainers + [.teams[].members[]] | .[] | .github' -r
> +*/

Also see https://github.com/NixOS/ofborg/pull/641, which tried to do the same thing when `maintainers.nix` was still part of ofborg.
