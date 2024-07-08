From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Mon, 08 Jul 2024 10:12:54 +0000
Message-ID: <325479.rc1668369039@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1668369039
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,28 +311,40 @@ rec {
> [...]
>  
> -    : 1\. Function argument
> +    : The first `overlay` to apply
>  
>      `g`
>  
> -    : 2\. Function argument
> +    : The second `overlay` to apply

```suggestion
    : The second `overlay` to apply. Its first argument is `final` and its second argument is `prev` with the result of `f` `//`-merged into it.
```
