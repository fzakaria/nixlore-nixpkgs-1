From: "NoraCodes" <NoraCodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.scapy
Date: Sat, 25 May 2024 13:13:31 +0000
Message-ID: <304452.c2131261573@nixpkgs.nixlore.dev>
In-Reply-To: <304452@nixpkgs.nixlore.dev>
References: <304452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304452#issuecomment-2131261573
X-GitHub-Login: NoraCodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, it's fine on d12251ef6e8e6a46e05689eeccd595bdbd3c9e60
Incorrect reply
This issue exists for pillow, too:
```
error: builder for '/nix/store/bgzd8nfxznsan4pa0vaaw1vjysm4vgj3-meson-1.2.3.drv' failed with exit code 1;
       last 10 log lines:
       > mesonbuild.interpreterbase.exceptions.InterpreterException: Assert failed: as_posix simple
       >
       >
       >
       > Total passed tests:  428
       > Total failed tests:  1
       > Total skipped tests: 300
       >
       > All failures:
       >   -> common: 220 fs module
       For full logs, run 'nix log /nix/store/bgzd8nfxznsan4pa0vaaw1vjysm4vgj3-meson-1.2.3.drv'.
error: 1 dependencies of derivation '/nix/store/jws9sgyd262jwny8l6n5ivqbnwnlc36w-python3.12-meson-python-0.14.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2h0r3wa5wspp3vp3fr1js0ryczhd95ai-python3.12-numpy-1.26.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d4jjcgcprcskvvqhf6ainzyinrn7kp7p-python3.12-pillow-10.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rf8j7xaxd22lis3n0q39kz370hr9aip9-python3-3.12.2-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7iyp0m3l8q2c29q2vnpa1fd89hx02rr9-nix-shell-env.drv' failed to build
direnv: export ~PATH
```
