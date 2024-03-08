From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Fri, 08 Mar 2024 12:29:40 +0000
Message-ID: <294194.rc1517656516@nixpkgs.nixlore.dev>
In-Reply-To: <294194.patch.7ef639893470@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev> <294194.patch.7ef639893470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#discussion_r1517656516
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,18 +306,117 @@ rec {
> [...]
> -     `overrideScope'` function allows subsequent modification of the package
> -     set in a consistent way, i.e. all packages in the set will be
> -     called with the overridden packages. The package sets may be
> -     hierarchical: the packages in the set are called with the scope
> -     provided by `newScope` and the set provides a `newScope` attribute
> -     which can form the parent scope for later package sets.
> +  /**
> +    Make an attribute set (a "scope") from functions that take arguments from that same attribute set.

I think you did a great job documenting "what" `makeScope` does (it's hard to follow the explanations sometimes due to the high amount of names/concepts involved and some back and forth is needed, but I think that's more due to the complexity of the problem).

I haven't read too much code that uses `makeScope` yet, but I think this documentation is missing a "why would I use this". For example, which use cases/problems does this help me with?

This is more up to you: if you think the audience that comes here will already know _why_ they need something like this, feel free to ignore this. Maybe some other place in the docs or some other different resource would be a better medium to explain why someone would need this. But if that's not the case, I think just mentioning the problems or use cases that this helps with would be already good content.
