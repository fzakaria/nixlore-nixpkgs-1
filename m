From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.docstring-parser: 0.15 -> 0.16
Date: Wed, 06 Nov 2024 13:55:54 +0000
Message-ID: <352217.rc1831062318@nixpkgs.nixlore.dev>
In-Reply-To: <352217.patch.6eda86c02fa7@nixpkgs.nixlore.dev>
References: <352217@nixpkgs.nixlore.dev> <352217.patch.6eda86c02fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352217#discussion_r1831062318
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docstring-parser/default.nix b/pkgs/development/python-modules/docstring-parser/default.nix
> @@ -9,21 +9,21 @@
> [...]
> +    hash = "sha256-xwV+mgCOC/MyCqGELkJVqQ3p2g2yw/Ieomc7k0HMXms=";
>    };
>  
> -  nativeBuildInputs = [ poetry-core ];
> +  build-system = [ poetry-core ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  dependencies = [ pytestCheckHook ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
