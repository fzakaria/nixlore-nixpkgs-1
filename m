From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pyseries: init at 1.0.26
Date: Thu, 02 Jan 2025 11:03:52 +0000
Message-ID: <370182.rc1900763614@nixpkgs.nixlore.dev>
In-Reply-To: <370182.patch.6a22aaca7219@nixpkgs.nixlore.dev>
References: <370182@nixpkgs.nixlore.dev> <370182.patch.6a22aaca7219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370182#discussion_r1900763614
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyseries/default.nix b/pkgs/development/python-modules/pyseries/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    scipy
> +    seaborn
> +    tabulate
> +  ];
> +
> +  pythonImportsCheck = [ "pyseries" ];
> +
> +  # no tests int the pypi archive

```suggestion
  # no tests in the pypi archive
```
