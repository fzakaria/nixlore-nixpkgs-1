From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: 3.8.6 -> 3.8.9
Date: Wed, 12 Feb 2025 06:22:45 +0000
Message-ID: <381242.c2652772874@nixpkgs.nixlore.dev>
In-Reply-To: <381242@nixpkgs.nixlore.dev>
References: <381242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381242#issuecomment-2652772874
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch failed
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/x750diyxk4x1x6nl0ch5qh71cj9pmdji-gnutls-3.8.9.tar.xz
source root is gnutls-3.8.9
setting SOURCE_DATE_EPOCH to timestamp 1738990782 of file "gnutls-3.8.9/doc/gnutls.info"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/fb56szw1cn21s5py4av2vnc7rjxbna7w-nix-ssl-cert-file.patch
patching file lib/system/certs.c
Hunk #1 succeeded at 381 with fuzz 2 (offset -23 lines).
applying patch /nix/store/bd3xgwcxc5w5km6wka7wx8mfq581f9ng-revert-dlopen-compression.patch
patching file lib/Makefile.am
Hunk #1 FAILED at 156.
1 out of 1 hunk FAILED -- saving rejects to file lib/Makefile.am.rej
patching file lib/compress.c
Hunk #2 FAILED at 20.
Hunk #3 FAILED at 41.
Hunk #4 succeeded at 145 (offset -107 lines).
Hunk #5 FAILED at 314.
Hunk #6 FAILED at 341.
Hunk #7 FAILED at 352.
Hunk #8 FAILED at 364.
Hunk #9 FAILED at 394.
Hunk #10 FAILED at 405.
Hunk #11 FAILED at 416.
9 out of 11 hunks FAILED -- saving rejects to file lib/compress.c.rej
patching file lib/compress.h
patching file lib/ext/compress_certificate.c
patching file lib/global.c
Hunk #2 succeeded at 416 (offset 1 line).
patching file tests/tls13/compress-cert-cli.c
Hunk #1 FAILED at 23.
1 out of 2 hunks FAILED -- saving rejects to file tests/tls13/compress-cert-cli.c.rej
```
