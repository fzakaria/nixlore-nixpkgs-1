From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.filecheck: 0.0.24 -> 1.0.1
Date: Thu, 20 Mar 2025 15:46:26 +0000
Message-ID: <391568.rc2005946623@nixpkgs.nixlore.dev>
In-Reply-To: <391568.r2703258503@nixpkgs.nixlore.dev>
References: <391568@nixpkgs.nixlore.dev> <391568.r2703258503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391568#discussion_r2005946623
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filecheck/default.nix b/pkgs/development/python-modules/filecheck/default.nix
> @@ -2,33 +2,33 @@
> [...]
> +    repo = "filecheck";
>      tag = "v${version}";
> -    hash = "sha256-VbMlCqGd3MVpj0jEKjSGC2L0s/3e/d53b+2eZcXZneo=";
> +    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
>    };
>  
> -  nativeBuildInputs = [ hatchling ];
> +  nativeBuildInputs = [ poetry-core ];

Nit: Now days we use build-system in python packages

```suggestion
  build-system = [ poetry-core ];
```
