From: "consistency123" <consistency123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: 5.4.6 -> 5.6.2
Date: Sat, 01 Jun 2024 03:34:27 +0000
Message-ID: <315740.rc1623136032@nixpkgs.nixlore.dev>
In-Reply-To: <315740.patch.a79ece365972@nixpkgs.nixlore.dev>
References: <315740@nixpkgs.nixlore.dev> <315740.patch.a79ece365972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315740#discussion_r1623136032
X-GitHub-Login: consistency123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/xz/default.nix b/pkgs/tools/compression/xz/default.nix
> @@ -11,14 +11,11 @@
> [...]
>  
>    src = fetchurl {
> -    url = with finalAttrs;
> -      # The original URL has been taken down.
> -      # "https://github.com/tukaani-project/xz/releases/download/v${version}/xz-${version}.tar.bz2";
> -      "mirror://sourceforge/lzmautils/xz-${version}.tar.bz2";
> -    sha256 = "sha256-kThRsnTo4dMXgeyUnxwj6NvPDs9uc6JDbcIXad0+b0k=";
> +    url = with finalAttrs; "https://github.com/tukaani-project/xz/releases/download/v${version}/xz-${version}.tar.xz";

Why is this .tar.xz while the [other pull request](https://github.com/NixOS/nixpkgs/pull/315842) is .tar.bz2?
