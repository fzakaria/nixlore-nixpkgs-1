From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.hasStorePathPrefix`: init
Date: Wed, 13 Dec 2023 13:03:18 +0000
Message-ID: <273883.rc1425325979@nixpkgs.nixlore.dev>
In-Reply-To: <273883.patch.d4b7b1540726@nixpkgs.nixlore.dev>
References: <273883@nixpkgs.nixlore.dev> <273883.patch.d4b7b1540726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273883#discussion_r1425325979
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -321,6 +344,62 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
>  
> +  /*
> +    Whether a [path](https://nixos.org/manual/nix/stable/language/values.html#type-path)
> +    has a [store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path)
> +    as a prefix.
> +
> +    :::{.note}
> +    As with all functions of this path library, it does not work on paths in strings,

```suggestion
    As with all functions of this `lib.path` library, it does not work on paths in strings,
```
