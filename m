From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages312.colcon-mixin: init at 0.2.3
Date: Tue, 29 Apr 2025 03:50:40 +0000
Message-ID: <398416.rc2065383771@nixpkgs.nixlore.dev>
In-Reply-To: <398416.patch.7c0b1033a3c7@nixpkgs.nixlore.dev>
References: <398416@nixpkgs.nixlore.dev> <398416.patch.7c0b1033a3c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398416#discussion_r2065383771
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-mixin/default.nix b/pkgs/development/python-modules/colcon-mixin/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    colcon
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest

```suggestion
```
`pytest` is provided by `pytestCheckHook`
