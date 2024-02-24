From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Sat, 24 Feb 2024 13:48:17 +0000
Message-ID: <283123.rc1501472701@nixpkgs.nixlore.dev>
In-Reply-To: <283123.patch.e76c51f28948@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev> <283123.patch.e76c51f28948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#discussion_r1501472701
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17947,10 +17955,6 @@ with pkgs;
>  
>    sparkleshare = callPackage ../applications/version-management/sparkleshare { };
>  
> -  spark2014 = callPackage ../development/libraries/ada/spark2014 {

This directory needs to be deleted, then?
