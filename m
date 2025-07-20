From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/top-level/stage.nix: add crossStdenv
Date: Sun, 20 Jul 2025 11:32:18 +0000
Message-ID: <410056.rc2217773610@nixpkgs.nixlore.dev>
In-Reply-To: <410056.patch.89697286a2c0@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev> <410056.patch.89697286a2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056#discussion_r2217773610
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cross-stdenv.nix b/pkgs/top-level/cross-stdenv.nix
> @@ -0,0 +1,519 @@
> [...]
> +    "riscv64-unknown-linux-gnu"
> +    "riscv64-unknown-linux-musl"
> +    "wasm32-unknown-none"
> +    "wasm32-unknown-wasi"
> +    "x86_64-unknown-linux-gnu"
> +    "x86_64-unknown-linux-musl"
> +    "x86_64-w64-mingw32"
> +  ];

```suggestion
  configs = [
    "aarch64-unknown-linux-gnu"
    "aarch64-unknown-linux-musl"
    "arm-none-eabi"
    "armv7l-unknown-linux-gnueabihf"
    "avr"
    "i686-unknown-linux-gnu"
    "i686-w64-mingw32"
    "riscv32-unknown-linux-gnu"
    "riscv32-unknown-linux-musl"
    "riscv64-unknown-linux-gnu"
    "riscv64-unknown-linux-musl"
    "s390-unknown-linux-gnu"
    "s390x-unknown-linux-gnu"
    "wasm32-unknown-none"
    "wasm32-unknown-wasi"
    "x86_64-unknown-linux-gnu"
    "x86_64-unknown-linux-musl"
    "x86_64-w64-mingw32"
  ];
```
