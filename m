From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pre-commit-po-hooks: init at 1.7.3
Date: Fri, 01 Nov 2024 11:55:31 +0000
Message-ID: <295568.rc1825738792@nixpkgs.nixlore.dev>
In-Reply-To: <295568.patch.b9fe3c3e1f3d@nixpkgs.nixlore.dev>
References: <295568@nixpkgs.nixlore.dev> <295568.patch.b9fe3c3e1f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295568#discussion_r1825738792
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit-po-hooks/default.nix b/pkgs/development/python-modules/pre-commit-po-hooks/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, setuptools
> +}:
> +buildPythonPackage rec {
> +  pname = "pre-commit-po-hooks";
> +  version = "1.7.3";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.6";

```suggestion
```
We don't have that old Python versions in nixpkgs.
