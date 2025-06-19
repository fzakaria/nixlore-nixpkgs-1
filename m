From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: init types.setWith
Date: Thu, 19 Jun 2025 12:56:10 +0000
Message-ID: <413162.rc2156965192@nixpkgs.nixlore.dev>
In-Reply-To: <413162.patch.f4094839d357@nixpkgs.nixlore.dev>
References: <413162@nixpkgs.nixlore.dev> <413162.patch.f4094839d357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413162#discussion_r2156965192
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -451,6 +451,53 @@ Composed types are types that take a type as parameter. `listOf
> [...]
> +    set = lib.types.setRemove [ "foo" ]
> +    => [ "bar" ]
> +    ```
> +
> +    **mkOverride**
> +
> +    Using `mkOveride` such as `mkForce` overrides all prior definitions of the set including `setRemove`
> +    When using `mkForce` and `setRemove` together the `setRemove` needs to be defined inside `mkForce`

Should be tested
