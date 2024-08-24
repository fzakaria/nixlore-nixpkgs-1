From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:40:00 +0000
Message-ID: <336899.rc1729669460@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.9fb43bd1250f@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.9fb43bd1250f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729669460
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic-auth/default.nix b/pkgs/development/python-modules/sanic-auth/default.nix
> @@ -10,15 +11,17 @@
> [...]
>    version = "0.3.0";
> -  format = "setuptools";
> +  pyproject = true;
>  
>    src = fetchPypi {
>      pname = "Sanic-Auth";
>      inherit version;
>      sha256 = "0dc24ynqjraqwgvyk0g9bj87zgpq4xnssl24hnsn7l5vlkmk8198";

```suggestion
    hash = "...";
```
