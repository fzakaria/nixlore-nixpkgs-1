From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-tabnet: init at 4.1.0
Date: Sat, 21 Jun 2025 22:54:51 +0000
Message-ID: <418462.rc2160174028@nixpkgs.nixlore.dev>
In-Reply-To: <418462.patch.91b9ffb05235@nixpkgs.nixlore.dev>
References: <418462@nixpkgs.nixlore.dev> <418462.patch.91b9ffb05235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418462#discussion_r2160174028
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-tabnet/default.nix b/pkgs/development/python-modules/pytorch-tabnet/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  tqdm,
> +  typing-extensions,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pytorch-tabnet";
> +  version = "4.1.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
