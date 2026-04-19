From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netket: init at 3.21.0
Date: Sun, 19 Apr 2026 19:46:58 +0000
Message-ID: <296740.rc3107404028@nixpkgs.nixlore.dev>
In-Reply-To: <296740.patch.4b9ea089ef32@nixpkgs.nixlore.dev>
References: <296740@nixpkgs.nixlore.dev> <296740.patch.4b9ea089ef32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296740#discussion_r3107404028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plum-dispatch/default.nix b/pkgs/development/python-modules/plum-dispatch/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    mypy
> +    pyright
> +    coveralls
> +    ipython
> +    numpy
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
