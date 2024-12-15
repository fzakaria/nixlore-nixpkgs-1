From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pystache: 0.6.5 -> 0.6.6
Date: Sun, 15 Dec 2024 00:25:19 +0000
Message-ID: <365266.rc1885436260@nixpkgs.nixlore.dev>
In-Reply-To: <365266.patch.2c257615e1a7@nixpkgs.nixlore.dev>
References: <365266@nixpkgs.nixlore.dev> <365266.patch.2c257615e1a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365266#discussion_r1885436260
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystache/default.nix b/pkgs/development/python-modules/pystache/default.nix
> @@ -9,14 +9,14 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-nyONWgbxiEPg1JHY5OKS3AP+1qVMsKXDS+N6P6qXMXQ=";
> +    hash = "sha256-gQVW1liOZxer4sELjoqQe3iJzxHgb6BYkTarf+1cets=";
>    };
>  
>    LC_ALL = "en_US.UTF-8";

```suggestion
  env.LC_ALL = "en_US.UTF-8";
```
