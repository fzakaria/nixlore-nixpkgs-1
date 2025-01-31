From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Fri, 31 Jan 2025 23:59:28 +0000
Message-ID: <376129.rc1938105540@nixpkgs.nixlore.dev>
In-Reply-To: <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938105540
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  numpy,
> +  torchvision,
> +  pytest-timeout,
> +  cython_0,
> +  scikit-learn,
> +  pytestCheckHook,
> +  # meta
> +  lib,

```suggestion
  lib,
  callPackage,
  buildPythonPackage,
  fetchFromGitHub,
  
  # build-system
  setuptools,

  # dependencies
  typing-extensions,

  # tests
  numpy,
  pytestCheckHook,
  pytest-timeout,
  scikit-learn,
  torchvision,
```
