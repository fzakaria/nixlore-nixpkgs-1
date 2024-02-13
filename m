From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neoteroi-mkdocs: init at 1.0.4
Date: Tue, 13 Feb 2024 20:24:48 +0000
Message-ID: <285561.rc1488532325@nixpkgs.nixlore.dev>
In-Reply-To: <285561.patch.7782d26fb9aa@nixpkgs.nixlore.dev>
References: <285561@nixpkgs.nixlore.dev> <285561.patch.7782d26fb9aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285561#discussion_r1488532325
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/essentials-openapi/default.nix b/pkgs/development/python-modules/essentials-openapi/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    flask
> +    httpx
> +    pydantic
> +    pytestCheckHook
> +    rich
> +    setuptools

```suggestion
```
According to https://github.com/Neoteroi/essentials-openapi/blob/4ffc7b1921835a22a386494c0acb4f4390f5f1a4/tests/common.py#L18, `pkg_resources` is only needed for Python 3.8.
