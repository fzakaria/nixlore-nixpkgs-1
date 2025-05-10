From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.setuptoolsBuildHook:_deprecate_?= =?utf-8?q?=F0=9F=91=8B?=
Date: Sat, 10 May 2025 07:34:03 +0000
Message-ID: <405745.rc2082999244@nixpkgs.nixlore.dev>
In-Reply-To: <405745.patch.bfa44617681d@nixpkgs.nixlore.dev>
References: <405745@nixpkgs.nixlore.dev> <405745.patch.bfa44617681d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405745#discussion_r2082999244
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -566,7 +566,7 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
>  - `pythonRelaxDepsHook` will relax Python dependencies restrictions for the package.
>    See [example usage](#using-pythonrelaxdepshook).
>  - `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
> -- `setuptoolsBuildHook` to build a wheel using `setuptools`.
> +- `setuptoolsBuildHook` executes`setup.py` directly, which is deprecated. Use the pypaBuildHook instead.

```suggestion
- `setuptoolsBuildHook` executes`setup.py` directly, which is deprecated. Use the `pypaBuildHook` instead.
```
