From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2/mk-python-derivation: disable catchConflictsHook
Date: Fri, 17 Nov 2023 18:30:43 +0000
Message-ID: <268027.c1816900875@nixpkgs.nixlore.dev>
In-Reply-To: <268027@nixpkgs.nixlore.dev>
References: <268027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268027#issuecomment-1816900875
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little late, but for posterity:

Result of `nixpkgs-review pr 268027` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- neard
- neard.dev
- platypus
- resholve
- resholve.dist

  18 packages built:

- bash-preexec
- bashup-events32
- bashup-events44
- bats
- cvs2svn
- cvs2svn.dist
- git-ftp
- ix
- locate-dominating-file
- mons
- msmtp
- packcc
- pdf2odt
- pypy (pypy2 ,pypy27)
- pypy3 (pypy39)
- pypy310
- shunit2
- yadm
