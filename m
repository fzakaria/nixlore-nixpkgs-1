From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.arm-preprocessing: init at 0.2.0
Date: Mon, 24 Jun 2024 22:08:41 +0000
Message-ID: <289823.rc1651696438@nixpkgs.nixlore.dev>
In-Reply-To: <289823.patch.9a51fe0516ea@nixpkgs.nixlore.dev>
References: <289823@nixpkgs.nixlore.dev> <289823.patch.9a51fe0516ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289823#discussion_r1651696438
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arm-preprocessing/default.nix b/pkgs/development/python-modules/arm-preprocessing/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, pythonOlder
> +, scikit-learn
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "arm-preprocessing";
> +  version = "0.2.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
