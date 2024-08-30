From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overturemaps: init at 0.9.0
Date: Fri, 30 Aug 2024 04:13:28 +0000
Message-ID: <338317.rc1737887044@nixpkgs.nixlore.dev>
In-Reply-To: <338317.r2271110126@nixpkgs.nixlore.dev>
References: <338317@nixpkgs.nixlore.dev> <338317.r2271110126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338317#discussion_r1737887044
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11167,6 +11167,11 @@ with pkgs;
>  
>    overmind = callPackage ../applications/misc/overmind { };
>  
> +  overturemaps = callPackage ../tools/misc/overturemaps {
> +    inherit (python3Packages)
> +    buildPythonPackage setuptools wheel;
> +  };
> +

```suggestion
```

and please move the package expression to the `pkgs/by-name` structure
