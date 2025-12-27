From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscriptenPackages.gmp: init; emscriptenPackages.mpfr: init
Date: Sat, 27 Dec 2025 23:23:01 +0000
Message-ID: <329163.r3614461063@nixpkgs.nixlore.dev>
In-Reply-To: <329163@nixpkgs.nixlore.dev>
References: <329163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329163#pullrequestreview-3614461063
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

From https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

> Please do not introduce new uses of `overrideAttrs` or `overridePythonAttrs` in Nixpkgs. These functions are useful for out-of-tree code because they allow easy overriding a package without changing its source in Nixpkgs, but when contributing to Nixpkgs you can change the source of other packages. So instead of using the escape hatch that is overriding, you should try to provide proper support for the functionality you need, in ways that are visible and can be understood and accounted for by the maintainers of the patched package

These changes should mostly be in the `.nix` files for `gmp` and `mpfr`
