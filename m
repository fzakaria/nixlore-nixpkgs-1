From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pysolr: 3.9.0 -> 3.10.0
Date: Thu, 19 Sep 2024 04:11:16 +0000
Message-ID: <342937.rc1766120557@nixpkgs.nixlore.dev>
In-Reply-To: <342937.patch.ef80f2e82123@nixpkgs.nixlore.dev>
References: <342937@nixpkgs.nixlore.dev> <342937.patch.ef80f2e82123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342937#discussion_r1766120557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysolr/default.nix b/pkgs/development/python-modules/pysolr/default.nix
> @@ -9,12 +9,12 @@
> [...]
> -  version = "3.9.0";
> +  version = "3.10.0";
>    format = "setuptools";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1rj5jmscvxjwcmlfi6hmkj44l4x6n3ln5p7d8d18j566hzmmzw3f";
> +    sha256 = "sha256-EntKLdFpI0rLFYZkOmzR4+lLkXkh5pv1adeyoqoO9Ak=";

```suggestion
    hash = "sha256-EntKLdFpI0rLFYZkOmzR4+lLkXkh5pv1adeyoqoO9Ak=";
```
