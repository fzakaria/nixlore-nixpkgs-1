From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.qiskit*: update qiskit and remove deprecated packages
Date: Tue, 25 Nov 2025 12:24:13 +0000
Message-ID: <357208.rc2559805361@nixpkgs.nixlore.dev>
In-Reply-To: <357208.patch.cf8099f71fd4@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev> <357208.patch.cf8099f71fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208#discussion_r2559805361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -3,154 +3,85 @@
> [...]
>  buildPythonPackage rec {
>    pname = "qiskit-aer";
> -  version = "0.17.1";
> +  version = "0.17.2";
>    format = "pyproject";
>  
> -  disabled = pythonOlder "3.6";
> +  disabled = pythonOlder "3.7";

```suggestion
```
we don't have that python version anyhow
