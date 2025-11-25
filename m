From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.qiskit*: update qiskit and remove deprecated packages
Date: Tue, 25 Nov 2025 12:24:21 +0000
Message-ID: <357208.rc2559805725@nixpkgs.nixlore.dev>
In-Reply-To: <357208.patch.cf8099f71fd4@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev> <357208.patch.cf8099f71fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208#discussion_r2559805725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -3,154 +3,85 @@
> [...]
> +  python-dateutil,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "qiskit-aer";
> -  version = "0.17.1";
> +  version = "0.17.2";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
