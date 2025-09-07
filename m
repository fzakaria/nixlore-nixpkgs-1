From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lazyjj
Date: Sun, 07 Sep 2025 14:59:10 +0000
Message-ID: <370890.c3263833079@nixpkgs.nixlore.dev>
In-Reply-To: <370890@nixpkgs.nixlore.dev>
References: <370890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370890#issuecomment-3263833079
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the tests are failing for me on darwin atm with after https://github.com/NixOS/nixpkgs/pull/440071 looks like still WIP support upstream https://github.com/Cretezy/lazyjj/pull/159
```bash
lazyjj> ---- commander::log::tests::get_head_latest stdout ----
lazyjj> Error: Failed getting current head
lazyjj>
lazyjj> Caused by:
lazyjj>     error: unexpected argument '--config-toml' found
lazyjj>
lazyjj>       tip: a similar argument exists: '--config'
lazyjj>
lazyjj>     Usage: jj log --no-graph --template <TEMPLATE> --revisions <REVSETS> --limit <LIMIT> --no-pager --color <WHEN> --quiet --config <NAME=VALUE> [FILESETS]...
lazyjj>
lazyjj>     For more information, try '--help'.
```
