From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.runstats: init at 2.0.0
Date: Fri, 10 Jan 2025 16:42:04 +0000
Message-ID: <371277.rc1910644089@nixpkgs.nixlore.dev>
In-Reply-To: <371277.patch.4a6bc638b034@nixpkgs.nixlore.dev>
References: <371277@nixpkgs.nixlore.dev> <371277.patch.4a6bc638b034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371277#discussion_r1910644089
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/runstats/default.nix b/pkgs/development/python-modules/runstats/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pytestCheckHook,
> +  pytest-cov-stub,
> +  pytest-xdist,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "runstats";
> +  version = "2.0.0";

It's recommended that this is set (see [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters)):

```suggestion
  version = "2.0.0";
  pyproject = true;
```
