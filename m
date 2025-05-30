From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrading.chapter.md - Added NixOS-Nix version table
Date: Fri, 30 May 2025 14:43:46 +0000
Message-ID: <330293.rc2116063385@nixpkgs.nixlore.dev>
In-Reply-To: <330293.patch.9af32ae5d514@nixpkgs.nixlore.dev>
References: <330293@nixpkgs.nixlore.dev> <330293.patch.9af32ae5d514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330293#discussion_r2116063385
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
> @@ -95,6 +95,30 @@ easily, so in that case you will not be able to go back to your original
>  channel.
>  :::
>  
> +|  NixOS version  |  Nix version  |

```suggestion
|  NixOS version  |  default Nix version  |  store database version  |
```
> ```
>  * Nix store and database schema version.
>  *
>  * Version 1 (or 0) was Nix <=
>  * 0.7.  Version 2 was Nix 0.8 and 0.9.  Version 3 is Nix 0.10.
>  * Version 4 is Nix 0.11.  Version 5 is Nix 0.12-0.16.  Version 6 is
>  * Nix 1.0.  Version 7 is Nix 1.3. Version 10 is 2.0.
> ```
&mdash; https://github.com/NixOS/nix/blob/587b5f53618cf72e5ee725e2237227fbcc7b0f34/src/libstore/include/nix/store/local-store.hh#L20-L27

What happened to 8 and 9 is unclear, but I suggest to just leave those table cells empty. It's not that interesting in practice.
