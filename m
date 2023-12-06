From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: Mention possibility of avoiding alternate callPackage's
Date: Wed, 06 Dec 2023 22:24:59 +0000
Message-ID: <272558.rc1418045578@nixpkgs.nixlore.dev>
In-Reply-To: <272558.patch.6f2be7c0951f@nixpkgs.nixlore.dev>
References: <272558@nixpkgs.nixlore.dev> <272558.patch.6f2be7c0951f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272558#discussion_r1418045578
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -99,7 +99,9 @@ There's some limitations as to which packages can be defined using this structur
>  - Only packages defined using `pkgs.callPackage`.
>    This excludes packages defined using `pkgs.python3Packages.callPackage ...`.
>  
> -  Instead use the [category hierarchy](../README.md#category-hierarchy) for such attributes.
> +  Instead, either:
> +  - Change the package definition to work with `pkgs.callPackage`.
> +  - Or use the [category hierarchy](../README.md#category-hierarchy).

Not my mother tongue, but I believe this is more coherent:

```suggestion
  Instead:
  - Either change the package definition to work with `pkgs.callPackage`.
  - Or use the [category hierarchy](../README.md#category-hierarchy).
```
