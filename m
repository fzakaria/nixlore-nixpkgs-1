From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.boolByOr: init
Date: Fri, 08 Dec 2023 19:54:15 +0000
Message-ID: <272764.rc1420973243@nixpkgs.nixlore.dev>
In-Reply-To: <272764.patch.8d3978c14935@nixpkgs.nixlore.dev>
References: <272764@nixpkgs.nixlore.dev> <272764.patch.8d3978c14935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272764#discussion_r1420973243
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -13,6 +13,13 @@ merging is handled.
>  `types.bool`
>  
>  :   A boolean, its values can be `true` or `false`.
> +    All definitions must have the same value, an error is thrown in case of a conflict.

```suggestion
    All definitions must have the same value, after priorities. An error is thrown in case of a conflict.
```
