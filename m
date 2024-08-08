From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-docker: init at 3.1.1
Date: Thu, 08 Aug 2024 15:54:23 +0000
Message-ID: <331359.rc1709819021@nixpkgs.nixlore.dev>
In-Reply-To: <331359@nixpkgs.nixlore.dev>
References: <331359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331359#discussion_r1709819021
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pycodestyle/default.nix b/pkgs/development/python-modules/pytest-pycodestyle/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-KQEye45r6rkCmKmAMHRIPv5WDhkb74HZ4YEZsUEiKDA=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
