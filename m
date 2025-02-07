From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql/citus: fix syscall filter and add test
Date: Fri, 07 Feb 2025 20:43:42 +0000
Message-ID: <379769.rc1947160722@nixpkgs.nixlore.dev>
In-Reply-To: <379769.patch.37372eb227a7@nixpkgs.nixlore.dev>
References: <379769@nixpkgs.nixlore.dev> <379769.patch.37372eb227a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379769#discussion_r1947160722
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/citus.nix b/nixos/tests/postgresql/citus.nix
> @@ -0,0 +1,159 @@
> [...]
> +  makeTest,
> +  genTests,
> +}:
> +
> +let
> +  inherit (pkgs) lib;
> +
> +  # commands taken straight from the README at https://github.com/citusdata/citus?tab=readme-ov-file#using-citus

Do we need to consider some license situation in this case? See also the wal2json test in the `wal2json` subfolder, where we do something similar.
