From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-migrate: init at 0.1.1
Date: Fri, 13 Mar 2026 03:40:53 +0000
Message-ID: <387698.rc2928853788@nixpkgs.nixlore.dev>
In-Reply-To: <387698.patch.f7cb58ecd72c@nixpkgs.nixlore.dev>
References: <387698@nixpkgs.nixlore.dev> <387698.patch.f7cb58ecd72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387698#discussion_r2928853788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pytestCheckHook,
> +}:
> +buildPythonPackage rec {
> +  pname = "poetry-plugin-migrate";
> +  version = "0.1.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";

```suggestion
```
