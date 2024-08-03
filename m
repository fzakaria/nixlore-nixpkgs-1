From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Sat, 03 Aug 2024 11:48:14 +0000
Message-ID: <328272.rc1702719495@nixpkgs.nixlore.dev>
In-Reply-To: <328272.rc1702672385@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.rc1702672385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1702719495
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -2,7 +2,10 @@
>  library(data.table)
>  library(parallel)
>  library(BiocManager)
> -cl <- makeCluster(10)
> +library(jsonlite)
> +

Added a comment directing the user to the manual, though I did not put a link.
