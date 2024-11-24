From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Sun, 24 Nov 2024 23:06:01 +0000
Message-ID: <354823.rc1855569082@nixpkgs.nixlore.dev>
In-Reply-To: <354823.patch.bfec9ac86589@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev> <354823.patch.bfec9ac86589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#discussion_r1855569082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
> @@ -1,116 +1,118 @@
> [...]
> -    typing-extensions
> -    whoosh
>    ];
>  
>    postPatch = ''
> -    substituteInPlace setup.cfg \
> +    substituteInPlace pyproject.toml \
>        --replace "--cov=papis" ""

```suggestion
      --replace-fail "--cov=papis" ""
```
