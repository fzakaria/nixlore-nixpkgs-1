From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stalwart-mail.webadmin
Date: Sun, 03 Nov 2024 01:28:53 +0000
Message-ID: <352874.c2453252515@nixpkgs.nixlore.dev>
In-Reply-To: <352874@nixpkgs.nixlore.dev>
References: <352874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352874#issuecomment-2453252515
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

```
building the system configuration...
error: builder for '/nix/store/3p6brxrhjc23praqq959km0wvmj2bh0q-webadmin-0.1.17.drv' failed with exit code 1;
       last 10 log lines:
       > error from build pipeline
       >
       > Caused by:
       >     0: error from asset pipeline
       >     1: couldn't find application wasm-bindgen
       > Error: error from build pipeline
       >
       > Caused by:
       >     0: error from asset pipeline
       >     1: couldn't find application wasm-bindgen
       For full logs, run 'nix log /nix/store/3p6brxrhjc23praqq959km0wvmj2bh0q-webadmin-0.1.17.drv'.
error: 1 dependencies of derivation '/nix/store/3plag6xpz00xqd6yg88zpyhpdd4md4dl-stalwart-mail.toml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qldpljhcs6ixbkz9hb8ggp6091vj56j4-unit-stalwart-mail.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fz0jkkv7s4naka94bdirfy8hhpyf4nx5-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2py6jl87z6a6nqmzvdz9caqx0kv6bxk7-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b90fipwdfhvd3q5rf51w15cvs1xp877l-nixos-system-Kolyma-1-24.05.20241030.080166c.drv' failed to build
```
