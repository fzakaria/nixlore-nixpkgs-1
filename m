From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireplace: init at 0-unstable-2020-02-02
Date: Sat, 07 Sep 2024 23:58:44 +0000
Message-ID: <340389.rc1749007516@nixpkgs.nixlore.dev>
In-Reply-To: <340389.patch.6bf23634b286@nixpkgs.nixlore.dev>
References: <340389@nixpkgs.nixlore.dev> <340389.patch.6bf23634b286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340389#discussion_r1749007516
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireplace/package.nix b/pkgs/by-name/fi/fireplace/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "Wyatt915";
> +    repo = "fireplace";
> +    rev = "aa2070b73be9fb177007fc967b066d88a37e3408";
> +    hash = "sha256-2NUE/zaFoGwkZxgvVCYXxToiL23aVUFwFNlQzEq9GEc=";
> +  };
> +
> +  meta = {
> +    description = "A cozy fireplace in your terminal";

```suggestion
    description = "Cozy fireplace in your terminal";
```
