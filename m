From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: use explicit name imports in `lib/generators.nix`
Date: Sat, 09 Mar 2024 03:43:30 +0000
Message-ID: <293901.rc1518470185@nixpkgs.nixlore.dev>
In-Reply-To: <293901.rc1516255420@nixpkgs.nixlore.dev>
References: <293901@nixpkgs.nixlore.dev> <293901.rc1516255420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293901#discussion_r1518470185
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -14,29 +14,84 @@
> [...]
> +    mapAttrs
> +    match
> +    replaceStrings
> +    split
> +    tail
> +    toJSON
> +    typeOf
> +    ;

> lib should ideally expose all builtins.

Nice. I will abuse this from now on :)
