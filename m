From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: patch conventions
Date: Wed, 05 Jun 2024 21:06:09 +0000
Message-ID: <317314.rc1628437460@nixpkgs.nixlore.dev>
In-Reply-To: <317314.rc1628412569@nixpkgs.nixlore.dev>
References: <317314@nixpkgs.nixlore.dev> <317314.rc1628412569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317314#discussion_r1628437460
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -459,7 +459,9 @@ Examples going from bad to best practices:
>  
>  ## Patches
>  
> -Patches available online should be retrieved using `fetchpatch`.
> +Sometimes, changes are needed to the source to allow building a derivation in nixpkgs, or to get earlier access to an upstream fix or improvement. When using the `patches` parameter to `mkDerivation`, make sure the patch name clearly describes the reason for the patch, or add a comment.
> +
> +Patches already merged upstream or published elsewhere should be retrieved using `fetchpatch`.

Thanks for your suggestions! I have merged the others but not this one, as I don't think it makes sense to `fetchpatch` patches that have been reviewed but not merged: they might still get rebased/squashed and thus disappear.
