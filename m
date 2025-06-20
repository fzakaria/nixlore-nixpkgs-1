From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: handbrake
Date: Fri, 20 Jun 2025 16:28:32 +0000
Message-ID: <418398.c2992200207@nixpkgs.nixlore.dev>
In-Reply-To: <418398@nixpkgs.nixlore.dev>
References: <418398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418398#issuecomment-2992200207
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My log too:
```nix
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/bwy49j88igslajj3x9ldv7l6qfdgh7l2-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in scripts
scripts/mac-toolchain-build: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
scripts/create_flatpak_manifest.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/pyt>
scripts/mingw-w64-build: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
scripts/localization/translate_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
scripts/localization/translate_win.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
scripts/repo-info.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
scripts/tag-release.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
scripts/quotestring.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3"
scripts/build-presets.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
scripts/create_resources.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3"
patching script interpreter paths in gtk/data/
gtk/data/version.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./make/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/l2hm9wbf1ch32dcylza4icsqjr6zxryz-handbrake-1.9.2 --disable-df-fetch --disable-df-verify --harden
probe: build tuple...(pass) x86_64-pc-linux-gnu
find: ar...(pass) /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar
find: cp...(pass) /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/cp
find: gm4...(pass) /nix/store/iv9c9j00j8ffg7j1ph8h72r1clzhlpzr-gnum4-1.4.19/bin/m4
find: mkdir...(pass) /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/mkdir
find: gpatch...(pass) /nix/store/c9xmgszbf6i4dfq9r953khk9d7fdqigw-patch-2.8/bin/patch
find: rm...(pass) /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/rm
find: ranlib...(pass) /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ranlib
find: strip...(pass) /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/strip
find: gtar...(pass) /nix/store/lp82dcnrzljyix6yigwzrlpr1smvpmb0-gnutar-1.35/bin/tar
find: python3...(pass) /nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3
find: gcc...(pass) /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc
find: gmake...(pass) /nix/store/6bwp1y45zlyvpr4ja2sk1yi9v5mrs94x-gnumake-4.4.1/bin/make
find: autoconf...(pass) /nix/store/xk2imnmfvs9i6nngdy7vasd4i543bjw6-autoconf-2.72/bin/autoconf
find: automake...(pass) /nix/store/j2dakc0rx113qhwacrnhyq16faqd73w6-automake-1.16.5/bin/automake
find: libtool...(pass) /nix/store/a86k6s8rl5la895vgsnpb6bwsn9k8m4a-libtool-2.5.4/bin/libtool
find: lipo...(fail) not found
find: pkg-config...(pass) /nix/store/h5khrpnjj3fb182sc32fx1z75w0lhksy-pkg-config-wrapper-0.29.2/bin/pkg-config
find: cargo...(fail) not found
find: cargo-cbuild...(fail) not found
find: xcodebuild...(fail) not found
probe: checking for -Oz...(pass) end
compute: available architectures...(pass) x86_64
probe: number of CPU cores...(pass) 4
probe: repo info...(fail) code 1
probe: version.txt...(pass)
compute: project data...(pass) HandBrake (release)
version probe: autoconf 2.69.0...(pass) 2.72
version probe: automake 1.13.0...(pass) 1.16.5
version probe: pkg-config 0.27.0...(pass) 0.29.2
compute: host tuple...(pass) x86_64-pc-linux-gnu
probe: numa...(pass) 
probe: strerror_r...(pass) 
probe: checking for -Wno-format-truncation...(pass) end
compute: makevar SRC/    = ..
compute: makevar BUILD/  = .
compute: makevar PREFIX/ = /nix/store/l2hm9wbf1ch32dcylza4icsqjr6zxryz-handbrake-1.9.2
mkdir: ./build
chdir: ./build
write: GNUmakefile
mkdir: project
write: project/handbrake.m4
write: distfile.cfg
-------------------------------------------------------------------------------
Build system:       x86_64-pc-linux-gnu
Host system:        x86_64-pc-linux-gnu
Target platform:    linux
Harden:             True
Sandbox:            False (not supported on target platform)
Enable FDK-AAC:     False
Enable FFmpeg AAC:  True (required on target platform)
Enable MediaFound.: False (not supported on target platform)
...skipping...
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc -std=gnu99 -pipe -fmessage-length=0 -Wall -Wno-format-truncation -g0 -O3 -mfpmath=sse -msse2 -f>
../libhb/encsvtav1.c: In function 'encsvtInit':
../libhb/encsvtav1.c:102:56: error: passing argument 2 of 'svt_av1_enc_init_handle' from incompatible pointer type [-Wincompatible-pointer-types]
  102 |     svt_ret = svt_av1_enc_init_handle(&pv->svt_handle, pv, &pv->enc_params);
      |                                                        ^~
      |                                                        |
      |                                                        hb_work_private_t * {aka struct hb_work_private_s *}
In file included from ../libhb/encsvtav1.c:20:
/nix/store/k435iixv3dwchilcp1kqdnvk07psvz3m-svt-av1-3.0.2/include/svt-av1/EbSvtAv1Enc.h:969:31: note: expected 'EbSvtAv1EncConfiguration *' but argument is of type 'h>
  969 |     EbSvtAv1EncConfiguration *config_ptr); // config_ptr will be loaded with default params from the library
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
../libhb/encsvtav1.c:102:15: error: too many arguments to function 'svt_av1_enc_init_handle'
  102 |     svt_ret = svt_av1_enc_init_handle(&pv->svt_handle, pv, &pv->enc_params);
      |               ^~~~~~~~~~~~~~~~~~~~~~~
/nix/store/k435iixv3dwchilcp1kqdnvk07psvz3m-svt-av1-3.0.2/include/svt-av1/EbSvtAv1Enc.h:967:20: note: declared here
  967 | EB_API EbErrorType svt_av1_enc_init_handle(
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
make: *** [../libhb/module.rules:12: libhb/encsvtav1.o] Error 1
make: Leaving directory '/build/source/build'
```

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`
