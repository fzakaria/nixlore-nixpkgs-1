From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gaphor: 2.8.2 -> 2.23.2
Date: Thu, 22 Feb 2024 19:48:06 +0000
Message-ID: <283526.rc1499854246@nixpkgs.nixlore.dev>
In-Reply-To: <283526.patch.819da7de92a2@nixpkgs.nixlore.dev>
References: <283526@nixpkgs.nixlore.dev> <283526.patch.819da7de92a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283526#discussion_r1499854246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-archon/default.nix b/pkgs/development/python-modules/pytest-archon/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, pytest
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage {
> +  pname = "pytest-archon";
> +  # According to Pypi, it is 0.0.6
> +  # Using the recommended naming, I get Invalid version: '0.0.6-unstable-2023-12-18'

```suggestion
```
