From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.lists.sortOn`: init
Date: Fri, 08 Dec 2023 02:01:44 +0000
Message-ID: <272744.rc1419852931@nixpkgs.nixlore.dev>
In-Reply-To: <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
References: <272744@nixpkgs.nixlore.dev> <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272744#discussion_r1419852931
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -612,6 +616,42 @@ rec {
> [...]
> +
> +    **Laws**:
> +    ```nix
> +    sortOn f == sort (a: b: f a < f b)
> +    ```
> +
> +    Example:
> +      sortOn (x: stringLength) [ "aa" "b" "cccc" ]

```suggestion
      sortOn stringLength [ "aa" "b" "cccc" ]
```
