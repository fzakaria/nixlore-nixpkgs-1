From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pydot: 2.0.0 -> 3.0.2
Date: Sun, 20 Oct 2024 08:19:53 +0000
Message-ID: <349805.rc1807726306@nixpkgs.nixlore.dev>
In-Reply-To: <349805.patch.e872feae7623@nixpkgs.nixlore.dev>
References: <349805@nixpkgs.nixlore.dev> <349805.patch.e872feae7623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349805#discussion_r1807726306
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydot/default.nix b/pkgs/development/python-modules/pydot/default.nix
> @@ -2,30 +2,37 @@
> [...]
> +    hash = "sha256-kYDaVAtRs6oJ+/gRQLPt++IxXXeOhYmn0KSmnEEzK64=";
>    };
>  
> +  build-system = [
> +    setuptools
> +  ];
> +
>    propagatedBuildInputs = [ pyparsing ];

```suggestion
  dependencies = [ pyparsing ];
```
