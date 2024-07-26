From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclonedx-python: 3.11.7 -> 4.5.0
Date: Fri, 26 Jul 2024 19:54:50 +0000
Message-ID: <329874.rc1693521673@nixpkgs.nixlore.dev>
In-Reply-To: <329874.patch.d37488d44953@nixpkgs.nixlore.dev>
References: <329874@nixpkgs.nixlore.dev> <329874.patch.d37488d44953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329874#discussion_r1693521673
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cyclonedx-python/default.nix b/pkgs/tools/misc/cyclonedx-python/default.nix
> @@ -1,65 +1,43 @@
> [...]
>      cyclonedx-python-lib
>      packageurl-python
>      pip-requirements-parser
> -    setuptools
> -    toml
> +    packaging
> +    tomli
>    ];

See above

```suggestion
  ] ++ cyclonedx-python-lib.optional-dependencies.validation;
```

https://github.com/CycloneDX/cyclonedx-python/blob/main/pyproject.toml#L72C1-L72C80
