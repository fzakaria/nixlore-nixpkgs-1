From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-wavedrom: init at 3.0.4
Date: Tue, 31 Oct 2023 07:29:08 +0000
Message-ID: <264321.rc1377157401@nixpkgs.nixlore.dev>
In-Reply-To: <264321.patch.3d65cbd816d7@nixpkgs.nixlore.dev>
References: <264321@nixpkgs.nixlore.dev> <264321.patch.3d65cbd816d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264321#discussion_r1377157401
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix b/pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, xcffib
> +, cairosvg
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinxcontrib-wavedrom";
> +  version = "3.0.4";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
We have a new parameter for pyproject.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
