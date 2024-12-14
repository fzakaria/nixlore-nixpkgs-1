From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: dontConfigure (by default)
Date: Sat, 14 Dec 2024 18:11:33 +0000
Message-ID: <360540.c2543236282@nixpkgs.nixlore.dev>
In-Reply-To: <360540@nixpkgs.nixlore.dev>
References: <360540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360540#issuecomment-2543236282
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh maybe I did that, I tested on current `master` (at 600b0e250aa10869f36fb80434475f4c6a8059c7
 ), and `dontConfigure` is set in `pkgs/build-support/rust/fetch-cargo-tarball/default.nix`, and `sile`'s `cargoDeps` doesn't have `dontConfigure`, and it passes the `nix build -Lf. sile.cargoDeps` test.
