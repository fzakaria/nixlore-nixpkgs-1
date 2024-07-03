From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Wed, 03 Jul 2024 17:10:22 +0000
Message-ID: <324124.rc1664509983@nixpkgs.nixlore.dev>
In-Reply-To: <324124.patch.744988756530@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev> <324124.patch.744988756530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#discussion_r1664509983
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1936,9 +1938,9 @@ Both are also exported in `nix-shell`.
> [...]
>  Source distributions (`sdist`) often include test files, but not always.
>  
> -The best practice today is to pass a test hook (e.g. pytestCheckHook, unittestCheckHook) into nativeCheckInputs.
> -This will reconfigure the checkPhase to make use of that particular test framework.
> -Occasionally packages don't make use of a common test framework, which may then require a custom checkPhase.
> +The best practice today is to pass a test hook (e.g. pytestCheckHook, unittestCheckHook) into nativeInstallCheckInputs.
> +This will reconfigure the installCheckPhase to make use of that particular test framework.
> +Occasionally packages don't make use of a common test framework, which may then require a custom installCheckPhase.

Minor formatting and linking suggestions:
```suggestion
The best practice today is to pass a test hook (e.g. `pytestCheckHook`, `unittestCheckHook`) into [`nativeInstallCheckInputs`](#var-stdenv-nativeInstallCheckInputs).
This will reconfigure the `installCheckPhase` to make use of that particular test framework.
Occasionally packages don't make use of a common test framework, which may then require a custom `installCheckPhase`.
```
