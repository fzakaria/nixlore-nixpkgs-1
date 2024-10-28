From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos documentation: Suggest pkgs.testers.runNixOSTest
Date: Mon, 28 Oct 2024 03:19:13 +0000
Message-ID: <351471.rc1818325176@nixpkgs.nixlore.dev>
In-Reply-To: <351471.patch.d2e4b94d8af8@nixpkgs.nixlore.dev>
References: <351471@nixpkgs.nixlore.dev> <351471.patch.d2e4b94d8af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351471#discussion_r1818325176
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -74,17 +74,16 @@ nix-build -A nixosTests.hostname
>  Outside the `nixpkgs` repository, you can instantiate the test by first importing the NixOS library,
> 
>  ```nix
> -let nixos-lib = import (nixpkgs + "/nixos/lib") { };
> +let pkgs import <nixpkgs> {};

Also
```suggestion
let pkgs = import <nixpkgs> {};
```
