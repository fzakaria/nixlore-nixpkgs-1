From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: update the appimageTools section content and examples
Date: Sat, 23 Dec 2023 10:29:54 +0000
Message-ID: <276029.rc1435560980@nixpkgs.nixlore.dev>
In-Reply-To: <276029.patch.d962ecb3dc67@nixpkgs.nixlore.dev>
References: <276029@nixpkgs.nixlore.dev> <276029.patch.d962ecb3dc67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276029#discussion_r1435560980
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/appimagetools.section.md b/doc/build-helpers/images/appimagetools.section.md
> @@ -1,48 +1,167 @@
>  # pkgs.appimageTools {#sec-pkgs-appimageTools}
>  
> -`pkgs.appimageTools` is a set of functions for extracting and wrapping [AppImage](https://appimage.org/) files. They are meant to be used if traditional packaging from source is infeasible, or it would take too long. To quickly run an AppImage file, `pkgs.appimage-run` can be used as well.
> +`pkgs.appimageTools` is a set of functions for extracting and wrapping [AppImage](https://appimage.org/) files.
> +They are meant to be used if traditional packaging from source is infeasible, or it would take too long.

```suggestion
They are meant to be used if traditional packaging from source is infeasible, or if it would take too long.
```
