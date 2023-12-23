From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: update the appimageTools section content and examples
Date: Sat, 23 Dec 2023 10:33:34 +0000
Message-ID: <276029.rc1435562181@nixpkgs.nixlore.dev>
In-Reply-To: <276029.patch.d962ecb3dc67@nixpkgs.nixlore.dev>
References: <276029@nixpkgs.nixlore.dev> <276029.patch.d962ecb3dc67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276029#discussion_r1435562181
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/appimagetools.section.md b/doc/build-helpers/images/appimagetools.section.md
> @@ -1,48 +1,167 @@
> [...]
> +
> +Use `extract` if you need to extract the contents of an AppImage.
> +This is usually used in Nixpkgs to install extra files in addition to [wrapping](#ssec-pkgs-appimageTools-wrapping) the AppImage.
> +`extract` expects an argument with the `src` attribute, and either a `name` attribute or `pname` and `version` attributes.
> +
> +::: {.note}
> +In the past, `appimageTools` provided both `extractType1` and `extractType2`, to be used depending on the type of AppImage that was being extracted.
> +However, since [early 2020](https://github.com/NixOS/nixpkgs/pull/81572) those were unified, meaning that both `extractType1` and `extractType2` have the same behaviour as `extract` now.

```suggestion
However, [those were unified early 2020](https://github.com/NixOS/nixpkgs/pull/81572), meaning that both `extractType1` and `extractType2` have the same behaviour as `extract` now.
```
