From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 13:37:48 +0000
Message-ID: <279011.rc1747143468@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1747143468
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    hash = "sha256-ONPvBvT3zf8IVkIEOmiQgcjI7zPCFwDuQfo+fOvDGzM=";
> +  };
> +
> +  packageJSON = ./package.json;
> +
> +  # for pkg-config dependencies:
> +  yarnPreBuild = ''
> +    export npm_config_nodedir=${nodejs}

```suggestion
    export npm_config_nodedir=${nodePackages.nodejs}
```
