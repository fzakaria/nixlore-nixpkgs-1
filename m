From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.mirrorFunctionArgs: init
Date: Mon, 06 Nov 2023 23:19:35 +0000
Message-ID: <265710.rc1384163274@nixpkgs.nixlore.dev>
In-Reply-To: <265710.rc1384159876@nixpkgs.nixlore.dev>
References: <265710@nixpkgs.nixlore.dev> <265710.rc1384159876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265710#discussion_r1384163274
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -448,6 +448,39 @@ rec {
>    isFunction = f: builtins.isFunction f ||
>      (f ? __functor && isFunction (f.__functor f));
>  
> +  /* Copy the function arguments (__functionArgs) of the first function
> +     onto the second function.

I'd also recommend indenting the entire doc comment by 2 spaces compared to the attribute name to make it nicer on editors.
