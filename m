From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.terra on darwin
Date: Thu, 18 Apr 2024 14:33:09 +0000
Message-ID: <305013.c2064022234@nixpkgs.nixlore.dev>
In-Reply-To: <305013@nixpkgs.nixlore.dev>
References: <305013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305013#issuecomment-2064022234
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something similar happens with `rPackages.sf`


```
ERROR: configuration failed for package ‘sf’
* removing ‘/nix/store/b8fyr26jkqgn39drgii5rbs08496kxy6-r-sf-1.0-16/library/sf’
error: builder for '/nix/store/aal02wn0i69yl75r1xlsirchaqhv9sk7-r-sf-1.0-16.drv' failed with exit code 1;
       last 25 log lines:
       > checking whether the compiler supports GNU C... yes
       > checking whether clang accepts -g... yes
       > checking for clang option to enable C11 features... none needed
       > checking for stdio.h... yes
       > checking for stdlib.h... yes
       > checking for string.h... yes
       > checking for inttypes.h... yes
       > checking for stdint.h... yes
       > checking for strings.h... yes
       > checking for sys/stat.h... yes
       > checking for sys/types.h... yes
       > checking for unistd.h... yes
       > checking for gdal.h... yes
       > checking GDAL: linking with --libs only... yes
       > checking GDAL: /nix/store/fxcm05ffff86lrbv8vpc81csi0im35b3-gdal-3.8.5/share/gdal/pcs.csv readable... no
       > checking GDAL: checking whether PROJ is available for linking:... yes
       > checking GDAL: checking whether PROJ is available for running:... yes
       > configure: GDAL: 3.8.5
       > configure: pkg-config proj exists, will use it
       > configure: using proj.h.
       > configure: PROJ: 9.4.0
       > checking PROJ: checking whether PROJ and sqlite3 are available for linking:... no
       > configure: error: libproj or sqlite3 not found in standard or given locations.
       > ERROR: configuration failed for package ‘sf’
       > * removing ‘/nix/store/b8fyr26jkqgn39drgii5rbs08496kxy6-r-sf-1.0-16/library/sf’
       For full logs, run 'nix log /nix/store/aal02wn0i69yl75r1xlsirchaqhv9sk7-r-sf-1.0-16.drv'.
error: 1 dependencies of derivation '/nix/store/8w4bdyifz96wp54jld564qcfkzpdzfyx-nix-shell.drv' failed to build
Error: Process completed with exit code 1.
```
