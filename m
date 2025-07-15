From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Tue, 15 Jul 2025 21:03:13 +0000
Message-ID: <425191.rc2208674137@nixpkgs.nixlore.dev>
In-Reply-To: <425191.patch.5bf25dffb601@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev> <425191.patch.5bf25dffb601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#discussion_r2208674137
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -47,6 +47,10 @@
> 
> +- `buildPythonPackage` and `buildPythonApplication` now sets `enabledTestPaths = [ "." ]` by default if not specified otherwise.
> +
> +  When running install checks with `pytestCheckHook`, such default value resembles `pytest`'s default behaviour of discovering tests in the current working directory. This change makes overriding `enabledTestPaths` easier by making `enabledTestPaths` always specified as a non-empty list.

Nit: docs should be [one sentence per line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line), unless that affects how the text is rendered.


```suggestion
  When running install checks with `pytestCheckHook`, such default value resembles `pytest`'s default behaviour of discovering tests in the current working directory.
  This change makes overriding `enabledTestPaths` easier by making `enabledTestPaths` always specified as a non-empty list.
```
