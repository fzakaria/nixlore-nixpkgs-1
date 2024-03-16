From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: use explicit name imports in `lib/generators.nix`
Date: Sat, 16 Mar 2024 18:20:41 +0000
Message-ID: <293901.rc1527211978@nixpkgs.nixlore.dev>
In-Reply-To: <293901.rc1527091826@nixpkgs.nixlore.dev>
References: <293901@nixpkgs.nixlore.dev> <293901.rc1527091826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293901#discussion_r1527211978
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -14,29 +14,73 @@
> [...]
> +    elem
> +    escape
> +    filter
> +    flatten
> +    foldl
> +    functionArgs  # Note: not the builtin; considers `__functor` in attrsets.
> +    generators
> +    gvariant

> gvariant here is a bit out of place since it's a sublibrary with nested attributes, but I don't see a problem with it.

It's just a name 🤷🏻 As previously mentioned, the rhyme is a little hard to find.
