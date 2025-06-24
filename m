From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix: 2.28.3 -> 2.28.4, 2.29.0 -> 2.29.1, 2.24.14 -> 2.24.15
Date: Tue, 24 Jun 2025 16:50:32 +0000
Message-ID: <419603.c3001195780@nixpkgs.nixlore.dev>
In-Reply-To: <419603@nixpkgs.nixlore.dev>
References: <419603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419603#issuecomment-3001195780
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 11 Running phase: unpackPhase
 12 @nix {"action":"setPhase","phase":"unpackPhase"}
 13 unpacking source archive /nix/store/0mvy52xy5ymq3080pxkr25xy97pfk1m3-source
 14 source root is source
 15 Running phase: patchPhase
 16 @nix {"action":"setPhase","phase":"patchPhase"}
 17 applying patch /nix/store/3bal0hf39zp5p75xz45gihanq9493cvb-ghsa-g948-229j-48j3-2.24.patch
 18 patching file src/libstore/local-store.cc
 19 Hunk #1 succeeded at 176 (offset -11 lines).
 20 Hunk #2 FAILED at 345.
 21 Hunk #3 succeeded at 375 (offset -19 lines).
 22 1 out of 3 hunks FAILED -- saving rejects to file src/libstore/local-store.cc.rej
 23 patching file src/libstore/unix/build/local-derivation-goal.cc
 24 Hunk #1 succeeded at 521 (offset -5 lines).
 25 Hunk #2 succeeded at 1112 (offset -5 lines).
 26 Hunk #3 succeeded at 1217 (offset -5 lines).
 27 Hunk #4 succeeded at 1724 (offset -9 lines).
 28 Hunk #5 succeeded at 3012 (offset -15 lines).
 29 patching file src/libstore/unix/build/local-derivation-goal.hh
 30 patching file src/libutil/file-system.cc
 31 Hunk #1 succeeded at 250 (offset 3 lines).
 32 Hunk #2 succeeded at 260 (offset 3 lines).
 33 Hunk #3 succeeded at 306 (offset 3 lines).
 34 Hunk #4 succeeded at 328 (offset 3 lines).
 35 Hunk #5 succeeded at 370 (offset 3 lines).
 36 Hunk #6 succeeded at 382 (offset 3 lines).
 37 Hunk #7 succeeded at 400 (offset 3 lines).
 38 patching file src/libutil/file-system.hh
 39 Hunk #1 succeeded at 126 (offset -22 lines).
```
