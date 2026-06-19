From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre2: 10.46 -> 10.47
Date: Fri, 19 Jun 2026 08:51:33 +0000
Message-ID: <379618.rc3441339585@nixpkgs.nixlore.dev>
In-Reply-To: <379618.patch.c8a26dcb33a0@nixpkgs.nixlore.dev>
References: <379618@nixpkgs.nixlore.dev> <379618.patch.c8a26dcb33a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379618#discussion_r3441339585
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
> @@ -10,11 +10,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "pcre2";
> -  version = "10.46";
> +  version = "10.47";
>  
>    src = fetchurl {
>      url = "https://github.com/PhilipHazel/pcre2/releases/download/pcre2-${version}/pcre2-${version}.tar.bz2";

i think the url here should be update
```suggestion
    url = "https://github.com/PCRE2Project/pcre2/releases/download/pcre2-${version}/pcre2-${version}.tar.bz2";
```
