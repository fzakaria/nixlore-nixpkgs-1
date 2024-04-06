From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qpakman: init at unstable-2024-03-07
Date: Sat, 06 Apr 2024 01:32:35 +0000
Message-ID: <301876.r1984416327@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876#pullrequestreview-1984416327
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice, just a few relatively minor comments. I just threw a quake1 shareware pak at it to test, basic functionality seems to be working fine:

```shell
$ nix run .#qpakman -- -l ~/Downloads/pak0.pak

**** QPAKMAN v0.67  (C) 2008 Andrew Apted ****

Opened PAK file: /home/john/Downloads/pak0.pak
--------------------------------------------------
   1: +0000000c 00001aa6 : sound/items/r_item1.wav
   2: +00001ab2 00001d18 : sound/items/r_item2.wav
   3: +000037ca 00001f16 : sound/items/health1.wav
   4: +000056e0 00002724 : sound/misc/medkey.wav
   5: +00007e04 000038f2 : sound/misc/runekey.wav
   6: +0000b6f6 00005808 : sound/items/protect.wav
   7: +00010efe 000084dc : sound/items/protect2.wav
   8: +000193da 00005b44 : sound/items/protect3.wav
   9: +0001ef1e 00003dee : sound/items/suit.wav
...
```
