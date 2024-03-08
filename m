From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: use explicit name imports in `lib/generators.nix`
Date: Fri, 08 Mar 2024 17:04:21 +0000
Message-ID: <293901.rc1518000843@nixpkgs.nixlore.dev>
In-Reply-To: <293901.rc1516255420@nixpkgs.nixlore.dev>
References: <293901@nixpkgs.nixlore.dev> <293901.rc1516255420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293901#discussion_r1518000843
X-GitHub-Login: philiptaron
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

Done.
