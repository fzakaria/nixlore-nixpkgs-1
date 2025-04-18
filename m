From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade nodejs_18 dependents in prevision for upcoming EOL
Date: Fri, 18 Apr 2025 13:57:03 +0000
Message-ID: <399749.rc2050663706@nixpkgs.nixlore.dev>
In-Reply-To: <399749.patch.dc8397c07bca@nixpkgs.nixlore.dev>
References: <399749@nixpkgs.nixlore.dev> <399749.patch.dc8397c07bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399749#discussion_r2050663706
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/db-rest/package.nix b/pkgs/by-name/db/db-rest/package.nix
> @@ -2,15 +2,15 @@
> [...]
>    nixosTests,
>  }:
>  buildNpmPackage rec {
>    pname = "db-rest";
>    version = "6.1.0";
>  
> -  nodejs = nodejs_18;
> +  nodejs = nodejs_20;

As the maintainer of the package, I originally pinned this to nodejs_18 since thats what upstream used, but we should unpin this so it always uses the default node version.
