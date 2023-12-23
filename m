From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: update the appimageTools section content and examples
Date: Sat, 23 Dec 2023 10:32:50 +0000
Message-ID: <276029.rc1435561880@nixpkgs.nixlore.dev>
In-Reply-To: <276029.patch.d962ecb3dc67@nixpkgs.nixlore.dev>
References: <276029@nixpkgs.nixlore.dev> <276029.patch.d962ecb3dc67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276029#discussion_r1435561880
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/appimagetools.section.md b/doc/build-helpers/images/appimagetools.section.md
> @@ -1,48 +1,167 @@
> [...]
> +It will eventually call into [`buildFHSEnv`](#sec-fhs-environments), and any extra attributes in the argument to `wrapType2` will be passed through to it.
> +This means that you can pass the `extraInstallCommands` attribute, for example, and it will have the same effect as described in [`buildFHSEnv`](#sec-fhs-environments).
>  
> -- Type 1 images are ISO 9660 files that are also ELF executables.
> -- Type 2 images are ELF executables with an appended filesystem.
> +::: {.note}
> +In the past, `appimageTools` provided both `wrapType1` and `wrapType2`, to be used depending on the type of AppImage that was being wrapped.
> +However, since [early 2020](https://github.com/NixOS/nixpkgs/pull/81833) those were unified, meaning that both `wrapType1` and `wrapType2` have the same behaviour now.

```suggestion
However, [those were unified early 2020](https://github.com/NixOS/nixpkgs/pull/81833), meaning that both `wrapType1` and `wrapType2` have the same behaviour now.
```

Link texts should be self-contained. The suggestion is not great but it makes a bit more sense without context than before.
