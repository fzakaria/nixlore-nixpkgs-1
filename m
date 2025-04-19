From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres-lsp: 0-unstable-2024-03-24 -> 0.5.0
Date: Sat, 19 Apr 2025 20:35:13 +0000
Message-ID: <395576.rc2051574928@nixpkgs.nixlore.dev>
In-Reply-To: <395576.rc2051570620@nixpkgs.nixlore.dev>
References: <395576@nixpkgs.nixlore.dev> <395576.rc2051570620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395576#discussion_r2051574928
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgres-lsp/package.nix b/pkgs/by-name/po/postgres-lsp/package.nix
> @@ -2,39 +2,46 @@
> [...]
> -rustPlatform.buildRustPackage rec {
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "postgres-lsp";
> -  version = "0-unstable-2024-03-24";
> +  version = "0.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "supabase";

Oops, cached the result.
