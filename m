From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Wed, 29 May 2024 03:28:46 +0000
Message-ID: <314058.rc1618132449@nixpkgs.nixlore.dev>
In-Reply-To: <314058.rc1617641391@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev> <314058.rc1617641391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#discussion_r1618132449
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-def.section.md b/nixos/doc/manual/development/option-def.section.md
> @@ -123,3 +123,29 @@ they were declared in separate modules. This can be done using
> [...]
> +The argument to `mkForAllValues` will be merged with every element of the list,
> +or every attribute of the attrset. As usual, use `mkDefault`, `mkForce`,
> +`mkBefore`, `mkAfter`, etc. to control how multiple definitions of an option
> +are combined.
> +
> +`mkForAllValues` can also accept a function which will receive the element
> +index (starting at 1) or attribute name for each element or attribute on which
> +it is used. The result of this function is used as described above.

Sorry, I don't understand why this is connected to `mkForAllValues`. It's always the case that if you want to define a new option you need to declare it. Why is this something that should be explained in this section?
