From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Wed, 26 Jun 2024 20:21:23 +0000
Message-ID: <316862.rc1655472863@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1655472863
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -45,158 +47,262 @@ let
> [...]
> +      `example`
> +      : Optional example value used in the manual.
>  
> -     Example:
> -       mkOption { }  // => { _type = "option"; }
> -       mkOption { default = "foo"; } // => { _type = "option"; default = "foo"; }
> +      `description`
> +      : Optional string describing the option.

```suggestion
      : Optional string describing the option. This is required if option documentation is generated.
```
