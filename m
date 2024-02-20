From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Tue, 20 Feb 2024 21:14:16 +0000
Message-ID: <289865.rc1496518719@nixpkgs.nixlore.dev>
In-Reply-To: <289865.patch.572f4f511a96@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev> <289865.patch.572f4f511a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#discussion_r1496518719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-notebook/default.nix b/pkgs/development/python-modules/pytest-notebook/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  pythonImportsCheck = [ "pytest_notebook" ];
> +
> +  nativeCheckInputs = [
> +    black
> +    coverage
> +    ipykernel
> +    pytest-cov

```suggestion
    ipykernel
```
or coverage
