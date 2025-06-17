From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb_0: drop
Date: Tue, 17 Jun 2025 23:20:01 +0000
Message-ID: <416834.rc2153318016@nixpkgs.nixlore.dev>
In-Reply-To: <416834.rc2153315104@nixpkgs.nixlore.dev>
References: <416834@nixpkgs.nixlore.dev> <416834.rc2153315104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416834#discussion_r2153318016
X-GitHub-Login: MattSturgeon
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

Based on https://github.com/NixOS/nixpkgs/issues/415770#issuecomment-2973838519 and https://github.com/Davidyz/VectorCode/issues/164, relaxing the dependencies may not be an option.
