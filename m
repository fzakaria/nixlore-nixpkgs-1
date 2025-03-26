From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: add missing and fix dead homepages
Date: Wed, 26 Mar 2025 12:45:52 +0000
Message-ID: <393043.rc2014068458@nixpkgs.nixlore.dev>
In-Reply-To: <393043.patch.7a4f8e976a5f@nixpkgs.nixlore.dev>
References: <393043@nixpkgs.nixlore.dev> <393043.patch.7a4f8e976a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393043#discussion_r2014068458
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watson/package.nix b/pkgs/by-name/wa/watson/package.nix
> @@ -13,17 +13,17 @@ buildPythonApplication rec {
>    version = "2.1.0";
>  
>    src = fetchFromGitHub {
> -    owner = "TailorDev";
> +    owner = "jazzband";

Note: repo transferred
