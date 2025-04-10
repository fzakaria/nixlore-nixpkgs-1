From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: 1.11.96 -> 1.11.97
Date: Thu, 10 Apr 2025 13:57:15 +0000
Message-ID: <397197.r2756950404@nixpkgs.nixlore.dev>
In-Reply-To: <397197@nixpkgs.nixlore.dev>
References: <397197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397197#pullrequestreview-2756950404
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`desktopYarnHash` has a hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/p2w2qxibr21v56jyrsj792pvwh4dn8vx-offline.drv':
         specified: sha256-ApCUkiUvtNaE6NJ9j4ChpQL2y5HSGyHCjRhDc9JRRls=
            got:    sha256-HI/aRf9pGao8m8z3oA0wdbjDQth3zijJeskV2D+KsgM=
```
