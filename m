From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Mon, 22 Jul 2024 09:31:39 +0000
Message-ID: <327444.rc1686260249@nixpkgs.nixlore.dev>
In-Reply-To: <327444.patch.4f37fc7a4871@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.patch.4f37fc7a4871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1686260249
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nitime/default.nix b/pkgs/development/python-modules/nitime/default.nix
> @@ -27,11 +27,11 @@ buildPythonPackage rec {
>      hash = "sha256-4Ie8fuk9CKdn/64TsCfN2No2dU16ICpBRWYerqqF0/0=";
>    };
>  
> -  # Upstream wants to build against the oldest version of numpy possible, but
> -  # we only want to build against the most recent version.
> +  # Upstream wants to build against the newest version of numpy possible, but
> +  # we only want to build against our default numpy numpy.

```suggestion
  # we only want to build against our default numpy.
```
