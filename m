From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Fri, 08 Mar 2024 12:23:15 +0000
Message-ID: <294194.rc1517650570@nixpkgs.nixlore.dev>
In-Reply-To: <294194.patch.7ef639893470@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev> <294194.patch.7ef639893470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#discussion_r1517650570
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,18 +306,117 @@ rec {
> [...]
> +      newScope = «lambda»;
> +      overrideScope = «lambda»;
> +      packages = «lambda»;
> +      foo = «derivation»;
> +      bar = «derivation»;
> +    }
> +    ```
> +    :::

Can you move this example to a `# Examples` header at the end of the docstring, and make a reference to the example here instead? Something like ``See [](#ex-makeScope) for how to use `makeScope` at a high level``.

It helps keep the reading flow uninterrupted while bringing awareness that there are also examples to look at.
