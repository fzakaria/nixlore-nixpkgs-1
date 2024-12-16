From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: avoid ac_cv_av_copy check to fix cross building
Date: Mon, 16 Dec 2024 06:21:24 +0000
Message-ID: <357235.rc1886238188@nixpkgs.nixlore.dev>
In-Reply-To: <357235.patch.7322145b0341@nixpkgs.nixlore.dev>
References: <357235@nixpkgs.nixlore.dev> <357235.patch.7322145b0341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357235#discussion_r1886238188
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matio/package.nix b/pkgs/by-name/ma/matio/package.nix
> @@ -1,18 +1,52 @@
> [...]
> +}:
>  stdenv.mkDerivation rec {
>    pname = "matio";
>    version = "1.5.27";
>    src = fetchurl {
> -    url = "mirror://sourceforge/matio/${pname}-${version}.tar.gz";
> +    url = "mirror://sourceforge/matio/matio-${version}.tar.gz";
>      sha256 = "sha256-CmqgCxjEUStjqNJ5BrB5yMbtQdSyhE96SuWY4Y0i07M=";

```suggestion
    hash = "sha256-CmqgCxjEUStjqNJ5BrB5yMbtQdSyhE96SuWY4Y0i07M=";
```
