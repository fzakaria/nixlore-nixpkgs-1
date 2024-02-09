From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neoteroi-mkdocs: init at 1.0.4
Date: Fri, 09 Feb 2024 05:51:14 +0000
Message-ID: <285561.rc1483890119@nixpkgs.nixlore.dev>
In-Reply-To: <285561@nixpkgs.nixlore.dev>
References: <285561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285561#discussion_r1483890119
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-plugins/default.nix b/pkgs/development/python-modules/mkdocs-plugins/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    jinja2
> +    httpx
> +    mkdocs
> +    rich
> +  ];
> +
> +  disabledTests = [
> +    "test_contribs" # checks against it's own git repository

```suggestion
    "test_contribs" # checks against its own git repository
```
