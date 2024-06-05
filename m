From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: patch conventions
Date: Wed, 05 Jun 2024 20:46:11 +0000
Message-ID: <317314.rc1628412287@nixpkgs.nixlore.dev>
In-Reply-To: <317314.patch.cbfd7ee39550@nixpkgs.nixlore.dev>
References: <317314@nixpkgs.nixlore.dev> <317314.patch.cbfd7ee39550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317314#discussion_r1628412287
X-GitHub-Login: SuperSandro2000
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

```suggestion
Sometimes, changes are needed to the source to allow building a derivation in nixpkgs, or to get earlier access to an upstream fix or improvement.
When using the `patches` parameter to `mkDerivation`, make sure the patch name clearly describes the reason for the patch, or add a comment.
```
