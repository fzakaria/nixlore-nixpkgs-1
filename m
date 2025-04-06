From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_u-config_0.33.1_=E2=86=92_0.33.3?=
Date: Sun, 06 Apr 2025 19:54:45 +0000
Message-ID: <396636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396636
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @marcin-serwin and @illdefined for your work on `u-config`. This package definitely need some improvements. 
Since two prs are ingoing, I created this issue to discuss the change to the derivation.

- #357648:
  - Update to latest upstream release [0.33.3](https://github.com/skeeto/u-config/releases/tag/v0.33.3)
  - build without using Makefile as per [upstream recommendation](https://github.com/skeeto/u-config/blob/master/Makefile)
  - Wrap u-config with pkg-config-wrapper to set the PKG_CONFIG_PATH correctly in dev shells utilising it
  - enable package tests
  - install man page
  - provide meta.mainProgram
  - provide update script
  - add @marcin-serwin as co‐maintainer
- #396618
  - Update to latest upstream release [0.33.3](https://github.com/skeeto/u-config/releases/tag/v0.33.3)
  - build without using Makefile as per [upstream recommendation](https://github.com/skeeto/u-config/blob/master/Makefile)
  - enable building of libc‐free pkg-config versions
  - fetch using fetchurl to allow usage during bootstrapping
  - supplement pkg.m4 from pkg-config
  - enable package tests
  - install man page
  - provide update script
  - provide meta.mainProgram
  - add @illdefined as co‐maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396636
