From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: add section about replaced/stubbed/avoided packages
Date: Thu, 19 Sep 2024 23:55:23 +0000
Message-ID: <336775.rc1767714644@nixpkgs.nixlore.dev>
In-Reply-To: <336775.patch.7af1facfb9b7@nixpkgs.nixlore.dev>
References: <336775@nixpkgs.nixlore.dev> <336775.patch.7af1facfb9b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336775#discussion_r1767714644
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2021,9 +2021,22 @@ The following rules are desired to be respected:
>    and using a `-` as delimiter.
>  * Attribute names in `python-packages.nix` should be sorted alphanumerically to
>    avoid merge conflicts and ease locating attributes.
> +* The list of [dependencies to avoid or replace](#python-dependencies-avoid-replace) is respected.
>  
>  This list is useful for reviewers as well as for self-checking when submitting packages.
>  
> +## Dependencies to avoid or replace {#python-dependencies-avoid-replace}

To scope it within nixpkgs contributions, rather than for example downstream usage like ad-hoc shells
```suggestion
### Dependencies to avoid or replace {#python-dependencies-avoid-replace}
```
