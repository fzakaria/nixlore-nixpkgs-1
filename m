From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos documentation: Suggest pkgs.testers.runNixOSTest
Date: Sun, 27 Oct 2024 21:33:49 +0000
Message-ID: <351471.rc1818186732@nixpkgs.nixlore.dev>
In-Reply-To: <351471.patch.d2e4b94d8af8@nixpkgs.nixlore.dev>
References: <351471@nixpkgs.nixlore.dev> <351471.patch.d2e4b94d8af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351471#discussion_r1818186732
X-GitHub-Login: bjornfor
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

The text above gets out of sync with the implementation, if merged as is.
