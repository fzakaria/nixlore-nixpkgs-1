From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.100.1 -> 1.101.2
Date: Mon, 14 Jul 2025 15:48:20 +0000
Message-ID: <424639.rc2205260053@nixpkgs.nixlore.dev>
In-Reply-To: <424639.rc2204695952@nixpkgs.nixlore.dev>
References: <424639@nixpkgs.nixlore.dev> <424639.rc2204695952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424639#discussion_r2205260053
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,18 +17,18 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "n8n";
> -  version = "1.100.1";
> +  version = "1.101.2";

> If you want to make other changes to the package (like adding yourself as a maintainer), you need to make a new PR instead of waiting for r-ryantm

Are you saying that [my PR](https://github.com/NixOS/nixpkgs/pull/425104) is no good ?
I understood from the doc that I could either create a new PR to add myself to the maintainers, or add a commit to the package PR with a specific message format, [which I did](https://github.com/NixOS/nixpkgs/pull/425104/commits/70464c867da8699665c659b04ed9b27d348992d3)
