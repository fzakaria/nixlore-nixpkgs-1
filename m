From: "likarum" <likarum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bambu-studio
Date: Thu, 28 Mar 2024 22:36:33 +0000
Message-ID: <293854.c2026250287@nixpkgs.nixlore.dev>
In-Reply-To: <293854@nixpkgs.nixlore.dev>
References: <293854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293854#issuecomment-2026250287
X-GitHub-Login: likarum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compilation is ok now, but... sadly bambu crash:
```
[jeu. mars 28 23:23:32 2024] NET: Registered PF_QIPCRTR protocol family
[jeu. mars 28 23:23:44 2024] bambustu_main[238159]: segfault at 0 ip 0000000000000000 sp 00007ffce740cc98 error 14 in .bambu-studio-wrapped[400000+272000] likely on CPU 4 (core 4, socket 0)
[jeu. mars 28 23:23:44 2024] Code: Unable to access opcode bytes at 0xffffffffffffffd6.
[jeu. mars 28 23:27:56 2024] traps: .pasystray-wrap[239330] trap int3 ip:7fa8da78d4d7 sp:7ffc17423090 error:0 in libglib-2.0.so.0.7800.4[7fa8da747000+97000]
[jeu. mars 28 23:28:58 2024] bambustu_main[243118]: segfault at 0 ip 00007fca22077342 sp 00007ffd4fef9bf8 error 4 in libGLEW.so.2.2.0[7fca22077000+3b000] likely on CPU 10 (core 2, socket 0)
[jeu. mars 28 23:28:58 2024] Code: 44 53 05 00 0f 1f 40 00 48 89 d6 48 89 f9 48 c1 ee 3f 48 01 d6 48 d1 fe 49 89 f2 eb 0d 0f 1f 00 7f 3e 48 83 c1 01 48 83 c0 01 <0f> b6 11 84 d2 75 05 80 38 00 74 3a 38 10 7d e6 4c 8d 46 01 4d 39
[jeu. mars 28 23:32:46 2024] bambustu_main[244174]: segfault at 0 ip 00007f6bb569b342 sp 00007ffc49f60088 error 4 in libGLEW.so.2.2.0[7f6bb569b000+3b000] likely on CPU 5 (core 5, socket 0)
[jeu. mars 28 23:32:46 2024] Code: 44 53 05 00 0f 1f 40 00 48 89 d6 48 89 f9 48 c1 ee 3f 48 01 d6 48 d1 fe 49 89 f2 eb 0d 0f 1f 00 7f 3e 48 83 c1 01 48 83 c0 01 <0f> b6 11 84 d2 75 05 80 38 00 74 3a 38 10 7d e6 4c 8d 46 01 4d 39
[jeu. mars 28 23:33:24 2024] bambustu_main[244708]: segfault at 0 ip 00007fcd1384a342 sp 00007ffee53fc5e8 error 4 in libGLEW.so.2.2.0[7fcd1384a000+3b000] likely on CPU 15 (core 7, socket 0)
[jeu. mars 28 23:33:24 2024] Code: 44 53 05 00 0f 1f 40 00 48 89 d6 48 89 f9 48 c1 ee 3f 48 01 d6 48 d1 fe 49 89 f2 eb 0d 0f 1f 00 7f 3e 48 83 c1 01 48 83 c0 01 <0f> b6 11 84 d2 75 05 80 38 00 74 3a 38 10 7d e6 4c 8d 46 01 4d 39
[jeu. mars 28 23:33:54 2024] bambustu_main[245127]: segfault at 0 ip 00007fa2c6300342 sp 00007ffdfef26d18 error 4 in libGLEW.so.2.2.0[7fa2c6300000+3b000] likely on CPU 8 (core 0, socket 0)
[jeu. mars 28 23:33:54 2024] Code: 44 53 05 00 0f 1f 40 00 48 89 d6 48 89 f9 48 c1 ee 3f 48 01 d6 48 d1 fe 49 89 f2 eb 0d 0f 1f 00 7f 3e 48 83 c1 01 48 83 c0 01 <0f> b6 11 84 d2 75 05 80 38 00 74 3a 38 10 7d e6 4c 8d 46 01 4d 39

```
