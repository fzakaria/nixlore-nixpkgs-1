From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Mon, 03 Jun 2024 11:12:55 +0000
Message-ID: <316862.rc1624242101@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1624242101
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -220,16 +326,28 @@ rec {
> [...]
> +    Previously used to create options with markdown
> +    documentation, which is no longer required.
>    */
>    mkPackageOptionMD = mkPackageOption;
>  
> -  /* This option accepts anything, but it does not produce any result.
> +  /**
> +    This option accepts anything, but it does not produce any result.

```suggestion
    This option accepts arbitrary definitions, but it does not produce an option value.
```
