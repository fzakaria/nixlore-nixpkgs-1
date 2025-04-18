From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade nodejs_18 dependents in prevision for upcoming EOL
Date: Fri, 18 Apr 2025 14:07:41 +0000
Message-ID: <399749.rc2050683093@nixpkgs.nixlore.dev>
In-Reply-To: <399749.rc2050663706@nixpkgs.nixlore.dev>
References: <399749@nixpkgs.nixlore.dev> <399749.rc2050663706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399749#discussion_r2050683093
X-GitHub-Login: aduh95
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

Either is fine by me, I've updated this PR but if you opening one makes it more likely to land on `master` sooner, let's do that :)
