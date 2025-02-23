From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlsec: reformat and fix test
Date: Sun, 23 Feb 2025 16:11:47 +0000
Message-ID: <384534.rc1966825580@nixpkgs.nixlore.dev>
In-Reply-To: <384534.patch.ffbe04dd2ddd@nixpkgs.nixlore.dev>
References: <384534@nixpkgs.nixlore.dev> <384534.patch.ffbe04dd2ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384534#discussion_r1966825580
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlsec/package.nix b/pkgs/by-name/xm/xmlsec/package.nix
> @@ -1,13 +1,26 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "xmlsec";
>    version = "1.3.7";
>  
>    src = fetchurl {
> -    url = "https://www.aleksey.com/xmlsec/download/xmlsec1-${version}.tar.gz";
> +    url = "https://www.aleksey.com/xmlsec/download/xmlsec1-${finalAttrs.version}.tar.gz";
>      sha256 = "sha256-2C6TtpuKogWmFrYpF6JpMiv2Oj6q+zd1AU5hdSsgE+o=";

```suggestion
    hash = "sha256-2C6TtpuKogWmFrYpF6JpMiv2Oj6q+zd1AU5hdSsgE+o=";
```
