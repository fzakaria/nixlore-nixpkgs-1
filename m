From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages.arrow: fix for current CRAN version 14.0.0.2
Date: Fri, 23 Feb 2024 20:57:08 +0000
Message-ID: <289274.c1961979381@nixpkgs.nixlore.dev>
In-Reply-To: <289274@nixpkgs.nixlore.dev>
References: <289274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289274#issuecomment-1961979381
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on `x86_64-linux` `nix-build --pure -A rPackages.arrow` compiles successfully.

```sh
** R
** inst
** byte-compile and prepare package for lazy loading
** help
*** installing help indices
** building package indices
** testing if installed package can be loaded from temporary location
** checking absolute paths in shared objects and dynamic libraries
** testing if installed package can be loaded from final location
** testing if installed package keeps a record of temporary installation path
* DONE (arrow)
installPhase completed in 2 minutes 29 seconds
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/1zs1933axj5xf3wwi60mfsv64c081ck3-r-arrow-14.0.0.2
shrinking /nix/store/1zs1933axj5xf3wwi60mfsv64c081ck3-r-arrow-14.0.0.2/library/arrow/libs/arrow.so
checking for references to /build/ in /nix/store/1zs1933axj5xf3wwi60mfsv64c081ck3-r-arrow-14.0.0.2...
patching script interpreter paths in /nix/store/1zs1933axj5xf3wwi60mfsv64c081ck3-r-arrow-14.0.0.2
/nix/store/1zs1933axj5xf3wwi60mfsv64c081ck3-r-arrow-14.0.0.2/library/arrow/build_arrow_static.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
rewriting symlink /nix/store/1zs1933axj5xf3wwi60mfsv64c081ck3-r-arrow-14.0.0.2/nix-support/propagated-user-env-packages to be relative to /nix/store/1zs1933axj5xf3wwi60mfsv64c081ck3-r-arrow-14.0.0.2
/nix/store/1zs1933axj5xf3wwi60mfsv64c081ck3-r-arrow-14.0.0.2
```
