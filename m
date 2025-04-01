From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 01 Apr 2025 20:06:56 +0000
Message-ID: <395160.rc2023607334@nixpkgs.nixlore.dev>
In-Reply-To: <395160.rc2023365416@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.rc2023365416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2023607334
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1208,6 +1208,102 @@ rec {
> [...]
> +    Like `mapAttrsToListRecursive`, but it takes an additional predicate to
> +    decide whether to recurse into an attribute set. If the predicate returns
> +    false, `mapAttrsToListRecursiveCond` does not recurse, but instead applies
> +    the mapping function. If the predicate returns true, it does recurse
> +    without applying the mapping function.
> +
> +    The first argument to the predicate is a list of the attribute names
> +    that form the path to the leaf attribute. The second argument is the

Thank you for the input. This was really useful.
