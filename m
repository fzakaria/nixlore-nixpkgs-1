From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update python packages
Date: Sun, 31 Mar 2024 14:28:24 +0000
Message-ID: <300481.rc1545700490@nixpkgs.nixlore.dev>
In-Reply-To: <300481.patch.05ae033d2d52@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev> <300481.patch.05ae033d2d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481#discussion_r1545700490
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unstructured-client/default.nix b/pkgs/development/python-modules/unstructured-client/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    repo = "unstructured-python-client";
> +    rev = "v${version}";
> +    hash = "sha256-C3kpDD+EA1jJurZpGV0nVFqcwEOz4Daem8p2HKDR9gA=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
