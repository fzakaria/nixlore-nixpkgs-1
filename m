From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: respect boot java runtime settings
Date: Mon, 17 Jun 2024 15:40:30 +0000
Message-ID: <306712.c2173743273@nixpkgs.nixlore.dev>
In-Reply-To: <306712@nixpkgs.nixlore.dev>
References: <306712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306712#issuecomment-2173743273
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 306712` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)

  16 packages built:

- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside
```
error: builder for '/nix/store/6iadizj083lq495fiyx1d1frbghlhsxn-idea-community-233.13135.103.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >    at org.jetbrains.jpsBootstrap.JpsBootstrapMain.main(JpsBootstrapMain.kt:158)
       >   at org.jetbrains.jpsBootstrap.JpsBootstrapMain.access$main(JpsBootstrapMain.kt:47)
       >     at org.jetbrains.jpsBootstrap.JpsBootstrapMain$Companion.main(JpsBootstrapMain.kt:358)
       >         at org.jetbrains.jpsBootstrap.JpsBootstrapMain.main(JpsBootstrapMain.kt)
       >
       >
       >           ###### ERROR EXIT due to FATAL error: Build finished with errors. See TC artifacts for build log. First error:
       > java:ERROR:error: release version 7 not supported
       >
       > ###### You may try to delete caches at /build/source/build/jps-bootstrap-work and retry
       For full logs, run 'nix log /nix/store/6iadizj083lq495fiyx1d1frbghlhsxn-idea-community-233.13135.103.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/l0f0l8q8w5x05xcqxx7hiva10x98jyn3-idea-community-2024.1.3.drv' failed to build
error: builder for '/nix/store/49zhkbg2rhjkkhzw4jaxx3x7k0rf194x-pycharm-community-233.13135.95.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >  at org.jetbrains.jpsBootstrap.JpsBootstrapMain.main(JpsBootstrapMain.kt:158)
       >   at org.jetbrains.jpsBootstrap.JpsBootstrapMain.access$main(JpsBootstrapMain.kt:47)
       >     at org.jetbrains.jpsBootstrap.JpsBootstrapMain$Companion.main(JpsBootstrapMain.kt:358)
       >         at org.jetbrains.jpsBootstrap.JpsBootstrapMain.main(JpsBootstrapMain.kt)
       >
       >
       >           ###### ERROR EXIT due to FATAL error: Build finished with errors. See TC artifacts for build log. First error:
       > java:ERROR:error: release version 7 not supported
       >
       > ###### You may try to delete caches at /build/source/build/jps-bootstrap-work and retry
       For full logs, run 'nix log /nix/store/49zhkbg2rhjkkhzw4jaxx3x7k0rf194x-pycharm-community-233.13135.95.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/hcw8m70jg1cy4dv75y17xrp9hyz3id00-pycharm-community-2024.1.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/336hr0rlagp39dwww3zfqh77xc4fjig8-review-shell.drv' failed to build
```
