From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/meta: make meta.description consistent with contributing document
Date: Wed, 03 Jul 2024 17:15:51 +0000
Message-ID: <324352.rc1664518573@nixpkgs.nixlore.dev>
In-Reply-To: <324352.patch.19bbe0b3eb9c@nixpkgs.nixlore.dev>
References: <324352@nixpkgs.nixlore.dev> <324352.patch.19bbe0b3eb9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324352#discussion_r1664518573
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -22,18 +22,32 @@ Meta-attributes are not passed to the builder of the package. Thus, a change to
>  
>  ## Standard meta-attributes {#sec-standard-meta-attributes}
>  
> +If the package is to submitted to Nixpkgs, also check out
> +[requirements of meta attributes](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes)
> +in the contributing documentation.

The current wording sounds a bit off to my ear, I could be wrong, yet this sounds more correct to me:
```suggestion
If the package is to be submitted to Nixpkgs, please check out the
[requirements for meta attributes](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes)
in the contributing documentation.
```
