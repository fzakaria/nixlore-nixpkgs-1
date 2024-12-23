From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlto: use strictDeps
Date: Mon, 23 Dec 2024 09:23:10 +0000
Message-ID: <353329.rc1895517469@nixpkgs.nixlore.dev>
In-Reply-To: <353329.rc1873649002@nixpkgs.nixlore.dev>
References: <353329@nixpkgs.nixlore.dev> <353329.rc1873649002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353329#discussion_r1895517469
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
> @@ -48,18 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    nativeBuildInputs = [
>      autoreconfHook
>      makeWrapper
> -    flex
>      getopt
> -  ];
> -
> -  buildInputs = [

It is still set
```
LOCALE_PATH=/nix/store/lbyss088w6gi0ldkij6q1ik40p8ylqzw-glibc-2.40-36-bin/bin/locale
XMLLINT_PATH=/nix/store/wakgci6jbfk0klafr4lycn6b33f4i5f2-libxml2-2.13.5-bin/bin/xmllint
XSLTPROC_PATH=/nix/store/f18phs2dwhpzirdln64ki9k07x4m1cmw-libxslt-1.1.42-bin/bin/xsltproc
```
