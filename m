From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.lists.sortOn`: init
Date: Fri, 08 Dec 2023 21:05:18 +0000
Message-ID: <272744.rc1421026042@nixpkgs.nixlore.dev>
In-Reply-To: <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
References: <272744@nixpkgs.nixlore.dev> <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272744#discussion_r1421026042
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -612,6 +619,45 @@ rec {
> [...]
> +  /*
> +    Sort a list based on the default comparison of a derived property `b`.
> +
> +    The items are returned in `b`-increasing order.
> +
> +    **Performance**:
> +
> +    Besides convenience, the passed function `f` is only evaluated once per item,

```suggestion
    The passed function `f` is only evaluated once per item,
```

The "besides convenience" is confusing, not sure what you mean by it :thinking:
