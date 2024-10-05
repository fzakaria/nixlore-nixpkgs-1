From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 2.0.8 -> 2.2.0; nim: init updatescript;
Date: Sat, 05 Oct 2024 19:04:28 +0000
Message-ID: <346578.c2395159763@nixpkgs.nixlore.dev>
In-Reply-To: <346578@nixpkgs.nixlore.dev>
References: <346578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346578#issuecomment-2395159763
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs:
```
error: 2 dependencies of derivation '/nix/store/207ndaa7jd4x2il8hiil2qbd6nbga8df-review-shell.drv' failed to build
┏━ 1 Errors:
┃ error: builder for '/nix/store/ls0mbvx6hdmzmzidp36z86f7ahkxrhvq-nim-unwrapped-1.6.20.drv' failed with exit code 1;
┃        last 10 log lines:
┃        > patching file lib/pure/dynlib.nim
┃        > Hunk #1 succeeded at 45 with fuzz 2 (offset -11 lines).
┃        > Hunk #2 succeeded at 87 with fuzz 1 (offset -11 lines).
┃        > applying patch /nix/store/lhkmiqgxabd2z00kbkh3nfgcf7fwd283-extra-mangling.patch
┃        > patching file compiler/modulepaths.nim
┃        > Hunk #1 succeeded at 73 (offset -6 lines).
┃        > Hunk #2 succeeded at 88 (offset -6 lines).
┃        > patching file compiler/modulegraphs.nim
┃        > Hunk #1 FAILED at 503.
┃        > 1 out of 1 hunk FAILED -- saving rejects to file compiler/modulegraphs.nim.rej
┃        For full logs, run 'nix-store -l /nix/store/ls0mbvx6hdmzmzidp36z86f7ahkxrhvq-nim-unwrapped-1.6.20.drv'.
```
Result of `nixpkgs-review pr 346578` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- chawan
- nrpl

  2 packages failed to build:

- nim1
- vimPlugins.fruzzy

  4 packages built:

- nim (nim2)
- nim_lk
- promexplorer
- tridactyl-native
