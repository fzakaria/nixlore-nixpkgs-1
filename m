From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Sun, 15 Jun 2025 00:16:44 +0000
Message-ID: <412528.rc2147382349@nixpkgs.nixlore.dev>
In-Reply-To: <412528.rc2147382164@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev> <412528.rc2147382164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2147382349
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
> @@ -27,7 +27,7 @@ python3Packages.buildPythonApplication rec {
>    dependencies =
>      with python3Packages;
>      [
> -      chromadb
> +      chromadb_0

Sorry, I'll fix it.
