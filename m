From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytask: init at 0.5.1
Date: Sun, 28 Jul 2024 21:58:22 +0000
Message-ID: <321304.rc1694344151@nixpkgs.nixlore.dev>
In-Reply-To: <321304.patch.aef583fa260c@nixpkgs.nixlore.dev>
References: <321304@nixpkgs.nixlore.dev> <321304.patch.aef583fa260c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321304#discussion_r1694344151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    git
> +    deepdiff
> +    nbmake
> +    pexpect
> +    pytest-cov

```suggestion
```
please patch it out that we need that
