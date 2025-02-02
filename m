From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbrola: 3.3 -> 3.3-unstable-2024-01-29
Date: Sun, 02 Feb 2025 17:19:03 +0000
Message-ID: <375038.c2629478551@nixpkgs.nixlore.dev>
In-Reply-To: <375038@nixpkgs.nixlore.dev>
References: <375038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375038#issuecomment-2629478551
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
note: keeping build directory '/tmp/nix-build-mbrola-bin-3.3-unstable-2024-01-29.drv-8/build'
error: builder for '/nix/store/6d38h7db3appp11h3hc4d823dhzcp47w-mbrola-bin-3.3-unstable-2024-01-29.drv' failed with exit code 1;
       last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2yd3q8b7ff98zafhy73ymrc7n6q78s8a-source
       > source root is source
       > Running phase: patchPhase
       > substituteStream() in derivation mbrola-bin-3.3-unstable-2024-01-29: ERROR: pattern O6 doesn't match anything in file 'Makefile'
       For full logs, run 'nix log /nix/store/6d38h7db3appp11h3hc4d823dhzcp47w-mbrola-bin-3.3-unstable-2024-01-29.drv'.
error: 1 dependencies of derivation '/nix/store/6927x9z785q6yi59vrsgrrxv01nkx2vn-mbrola-3.3-unstable-2024-01-29.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4kr95k4vr5jdlagvfa5m7af6s9r8bcrv-mbrola.patch.drv' failed to build
```
