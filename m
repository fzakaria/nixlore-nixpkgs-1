From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: 4.3.2 -> 4.3.3
Date: Mon, 18 Mar 2024 05:39:24 +0000
Message-ID: <294599.r1942013507@nixpkgs.nixlore.dev>
In-Reply-To: <294599@nixpkgs.nixlore.dev>
References: <294599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294599#pullrequestreview-1942013507
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
1 package marked as broken and skipped:
golden-cheetah-bin

2 packages failed to build:
python311Packages.cnvkit python311Packages.cnvkit.dist

46 packages built:
R R.tex cantor diffoscope diffoscope.dist diffoscope.man jasp-desktop jetbrains.dataspell labplot postgresql12JitPackages.plr postgresql12Packages.plr postgresql13JitPackages.plr postgresql13Packages.plr postgresql14JitPackages.plr postgresql14Packages.plr postgresqlJitPackages.plr postgresqlPackages.plr postgresql16JitPackages.plr postgresql16Packages.plr python311Packages.nbdev python311Packages.nbdev.dist python311Packages.radian python311Packages.radian.dist python311Packages.rchitect python311Packages.rchitect.dist python311Packages.rpy2 python311Packages.rpy2.dist python312Packages.nbdev python312Packages.nbdev.dist python312Packages.radian python312Packages.radian.dist python312Packages.rchitect python312Packages.rchitect.dist python312Packages.rpy2 python312Packages.rpy2.dist quarto rstudio rstudio-server rstudioServerWrapper rstudioWrapper sage sageWithDoc spark spark_3_3 spark_3_4 tests.pkg-config.defaultPkgConfigPackages.libR
```


cnvkit failure is unrelated

Reviewed-by: jbedo <jbedo@users.noreply.github.com>
