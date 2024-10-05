From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 2.0.8 -> 2.2.0; nim: init updatescript;
Date: Sat, 05 Oct 2024 03:55:10 +0000
Message-ID: <346578.c2394911300@nixpkgs.nixlore.dev>
In-Reply-To: <346578@nixpkgs.nixlore.dev>
References: <346578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346578#issuecomment-2394911300
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
patching file compiler/msgs.nim
Hunk #1 FAILED at 659.
1 out of 1 hunk FAILED -- saving rejects to file compiler/msgs.nim.rej
error: builder for '/nix/store/lj7avzq64ivkzwyl6q68wwriw8l1gy9r-nim-unwrapped-2.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > patching file lib/pure/dynlib.nim
       > Hunk #1 succeeded at 45 with fuzz 2 (offset -11 lines).
       > Hunk #2 succeeded at 87 with fuzz 1 (offset -11 lines).
       > applying patch /nix/store/vw1jfdamdy5gd2qm0kk41afjykj653h7-extra-mangling.patch
       > patching file compiler/modulepaths.nim
       > Hunk #1 succeeded at 79 (offset 9 lines).
       > Hunk #2 succeeded at 94 (offset 9 lines).
       > patching file compiler/msgs.nim
       > Hunk #1 FAILED at 659.
       > 1 out of 1 hunk FAILED -- saving rejects to file compiler/msgs.nim.rej
       For full logs, run 'nix-store -l /nix/store/lj7avzq64ivkzwyl6q68wwriw8l1gy9r-nim-unwrapped-2.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/fzmdg1fg8sz33dhjzb7m1padxsjvlbfb-aarch64-apple-darwin-nim-wrapper-2.2.0.drv' failed to build
```
