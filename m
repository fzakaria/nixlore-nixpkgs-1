From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wavebox: 10.124.17-2 -> 10.127.10-2
Date: Wed, 10 Jul 2024 12:32:54 +0000
Message-ID: <324822.rc1672182313@nixpkgs.nixlore.dev>
In-Reply-To: <324822.patch.f6e2d3bece3d@nixpkgs.nixlore.dev>
References: <324822@nixpkgs.nixlore.dev> <324822.patch.f6e2d3bece3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324822#discussion_r1672182313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -1,94 +1,153 @@
> [...]
> +
> +# Additional dependencies according to other distros.
> +## Ubuntu
> +, liberation_ttf, curl, util-linux, xdg-utils, wget
> +## Arch Linux.
> +, flac, harfbuzz, icu, libpng, libopus, snappy, speechd
> +## Gentoo
> +, bzip2, libcap

```suggestion
, liberation_ttf, curl, util-linux, xdg-utils, wget
, flac, harfbuzz, icu, libpng, libopus, snappy, speechd
, bzip2, libcap
```
If we are not going to link the decision or the reasons why the other distros added those, then we might as well omit them.
