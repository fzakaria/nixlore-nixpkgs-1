From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Detangle Python `krb5` dependency mess
Date: Mon, 12 Aug 2024 15:34:56 +0000
Message-ID: <333058.rc1714003426@nixpkgs.nixlore.dev>
In-Reply-To: <333058.patch.bbdd87069f0e@nixpkgs.nixlore.dev>
References: <333058@nixpkgs.nixlore.dev> <333058.patch.bbdd87069f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333058#discussion_r1714003426
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/krb5/default.nix b/pkgs/development/python-modules/krb5/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    k5test
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "krb5" ];
> +
> +  meta = with lib; {
> +    description = "Kerberos API bindings for Python";

```suggestion
    changelog = "https://github.com/jborean93/pykrb5/blob/v${version}/CHANGELOG.md";
    description = "Kerberos API bindings for Python";
```
