From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mayim: init at 1.1.0
Date: Thu, 14 Dec 2023 14:27:32 +0000
Message-ID: <274138.rc1426791544@nixpkgs.nixlore.dev>
In-Reply-To: <274138.patch.245ec77ccf1b@nixpkgs.nixlore.dev>
References: <274138@nixpkgs.nixlore.dev> <274138.patch.245ec77ccf1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274138#discussion_r1426791544
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mayim/default.nix b/pkgs/development/python-modules/mayim/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mayim";
> +  version = "1.1.0";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
Could you please use a parameter, `pyproject`, instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
