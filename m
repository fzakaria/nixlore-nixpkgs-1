From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb_0: drop
Date: Wed, 18 Jun 2025 02:35:40 +0000
Message-ID: <416834.rc2153516633@nixpkgs.nixlore.dev>
In-Reply-To: <416834.rc2153315104@nixpkgs.nixlore.dev>
References: <416834@nixpkgs.nixlore.dev> <416834.rc2153315104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416834#discussion_r2153516633
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
> @@ -27,7 +27,7 @@ python3Packages.buildPythonApplication rec {
>    dependencies =
>      with python3Packages;
>      [
> -      chromadb_0
> +      chromadb

See https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2147382146.
