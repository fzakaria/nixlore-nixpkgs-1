From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dask-histogram: 2024.3.0 -> 2024.9.1
Date: Fri, 20 Sep 2024 05:01:31 +0000
Message-ID: <343167.rc1767985289@nixpkgs.nixlore.dev>
In-Reply-To: <343167.patch.c8b289962d14@nixpkgs.nixlore.dev>
References: <343167@nixpkgs.nixlore.dev> <343167.patch.c8b289962d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343167#discussion_r1767985289
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-histogram/default.nix b/pkgs/development/python-modules/dask-histogram/default.nix
> @@ -11,14 +11,14 @@
> [...]
>      owner = "dask-contrib";
>      repo = "dask-histogram";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-RqZMAEGFqEXNmNv7SWCyQw9cI+I+Oa6s8O/7Jp+9id8=";
> +    hash = "sha256-k+hD5y9K6Jsm++H+IAWJ/Z3wlCN4fV8RIcyAnvOvem0=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
