From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: use explicit name imports in `lib/generators.nix`
Date: Thu, 07 Mar 2024 17:21:23 +0000
Message-ID: <293901.rc1516546612@nixpkgs.nixlore.dev>
In-Reply-To: <293901.rc1516255420@nixpkgs.nixlore.dev>
References: <293901@nixpkgs.nixlore.dev> <293901.rc1516255420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293901#discussion_r1516546612
X-GitHub-Login: infinisil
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

I'd prefer `lib` be used whenever possible. `lib` should ideally expose all `builtins`.
