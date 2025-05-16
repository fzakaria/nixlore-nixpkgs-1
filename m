From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Fri, 16 May 2025 21:31:26 +0000
Message-ID: <407718.rc2093698018@nixpkgs.nixlore.dev>
In-Reply-To: <407718.patch.44859d9bc791@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.patch.44859d9bc791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2093698018
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedunits/default.nix b/pkgs/development/python-modules/typedunits/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = "95e698b10454dc8dffdb708d56199a748e6dab75";
> +    hash = "sha256-mNo2s1sIMOa7zYfp6XyF8CBQ840+XvN0Ek59W6bRqeM=";
> +  };
> +
> +  build-system = [
> +    cython
> +    setuptools
> +    wheel

```suggestion
```
