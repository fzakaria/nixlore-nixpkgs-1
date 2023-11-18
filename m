From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: 0.4.40 -> 0.4.42
Date: Sat, 18 Nov 2023 10:47:40 +0000
Message-ID: <265789.rc1398186808@nixpkgs.nixlore.dev>
In-Reply-To: <265789.patch.f28f26fdfa1b@nixpkgs.nixlore.dev>
References: <265789@nixpkgs.nixlore.dev> <265789.patch.f28f26fdfa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265789#discussion_r1398186808
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nethsm/default.nix b/pkgs/development/python-modules/nethsm/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-SsIO1GdJbVzkkrNTElJ2caMFnU91TciW6kcNkGKUNNA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    flit-core
> +  ];

```suggestion
    pythonRelaxDepsHook
  ];
```
