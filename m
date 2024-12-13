From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megacmd: add ffmpeg and freeimage support; add darwin support
Date: Fri, 13 Dec 2024 06:42:42 +0000
Message-ID: <362308.c2540663819@nixpkgs.nixlore.dev>
In-Reply-To: <362308@nixpkgs.nixlore.dev>
References: <362308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362308#issuecomment-2540663819
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
In file included from ./include/mega/types.h:45,
                 from ./include/mega/proxy.h:25,
                 from ./include/mega/osx/osxutils.h:4,
                 from src/osx/osxutils.mm:1:
./include/mega/posix/megasys.h:116:10: fatal error: curl/curl.h: No such file or directory
  116 | #include <curl/curl.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
```
This is truly curious. Help needed.
