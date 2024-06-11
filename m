From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add stdenv passthru chapter
Date: Tue, 11 Jun 2024 06:49:15 +0000
Message-ID: <315909.rc1634291882@nixpkgs.nixlore.dev>
In-Reply-To: <315909.patch.ff28f01f77ad@nixpkgs.nixlore.dev>
References: <315909@nixpkgs.nixlore.dev> <315909.patch.ff28f01f77ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315909#discussion_r1634291882
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -365,7 +365,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
>    _Default value:_ `{}`.
>  
>  `passthru` (Attribute Set; _optional_)
> -: Specifies any extra [passthru](#var-stdenv-passthru) attributes for the derivation returned by `fetchurl`.
> +: Specifies any extra [passthru](#chap-passthru) attributes for the derivation returned by `fetchurl`.
>    Note that `fetchurl` defines [passthru attributes of its own](#ssec-pkgs-fetchers-fetchurl-passthru-outputs).

```suggestion
  Note that `fetchurl` defines [`passthru` attributes of its own](#ssec-pkgs-fetchers-fetchurl-passthru-outputs).
```
