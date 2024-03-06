From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nchat: 3.67 -> 4.13
Date: Wed, 06 Mar 2024 19:24:04 +0000
Message-ID: <293828.r1920609126@nixpkgs.nixlore.dev>
In-Reply-To: <293828@nixpkgs.nixlore.dev>
References: <293828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293828#pullrequestreview-1920609126
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 293828` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nchat
```
/tmp/nix-build-nchat-4.13.drv-0/source/lib/tgchat/ext/td/td/telegram/Client.h:12:10: fatal error: 'td/telegram/td_api.hpp' file not found
#include "td/telegram/td_api.hpp"
         ^~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```
