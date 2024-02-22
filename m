From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/fetchers: document downloadToTemp for fetchurl
Date: Thu, 22 Feb 2024 15:09:13 +0000
Message-ID: <288762.rc1499400814@nixpkgs.nixlore.dev>
In-Reply-To: <288762.patch.18342d0adafd@nixpkgs.nixlore.dev>
References: <288762@nixpkgs.nixlore.dev> <288762.patch.18342d0adafd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288762#discussion_r1499400814
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -80,6 +80,10 @@ stdenv.mkDerivation {
>  
>  The main difference between `fetchurl` and `fetchzip` is in how they store the contents. `fetchurl` will store the unaltered contents of the URL within the Nix store. `fetchzip` on the other hand, will decompress the archive for you, making files and directories directly accessible in the future. `fetchzip` can only be used with archives. Despite the name, `fetchzip` is not limited to .zip files and can also be used with any tarball.
>  
> +Fetchurl parameters:
> +- `downloadToTemp`: defaults to false. If true, saves the source to `$downloadedFile`, to be used in conjunction with `postFetch`...

```suggestion
- `downloadToTemp`: Defaults to `false`. If `true`, saves the source to `$downloadedFile`, to be used in conjunction with `postFetch`
```
