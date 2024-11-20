From: "ironicbadger" <ironicbadger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript-10.04.0
Date: Wed, 20 Nov 2024 00:49:14 +0000
Message-ID: <355377.c2487072315@nixpkgs.nixlore.dev>
In-Reply-To: <355377@nixpkgs.nixlore.dev>
References: <355377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2487072315
X-GitHub-Login: ironicbadger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the flag to the build env does not resolve this.
```
error: builder for '/nix/store/08gjpy7gfpylh2m2dyhasd0l5i3y7mz2-ghostscript-10.04.0.drv' failed with exit code 134;
       last 10 log lines:
       > rewriting symlink /nix/store/58s4hjjydcvld4zcqha58ziwjybkfyvw-ghostscript-10.04.0-man/share/man/man1/gsdj500.1.gz to be relative to /nix/store/58s4hjjydcvld4zcqha58ziwjybkfyvw-ghostscript-10.04.0-man
       > rewriting symlink /nix/store/58s4hjjydcvld4zcqha58ziwjybkfyvw-ghostscript-10.04.0-man/share/man/man1/gslj.1.gz to be relative to /nix/store/58s4hjjydcvld4zcqha58ziwjybkfyvw-ghostscript-10.04.0-man
       > rewriting symlink /nix/store/58s4hjjydcvld4zcqha58ziwjybkfyvw-ghostscript-10.04.0-man/share/man/man1/ps2pdf14.1.gz to be relative to /nix/store/58s4hjjydcvld4zcqha58ziwjybkfyvw-ghostscript-10.04.0-man
       > rewriting symlink /nix/store/58s4hjjydcvld4zcqha58ziwjybkfyvw-ghostscript-10.04.0-man/share/man/man1/ps2pdf13.1.gz to be relative to /nix/store/58s4hjjydcvld4zcqha58ziwjybkfyvw-ghostscript-10.04.0-man
       > rewriting symlink /nix/store/58s4hjjydcvld4zcqha58ziwjybkfyvw-ghostscript-10.04.0-man/share/man/man1/ps2pdf12.1.gz to be relative to /nix/store/58s4hjjydcvld4zcqha58ziwjybkfyvw-ghostscript-10.04.0-man
       > Running phase: installCheckPhase
       > dyld[74114]: Library not loaded: libgs.10.dylib
       >   Referenced from: <497CFDBA-A6D1-332C-B983-C3CFF6293055> /nix/store/ag7vqbvj1pk7lqczyc3h9ynwv3y199z8-ghostscript-10.04.0/bin/gs
       >   Reason: tried: 'libgs.10.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibgs.10.dylib' (no such file), 'libgs.10.dylib' (no such file), '/usr/local/lib/libgs.10.dylib' (no such file), '/usr/lib/libgs.10.dylib' (no such file, not in dyld cache), '/private/tmp/nix-build-ghostscript-10.04.0.drv-0/ghostscript-10.04.0/libgs.10.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/private/tmp/nix-build-ghostscript-10.04.0.drv-0/ghostscript-10.04.0/libgs.10.dylib' (no such file), '/private/tmp/nix-build-ghostscript-10.04.0.drv-0/ghostscript-10.04.0/libgs.10.dylib' (no such file), '/usr/local/lib/libgs.10.dylib' (no such file), '/usr/lib/libgs.10.dylib' (no such file, not in dyld cache)
       > /nix/store/vrjr8rg1gsvvncgdl7qybh5h7vgqdxvn-stdenv-darwin/setup: line 1596: 74114 Abort trap: 6           $out/bin/gs --version
       For full logs, run 'nix log /nix/store/08gjpy7gfpylh2m2dyhasd0l5i3y7mz2-ghostscript-10.04.0.drv'.
error: 1 dependencies of derivation '/nix/store/6gcycvihj5ky3pd2s99755am38vhypy5-python3.11-matplotlib-3.8.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xsi2ys3f1cfmpjrmf6ybr5kwp980x430-python3.11-pytest-regressions-2.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7b8n97g22jb5spldvdi4j9hzjcm4zdrw-python3.11-markdown-it-py-3.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9qnj0p209f698v6wi2al9r8nyrdd603l-python3.11-rich-13.7.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j38d4yy02w8cjv9byljpf0qmamdcf1ad-python3.11-executing-2.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k0j93dyp9c3mys8ab3w0a31y54zlixsp-python3.11-tqdm-4.66.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xrprmwj0q9wgq88vlc8xq8wa4bddkxzg-python3.11-icecream-2.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ajm4bdz068jbsczc2cfyliwvgf66m2gb-python3.11-python-on-whales-0.69.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fnb0gmaksgs3p4d1m8bkf1xvavhmcyqg-python3.11-stack-data-0.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xr0jvhj6i64kycldhw8sy142fbxk121n-python3.11-aiohttp-3.9.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iqhk5dlz9lz1dgbnc7yhi1csfzclscsk-python3.11-ipython-8.24.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8gpxm2qr5y0gqxl19rxazb8z2ybsm5a4-python3.11-paramiko-3.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lr5abl2b7d485l2qpgcy13bslf32p68n-python3.11-ansible-core-2.16.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r77vndv5bnfn143b4x7jcac98fsqls5m-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xjaj2jjpslmx2aik8dahq0lsicxmfms7-darwin-system-24.05.20241116.e8c38b7+darwin5.61cee20.drv' failed to build
error: Recipe `build` failed on line 11 with exit code 1
```
