From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb_0: drop
Date: Wed, 18 Jun 2025 03:03:38 +0000
Message-ID: <416834.rc2153541359@nixpkgs.nixlore.dev>
In-Reply-To: <416834.rc2153315104@nixpkgs.nixlore.dev>
References: <416834@nixpkgs.nixlore.dev> <416834.rc2153315104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416834#discussion_r2153541359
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

Thanks for linking to the context!

Based on that, I'd say this PR should have waited until the `_0` package was moved into vectorcode. There shouldn't have been any urgency, at least not enough urgency to justify breaking things 😅

Thanks for addressing it in https://github.com/NixOS/nixpkgs/pull/417720 though. 🎉
