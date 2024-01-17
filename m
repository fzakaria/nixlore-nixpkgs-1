From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.xml2: fix build with newer libxml2
Date: Wed, 17 Jan 2024 21:51:03 +0000
Message-ID: <281010.rc1456526256@nixpkgs.nixlore.dev>
In-Reply-To: <281010.patch.72febd41954c@nixpkgs.nixlore.dev>
References: <281010@nixpkgs.nixlore.dev> <281010.patch.72febd41954c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281010#discussion_r1456526256
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -955,6 +955,13 @@ let
>      });
>  
>      xml2 = old.xml2.overrideAttrs (attrs: {
> +      patches = [
> +        (fetchpatch2 {

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#reviewing-contributions

please add a comment to the patch
