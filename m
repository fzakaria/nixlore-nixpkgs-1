From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.BioExtAlign: bug fix and add test
Date: Mon, 10 Feb 2025 08:58:44 +0000
Message-ID: <380488.c2647333892@nixpkgs.nixlore.dev>
In-Reply-To: <380488@nixpkgs.nixlore.dev>
References: <380488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380488#issuecomment-2647333892
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kent` fails on `aarch64-linux` with:
```
make[1]: Leaving directory '/build/source/src/hg/lib'
ar rcus ../lib/aarch64/jkOwnLib.a bandExt.o crudeali.o ffAliHelp.o ffSeedExtend.o fuzzyFind.o genoFind.o gfBlatLib.o gfClientLib.o gfInternal.o gfOut.o gfPcrLib.o gfWebLib.o ooc.o patSpace.o splix.o supStitch.o trans3.o xenbig.o xensmall.o
ar: `u' modifier ignored since `D' is the default (see `U')
cp: cannot stat '../lib/x86_64/jkOwnLib.a': No such file or directory
```
