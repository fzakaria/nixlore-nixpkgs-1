From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Wed, 09 Apr 2025 12:19:09 +0000
Message-ID: <334680.rc2035246591@nixpkgs.nixlore.dev>
In-Reply-To: <334680.patch.1a372a1abc15@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.patch.1a372a1abc15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r2035246591
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -211,9 +211,24 @@ merging is handled.
>      definitions cannot be merged. The regular expression is processed
>      using `builtins.match`.
>  
> -## Submodule types {#sec-option-types-submodule}
> +## Record and module types {#sec-option-types-submodule}

I feel like `record` is closer to `attrTag`, `listOf` and `attrsOf`, but that might be overly theoretical of me.
