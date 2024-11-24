From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty-themes: 0-unstable-2024-08-14 -> 0-unstable-2025-10-24
Date: Sun, 24 Nov 2024 13:55:24 +0000
Message-ID: <338691.c2496015373@nixpkgs.nixlore.dev>
In-Reply-To: <338691@nixpkgs.nixlore.dev>
References: <338691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338691#issuecomment-2496015373
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The licensing situation is a nightmare:
```
$ jq "[.[].license] | unique" themes.json
[
  null,
  "CC-BY-SA-4.0",
  "CC0 1.0",
  "CC0 Public Domain",
  "GNU GPLv3",
  "GPL-3",
  "GPLv3",
  "GPLv3+",
  "LGPL-3.0",
  "MIT",
  "MIT license - https://www.mit.edu/~amini/LICENSE.md",
  "MIT, I prefer credit (and money) to none, but I won't sue",
  "MIT/X11",
  "UPL-1.0"
]
```
