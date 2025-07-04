From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: init lists.uniqueStrings
Date: Fri, 04 Jul 2025 13:03:16 +0000
Message-ID: <355616.rc2185322046@nixpkgs.nixlore.dev>
In-Reply-To: <355616.patch.78ac637056ad@nixpkgs.nixlore.dev>
References: <355616@nixpkgs.nixlore.dev> <355616.patch.78ac637056ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355616#discussion_r2185322046
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -1864,6 +1868,44 @@ rec {
> [...]
> +
> +    :::{.note}
> +    Order is not preserved
> +
> +    All elements of the list must be strings without context.
> +
> +    If the list contains a non-string element or strings with context this function will fail.
> +

Let's make this a single paragraph.

```suggestion
```
