From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Idris2: introduce `idris2Packages`, `idris2api`, and the `buildIdris` helper.
Date: Mon, 15 Jan 2024 23:55:49 +0000
Message-ID: <278391.rc1452810000@nixpkgs.nixlore.dev>
In-Reply-To: <278391.patch.f3c916f9090d@nixpkgs.nixlore.dev>
References: <278391@nixpkgs.nixlore.dev> <278391.patch.f3c916f9090d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278391#discussion_r1452810000
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/idris2.nix b/pkgs/development/compilers/idris2/idris2.nix
> @@ -0,0 +1,97 @@
> [...]
> +  # Run package tests
> +  passthru.tests = callPackage ./tests.nix { inherit pname; };
> +
> +  meta = {
> +    description = "A purely functional programming language with first class types";
> +    homepage = "https://github.com/idris-lang/Idris2";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ fabianhjr wchresta ];

Would you like to be a maintainer btw?

It is mostly about reviewing future proposed changes :3
