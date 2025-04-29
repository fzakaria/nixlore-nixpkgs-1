From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.python-coinmarketcap: init at 0.6
Date: Tue, 29 Apr 2025 03:47:05 +0000
Message-ID: <398465.rc2065379942@nixpkgs.nixlore.dev>
In-Reply-To: <398465.patch.564c1c2b218f@nixpkgs.nixlore.dev>
References: <398465@nixpkgs.nixlore.dev> <398465.patch.564c1c2b218f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398465#discussion_r2065379942
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-coinmarketcap/default.nix b/pkgs/development/python-modules/python-coinmarketcap/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pytestCheckHook,
> +  requests,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-coinmarketcap";
> +  version = "0.6";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
`format` is a legacy nixpkgs system
