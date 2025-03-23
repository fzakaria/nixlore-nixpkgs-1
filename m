From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kernel: Module inclusion improvements
Date: Sun, 23 Mar 2025 18:07:24 +0000
Message-ID: <375975.rc2009188224@nixpkgs.nixlore.dev>
In-Reply-To: <375975.patch.98652f9a901a@nixpkgs.nixlore.dev>
References: <375975@nixpkgs.nixlore.dev> <375975.patch.98652f9a901a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375975#discussion_r2009188224
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -135,6 +135,29 @@ merging is handled.
> [...]
> +    ::: {#ex-types-attrNamesToTrue .example}
> +    ### `types.attrNamesToTrue`
> +    ```
> +    {
> +      foo = [ "bar" ];
> +    }
> +    ```
> +

```suggestion

    The above is equivalent to:

```
