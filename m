From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.lists.sortOn`: init
Date: Fri, 08 Dec 2023 21:17:05 +0000
Message-ID: <272744.rc1421033328@nixpkgs.nixlore.dev>
In-Reply-To: <272744.rc1421028790@nixpkgs.nixlore.dev>
References: <272744@nixpkgs.nixlore.dev> <272744.rc1421028790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272744#discussion_r1421033328
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -612,6 +619,45 @@ rec {
> [...]
> +    **Performance**:
> +
> +    Besides convenience, the passed function `f` is only evaluated once per item,
> +    unlike an unprepared [`sort`](#function-library-lib.lists.sort) using
> +    `f p < f q`.
> +
> +    However, if `f` is cheap, then such a `sort` may be cheaper, because `sort`
> +    does not allocate an intermediate list of `(a, b)` pairs.

Removed it. Less is more. Ready for review!
