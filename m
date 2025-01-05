From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: fix and enable strictDeps
Date: Sun, 05 Jan 2025 22:52:07 +0000
Message-ID: <366755.r2530976596@nixpkgs.nixlore.dev>
In-Reply-To: <366755@nixpkgs.nixlore.dev>
References: <366755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366755#pullrequestreview-2530976596
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and tests fine natively on x86_64-linux.

```
4 packages failed to build:
python311Packages.cnvkit python311Packages.cnvkit.dist python312Packages.cnvkit python312Packages.cnvkit.dist

46 packages built:
R R.tex cantor diffoscope diffoscope.dist diffoscope.man garble golden-cheetah-bin jasp-desktop jetbrains.dataspell labplot postgresql13JitPackages.plr postgresql13Packages.plr postgresql14JitPackages.plr postgresql14Packages.plr postgresql15JitPackages.plr postgresql15Packages.plr postgresql16JitPackages.plr postgresql16Packages.plr postgresqlJitPackages.plr postgresqlPackages.plr python311Packages.radian python311Packages.radian.dist python311Packages.rchitect python311Packages.rchitect.dist python311Packages.rpy2 python311Packages.rpy2.dist python312Packages.radian python312Packages.radian.dist python312Packages.rchitect python312Packages.rchitect.dist python312Packages.rpy2 python312Packages.rpy2.dist quarto resorter rstudio rstudio-server rstudioServerWrapper rstudioWrapper sage sageWithDoc spark spark_3_4 spip tests.pkg-config.defaultPkgConfigPackages.libR vscode-extensions.reditorsupport.r
```
