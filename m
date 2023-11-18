From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astyle: 3.1 -> 3.4.10
Date: Sat, 18 Nov 2023 08:11:25 +0000
Message-ID: <266927.rc1398128569@nixpkgs.nixlore.dev>
In-Reply-To: <266927.rc1396451699@nixpkgs.nixlore.dev>
References: <266927@nixpkgs.nixlore.dev> <266927.rc1396451699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266927#discussion_r1398128569
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/astyle/default.nix b/pkgs/development/tools/misc/astyle/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "astyle";
> -  version = "3.1";
> +  version = "3.4.10";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/${pname}/${pname}_${version}_linux.tar.gz";
> -    sha256 = "1ms54wcs7hg1bsywqwf2lhdfizgbk7qxc9ghasxk8i99jvwlrk6b";
> +    url = "mirror://sourceforge/project/${pname}/${pname}/${pname}%203.4/${pname}-${version}.tar.bz2";

Thanks! I believe in my initial testing I wasn't able to download it from the short URL, but that was probably because I was still using the old extension...

`lib.majorMinor` will be handy in the future!
