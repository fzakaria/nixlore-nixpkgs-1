From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Sun, 08 Jun 2025 17:20:31 +0000
Message-ID: <414281.c2954185611@nixpkgs.nixlore.dev>
In-Reply-To: <414281@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#issuecomment-2954185611
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414281`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15520640970

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414281-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4g28chsd0nxic2fqx84ppjqzbd04gvf7-coccinelle-1.3.0 \
  /nix/store/qbfv6ckbd9zamkk9gb5anm2qmypzjk5q-cvehound-1.2.1 \
  /nix/store/83kaq1qmqchnngaaxn4i53hpkprc9l1l-cvehound-1.2.1-dist \
  /nix/store/5qa7i30qnf2wwaryf3pzjn66p664dl4n-drbd-9.2.12 \
  /nix/store/wn4pspxn8arvj2wi3mqqp1xnrzcx1w06-drbd-9.2.12 \
  /nix/store/1yw4a3k16ll7fv913vwx2zfdfa0yw1fh-drbd-9.2.12 \
  /nix/store/fppzpbmgr3cy7z3nyz6662ka3r78928n-drbd-9.2.12 \
  /nix/store/lnbgknsc2z3ch74zk48q6kh7za9n632q-drbd-9.2.12 \
  /nix/store/qz0mk1fy4ffdzfaq69bb8g6ni7npyb1z-drbd-9.2.12 \
  /nix/store/50f9pqqk89msiw1281f6hm30crlxfhr9-drbd-9.2.12 \
  /nix/store/vmk8rcdnmvglb7f2wljrfif9c9zvr0qs-drbd-9.2.12 \
  /nix/store/i3pwscw76g358mrg6c5smagdm2hfn3y5-drbd-9.2.12 \
  /nix/store/25jvh68kdr65fch0p3xcnn45dzwspbf2-drbd-9.2.12 \
  /nix/store/abwsfgx6xrgq104nlxq18s2g3w2hg78w-drbd-9.2.12 \
  /nix/store/p4hg0mk78b1aqwgixnmx5yz2a68ss8pc-drbd-9.2.12 \
  /nix/store/mxl9g7xmmanqdv29pkcrp4vvb45m279b-drbd-9.2.12 \
  /nix/store/6x0z31rhhmfdp43bghqpqk5lxf3lza1a-makeHardcodeGsettingsPatch-tests-basic \
  /nix/store/k3blq60fc8x3n3zwca6wjbl2cvhbcmzj-makeHardcodeGsettingsPatch-tests-exists-fn \
  /nix/store/9rpnqdql93zi0zv95xf104f128lvj16y-makeHardcodeGsettingsPatch-tests-patches
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414281-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/kib9v35z1x3maimawdl1pj9r1b673p03-coccinelle-1.3.0 \
  /nix/store/jj97ray2gwck3d5ipngw2c2b16q8qwdq-cvehound-1.2.1 \
  /nix/store/2n2jixy68ym2l4lqy8afnrgfrq98rgql-cvehound-1.2.1-dist \
  /nix/store/36j0wv7mibxx78vrl4fnriln8s7jphds-drbd-9.2.12 \
  /nix/store/pk3bsn4bdms7fprs5zk7mvb9vcxb8n7v-drbd-9.2.12 \
  /nix/store/sfkd7ka6xbi6imzh4aj3z8khi9ns3mij-drbd-9.2.12 \
  /nix/store/s7rq46grmd8virfxcgnhbp74c7bzhjjj-drbd-9.2.12 \
  /nix/store/wfjxv0i89bw4f9d0ly3hcj6m6akhd6a6-drbd-9.2.12 \
  /nix/store/9mqgy5gw3vh3y9kkfv9qax17rmsqykwr-drbd-9.2.12 \
  /nix/store/qjbns9f3pzs5xg7y8d87zcpmlz0n9m5q-drbd-9.2.12 \
  /nix/store/gjhdrazqccg7jch0s9y12rk6jn2nr94z-drbd-9.2.12 \
  /nix/store/2scf9mwgphy3irw1zgjhghvd5q5d3a1y-drbd-9.2.12 \
  /nix/store/xb0jpzdsmdjlz7jmgaq674jw8qhkv7zg-drbd-9.2.12 \
  /nix/store/nh0wynn49vh75pbp9wsflymrwn91fr1y-drbd-9.2.12 \
  /nix/store/ayd4wwy3imip8lb1rv7kz0fq08r6nmys-makeHardcodeGsettingsPatch-tests-basic \
  /nix/store/k3k7khwan7gw23ni4nbmslsxvm697pkc-makeHardcodeGsettingsPatch-tests-exists-fn \
  /nix/store/6ff7wfqypsh7n1wfar2rzl2bwl376d6f-makeHardcodeGsettingsPatch-tests-patches
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414281-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/pv65ffg0sjdkf48wgzq9k6fhyh8dpjks-coccinelle-1.3.0 \
  /nix/store/pcv1b7b23w1v9l1gr04vy1zs38gki6vx-cvehound-1.2.1 \
  /nix/store/3dg9fmwa5qwjmk43hify3d2gajahjnyn-cvehound-1.2.1-dist \
  /nix/store/hpq4id242k5b07gq6p6qgz8nkghlfigp-makeHardcodeGsettingsPatch-tests-basic \
  /nix/store/p8kxysnywwjfnhdv6h25gqzk7dir4zkg-makeHardcodeGsettingsPatch-tests-exists-fn \
  /nix/store/m96hlc187clkhg9dqj5ryjl16axlvh8l-makeHardcodeGsettingsPatch-tests-patches
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414281-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/imx07c020qm5xr81cqif6k4ysx1c732r-coccinelle-1.3.0 \
  /nix/store/8pwqybqy1wazbyqlssh6n0a51br79nyp-cvehound-1.2.1 \
  /nix/store/b2ly52s80d8brcgl73q0b1cqj9dbq9rq-cvehound-1.2.1-dist \
  /nix/store/hq94lch2cbpcv46hs27zin0xpakbfrr7-makeHardcodeGsettingsPatch-tests-basic \
  /nix/store/m55pxfjxjf49afip6rlw9fiv0rakf05q-makeHardcodeGsettingsPatch-tests-exists-fn \
  /nix/store/s8nqbimclaljiwl5lvlys19491w7sjp4-makeHardcodeGsettingsPatch-tests-patches
```
---
### `x86_64-linux` (sandbox = true)

  :x: 10 packages failed to build:

