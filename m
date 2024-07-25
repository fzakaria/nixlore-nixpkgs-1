From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/README: Add function Inputs guidelines
Date: Thu, 25 Jul 2024 15:31:41 +0000
Message-ID: <329400.rc1691673223@nixpkgs.nixlore.dev>
In-Reply-To: <329400.patch.667f3a73f7ed@nixpkgs.nixlore.dev>
References: <329400@nixpkgs.nixlore.dev> <329400.patch.667f3a73f7ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329400#discussion_r1691673223
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -251,25 +251,42 @@ You, as the writer of documentation, are still in charge of its content.
> [...]
> +  Checklist:
> +  - Start with a synopsis, to show the order of positional arguments.
> +  - Metavariables are in emphasized code spans: ``` *`arg1`* ```. Metavariables are placeholders where users may write arbitrary expressions. This includes positional arguments.
> +  - Attribute names are regular code spans: ``` `attr1` ```. These identifiers can _not_ be picked freely by users, so they are _not_ metavariables.
> +  - _optional_ attributes have a _`Default:`_ if it's easily described as a value.
> +  - _optional_ attributes have a _`Default behavior:`_ if it's not easily described using a value.
> +  - Nix types aren't in code spans, because they are not code
> +  - Nix types are capitalized, to distinguish them from the camelCase [Module System](#module-system) types, which _are_ code and behave like functions.

Yes  ❤️ ^^ please.
