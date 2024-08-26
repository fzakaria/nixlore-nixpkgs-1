From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Mon, 26 Aug 2024 11:26:16 +0000
Message-ID: <336901.rc1731102856@nixpkgs.nixlore.dev>
In-Reply-To: <336901.patch.343ad0ee4a13@nixpkgs.nixlore.dev>
References: <336901@nixpkgs.nixlore.dev> <336901.patch.343ad0ee4a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336901#discussion_r1731102856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
> @@ -52,31 +54,34 @@ buildPythonPackage rec {
> [...]
> +      unpaddedbase64
> +    ]
> +    ++ lib.optionals withOlm [
>        atomicwrites
>        cachetools
>        python-olm
>        peewee
>      ];

```suggestion
lib.optionals withOlm optional-dependencies.e2
```
