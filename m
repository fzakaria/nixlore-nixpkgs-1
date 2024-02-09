From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neoteroi-mkdocs: init at 1.0.4
Date: Fri, 09 Feb 2024 05:47:13 +0000
Message-ID: <285561.rc1483888144@nixpkgs.nixlore.dev>
In-Reply-To: <285561.patch.7782d26fb9aa@nixpkgs.nixlore.dev>
References: <285561@nixpkgs.nixlore.dev> <285561.patch.7782d26fb9aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285561#discussion_r1483888144
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/essentials-openapi/default.nix b/pkgs/development/python-modules/essentials-openapi/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    click
> +    essentials
> +    httpx
> +    jinja2
> +    markupsafe
> +    rich
> +    setuptools
> +  ];

```suggestion
    pyyaml
    essentials
    markupsafe
  ];

  passthru.optional-dependencies = {
    full = [ click jinja2 rich httpx ];
  };
```
