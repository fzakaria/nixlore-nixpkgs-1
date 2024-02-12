From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neoteroi-mkdocs: init at 1.0.4
Date: Mon, 12 Feb 2024 16:20:41 +0000
Message-ID: <285561.rc1486438352@nixpkgs.nixlore.dev>
In-Reply-To: <285561.patch.7782d26fb9aa@nixpkgs.nixlore.dev>
References: <285561@nixpkgs.nixlore.dev> <285561.patch.7782d26fb9aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285561#discussion_r1486438352
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/essentials-openapi/default.nix b/pkgs/development/python-modules/essentials-openapi/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "essentials-openapi";
> +  version = "1.0.7";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Neoteroi";
> +    repo = pname;

```suggestion
    repo = "essentials-openapi";
```
https://github.com/NixOS/nixpkgs/issues/277994
