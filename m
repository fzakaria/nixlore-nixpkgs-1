From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cherrypy-cors: init at 1.7.0
Date: Sun, 29 Oct 2023 17:03:25 +0000
Message-ID: <263671.rc1375474263@nixpkgs.nixlore.dev>
In-Reply-To: <263671.patch.9f3a78c8f218@nixpkgs.nixlore.dev>
References: <263671@nixpkgs.nixlore.dev> <263671.patch.9f3a78c8f218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263671#discussion_r1375474263
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cherrypy-cors/default.nix b/pkgs/development/python-modules/cherrypy-cors/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, setuptools
> +, httpagentparser
> +, cherrypy
> +}:
> +buildPythonPackage rec {
> +  pname = "cherrypy-cors";
> +  version = "1.7.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
Could you please use `pyproject = true` instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
