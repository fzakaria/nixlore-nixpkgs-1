From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: add overriding methods
Date: Fri, 04 Jul 2025 14:16:59 +0000
Message-ID: <421480.rc2185484514@nixpkgs.nixlore.dev>
In-Reply-To: <421480.rc2182241755@nixpkgs.nixlore.dev>
References: <421480@nixpkgs.nixlore.dev> <421480.rc2182241755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421480#discussion_r2185484514
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -282,6 +282,29 @@ The NixOS test framework returns tests with multiple overriding methods.
>  `overrideTestDerivation` *function*
>  :   Applies `overrideAttrs` of the [test](#test-opt-test) derivation.
>  
> +`extendNixOS { modules = ` *module* `; specialArgs = ` *specialArgs* `; }`
> +:   Evaluates the test with additional NixOS modules and/or arguments.

I've added some words to relate the two.
