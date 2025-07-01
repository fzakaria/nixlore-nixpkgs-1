From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 06:24:36 +0000
Message-ID: <421104.rc2176528238@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2176304420@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2176304420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2176528238
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -281,29 +281,29 @@ To manually create a backport, follow [the standard pull request process][pr-cre
> [...]
> -The high change rate of Nixpkgs makes any pull request that remains open for too long subject to conflicts that will require extra work from the submitter or the merger.
> -Reviewing pull requests in a timely manner and being responsive to the comments is the key to avoid this issue.
> -GitHub provides sort filters that can be used to see the [most recently](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+sort%3Aupdated-desc) and the [least recently](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+sort%3Aupdated-asc) updated pull requests.
> -We highly encourage looking at [this list of ready to merge, unreviewed pull requests](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+review%3Anone+status%3Asuccess+-label%3A%222.status%3A+work-in-progress%22+no%3Aproject+no%3Aassignee+no%3Amilestone).
> +The high change rate makes any PR that remains open for too long subject to merge conflicts.
> +To avoid extra work, reviewing PRs timely and being responsive is key.
> +GitHub provides sort filters to see the [most recently updated](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+sort%3Aupdated-desc) pull requests.
> +We highly encourage looking at [this list of ready to merge, unreviewed pull requests](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr%20is%3Aopen%20review%3Anone%20status%3Asuccess%20no%3Aproject%20no%3Aassignee%20no%3Amilestone%20).

> It is also missing the `-label:"2.status: work-in-progress"` in the search field, making any changes the search loose that search term

That's the change I made, because this label doesn't exist anymore, see #419944.

> This changed url redirects back

No idea what you mean.
