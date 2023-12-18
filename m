From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn: fix build on riscv
Date: Mon, 18 Dec 2023 17:29:57 +0000
Message-ID: <275084.c1861134822@nixpkgs.nixlore.dev>
In-Reply-To: <275084@nixpkgs.nixlore.dev>
References: <275084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275084#issuecomment-1861134822
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275084` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- adenum
- gef
- pwndbg
- pwntools (python311Packages.pwntools)
- pwntools.dist (python311Packages.pwntools.dist)
- python310Packages.pwntools
- python310Packages.pwntools.dist
- python310Packages.qiling
- python310Packages.qiling.dist
- python310Packages.unicorn
- python310Packages.unicorn.dist
- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist
- python311Packages.angrop
- python311Packages.angrop.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.unicorn
- python311Packages.unicorn.dist
- unicorn

Tested building `pkgsCross.riscv64.unicorn` with both `gcc12Stdenv` and `gcc13Stdenv`.
