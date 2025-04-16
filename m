From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperhdr: 20.0.0.0 -> 21.0.0.0
Date: Wed, 16 Apr 2025 04:54:13 +0000
Message-ID: <398965.rc2046064232@nixpkgs.nixlore.dev>
In-Reply-To: <398965.patch.d4fd88cf17d3@nixpkgs.nixlore.dev>
References: <398965@nixpkgs.nixlore.dev> <398965.patch.d4fd88cf17d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398965#discussion_r2046064232
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
> @@ -23,13 +25,15 @@ in
> [...]
>    src = fetchFromGitHub {
>      owner = "awawa-dev";
>      repo = "HyperHDR";
>      tag = "v${version}";
> -    hash = "sha256-agIWtDlMwjD0sGX2ntFwqROzUsl8tY3nRbmFvvOVh4o=";
> +    hash = "sha256-S4in3fVjbkPfQe7ubuoUJ6AKha2luSjZPFS55aSo2jU=";
> +    fetchSubmodules = true;
> +    deepClone = true;

I believe this is not needed if we unvendor all dependencies.
