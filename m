From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] `devShellTools`: add environment functions
Date: Fri, 19 Jul 2024 00:02:49 +0000
Message-ID: <324789.rc1683617371@nixpkgs.nixlore.dev>
In-Reply-To: <324789.patch.7237aa700f6b@nixpkgs.nixlore.dev>
References: <324789@nixpkgs.nixlore.dev> <324789.patch.7237aa700f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324789#discussion_r1683617371
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/dev-shell-tools.chapter.md b/doc/build-helpers/dev-shell-tools.chapter.md
> @@ -27,3 +27,47 @@ devShellTools.valueToString (builtins.toFile "foo" "bar")
> [...]
>  ```
> +
> +:::
> +
> +## `devShellTools.unstructuredDerivationInputEnv` {#sec-devShellTools-unstructuredDerivationInputEnv}
> +
> +Convert a set of derivation attributes (as would be passed to [`derivation`]) to a set of environment variables that can be used in a shell script.
> +This function does not support `__structuredAttrs`.

```suggestion
This function does not support `__structuredAttrs` (but does support `passAsFile`).
```
