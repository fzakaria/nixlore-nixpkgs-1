From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: init at 0.8.4
Date: Wed, 08 Nov 2023 11:42:17 +0000
Message-ID: <266163.r1720128712@nixpkgs.nixlore.dev>
In-Reply-To: <266163@nixpkgs.nixlore.dev>
References: <266163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266163#pullrequestreview-1720128712
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

# Reviewed points

Result of `nixpkgs-review pr 266163` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- qrtool

- [X] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package build on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [ ] `meta.platforms` is set\*1
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden

# Possible Improvements

1. When using `rustPlatform.buildRustPackage`, the `meta.platforms` attribute is already set --- see [here][build-rust-package-platforms]. Unless explicitly needed by the program --- *e. g.*, it does not build on some of those platforms --- there's no need to set it.

[build-rust-package-platforms]: <https://github.com/NixOS/nixpkgs/blob/3e99c3cd90572e0bb66078d59a0bda4fe05501a6/pkgs/build-support/rust/build-rust-package/default.nix#L155>
