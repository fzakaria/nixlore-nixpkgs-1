From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cernlib: 2006 -> 2024.06.12.0
Date: Tue, 03 Sep 2024 03:52:49 +0000
Message-ID: <336597.c2325556114@nixpkgs.nixlore.dev>
In-Reply-To: <336597@nixpkgs.nixlore.dev>
References: <336597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336597#issuecomment-2325556114
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @smancill I've included your patch. Would you mind sending it to Ulrich and Andrii https://arxiv.org/abs/2303.07506 so that it can be included in the next GPL version?

I could do that on the next days.

But there seem to be still some issues:

```
$ ./results/cernlib/bin/dzedit

 Calling 2024.06.12.0 version of dzedit-X11...

./results/cernlib/bin/dzedit: line 46: /nix/store/pcm4pyc55ql281alca9s0x95ixnfswzb-cernlib-2024.06.12.0/2024.06.12.0/bin/dzeX11: No such file or directory

$ ./results/cernlib/bin/paw

 Calling 2024.06.12.0 version of paw-X11

./results/cernlib/bin/paw: line 59: /nix/store/pcm4pyc55ql281alca9s0x95ixnfswzb-cernlib-2024.06.12.0/2024.06.12.0/bin/pawX11: No such file or directory
rm: cannot remove 'paw.metafile': No such file or directory

$ ./results/cernlib/bin/fatsrv

Program received signal SIGILL: Illegal instruction.

Backtrace for this error:
#0  0x100984ae6
#1  0x100983c25
#2  0x7fff207f6d7c
#3  0x7fff20704053
#4  0x7fff207045b2
Illegal instruction: 4
```
