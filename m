From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: package failing with GCC 14
Date: Sat, 08 Mar 2025 12:55:45 +0000
Message-ID: <388196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388196
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While browsing on [zh.fail](https://zh.fail//failed/by-maintainer/_.html), I noticed a bunch of packages that seems to fail to compile with the newer GCC version.

This tracking issue aims to regroup them together to have a broader on affected packages.

When creating a PR to fix one of these packages, mention both this issue and #356812.

##


Thanks to @polygon for providing a full list of remaining packages https://polygon.github.io/fix-nixpkgs-gcc14/

### Progression

- [ ] cdesktopenv #414552
- [x] gerbil
- [x] gerbil-unstable #414581
- [x] gftp #396891
- [x] gnu-smalltalk #430903
- [x] gxmatcheq-lv2 #455874
- [x] iotools #401975
- [x] libkkc #437721
- [x] ~~linuxKernel.packages.linux_5_4.perf~~
- [x] linuxPackages_5_10_hardened.ajantv2 #432561
- [x] linuxPackages_5_10_hardened.tuxedo-keyboard #432561
- [x] linuxPackages_5_15_hardened.ajantv2 #432561
- [x] linuxPackages_6_1_hardened.dddvb #428582
- [x] linuxPackages_zen.digimend
- [x] linuxPackages_zen.rtl8188eus-aircrack
- [x] nfft #430915
- [x] nvi #410629
- [x] osrm-backend #431628
- [x] openvas-smb #441260
- [x] ~~perl538Packages.Wx~~
- [x] ~~perl540Packages.Wx~~
- [x] plasma5Packages.kdb
- [x] python313Packages.cyclonedds-python
- [x] python313Packages.pyjnius #442817
- [x] python313Packages.pysqlcipher3 #475218
- [x] python313Packages.streaming-form-data #415656
- [x] radiance #451240
- [x] scrounge-ntfs #437735

See https://github.com/NixOS/nixpkgs/issues/388196#issuecomment-2888385957 for the previous batch!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388196
