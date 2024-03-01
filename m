From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Fri, 01 Mar 2024 01:44:38 +0000
Message-ID: <290743.rc1508388931@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503290559@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503290559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508388931
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/tests/sorted-order/expected b/pkgs/test/nixpkgs-check-by-name/tests/sorted-order/expected
> @@ -1,4 +1,29 @@
> [...]
> +  It is defined in all-packages.nix:4 as
> +
> +    c = self.callPackage ./pkgs/by-name/c/c/package.nix { };
> +
> +- Attribute `pkgs.d` is a new top-level package using `pkgs.callPackage ... { /* ... */ }`.
> +  Please define it in pkgs/by-name/d/d/package.nix instead.
> +  See `pkgs/by-name/README.md` for more details.
> +  Since the second `callPackage` argument is `{ }`, no manual `callPackage` in /home/tweagysil/src/nixpkgs/by-name-improv/pkgs/test/nixpkgs-check-by-name/tests/sorted-order/all-packages.nix is needed anymore.

See https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508242997
