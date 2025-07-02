From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: add explicit format attribute for Python packages
Date: Wed, 02 Jul 2025 06:20:18 +0000
Message-ID: <421660.rc2179212842@nixpkgs.nixlore.dev>
In-Reply-To: <421660.patch.d2e9be2b0766@nixpkgs.nixlore.dev>
References: <421660@nixpkgs.nixlore.dev> <421660.patch.d2e9be2b0766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421660#discussion_r2179212842
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -61,6 +61,10 @@
>  - `reaction` has been updated to version 2, which includes some breaking changes.
>    For more information, [check the release article](https://blog.ppom.me/en-reaction-v2).
>  
> +- The `buildPythonPackage` and `buildPythonApplication` functions now require
> +  an explicit `format` attribute. Previously the default format used setuptools
> +  and called `setup.py` from the source tree, which is deprecated.
> +  he modern alternative is to configure `pyproject = true` with `build-system = [ setuptools ]`.

```suggestion
  The modern alternative is to configure `pyproject = true` with `build-system = [ setuptools ]`.
```
Missed a typo
