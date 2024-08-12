From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: apply armv6l patches to llvm >= 15 where applicable
Date: Mon, 12 Aug 2024 05:48:13 +0000
Message-ID: <333922.c2283153992@nixpkgs.nixlore.dev>
In-Reply-To: <333922@nixpkgs.nixlore.dev>
References: <333922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333922#issuecomment-2283153992
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean nothing special by intermediary.
There are three distinct patches.
```
$  md5sum pkgs/development/compilers/llvm/**/armv6-scudo-libatomic.patch
e179fdad601bc6cb60cf7a2587354b6b  pkgs/development/compilers/llvm/15/compiler-rt/armv6-scudo-libatomic.patch
e179fdad601bc6cb60cf7a2587354b6b  pkgs/development/compilers/llvm/16/compiler-rt/armv6-scudo-libatomic.patch
e179fdad601bc6cb60cf7a2587354b6b  pkgs/development/compilers/llvm/17/compiler-rt/armv6-scudo-libatomic.patch
e179fdad601bc6cb60cf7a2587354b6b  pkgs/development/compilers/llvm/18/compiler-rt/armv6-scudo-libatomic.patch
ba8b03aef2c271c484275408c1a30b33  pkgs/development/compilers/llvm/19/compiler-rt/armv6-scudo-libatomic.patch
f2e6764468ceca1f4d5b29fa16b92553  pkgs/development/compilers/llvm/common/compiler-rt/armv6-scudo-libatomic.patch
ba8b03aef2c271c484275408c1a30b33  pkgs/development/compilers/llvm/git/compiler-rt/armv6-scudo-libatomic.patch
```
