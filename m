From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres-lsp: 0-unstable-2024-03-24 -> 0.5.0
Date: Sat, 19 Apr 2025 14:14:07 +0000
Message-ID: <395576.rc2051491505@nixpkgs.nixlore.dev>
In-Reply-To: <395576.r2779977409@nixpkgs.nixlore.dev>
References: <395576@nixpkgs.nixlore.dev> <395576.r2779977409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395576#discussion_r2051491505
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgrestools/package.nix b/pkgs/by-name/po/postgrestools/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "postgrestools";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "supabase";
> +    repo = "postgres_lsp";

The repo should be adjusted to the new upstream location.
