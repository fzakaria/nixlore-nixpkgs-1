From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Mon, 26 Aug 2024 11:21:56 +0000
Message-ID: <336901.rc1731098403@nixpkgs.nixlore.dev>
In-Reply-To: <336901.patch.90b75a1f3937@nixpkgs.nixlore.dev>
References: <336901@nixpkgs.nixlore.dev> <336901.patch.90b75a1f3937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336901#discussion_r1731098403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
> @@ -37,19 +39,20 @@ buildPythonPackage rec {
> [...]
> +    ]
> +    ++ lib.optionals withOlm [
>        python-olm
>        unpaddedbase64
>        pycryptodome
>      ];
> +
> +  passthru.optional-dependencies = {

```suggestion
  optional-dependencies = {
```
