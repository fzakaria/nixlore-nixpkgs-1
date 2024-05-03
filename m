From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: apply patch for CVE-2024-27322
Date: Fri, 03 May 2024 15:17:35 +0000
Message-ID: <308781.c2093227813@nixpkgs.nixlore.dev>
In-Reply-To: <308781@nixpkgs.nixlore.dev>
References: <308781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308781#issuecomment-2093227813
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- jasp-desktop
- python311Packages.cnvkit
- python311Packages.cnvkit.dist

  43 packages built:

- R
- R.tex
- cantor
- diffoscope
- diffoscope.dist
- diffoscope.man
- jetbrains.dataspell
- labplot
- ocamlPackages.ocaml-r
- postgresql12JitPackages.plr
- postgresql12Packages.plr
- postgresql13JitPackages.plr
- postgresql13Packages.plr
- postgresql14JitPackages.plr
- postgresql14Packages.plr
- postgresql15JitPackages.plr
- postgresql15Packages.plr
- postgresql16JitPackages.plr
- postgresql16Packages.plr
- python311Packages.radian
- python311Packages.radian.dist
- python311Packages.rchitect
- python311Packages.rchitect.dist
- python311Packages.rpy2
- python311Packages.rpy2.dist
- python312Packages.radian
- python312Packages.radian.dist
- python312Packages.rchitect
- python312Packages.rchitect.dist
- python312Packages.rpy2
- python312Packages.rpy2.dist
- quarto
- rWrapper
- radianWrapper
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
- spark
- spark_3_4
- vscode-extensions.reditorsupport.r

The `jad-desktop` failure was caused by an OOM, I have been to rebuilt it with no issue on less busy system. The `cnvkit` failures do not seem to be related to this change.
