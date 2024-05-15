From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-brother-mfcl2800dw: init at 4.1.0-1
Date: Wed, 15 May 2024 13:58:21 +0000
Message-ID: <311949.c2112624321@nixpkgs.nixlore.dev>
In-Reply-To: <311949@nixpkgs.nixlore.dev>
References: <311949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311949#issuecomment-2112624321
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#cups-brother-mfcl2800dw
> tree result/

 result
├──  etc
│  └──  opt
│     └──  brother
│        └──  Printers
│           └──  MFCL2800DW
│              └──  inf
├──  lib
│  └──  cups
│     └──  filter
│        └──  brother_lpdwrapper_MFCL2800DW -> ../../../opt/brother/Printers/MFCL2800DW/lpd/lpdfilter
├──  opt
│  └──  brother
│     └──  Printers
│        └──  MFCL2800DW
│           ├──  cupswrapper
│           │  ├──  .lpdwrapper-wrapped
│           │  ├──  .paperconfigml2-wrapped
│           │  ├──  brother-MFCL2800DW-cups-en.ppd
│           │  ├──  Copying
│           │  ├──  lpdwrapper
│           │  └──  paperconfigml2
│           ├──  inf
│           │  ├──  .setupPrintcap-wrapped
│           │  ├──  brMFCL2800DWfunc
│           │  ├──  brMFCL2800DWrc
│           │  └──  setupPrintcap
│           ├──  lpd
│           │  ├──  inf
│           │  ├──  x86_64
│           │  │  ├──  .brprintconflsr3-wrapped
│           │  │  ├──  .rawtobr3-wrapped
│           │  │  ├──  brprintconflsr3
│           │  │  └──  rawtobr3
│           │  ├──  .lpdfilter-wrapped
│           │  ├──  brprintconflsr3 -> x86_64/brprintconflsr3
│           │  ├──  lpdfilter
│           │  └──  rawtobr3 -> x86_64/rawtobr3
│           ├──  LICENSE_ENG.txt
│           └──  LICENSE_JPN.txt
├──  share
│  └──  cups
│     └──  model
│        └──  brother-MFCL2800DW-cups-en.ppd -> ../../../opt/brother/Printers/MFCL2800DW/cupswrapper/brother-MFCL2800DW-cups-en.ppd
├──  usr
│  └──  share
│     └──  doc
└──  var
   └──  spool
      └──  lpd
         └──  MFCL2800DW
```
