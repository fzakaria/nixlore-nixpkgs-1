From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 01 Apr 2025 16:58:19 +0000
Message-ID: <395160.rc2023236330@nixpkgs.nixlore.dev>
In-Reply-To: <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2023236330
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1208,6 +1208,102 @@ rec {
> [...]
> +
> +    `pred`
> +
> +    : Predicate to decide whether to recurse into an attribute set.
> +
> +    `f`
> +
> +    : A function, given an attribute’s path and value, returns a new value.

What happens to the return value of `f`?
