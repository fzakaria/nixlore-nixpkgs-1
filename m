From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] duckdb: add maintainer; fix: cross, cmake install dirs; remove update script
Date: Tue, 11 Jun 2024 14:06:29 +0000
Message-ID: <319030.rc1634958284@nixpkgs.nixlore.dev>
In-Reply-To: <319030.patch.167a30396bc9@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev> <319030.patch.167a30396bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030#discussion_r1634958284
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20538,8 +20538,6 @@ with pkgs;
>  
>    dssi = callPackage ../development/libraries/dssi { };
>  
> -  duckdb = callPackage ../development/libraries/duckdb { };

This gets picked up somewhere else I'm guessing?
