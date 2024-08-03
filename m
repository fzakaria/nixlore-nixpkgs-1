From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/using/overrides: manage package option expectations
Date: Sat, 03 Aug 2024 17:42:03 +0000
Message-ID: <331951.rc1702852620@nixpkgs.nixlore.dev>
In-Reply-To: <331951.rc1702816508@nixpkgs.nixlore.dev>
References: <331951@nixpkgs.nixlore.dev> <331951.rc1702816508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331951#discussion_r1702852620
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overrides.chapter.md b/doc/using/overrides.chapter.md
> @@ -40,6 +40,8 @@ import pkgs.path { overlays = [ (self: super: {
>  
>  In the first example, `pkgs.foo` is the result of a function call with some default arguments, usually a derivation. Using `pkgs.foo.override` will call the same function with the given new arguments.
>  
> +Many packages, like the `foo` example above, provide package options with default values in their arguments, to facilitate overriding. Because it's not usually feasible to test that packages build with all combinations of options, you might find that a package doesn't build if you override options to non-default values. Package maintainers are not expected to fix arbitrary combinations of options, so if you want to use non-default package options and find that it doesn't work, don't be surprised if you're asked to fix it yourself.

> warn people in the manual about maintainers telling them to go fix their own problems.

Where should we document what people should expect and not expect from package maintainers, then?
