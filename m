From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Sat, 31 Aug 2024 22:56:01 +0000
Message-ID: <271597.rc1739930921@nixpkgs.nixlore.dev>
In-Reply-To: <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1739930921
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -206,17 +206,22 @@ build inputs (see "Specifying dependencies"). The following are of special
> [...]
> +* `dependencies ? []`: Aside from propagating dependencies,
>    `buildPythonPackage` also injects code into and wraps executables with the
>    paths included in this list. Items listed in `install_requires` go here.
> +* `optional-dependencies ? { }`: Optional feature flagged dependencies.  Items listed in `extras_requires` go here.
> +
> +Aside from propagating dependencies,
> +  `buildPythonPackage` also injects code into and wraps executables with the
> +  paths included in this list. Items listed in `extras_requires` go here.

That's a duplicate.
```suggestion
```
