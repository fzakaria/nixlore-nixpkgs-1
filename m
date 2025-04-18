From: "moul" <moul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Fri, 18 Apr 2025 06:02:29 +0000
Message-ID: <398156.rc2050099647@nixpkgs.nixlore.dev>
In-Reply-To: <398156.patch.6db84d1cc562@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev> <398156.patch.6db84d1cc562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#discussion_r2050099647
X-GitHub-Login: moul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -150,6 +151,7 @@ let
>        fetchpatch
>        fetchurl
>        flex
> +      fixDarwinDylibDuplicateLcRpaths

```suggestion
      fixDarwinDylibDuplicateLcRpaths
      flex
```

(nit: alphabetically sorted)
