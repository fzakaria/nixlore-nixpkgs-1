From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn: 2.1.0 -> 2.1.1
Date: Sun, 22 Sep 2024 14:04:56 +0000
Message-ID: <343642.c2366805238@nixpkgs.nixlore.dev>
In-Reply-To: <343642@nixpkgs.nixlore.dev>
References: <343642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343642#issuecomment-2366805238
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 343642` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist
- python311Packages.angrop
- python311Packages.angrop.dist
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist

  20 packages built:

- adenum
- gef
- pwndbg
- pwntools (python312Packages.pwntools)
- pwntools.dist (python312Packages.pwntools.dist)
- python311Packages.pwndbg
- python311Packages.pwndbg.dist
- python311Packages.pwntools
- python311Packages.pwntools.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.unicorn
- python311Packages.unicorn.dist
- python312Packages.pwndbg
- python312Packages.pwndbg.dist
- python312Packages.qiling
- python312Packages.qiling.dist
- python312Packages.unicorn
- python312Packages.unicorn.dist
- unicorn
