From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dipc: init at 1.0.0
Date: Wed, 20 Mar 2024 03:12:59 +0000
Message-ID: <296404.c2008600272@nixpkgs.nixlore.dev>
In-Reply-To: <296404@nixpkgs.nixlore.dev>
References: <296404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296404#issuecomment-2008600272
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 296404` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dipc
```nix
$ nix build --nix-path nixpkgs=/home/qz/.cache/nixpkgs-review/pr-296404/nixpkgs nixpkgs-overlays=/tmp/tmpews7ak4l --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/qz/.cache/nixpkgs-review/pr-296404/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/fkjxyv7lqjv0cm7h4d751qpzvb935imc-dipc-1.0.0-vendor.tar.gz.drv':
         specified: sha256-t+G8eQufZPge9vyz6jdET7PZ76eQkCyPt0m2CYzIuD0=
            got:    sha256-XQ85T64K1NLdSOtAFr0XluvFNTaHzoWKxoQtBQ+uSKQ=
error: 1 dependencies of derivation '/nix/store/7hkqac2pb5dxwr2xnqcc9ffmrnnkb85x-dipc-1.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jmrn26wasxcc5kh6dlccx27l8chprigd-review-shell.drv' failed to build
```
