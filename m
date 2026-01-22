From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Thu, 22 Jan 2026 15:14:04 +0000
Message-ID: <387158.rc2717343257@nixpkgs.nixlore.dev>
In-Reply-To: <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2717343257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
> @@ -3,39 +3,200 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> +# NOTE: For more details on building fre:ac for Linux & MacOS visit the following URLs:
> +#   https://github.com/enzo1982/freac/blob/master/.github/workflows/tools/build-appimage
> +#   https://github.com/enzo1982/freac/blob/master/.github/workflows/tools/build-macos
> +#   https://github.com/enzo1982/freac/blob/master/tools/build-codecs
> +
> +# TODO: Add freac_latest to to make continuous build version available

```suggestion
```
we only really want to package stable releases unless there is a compelling reason.
