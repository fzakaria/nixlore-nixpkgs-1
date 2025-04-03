From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 03 Apr 2025 17:29:01 +0000
Message-ID: <385143.rc2027457490@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.d92a2231ef86@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.d92a2231ef86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2027457490
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -139,6 +139,10 @@ merging is handled.
>  
>  :   A type for the top level Nixpkgs package set.
>  
> +`types.extensionFunction`
> +
> +:   A type for an extension function (ie. overlay) to the Nixpkgs package set.

```suggestion
:   An extension function (e.g. `final: prev: { }`). Typically used to overlay the Nixpkgs package set or other "extensible" attrsets.
```

It would probably be better to move the "(e.g.)" bit to a separate line/paragraph, for clarity and/or to offer _actual_ examples. There are a few examples of multi-line type docs elsewhere in this file.
