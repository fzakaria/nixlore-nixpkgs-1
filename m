From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nchat: 3.67 -> 5.1.29
Date: Sun, 24 Dec 2023 05:03:06 +0000
Message-ID: <276392.c1868433548@nixpkgs.nixlore.dev>
In-Reply-To: <276392@nixpkgs.nixlore.dev>
References: <276392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276392#issuecomment-1868433548
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 276392` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nchat
```sh
nchat> In file included from /tmp/nix-build-nchat-4.13.drv-0/source/lib/tgchat/src/tgchat.cpp:20:
nchat> /tmp/nix-build-nchat-4.13.drv-0/source/lib/tgchat/ext/td/td/telegram/Client.h:11:10: fatal error: 'td/telegram/td_api.h' file not found
nchat> #include "td/telegram/td_api.h"
nchat>          ^~~~~~~~~~~~~~~~~~~~~~
nchat> 1 error generated.
```
