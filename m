From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pysensibo: 1.0.36 -> 1.1.0
Date: Sun, 01 Sep 2024 05:44:44 +0000
Message-ID: <335900.rc1739979152@nixpkgs.nixlore.dev>
In-Reply-To: <335900.patch.c53b12efdd8f@nixpkgs.nixlore.dev>
References: <335900@nixpkgs.nixlore.dev> <335900.patch.c53b12efdd8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335900#discussion_r1739979152
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysensibo/default.nix b/pkgs/development/python-modules/pysensibo/default.nix
> @@ -3,21 +3,24 @@
> [...]
>      inherit pname version;
> -    hash = "sha256-lsHKwFzfkGWuUiZGkt9zwjNDDU7i6gcqcEsi5SQqsSQ=";
> +    hash = "sha256-yITcVEBtqH1B+MyhQweOzmdgPgWrueAkczp/UsT4J/4=";
>    };
>  
> +  build-system = [ poetry-core ];
> +
>    propagatedBuildInputs = [ aiohttp ];

```suggestion
  dependencies = [ aiohttp ];
```
