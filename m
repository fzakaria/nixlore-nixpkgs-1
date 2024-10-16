From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.androguard: clean up dependencies; modernize
Date: Wed, 16 Oct 2024 16:10:59 +0000
Message-ID: <348932.r2373001754@nixpkgs.nixlore.dev>
In-Reply-To: <348932@nixpkgs.nixlore.dev>
References: <348932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348932#pullrequestreview-2373001754
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348932`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man

  :white_check_mark: 11 packages built:

- androguard (python312Packages.androguard)
- androguard.dist (python312Packages.androguard.dist)
- apkleaks
- apkleaks.dist
- fdroidserver
- fdroidserver.dist
- jadx
- python311Packages.androguard
- python311Packages.androguard.dist
- quark-engine
- quark-engine.dist
