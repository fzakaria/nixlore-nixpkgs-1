From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubberband: 3.3.0 -> 4.0.0
Date: Mon, 16 Dec 2024 06:11:08 +0000
Message-ID: <361169.rc1886229902@nixpkgs.nixlore.dev>
In-Reply-To: <361169.patch.2eece2f7e06b@nixpkgs.nixlore.dev>
References: <361169@nixpkgs.nixlore.dev> <361169.patch.2eece2f7e06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361169#discussion_r1886229902
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
> @@ -4,11 +4,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "rubberband";
> -  version = "3.3.0";
> +  version = "4.0.0";
>  
>    src = fetchurl {
>      url = "https://breakfastquay.com/files/releases/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://breakfastquay.com/files/releases/rubberband-${version}.tar.bz2";
```
https://github.com/NixOS/nixpkgs/issues/277994
