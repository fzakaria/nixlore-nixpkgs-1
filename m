From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.relaxBuildSystemRequiresHook: init
Date: Mon, 09 Sep 2024 06:31:34 +0000
Message-ID: <331315.rc1749639962@nixpkgs.nixlore.dev>
In-Reply-To: <331315.patch.0367f20f4831@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev> <331315.patch.0367f20f4831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315#discussion_r1749639962
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -489,6 +489,7 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
>  - `pythonRelaxDepsHook` will relax Python dependencies restrictions for the package.
>    See [example usage](#using-pythonrelaxdepshook).
>  - `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
> +- `relaxBuildSystemRequiresHook` to relax build-system restrictions defined in PEP518 for the package.

Hmm most people are not familiar with the different PEPs, so how about:

```suggestion
- `relaxBuildSystemRequiresHook` to relax build-system restrictions defined in projects' `pyproject.toml`.
```
