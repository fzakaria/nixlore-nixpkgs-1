From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres-lsp: 0-unstable-2024-03-24 -> 0.5.0
Date: Sat, 19 Apr 2025 14:14:18 +0000
Message-ID: <395576.rc2051491537@nixpkgs.nixlore.dev>
In-Reply-To: <395576.r2779977409@nixpkgs.nixlore.dev>
References: <395576@nixpkgs.nixlore.dev> <395576.r2779977409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395576#discussion_r2051491537
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgrestools/package.nix b/pkgs/by-name/po/postgrestools/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  checkFlags = [
> +    # Tries to write to the file system relatively to the current path
> +    "--skip=syntax_error"
> +  ];
> +
> +  meta = {
> +    description = "Collection of language tools and LSP implementation for Postgres";
> +    homepage = "https://github.com/supabase/postgres_lsp";

There is a different website now.
