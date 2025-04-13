From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.takeEnd: init
Date: Sun, 13 Apr 2025 11:25:31 +0000
Message-ID: <398222.rc2041103363@nixpkgs.nixlore.dev>
In-Reply-To: <398222.patch.9fee9e737163@nixpkgs.nixlore.dev>
References: <398222@nixpkgs.nixlore.dev> <398222.patch.9fee9e737163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398222#discussion_r2041103363
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -1462,6 +1462,40 @@ rec {
> [...]
> +  /**
> +    Return the last (at most) N elements of a list.
> +
> +    # Inputs
> +
> +    `count`
> +
> +    : Number of elements to take

```suggestion
    : Maximum number of elements to pick
```

- Result may be smaller
- No accidental reference to `take` here
