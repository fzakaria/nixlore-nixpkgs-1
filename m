From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gow: init at unstable-2023-10-26
Date: Wed, 24 Jan 2024 18:14:22 +0000
Message-ID: <283553.rc1465363791@nixpkgs.nixlore.dev>
In-Reply-To: <283553.r1842079979@nixpkgs.nixlore.dev>
References: <283553@nixpkgs.nixlore.dev> <283553.r1842079979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283553#discussion_r1465363791
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42065,4 +42065,6 @@ with pkgs;
>    insulator2 = callPackage ../applications/misc/insulator2 {};
>  
>    animdl = python3Packages.callPackage ../applications/video/animdl { };
> +
> +  gow = callPackage ../by-name/go/gow { };

When using the new `by-name` convention, you don't need to add the package to this file unless it requires some explicit arguments and/or different call namespace.
```suggestion
```
