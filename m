From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.gdalraster: add system deps
Date: Wed, 28 Feb 2024 22:13:54 +0000
Message-ID: <292162.c1970008391@nixpkgs.nixlore.dev>
In-Reply-To: <292162@nixpkgs.nixlore.dev>
References: <292162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292162#issuecomment-1970008391
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
nix-shell -p 'rWrapper.override{packages = with rPackages; [ gdalraster ];}' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/f5b163970956a53d4b82fd052a4a6af22d9bdb3a.tar.gz
```

```sh
configure: CXX: /nix/store/6kpjydf9x7zqa1xq2qipnwr32ki3fs2n-clang-wrapper-16.0.6/bin/c++ -std=gnu++17
checking for gdal-config... no
no
configure: error: gdal-config not found or not executable.
ERROR: configuration failed for package 'gdalraster'
* removing '/nix/store/x3a9m4bxbrhl4yvyf69wxjf27316f3ip-r-gdalraster-1.7.0/library/gdalraster'
error: builder for '/nix/store/6kcwaixkg6qzda7zk7rw49nl2ifwb342-r-gdalraster-1.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > * installing *source* package 'gdalraster' ...
       > ** package 'gdalraster' successfully unpacked and MD5 sums checked
       > ** using staged installation
       > configure: CC: /nix/store/6kpjydf9x7zqa1xq2qipnwr32ki3fs2n-clang-wrapper-16.0.6/bin/cc
       > configure: CXX: /nix/store/6kpjydf9x7zqa1xq2qipnwr32ki3fs2n-clang-wrapper-16.0.6/bin/c++ -std=gnu++17
       > checking for gdal-config... no
       > no
       > configure: error: gdal-config not found or not executable.
       > ERROR: configuration failed for package 'gdalraster'
       > * removing '/nix/store/x3a9m4bxbrhl4yvyf69wxjf27316f3ip-r-gdalraster-1.7.0/library/gdalraster'
       For full logs, run 'nix log /nix/store/6kcwaixkg6qzda7zk7rw49nl2ifwb342-r-gdalraster-1.7.0.drv'.
error: 1 dependencies of derivation '/nix/store/pjg56cbi2xrfw1x2cfm2b3y4h2skf2yn-R-4.3.2-wrapper.drv' failed to build
```
