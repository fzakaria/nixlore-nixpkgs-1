From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ranger: 1.9.3 -> 1.9.3-unstable-2023-08-23
Date: Wed, 03 Apr 2024 18:00:58 +0000
Message-ID: <280143.rc1550223514@nixpkgs.nixlore.dev>
In-Reply-To: <280143.patch.8c469e8d96e5@nixpkgs.nixlore.dev>
References: <280143@nixpkgs.nixlore.dev> <280143.patch.8c469e8d96e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280143#discussion_r1550223514
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/ranger/default.nix b/pkgs/applications/file-managers/ranger/default.nix
> @@ -1,28 +1,30 @@
> [...]
>  , improvedEncodingDetection ? true
>  , rightToLeftTextSupport ? false
>  }:
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "ranger";
> -  version = "1.9.3";
> +  version = "unstable-2023-08-23";

```suggestion
  version = "1.9.3-unstable-2023-08-23";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming:

> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.

> Example: Given a project had its latest releases 2.2 in November 2021, and 3.0 in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release 2.2.1 would have version = "2.2-unstable-2022-03-15".
