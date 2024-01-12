From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.1.11 -> 0.1.13, python311Packages.python-lsp-ruff: 2.0.1 -> 2.0.2
Date: Fri, 12 Jan 2024 10:16:50 +0000
Message-ID: <280440.rc1450189622@nixpkgs.nixlore.dev>
In-Reply-To: <280440.patch.0b7ff3b06e29@nixpkgs.nixlore.dev>
References: <280440@nixpkgs.nixlore.dev> <280440.patch.0b7ff3b06e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280440#discussion_r1450189622
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-ruff/default.nix b/pkgs/development/python-modules/python-lsp-ruff/default.nix
> @@ -12,14 +12,14 @@
> [...]
>    pyproject = true;
>    disabled = pythonOlder "3.8";
>  
>    src = fetchPypi {
>      inherit version;
>      pname = "python-lsp-ruff";
> -    sha256 = "sha256-sgS0wwFuAaaen9b/vpJrpAsUvE2lehfHVaOB/hSol9k=";
> +    sha256 = "sha256-tKYhkRnXPZF1/9iK6ssNtoWa5y9gYVj9zFUOEFlXyOA=";

```suggestion
    hash = "sha256-tKYhkRnXPZF1/9iK6ssNtoWa5y9gYVj9zFUOEFlXyOA=";
```
