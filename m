From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pdoc: 14.1.0 -> 14.2.0
Date: Tue, 19 Dec 2023 18:42:33 +0000
Message-ID: <274521.rc1431806463@nixpkgs.nixlore.dev>
In-Reply-To: <274521.patch.628e3e2921e4@nixpkgs.nixlore.dev>
References: <274521@nixpkgs.nixlore.dev> <274521.patch.628e3e2921e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274521#discussion_r1431806463
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc-pyo3-sample-library/default.nix b/pkgs/development/python-modules/pdoc-pyo3-sample-library/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pdoc_pyo3_sample_library";
> +  version = "1.0.11";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
    pname = "pdoc_pyo3_sample_library";
    inherit version;
```
