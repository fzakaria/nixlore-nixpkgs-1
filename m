From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 30 Mar 2025 17:44:06 +0000
Message-ID: <394621.rc2020215903@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2020197926@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2020197926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2020215903
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +        set -eu pipefail
> +
> +        export PRISMA_SCHEMA_ENGINE_BINARY="${prisma-engines}/bin/schema-engine";
> +        export PRISMA_QUERY_ENGINE_BINARY="${prisma-engines}/bin/query-engine";
> +        export PRISMA_QUERY_ENGINE_LIBRARY="${prisma-engines}/lib/libquery_engine.node";
> +        export PRISMA_FMT_BINARY="${prisma-engines}/bin/prisma-fmt";
> +
> +        cd "$(dirname "$0")/.."

Works quite well if you add the flags in the correct order.
