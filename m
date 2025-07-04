From: "keegancsmith" <keegancsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] src-cli: 6.4.0 -> 6.5.0
Date: Fri, 04 Jul 2025 07:46:51 +0000
Message-ID: <421975.r2985968751@nixpkgs.nixlore.dev>
In-Reply-To: <421975@nixpkgs.nixlore.dev>
References: <421975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421975#pullrequestreview-2985968751
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested locally and works

``` shellsession
keegan in 🌐 habitat in nixpkgs on  auto-update/src-cli
❯ ./result/bin/src version
Current version: 6.5.0
Recommended version: 6.5.0 or later

keegan in 🌐 habitat in nixpkgs on  auto-update/src-cli took 4s
❯ ./result/bin/src search 'f:src-cli r:nixpkgs' | cat
✱ 1 results for "f:src-cli r:nixpkgs" in 54ms
--------------------------------------------------------------------------------
(https://sourcegraph.com/github.com/NixOS/nixpkgs/-/blob/pkgs/by-name/sr/src-cli/package.nix)
github.com/NixOS/nixpkgs › package.nix (0 matches)
--------------------------------------------------------------------------------
```

Reviewed-by: keegancsmith <keegancsmith@users.noreply.github.com>
