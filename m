From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_19: init at 2.19.1, nixVersions.unstable: 2.18 -> 2.19
Date: Sat, 25 Nov 2023 07:19:00 +0000
Message-ID: <269439.c1826238401@nixpkgs.nixlore.dev>
In-Reply-To: <269439@nixpkgs.nixlore.dev>
References: <269439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269439#issuecomment-1826238401
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a fatal error on darwin that doesn't look great
```
       >   GEN    src/libexpr/primops/derivation.nix.gen.hh
       >   GEN    src/libexpr/fetchurl.nix.gen.hh
       >   CXX    src/libexpr/eval.o
       > src/libexpr/eval.cc:519:18: fatal error: 'flake/call-flake.nix.gen.hh' file not found
       >         #include "flake/call-flake.nix.gen.hh"
       >                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > 1 error generated.
       > make: *** [mk/patterns.mk:3: src/libexpr/eval.o] Error 1
       > rm src/nix/doc/files/profiles.md
       For full logs, run 'nix log /nix/store/cwhq42qdbwp2wxyqanf7q79dqsvmzpp0-nix-2.19.1.drv'.
```
