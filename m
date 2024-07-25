From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/README: Add function Inputs guidelines
Date: Thu, 25 Jul 2024 16:33:23 +0000
Message-ID: <329400.rc1691783221@nixpkgs.nixlore.dev>
In-Reply-To: <329400.rc1691635531@nixpkgs.nixlore.dev>
References: <329400@nixpkgs.nixlore.dev> <329400.rc1691635531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329400#discussion_r1691783221
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -251,25 +251,42 @@ You, as the writer of documentation, are still in charge of its content.
> [...]
>  
> -  `name` (String)
> +  ## Inputs {#pkgs-coolFunction-inputs}
> +
> +  If something's special about `coolFunction`'s general argument handling, you can say so here.
> +  Otherwise, just describe the single argument or start the arguments' definition list without introduction.
> +
> +  *`name`* (String)

It's consistent with the Nix manual, e.g. [`builtins` page](https://nix.dev/manual/nix/2.23/language/builtins), [operators](https://nix.dev/manual/nix/2.23/language/operators), and [derivation attributes](https://nix.dev/manual/nix/2.23/language/advanced-attributes).
