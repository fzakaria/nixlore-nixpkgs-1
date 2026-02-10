From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leanblueprint 0.0.10 -> 0.0.18 and tests
Date: Tue, 10 Feb 2026 22:18:09 +0000
Message-ID: <418490.rc2790563863@nixpkgs.nixlore.dev>
In-Reply-To: <418490.patch.b00f82c85696@nixpkgs.nixlore.dev>
References: <418490@nixpkgs.nixlore.dev> <418490.patch.b00f82c85696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418490#discussion_r2790563863
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/leanblueprint/default.nix b/pkgs/development/python-modules/leanblueprint/default.nix
> @@ -45,8 +47,10 @@ buildPythonPackage {
>  
>    pythonImportsCheck = [ "leanblueprint" ];
>  
> +  passthru.tests.simple-blueprint = callPackage ./tests/simple-blueprint.nix { };
> +
>    meta = {
> -    description = "This plasTeX plugin allowing to write blueprints for Lean 4 projects";
> +    description = "A plasTeX plugin allowing to write blueprints for Lean 4 projects";

Description should not start with an article
```suggestion
    description = "plasTeX plugin allowing to write blueprints for Lean 4 projects";
```
