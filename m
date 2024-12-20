From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] epsonscan2: 6.7.63.0 -> 6.7.70.0
Date: Fri, 20 Dec 2024 17:43:09 +0000
Message-ID: <365687.rc1894217665@nixpkgs.nixlore.dev>
In-Reply-To: <365687.patch.2d56a18c3ee4@nixpkgs.nixlore.dev>
References: <365687@nixpkgs.nixlore.dev> <365687.patch.2d56a18c3ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365687#discussion_r1894217665
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epsonscan2/default.nix b/pkgs/misc/drivers/epsonscan2/default.nix
> @@ -55,26 +55,29 @@ stdenv.mkDerivation {
>  
>    patches = [
>      ./build.patch
> +    ./gcc14.patch
>      (fetchpatch {
> -      url = "https://github.com/flathub/net.epson.epsonscan2/raw/master/patches/epsonscan2-crash.patch";
> -      hash = "sha256-srMxlFfnZuJ3ed5veFcJIiZuW27F/3xOS0yr4ywn4FI=";
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/0002-Fix-crash.patch?h=epsonscan2";

```suggestion
      url = "https://aur.archlinux.org/cgit/aur.git/plain/0002-Fix-crash.patch?h=epsonscan2&id=6e422c487f5f3b135df554fde65ab57bc6377159";
```
Same for other URLs, to ensure the content doesn't change.
