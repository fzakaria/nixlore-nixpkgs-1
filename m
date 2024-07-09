From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atop: 2.8.1 -> 2.10.0
Date: Tue, 09 Jul 2024 03:20:27 +0000
Message-ID: <325704.rc1669612776@nixpkgs.nixlore.dev>
In-Reply-To: <325704.patch.c200802d6589@nixpkgs.nixlore.dev>
References: <325704@nixpkgs.nixlore.dev> <325704.patch.c200802d6589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325704#discussion_r1669612776
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/atop/default.nix b/pkgs/os-specific/linux/atop/default.nix
> @@ -12,20 +14,22 @@
> [...]
>    pname = "atop";
> -  version = "2.8.1";
> +  version = "2.10.0";
>  
>    src = fetchurl {
>      url = "https://www.atoptool.nl/download/atop-${version}.tar.gz";
> -    sha256 = "sha256-lwBYoZt5w0RPlx+FRXKg5jiR3C1fcDf/g3VwhUzg2h4=";
> +    sha256 = "sha256-56ZzzyyCV4592C7LDeyD/Z7LMIKLJWHCip+lqvddX5M=";

Consider to replace sha256 with hash, currently is not recommanded to use sha256 as a param of fetcher.
```suggestion
    hash = "sha256-56ZzzyyCV4592C7LDeyD/Z7LMIKLJWHCip+lqvddX5M=";
```
