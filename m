From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zephyr-test-management: init at 0.2.1
Date: Mon, 09 Dec 2024 23:39:38 +0000
Message-ID: <363689.rc1876914323@nixpkgs.nixlore.dev>
In-Reply-To: <363689.patch.29d54e56a49d@nixpkgs.nixlore.dev>
References: <363689@nixpkgs.nixlore.dev> <363689.patch.29d54e56a49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363689#discussion_r1876914323
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zephyr-test-management/default.nix b/pkgs/development/python-modules/zephyr-test-management/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  requests,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "zephyr-test-management";
> +  version = "0.2.1";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
https://github.com/NixOS/nixpkgs/issues/253154
