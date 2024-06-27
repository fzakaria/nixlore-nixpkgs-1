From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add overrideRust attribute
Date: Thu, 27 Jun 2024 08:10:04 +0000
Message-ID: <288430.rc1656669834@nixpkgs.nixlore.dev>
In-Reply-To: <288430.patch.c03bd49df78b@nixpkgs.nixlore.dev>
References: <288430@nixpkgs.nixlore.dev> <288430.patch.c03bd49df78b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288430#discussion_r1656669834
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
> @@ -7,22 +7,59 @@
> [...]
>      inherit cargo;
>    };
>  
> -  buildRustPackage = callPackage ../../../build-support/rust/build-rust-package {
> +  # Derivations built with `buildRustPackage` can already be overridden with
> +  # `override`, `overrideAttrs`, and `overrideDerivation`.
> +  # This function introduces `overrideRust` and it overrides the call to
> +  # `buildRustPackage`.

Some motivation would be nice.
```suggestion
  # `buildRustPackage`. This is useful for ...
```
