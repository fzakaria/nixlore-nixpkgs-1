From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.relaxBuildSystemRequiresHook: init
Date: Mon, 09 Sep 2024 06:38:45 +0000
Message-ID: <331315.rc1749647454@nixpkgs.nixlore.dev>
In-Reply-To: <331315.patch.0367f20f4831@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev> <331315.patch.0367f20f4831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315#discussion_r1749647454
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2008,7 +2054,8 @@ The following rules are desired to be respected:
>  * Only unversioned attributes (e.g. `pydantic`, but not `pypdantic_1`) can be included in `dependencies`,
>    since due to `PYTHONPATH` limitations we can only ever support a single version for libraries
>    without running into duplicate module name conflicts.
> -* The version restrictions of `dependencies` can be relaxed by [`pythonRelaxDepsHook`](#using-pythonrelaxdepshook).
> +* The version restrictions of `dependencies` can be relaxed by [`pythonRelaxDepsHook`](#using-pythonrelaxdepshook)
> +  and of `build-system` can be relaxed by [`relaxBuildSystemRequiresHook`](#using-relaxbuildsystemrequireshook).

```suggestion
  and of `build-system` can be relaxed by [`pythonRelaxBuildDepsHook`](#using-pythonRelaxBuildDepsHook).
```
