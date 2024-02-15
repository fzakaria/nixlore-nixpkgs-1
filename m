From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] links2: fix darwin build
Date: Thu, 15 Feb 2024 19:47:06 +0000
Message-ID: <288767.rc1491557739@nixpkgs.nixlore.dev>
In-Reply-To: <288767.rc1491451666@nixpkgs.nixlore.dev>
References: <288767@nixpkgs.nixlore.dev> <288767.rc1491451666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288767#discussion_r1491557739
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/links2/default.nix b/pkgs/applications/networking/browsers/links2/default.nix
> @@ -1,23 +1,23 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    version = "2.29";
>    pname = "links2";
>  
>    src = fetchurl {
> -    url = "${meta.homepage}/download/links-${version}.tar.bz2";
> -    sha256 = "sha256-IqqWwLOOGm+PftnXpBZ6R/w3JGCXdZ72BZ7Pj56teZg=";
> +    url = "${finalAttrs.meta.homepage}/download/links-${finalAttrs.version}.tar.bz2";

feel free to make PR now, me or @SuperSandro2000 happy to have a look at it
