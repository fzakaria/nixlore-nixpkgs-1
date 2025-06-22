From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Sun, 22 Jun 2025 20:40:29 +0000
Message-ID: <299542.rc2160483768@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#discussion_r2160483768
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -282,6 +282,29 @@ The NixOS test framework returns tests with multiple overriding methods.
> [...]
>  :   Applies `overrideAttrs` of the [test](#test-opt-test) derivation.
>  
> +`extendNixOS { modules = ` *module* `; specialArgs = ` *specialArgs* `; }`
> +:   Evaluates the test with additional NixOS modules and/or arguments.
> +
> +    :::{.example #ex-nixos-test-extendNixOS}
> +
> +    # Using extendNixOS in `passthru.tests` to make `(openssh.tests.overrideAttrs f).tests.nixos` coherent

This is :rocket:
