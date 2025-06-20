From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-coveragepy-result: init at 0.0.8
Date: Fri, 20 Jun 2025 17:31:36 +0000
Message-ID: <411173.rc2159426396@nixpkgs.nixlore.dev>
In-Reply-To: <411173.patch.8fe75e4949b7@nixpkgs.nixlore.dev>
References: <411173@nixpkgs.nixlore.dev> <411173.patch.8fe75e4949b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411173#discussion_r2159426396
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-coveragepy-result/default.nix b/pkgs/development/python-modules/colcon-coveragepy-result/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  dependencies = [
> +    colcon
> +    coverage
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
https://github.com/NixOS/nixpkgs/pull/414551