- linuxKernel.packages.linux_6_13.drbd
- linuxPackages_6_13_hardened.drbd (linuxKernel.packages.linux_6_13_hardened.drbd)
- linuxKernel.packages.linux_6_14.drbd
- linuxPackages_6_14_hardened.drbd (linuxKernel.packages.linux_6_14_hardened.drbd)
- linuxPackages_latest.drbd (linuxKernel.packages.linux_6_15.drbd)
- linuxPackages_ham.drbd (linuxKernel.packages.linux_ham.drbd)
- linuxPackages_latest-libre.drbd (linuxKernel.packages.linux_latest_libre.drbd)
- linuxPackages_lqx.drbd (linuxKernel.packages.linux_lqx.drbd)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)

  :white_check_mark: 19 packages built:

- coccinelle
- cvehound
- cvehound.dist
- linuxKernel.packages.linux_5_10.drbd
- linuxPackages_5_10_hardened.drbd (linuxKernel.packages.linux_5_10_hardened.drbd)
- linuxKernel.packages.linux_5_15.drbd
- linuxPackages_5_15_hardened.drbd (linuxKernel.packages.linux_5_15_hardened.drbd)
- linuxKernel.packages.linux_5_4.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxPackages_hardened.drbd (linuxPackages_6_12_hardened.drbd)
- linuxPackages_6_1_hardened.drbd (linuxKernel.packages.linux_6_1_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_6_6_hardened.drbd (linuxKernel.packages.linux_6_6_hardened.drbd)
- linuxPackages-libre.drbd (linuxKernel.packages.linux_libre.drbd)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_6_13.drbd
<pre>make -C /nix/store/0lrh90jh03l9v03p4l6vb4hyv5l7b93x-linux-6.13.12-dev/lib/modules/6.13.12/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  COPY    build-6.13.12/Kbuild
  GEN     build-6.13.12/drbd_buildtag.c
  GEN     build-6.13.12/.kernel.config.gz
  COPY    build-6.13.12/drbd-kernel-compat/handshake/Kbuild
make -C ./. -f Makefile.spatch build-6.13.12/compat.patch
  GENPATCHNAMES   6.13.12
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.13.12
  CHK     build-6.13.12/compat.patch
  LN      build-6.13.12/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.13.12/compat.patch ./build-6.13.12/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.13.12/compat.patch
/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash: line 1: build-6.13.12/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.13.12/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/0lrh90jh03l9v03p4l6vb4hyv5l7b93x-linux-6.13.12-dev/lib/modules/6.13.12/source/Makefile:1992: .] Error 2
make[2]: *** [/nix/store/0lrh90jh03l9v03p4l6vb4hyv5l7b93x-linux-6.13.12-dev/lib/modules/6.13.12/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_6_13_hardened.drbd
<pre>make -C /nix/store/rbzrawyibnbigxdq24m33ig1aqasa2jk-linux-hardened-6.13.12-dev/lib/modules/6.13.12-hardened1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  GEN     build-6.13.12-hardened1/drbd_buildtag.c
  COPY    build-6.13.12-hardened1/Kbuild
  GEN     build-6.13.12-hardened1/.kernel.config.gz
make -C ./. -f Makefile.spatch build-6.13.12-hardened1/compat.patch
  COPY    build-6.13.12-hardened1/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.13.12-hardened1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.13.12-hardened1
  CHK     build-6.13.12-hardened1/compat.patch
  LN      build-6.13.12-hardened1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.13.12-hardened1/compat.patch ./build-6.13.12-hardened1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.13.12-hardened1/compat.patch
/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash: line 1: build-6.13.12-hardened1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.13.12-hardened1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/rbzrawyibnbigxdq24m33ig1aqasa2jk-linux-hardened-6.13.12-dev/lib/modules/6.13.12-hardened1/source/Makefile:1992: .] Error 2
make[2]: *** [/nix/store/rbzrawyibnbigxdq24m33ig1aqasa2jk-linux-hardened-6.13.12-dev/lib/modules/6.13.12-hardened1/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_6_14.drbd
<pre>make -C /nix/store/57bb4rjdylw18byc8yqwksqcr3dvvyif-linux-6.14.10-dev/lib/modules/6.14.10/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
make -C ./. -f Makefile.spatch build-6.14.10/compat.patch
  GEN     build-6.14.10/drbd_buildtag.c
  GEN     build-6.14.10/.kernel.config.gz
  COPY    build-6.14.10/Kbuild
  COPY    build-6.14.10/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.14.10
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.14.10
  CHK     build-6.14.10/compat.patch
  LN      build-6.14.10/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.14.10/compat.patch ./build-6.14.10/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.14.10/compat.patch
/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash: line 1: build-6.14.10/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.14.10/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/57bb4rjdylw18byc8yqwksqcr3dvvyif-linux-6.14.10-dev/lib/modules/6.14.10/source/Makefile:1992: .] Error 2
make[2]: *** [/nix/store/57bb4rjdylw18byc8yqwksqcr3dvvyif-linux-6.14.10-dev/lib/modules/6.14.10/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_6_14_hardened.drbd
<pre>make -C /nix/store/zkxpqa582xvq3ficqzb61c41jizfbp8h-linux-hardened-6.14.8-dev/lib/modules/6.14.8-hardened1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  COPY    build-6.14.8-hardened1/Kbuild
  GEN     build-6.14.8-hardened1/drbd_buildtag.c
  GEN     build-6.14.8-hardened1/.kernel.config.gz
  COPY    build-6.14.8-hardened1/drbd-kernel-compat/handshake/Kbuild
make -C ./. -f Makefile.spatch build-6.14.8-hardened1/compat.patch
  GENPATCHNAMES   6.14.8-hardened1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.14.8-hardened1
  CHK     build-6.14.8-hardened1/compat.patch
  LN      build-6.14.8-hardened1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.14.8-hardened1/compat.patch ./build-6.14.8-hardened1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.14.8-hardened1/compat.patch
/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash: line 1: build-6.14.8-hardened1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.14.8-hardened1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/zkxpqa582xvq3ficqzb61c41jizfbp8h-linux-hardened-6.14.8-dev/lib/modules/6.14.8-hardened1/source/Makefile:1996: .] Error 2
make[2]: *** [/nix/store/zkxpqa582xvq3ficqzb61c41jizfbp8h-linux-hardened-6.14.8-dev/lib/modules/6.14.8-hardened1/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_latest.drbd
<pre>make -C /nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  GEN     build-6.15.1/drbd_buildtag.c
  COPY    build-6.15.1/Kbuild
  GEN     build-6.15.1/.kernel.config.gz
  COPY    build-6.15.1/drbd-kernel-compat/handshake/Kbuild
make -C ./. -f Makefile.spatch build-6.15.1/compat.patch
  GENPATCHNAMES   6.15.1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.15.1
  CHK     build-6.15.1/compat.patch
  LN      build-6.15.1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.15.1/compat.patch ./build-6.15.1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.15.1/compat.patch
/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash: line 1: build-6.15.1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.15.1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_ham.drbd
<pre>make -C /nix/store/libzqmggc45b759g5r6ih9zq7fq73984-linux-6.13.12-dev/lib/modules/6.13.12/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  GEN     build-6.13.12/drbd_buildtag.c
  COPY    build-6.13.12/Kbuild
  GEN     build-6.13.12/.kernel.config.gz
  COPY    build-6.13.12/drbd-kernel-compat/handshake/Kbuild
make -C ./. -f Makefile.spatch build-6.13.12/compat.patch
  GENPATCHNAMES   6.13.12
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.13.12
  CHK     build-6.13.12/compat.patch
  LN      build-6.13.12/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.13.12/compat.patch ./build-6.13.12/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.13.12/compat.patch
/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash: line 1: build-6.13.12/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.13.12/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/libzqmggc45b759g5r6ih9zq7fq73984-linux-6.13.12-dev/lib/modules/6.13.12/source/Makefile:1992: .] Error 2
make[2]: *** [/nix/store/libzqmggc45b759g5r6ih9zq7fq73984-linux-6.13.12-dev/lib/modules/6.13.12/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_latest-libre.drbd
<pre>make -C /nix/store/ajgy502pp894rljhn28pznypvzsisf3d-linux-libre-6.15.1-dev/lib/modules/6.15.1-gnu/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  COPY    build-6.15.1-gnu/Kbuild
  GEN     build-6.15.1-gnu/drbd_buildtag.c
  GEN     build-6.15.1-gnu/.kernel.config.gz
  COPY    build-6.15.1-gnu/drbd-kernel-compat/handshake/Kbuild
make -C ./. -f Makefile.spatch build-6.15.1-gnu/compat.patch
  GENPATCHNAMES   6.15.1-gnu
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.15.1-gnu
  CHK     build-6.15.1-gnu/compat.patch
  LN      build-6.15.1-gnu/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.15.1-gnu/compat.patch ./build-6.15.1-gnu/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.15.1-gnu/compat.patch
/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash: line 1: build-6.15.1-gnu/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.15.1-gnu/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/ajgy502pp894rljhn28pznypvzsisf3d-linux-libre-6.15.1-dev/lib/modules/6.15.1-gnu/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/ajgy502pp894rljhn28pznypvzsisf3d-linux-libre-6.15.1-dev/lib/modules/6.15.1-gnu/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_lqx.drbd
<pre>make -C /nix/store/k1mvxd1h5bjsj7a3i1li2488rhinm8r8-linux-lqx-6.14.9-dev/lib/modules/6.14.9-lqx1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  COPY    build-6.14.9-lqx1/Kbuild
  GEN     build-6.14.9-lqx1/drbd_buildtag.c
  GEN     build-6.14.9-lqx1/.kernel.config.gz
make -C ./. -f Makefile.spatch build-6.14.9-lqx1/compat.patch
  COPY    build-6.14.9-lqx1/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.14.9-lqx1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.14.9-lqx1
  CHK     build-6.14.9-lqx1/compat.patch
  LN      build-6.14.9-lqx1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.14.9-lqx1/compat.patch ./build-6.14.9-lqx1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.14.9-lqx1/compat.patch
/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash: line 1: build-6.14.9-lqx1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.14.9-lqx1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/k1mvxd1h5bjsj7a3i1li2488rhinm8r8-linux-lqx-6.14.9-dev/lib/modules/6.14.9-lqx1/source/Makefile:1990: .] Error 2
make[2]: *** [/nix/store/k1mvxd1h5bjsj7a3i1li2488rhinm8r8-linux-lqx-6.14.9-dev/lib/modules/6.14.9-lqx1/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_xanmod_latest.drbd
<pre>make -C /nix/store/vrzw91c6yyvh40w51hl38iq2wcw7rzcc-linux-xanmod-6.14.9-dev/lib/modules/6.14.9-xanmod1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  GEN     build-6.14.9-xanmod1/drbd_buildtag.c
  COPY    build-6.14.9-xanmod1/Kbuild
  GEN     build-6.14.9-xanmod1/.kernel.config.gz
  COPY    build-6.14.9-xanmod1/drbd-kernel-compat/handshake/Kbuild
make -C ./. -f Makefile.spatch build-6.14.9-xanmod1/compat.patch
  GENPATCHNAMES   6.14.9-xanmod1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.14.9-xanmod1
  CHK     build-6.14.9-xanmod1/compat.patch
  LN      build-6.14.9-xanmod1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.14.9-xanmod1/compat.patch ./build-6.14.9-xanmod1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.14.9-xanmod1/compat.patch
/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash: line 1: build-6.14.9-xanmod1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.14.9-xanmod1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/vrzw91c6yyvh40w51hl38iq2wcw7rzcc-linux-xanmod-6.14.9-dev/lib/modules/6.14.9-xanmod1/source/Makefile:1990: .] Error 2
make[2]: *** [/nix/store/vrzw91c6yyvh40w51hl38iq2wcw7rzcc-linux-xanmod-6.14.9-dev/lib/modules/6.14.9-xanmod1/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_zen.drbd
<pre>make -C /nix/store/8haqfzdw4gg0zdbs8dbm37b5ngyy7773-linux-zen-6.14.9-dev/lib/modules/6.14.9-zen1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  GEN     build-6.14.9-zen1/drbd_buildtag.c
  GEN     build-6.14.9-zen1/.kernel.config.gz
  COPY    build-6.14.9-zen1/Kbuild
make -C ./. -f Makefile.spatch build-6.14.9-zen1/compat.patch
  COPY    build-6.14.9-zen1/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.14.9-zen1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.14.9-zen1
  CHK     build-6.14.9-zen1/compat.patch
  LN      build-6.14.9-zen1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.14.9-zen1/compat.patch ./build-6.14.9-zen1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.14.9-zen1/compat.patch
/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash: line 1: build-6.14.9-zen1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.14.9-zen1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/8haqfzdw4gg0zdbs8dbm37b5ngyy7773-linux-zen-6.14.9-dev/lib/modules/6.14.9-zen1/source/Makefile:1990: .] Error 2
make[2]: *** [/nix/store/8haqfzdw4gg0zdbs8dbm37b5ngyy7773-linux-zen-6.14.9-dev/lib/modules/6.14.9-zen1/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 8 packages failed to build:

- linuxKernel.packages.linux_5_4.drbd
- linuxKernel.packages.linux_6_13.drbd
- linuxPackages_6_13_hardened.drbd (linuxKernel.packages.linux_6_13_hardened.drbd)
- linuxKernel.packages.linux_6_14.drbd
- linuxPackages_6_14_hardened.drbd (linuxKernel.packages.linux_6_14_hardened.drbd)
- linuxPackages_latest.drbd (linuxKernel.packages.linux_6_15.drbd)
- linuxPackages_ham.drbd (linuxKernel.packages.linux_ham.drbd)
- linuxPackages_latest-libre.drbd (linuxKernel.packages.linux_latest_libre.drbd)

  :white_check_mark: 17 packages built:

- coccinelle
- cvehound
- cvehound.dist
- linuxKernel.packages.linux_5_10.drbd
- linuxPackages_5_10_hardened.drbd (linuxKernel.packages.linux_5_10_hardened.drbd)
- linuxKernel.packages.linux_5_15.drbd
- linuxPackages_5_15_hardened.drbd (linuxKernel.packages.linux_5_15_hardened.drbd)
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxPackages_hardened.drbd (linuxPackages_6_12_hardened.drbd)
- linuxPackages_6_1_hardened.drbd (linuxKernel.packages.linux_6_1_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_6_6_hardened.drbd (linuxKernel.packages.linux_6_6_hardened.drbd)
- linuxPackages-libre.drbd (linuxKernel.packages.linux_libre.drbd)
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_6_13.drbd
<pre>make -C /nix/store/a42qs8bn6q1hv22w7qm83wm81q1fa6gj-linux-6.13.12-dev/lib/modules/6.13.12/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
make -C ./. -f Makefile.spatch build-6.13.12/compat.patch
  COPY    build-6.13.12/Kbuild
  GEN     build-6.13.12/drbd_buildtag.c
  GEN     build-6.13.12/.kernel.config.gz
  COPY    build-6.13.12/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.13.12
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.13.12
  CHK     build-6.13.12/compat.patch
  LN      build-6.13.12/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.13.12/compat.patch ./build-6.13.12/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.13.12/compat.patch
/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash: line 1: build-6.13.12/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.13.12/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/a42qs8bn6q1hv22w7qm83wm81q1fa6gj-linux-6.13.12-dev/lib/modules/6.13.12/source/Makefile:1992: .] Error 2
make[2]: *** [/nix/store/a42qs8bn6q1hv22w7qm83wm81q1fa6gj-linux-6.13.12-dev/lib/modules/6.13.12/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_6_13_hardened.drbd
<pre>make -C /nix/store/lk08qxpj3da7bdvav4315yyfvwvvhf6m-linux-hardened-6.13.12-dev/lib/modules/6.13.12-hardened1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  COPY    build-6.13.12-hardened1/Kbuild
  GEN     build-6.13.12-hardened1/drbd_buildtag.c
  GEN     build-6.13.12-hardened1/.kernel.config.gz
  COPY    build-6.13.12-hardened1/drbd-kernel-compat/handshake/Kbuild
make -C ./. -f Makefile.spatch build-6.13.12-hardened1/compat.patch
  GENPATCHNAMES   6.13.12-hardened1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.13.12-hardened1
  CHK     build-6.13.12-hardened1/compat.patch
  LN      build-6.13.12-hardened1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.13.12-hardened1/compat.patch ./build-6.13.12-hardened1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.13.12-hardened1/compat.patch
/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash: line 1: build-6.13.12-hardened1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.13.12-hardened1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/lk08qxpj3da7bdvav4315yyfvwvvhf6m-linux-hardened-6.13.12-dev/lib/modules/6.13.12-hardened1/source/Makefile:1992: .] Error 2
make[2]: *** [/nix/store/lk08qxpj3da7bdvav4315yyfvwvvhf6m-linux-hardened-6.13.12-dev/lib/modules/6.13.12-hardened1/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_6_14.drbd
<pre>make -C /nix/store/fcddpp1q7y9xf9s1vyrz7hp1c04vpnsj-linux-6.14.10-dev/lib/modules/6.14.10/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
make -C ./. -f Makefile.spatch build-6.14.10/compat.patch
  GEN     build-6.14.10/drbd_buildtag.c
  COPY    build-6.14.10/Kbuild
  GEN     build-6.14.10/.kernel.config.gz
  COPY    build-6.14.10/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.14.10
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.14.10
  CHK     build-6.14.10/compat.patch
  LN      build-6.14.10/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.14.10/compat.patch ./build-6.14.10/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.14.10/compat.patch
/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash: line 1: build-6.14.10/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.14.10/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/fcddpp1q7y9xf9s1vyrz7hp1c04vpnsj-linux-6.14.10-dev/lib/modules/6.14.10/source/Makefile:1992: .] Error 2
make[2]: *** [/nix/store/fcddpp1q7y9xf9s1vyrz7hp1c04vpnsj-linux-6.14.10-dev/lib/modules/6.14.10/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_6_14_hardened.drbd
<pre>make -C /nix/store/lnhy831grk8vpjzj8pa0qs87drn50xqi-linux-hardened-6.14.8-dev/lib/modules/6.14.8-hardened1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
make -C ./. -f Makefile.spatch build-6.14.8-hardened1/compat.patch
  COPY    build-6.14.8-hardened1/Kbuild
  GEN     build-6.14.8-hardened1/drbd_buildtag.c
  GEN     build-6.14.8-hardened1/.kernel.config.gz
  COPY    build-6.14.8-hardened1/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.14.8-hardened1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.14.8-hardened1
  CHK     build-6.14.8-hardened1/compat.patch
  LN      build-6.14.8-hardened1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.14.8-hardened1/compat.patch ./build-6.14.8-hardened1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.14.8-hardened1/compat.patch
/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash: line 1: build-6.14.8-hardened1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.14.8-hardened1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/lnhy831grk8vpjzj8pa0qs87drn50xqi-linux-hardened-6.14.8-dev/lib/modules/6.14.8-hardened1/source/Makefile:1996: .] Error 2
make[2]: *** [/nix/store/lnhy831grk8vpjzj8pa0qs87drn50xqi-linux-hardened-6.14.8-dev/lib/modules/6.14.8-hardened1/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_latest.drbd
<pre>make -C /nix/store/p52fvjjh1gr4csi6zvvazf63wk5wibgb-linux-6.15.1-dev/lib/modules/6.15.1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
make -C ./. -f Makefile.spatch build-6.15.1/compat.patch
  GEN     build-6.15.1/drbd_buildtag.c
  COPY    build-6.15.1/Kbuild
  GEN     build-6.15.1/.kernel.config.gz
  COPY    build-6.15.1/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.15.1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.15.1
  CHK     build-6.15.1/compat.patch
  LN      build-6.15.1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.15.1/compat.patch ./build-6.15.1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.15.1/compat.patch
/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash: line 1: build-6.15.1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.15.1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/p52fvjjh1gr4csi6zvvazf63wk5wibgb-linux-6.15.1-dev/lib/modules/6.15.1/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/p52fvjjh1gr4csi6zvvazf63wk5wibgb-linux-6.15.1-dev/lib/modules/6.15.1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_ham.drbd
<pre>make -C /nix/store/rddv6dsaz5h9ngyy84v6a0a2bjx35y2j-linux-6.13.12-dev/lib/modules/6.13.12/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  COPY    build-6.13.12/Kbuild
  GEN     build-6.13.12/drbd_buildtag.c
  GEN     build-6.13.12/.kernel.config.gz
make -C ./. -f Makefile.spatch build-6.13.12/compat.patch
  COPY    build-6.13.12/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.13.12
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.13.12
  CHK     build-6.13.12/compat.patch
  LN      build-6.13.12/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.13.12/compat.patch ./build-6.13.12/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.13.12/compat.patch
/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash: line 1: build-6.13.12/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.13.12/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/rddv6dsaz5h9ngyy84v6a0a2bjx35y2j-linux-6.13.12-dev/lib/modules/6.13.12/source/Makefile:1992: .] Error 2
make[2]: *** [/nix/store/rddv6dsaz5h9ngyy84v6a0a2bjx35y2j-linux-6.13.12-dev/lib/modules/6.13.12/source/Makefile:251: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_latest-libre.drbd
<pre>make -C /nix/store/k2ip9qzby8kspl6idral4g11dxyixn79-linux-libre-6.15.1-dev/lib/modules/6.15.1-gnu/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  COPY    build-6.15.1-gnu/Kbuild
  GEN     build-6.15.1-gnu/drbd_buildtag.c
  GEN     build-6.15.1-gnu/.kernel.config.gz
  COPY    build-6.15.1-gnu/drbd-kernel-compat/handshake/Kbuild
make -C ./. -f Makefile.spatch build-6.15.1-gnu/compat.patch
  GENPATCHNAMES   6.15.1-gnu
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.15.1-gnu
  CHK     build-6.15.1-gnu/compat.patch
  LN      build-6.15.1-gnu/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.15.1-gnu/compat.patch ./build-6.15.1-gnu/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.15.1-gnu/compat.patch
/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash: line 1: build-6.15.1-gnu/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.15.1-gnu/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/k2ip9qzby8kspl6idral4g11dxyixn79-linux-libre-6.15.1-dev/lib/modules/6.15.1-gnu/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/k2ip9qzby8kspl6idral4g11dxyixn79-linux-libre-6.15.1-dev/lib/modules/6.15.1-gnu/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- coccinelle
- cvehound
- cvehound.dist
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- coccinelle
- cvehound
- cvehound.dist
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches
