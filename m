From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: 1.7.3 -> 1.7.4
Date: Tue, 27 Feb 2024 12:45:04 +0000
Message-ID: <291815.c1966466586@nixpkgs.nixlore.dev>
In-Reply-To: <291815@nixpkgs.nixlore.dev>
References: <291815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291815#issuecomment-1966466586
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for this! Looks like the build isn't quite working correctly. One of the patches being carried now fails to apply. Are you able to investigate? Let me know if you need a hand.

```
include/wine/server_protocol.h updated
include/wine/server_protocol.h updated
server/trace.c updated
server/request.h updated
applying patch /nix/store/p2qhadv6sgc1dk60wqxnnnrpsh25ci1l-cert-path.patch
patching file dlls/crypt32/unixlib.c
Hunk #1 succeeded at 660 (offset 6 lines).
applying patch /nix/store/mhdh3kzkmsldjj1l8si043y83dqlx956-vinegar-wine-segregrevert.patch
patching file dlls/ntdll/signal_x86_64.c
Hunk #1 FAILED at 559.
1 out of 1 hunk FAILED -- saving rejects to file dlls/ntdll/signal_x86_64.c.rej
patching file dlls/ntdll/tests/exception.c
Hunk #1 succeeded at 1810 (offset -15 lines).
Hunk #2 FAILED at 3278.
Hunk #3 FAILED at 3618.
Hunk #4 FAILED at 3639.
Hunk #5 succeeded at 3800 (offset -603 lines).
3 out of 5 hunks FAILED -- saving rejects to file dlls/ntdll/tests/exception.c.rej
patching file dlls/ntdll/unix/signal_x86_64.c
Hunk #1 succeeded at 423 with fuzz 2 (offset 10 lines).
Hunk #2 succeeded at 827 (offset 14 lines).
Hunk #3 succeeded at 866 (offset 14 lines).
Hunk #4 succeeded at 898 (offset 14 lines).
Hunk #5 succeeded at 1072 (offset 15 lines).
Hunk #6 succeeded at 1143 (offset 10 lines).
Hunk #7 succeeded at 1376 (offset 6 lines).
Hunk #8 succeeded at 2793 (offset 245 lines).
Hunk #9 succeeded at 2813 with fuzz 1 (offset 247 lines).
```
