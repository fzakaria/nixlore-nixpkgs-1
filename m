From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libfprint-2-tod1-vfs0090
Date: Sat, 15 Mar 2025 10:50:55 +0000
Message-ID: <390101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390101
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

on `nixpkgs:master` run `nix build .#libfprint-2-tod1-vfs0090`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/292519456

### Relevant log output

```console
>>> nix log /nix/store/q2sm307ivai0wd7qqwcjihn2w89430f6-libfprint-tod-1.90.7+git20210222+tod1.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/q2sm307ivai0wd7qqwcjihn2w89430f6-libfprint-tod-1.90.7+git20210222+tod1.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fj13460syvp1a7g14wrlr3yv521fzx81-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in tests/test-runner.sh tests/unittest_inspector.py tests/virtual-image.py tests/umockdev-test.py tests/test-generated-hwdb.sh
tests/test-runner.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
tests/unittest_inspector.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/9kbrdkqr6gffanp7kdhy9l471c5xjx5b-python3-3.12.9-env/bin/python3"
tests/virtual-image.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9kbrdkqr6gffanp7kdhy9l471c5xjx5b-python3-3.12.9-env/bin/python3"
tests/umockdev-test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9kbrdkqr6gffanp7kdhy9l471c5xjx5b-python3-3.12.9-env/bin/python3"
tests/test-generated-hwdb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
patching script interpreter paths in ./tests/capture.py ./tests/hwdb-check-unsupported.py ./tests/umockdev-test.py ./tests/unittest_inspector.py ./tests/virtual-device.py ./tests/virtual-image.py ./tests/test-generated-hwdb.sh ./tests/test-runner.sh
./tests/capture.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/9kbrdkqr6gffanp7kdhy9l471c5xjx5b-python3-3.12.9-env/bin/python3"
./tests/hwdb-check-unsupported.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9kbrdkqr6gffanp7kdhy9l471c5xjx5b-python3-3.12.9-env/bin/python3"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1 --libdir=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1/lib --libexecdir=/nix/store/6c95jgb02nijri0v>
The Meson build system
Version: 1.7.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: libfprint
Project version: 1.90.7+git20210222+tod1
C compiler for the host machine: gcc (gcc 14.2.1 "gcc (GCC) 14.2.1 20241116")
C linker for the host machine: gcc ld.bfd 2.43.1
C++ compiler for the host machine: g++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20241116")
C++ linker for the host machine: g++ ld.bfd 2.43.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Compiler for C supports arguments -Wall: YES
Compiler for C supports arguments -Wcast-align: YES
Compiler for C supports arguments -Wformat-nonliteral: YES
Compiler for C supports arguments -Wformat-security: YES
Compiler for C supports arguments -Wformat=2: YES
Compiler for C supports arguments -Wignored-qualifiers: YES
Compiler for C supports arguments -Wlogical-op: YES
Compiler for C supports arguments -Wmissing-declarations: YES
Compiler for C supports arguments -Wmissing-format-attribute: YES
Compiler for C supports arguments -Wmissing-include-dirs: YES
Compiler for C supports arguments -Wmissing-noreturn: YES
Compiler for C supports arguments -Wpointer-arith: YES
Compiler for C supports arguments -Wshadow: YES
Compiler for C supports arguments -Wtype-limits: YES
Compiler for C supports arguments -Wundef: YES
Compiler for C supports arguments -Wunused: YES
Compiler for C supports arguments -Werror=address: YES
Compiler for C supports arguments -Werror=array-bounds: YES
Compiler for C supports arguments -Werror=empty-body: YES
Compiler for C supports arguments -Werror=init-self: YES
Compiler for C supports arguments -Werror=int-to-pointer-cast: YES
Compiler for C supports arguments -Werror=main: YES
Compiler for C supports arguments -Werror=missing-braces: YES
Compiler for C supports arguments -Werror=nonnull: YES
Compiler for C supports arguments -Werror=redundant-decls: YES
Compiler for C supports arguments -Werror=return-type: YES
Compiler for C supports arguments -Werror=sequence-point: YES
Compiler for C supports arguments -Werror=trigraphs: YES
Compiler for C supports arguments -Werror=write-strings: YES
Compiler for C supports arguments -fno-strict-aliasing: YES
Compiler for C supports arguments -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_56: YES
Compiler for C supports arguments -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_56: YES
Compiler for C supports arguments -D_GNU_SOURCE: YES
Compiler for C supports arguments -DG_LOG_DOMAIN="libfprint": YES
Compiler for C supports arguments -Wimplicit-function-declaration: YES
Compiler for C supports arguments -Wmissing-prototypes: YES
Compiler for C supports arguments -Wnested-externs: YES
Compiler for C supports arguments -Wold-style-definition: YES
Compiler for C supports arguments -Wstrict-prototypes: YES
Compiler for C supports arguments -Werror=implicit: YES
Compiler for C supports arguments -Werror=pointer-to-int-cast: YES
meson.build:67: WARNING: Consider using the built-in warning_level option instead of using "-Wall".
meson.build:68: WARNING: Consider using the built-in warning_level option instead of using "-Wall".
Found pkg-config: YES (/nix/store/8cczxvv6hpngc9mxal0wx0lzny4vjp4n-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency glib-2.0 found: YES 2.82.4
Run-time dependency gio-unix-2.0 found: YES 2.82.4
Run-time dependency gobject-2.0 found: YES 2.82.4
Run-time dependency gusb found: YES 0.4.9
Library m found: YES
Run-time dependency cairo found: YES 1.18.2
Run-time dependency pixman-1 found: YES 0.44.2
Dependency pixman-1 found: YES 0.44.2 (cached)
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency nss found: NO (tried pkgconfig and cmake)

meson.build:161:12: ERROR: Problem encountered: NSS is required for the URU4000/URU4500 driver

A full log can be found at /build/source/build/meson-logs/meson-log.txt
lines 26-92/92 (END)
```

### Additional context

I initially ran into this issue, while trying to get `libfprint-tod` to build again by using the following overlay until #388905 is merged:
```nix
  fixups = final: prev: {
    # Remove when https://github.com/NixOS/nixpkgs/pull/388905
    # is merged.
    libfprint-tod = prev.libfprint-tod.overrideAttrs (oldAttrs: rec {
      version = "1.94.9+tod1";
      name = "${oldAttrs.pname}-${version}";
      src = prev.fetchFromGitLab {
        domain = "gitlab.freedesktop.org";
        owner = "3v1n0";
        repo = "libfprint";
        rev = "v${version}";
        hash = "sha256-xkywuFbt8EFJOlIsSN2hhZfMUhywdgJ/uT17uiO3YV4=";
      };
      mesonFlags = oldAttrs.mesonFlags ++ [
        "-Dudev_rules_dir=${placeholder "out"}/lib/udev/rules.d"
      ];
      postPatch =
        oldAttrs.postPatch
        + ''
          patchShebangs ./libfprint/tod/tests/*.sh
        '';
    });
  };
```
but got the following log after a failed build:
```console
>>> nix log /nix/store/nkcnpcxphfjk5x74ifw6z08ny0lwa4qm-libfprint-2-tod1-vfs0090-0.8.5.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/nkcnpcxphfjk5x74ifw6z08ny0lwa4qm-libfprint-2-tod1-vfs0090-0.8.5.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vmiwf1sqasw6sfvca78343gidxf2j932-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/dn42pfaa0w701k30gs4x4905g6w9nwmb-0001-vfs0090-add-missing-explicit-dependencies-in-meson.b.patch
patching file meson.build
applying patch /nix/store/f83gsy4bi22ppp7pq8dzs6rcskbz9w6h-0002-vfs0090-add-missing-linux-limits.h-include.patch
patching file vfs0090.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/slg508ma6lwlmma6nghqlzm2afgf23m4-libfprint-2-tod1-vfs0090-0.8.5 --libdir=/nix>
The Meson build system
Version: 1.7.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: libfprint-tod-vfs0090
Project version: 0.8.5
C compiler for the host machine: gcc (gcc 14.2.1 "gcc (GCC) 14.2.1 20241116")
C linker for the host machine: gcc ld.bfd 2.43.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/8cczxvv6hpngc9mxal0wx0lzny4vjp4n-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libfprint-2-tod-1 found: YES 1.94.9+tod1+tod1
Run-time dependency udev found: YES 257
Run-time dependency nss found: YES 3.101.1
Run-time dependency openssl found: YES 3.4.1
Run-time dependency gusb found: YES 0.4.9
Run-time dependency libfprint-2 found: YES 1.94.9
Run-time dependency glib-2.0 found: YES 2.82.4
Run-time dependency pixman-1 found: YES 0.44.2
Build targets in project: 1
NOTICE: Future-deprecated features used:
 * 0.56.0: {'dependency.get_pkgconfig_variable'}

libfprint-tod-vfs0090 0.8.5

  User defined options
    auto_features: enabled
    bindir       : /nix/store/slg508ma6lwlmma6nghqlzm2afgf23m4-libfprint-2-tod1-vfs0090-0.8.5/bin
    buildtype    : plain
    includedir   : /nix/store/slg508ma6lwlmma6nghqlzm2afgf23m4-libfprint-2-tod1-vfs0090-0.8.5/include
    infodir      : /nix/store/slg508ma6lwlmma6nghqlzm2afgf23m4-libfprint-2-tod1-vfs0090-0.8.5/share/info
    libdir       : /nix/store/slg508ma6lwlmma6nghqlzm2afgf23m4-libfprint-2-tod1-vfs0090-0.8.5/lib
    libexecdir   : /nix/store/slg508ma6lwlmma6nghqlzm2afgf23m4-libfprint-2-tod1-vfs0090-0.8.5/libexec
    localedir    : /nix/store/slg508ma6lwlmma6nghqlzm2afgf23m4-libfprint-2-tod1-vfs0090-0.8.5/share/locale
    mandir       : /nix/store/slg508ma6lwlmma6nghqlzm2afgf23m4-libfprint-2-tod1-vfs0090-0.8.5/share/man
    prefix       : /nix/store/slg508ma6lwlmma6nghqlzm2afgf23m4-libfprint-2-tod1-vfs0090-0.8.5
    sbindir      : /nix/store/slg508ma6lwlmma6nghqlzm2afgf23m4-libfprint-2-tod1-vfs0090-0.8.5/sbin
    wrap_mode    : nodownload

Found ninja-1.12.1 at /nix/store/b8hida4z1qy9aw1fy3vdr251rzf125i0-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4
[1/2] Compiling C object libfprint-tod-vfs009x.so.p/vfs0090.c.o
FAILED: libfprint-tod-vfs009x.so.p/vfs0090.c.o
gcc -Ilibfprint-tod-vfs009x.so.p -I. -I.. -I/nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/li>
../vfs0090.c: In function 'async_read_encrypted_callback':
../vfs0090.c:403:3: warning: 'g_memdup' is deprecated: Use 'g_memdup2' instead [-Wdeprecated-declarations]
  403 |   enc_op->encrypted_data = g_memdup (vdev->buffer, vdev->buffer_length);
      |   ^~~~~~
In file included from /nix/store/bry9cijf53mjxhfcwv77ps5y2f9zak8k-glib-2.82.4-dev/include/glib-2.0/glib/gstring.h:37,
                 from /nix/store/bry9cijf53mjxhfcwv77ps5y2f9zak8k-glib-2.82.4-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/bry9cijf53mjxhfcwv77ps5y2f9zak8k-glib-2.82.4-dev/include/glib-2.0/glib.h:56,
                 from /nix/store/bry9cijf53mjxhfcwv77ps5y2f9zak8k-glib-2.82.4-dev/include/glib-2.0/gobject/gbinding.h:30,
                 from /nix/store/bry9cijf53mjxhfcwv77ps5y2f9zak8k-glib-2.82.4-dev/include/glib-2.0/glib-object.h:24,
                 from /nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/fpi-co>
                 from /nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/driver>
                 from ../vfs0090.c:23:
/nix/store/bry9cijf53mjxhfcwv77ps5y2f9zak8k-glib-2.82.4-dev/include/glib-2.0/glib/gstrfuncs.h:338:23: note: declared here
  338 | gpointer              g_memdup         (gconstpointer mem,
      |                       ^~~~~~~~
../vfs0090.c: In function 'load_key':
../vfs0090.c:1010:3: warning: 'EC_KEY_new_by_curve_name' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1010 |   key = EC_KEY_new_by_curve_name (NID_X9_62_prime256v1);
      |   ^~~
In file included from ../vfs0090.c:32:
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1017:31: note: declared here
 1017 | OSSL_DEPRECATEDIN_3_0 EC_KEY *EC_KEY_new_by_curve_name(int nid);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c:1012:3: warning: 'EC_KEY_set_public_key_affine_coordinates' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-decl>
 1012 |   if (!EC_KEY_set_public_key_affine_coordinates (key, x, y))
      |   ^~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1141:27: note: declared here
 1141 | OSSL_DEPRECATEDIN_3_0 int EC_KEY_set_public_key_affine_coordinates(EC_KEY *key,
      |                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c:1022:7: warning: 'EC_KEY_set_private_key' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1022 |       if (!EC_KEY_set_private_key (key, d))
      |       ^~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1075:27: note: declared here
 1075 | OSSL_DEPRECATEDIN_3_0 int EC_KEY_set_private_key(EC_KEY *key, const BIGNUM *prv);
      |                           ^~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c:1030:3: warning: 'EC_KEY_check_key' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1030 |   if (!EC_KEY_check_key (key))
      |   ^~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1126:27: note: declared here
 1126 | OSSL_DEPRECATEDIN_3_0 int EC_KEY_check_key(const EC_KEY *key);
      |                           ^~~~~~~~~~~~~~~~
../vfs0090.c: In function 'sign2':
../vfs0090.c:1061:7: warning: 'ECDSA_do_sign' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1061 |       sig = ECDSA_do_sign (data, data_len, key);
      |       ^~~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1384:34: note: declared here
 1384 | OSSL_DEPRECATEDIN_3_0 ECDSA_SIG *ECDSA_do_sign(const unsigned char *dgst,
      |                                  ^~~~~~~~~~~~~
../vfs0090.c: In function 'handshake_ssm':
../vfs0090.c:1168:9: warning: 'EVP_PKEY_set1_EC_KEY' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1168 |         EVP_PKEY_set1_EC_KEY (priv, priv_key);
      |         ^~~~~~~~~~~~~~~~~~~~
In file included from ../vfs0090.c:33:
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/evp.h:1387:5: note: declared here
 1387 | int EVP_PKEY_set1_EC_KEY(EVP_PKEY *pkey, struct ec_key_st *key);
      |     ^~~~~~~~~~~~~~~~~~~~
../vfs0090.c:1170:9: warning: 'EVP_PKEY_set1_EC_KEY' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1170 |         EVP_PKEY_set1_EC_KEY (pub, pub_key);
      |         ^~~~~~~~~~~~~~~~~~~~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/evp.h:1387:5: note: declared here
 1387 | int EVP_PKEY_set1_EC_KEY(EVP_PKEY *pkey, struct ec_key_st *key);
      |     ^~~~~~~~~~~~~~~~~~~~
../vfs0090.c:1180:9: warning: 'ECDH_compute_key' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1180 |         if (!ECDH_compute_key (pre_master_secret, pre_master_secret_len, EC_KEY_get0_public_key (pub_key), priv_key,>
      |         ^~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1315:27: note: declared here
 1315 | OSSL_DEPRECATEDIN_3_0 int ECDH_compute_key(void *out, size_t outlen,
      |                           ^~~~~~~~~~~~~~~~
../vfs0090.c:1180:9: warning: 'EC_KEY_get0_public_key' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1180 |         if (!ECDH_compute_key (pre_master_secret, pre_master_secret_len, EC_KEY_get0_public_key (pub_key), priv_key,>
      |         ^~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1081:39: note: declared here
 1081 | OSSL_DEPRECATEDIN_3_0 const EC_POINT *EC_KEY_get0_public_key(const EC_KEY *key);
      |                                       ^~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c: In function 'led_blink_callback_with_ssm':
../vfs0090.c:1633:7: error: too many arguments to function 'fpi_ssm_next_state_delayed'
 1633 |       fpi_ssm_next_state_delayed (ssm, 200, NULL);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/driver>
/nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/fpi-ssm.h:79:6: note: declar>
   79 | void fpi_ssm_next_state_delayed (FpiSsm *machine,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c: In function 'vfs_device_supports_capture':
../vfs0090.c:1658:3: warning: 'fp_device_supports_capture' is deprecated: Use 'fp_device_get_features' instead [-Wdeprecated>
 1658 |   if (!fp_device_supports_capture (dev))
      |   ^~
In file included from /nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/fpi-de>
                 from /nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/driver>
/nix/store/dbcph0dkp4dzhfmjzqpvhc72pmkjiaba-libfprint-1.94.9/include/libfprint-2/fp-device.h:397:14: note: declared here
  397 | gboolean     fp_device_supports_capture (FpDevice *device);
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c: In function 'reactivate_ssm':
../vfs0090.c:2955:7: error: too many arguments to function 'fpi_ssm_next_state_delayed'
 2955 |       fpi_ssm_next_state_delayed (ssm, 100, NULL);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/fpi-ssm.h:79:6: note: declar>
   79 | void fpi_ssm_next_state_delayed (FpiSsm *machine,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.
lines 96-162/162 (END)
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1075:27: note: declared here
 1075 | OSSL_DEPRECATEDIN_3_0 int EC_KEY_set_private_key(EC_KEY *key, const BIGNUM *prv);
      |                           ^~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c:1030:3: warning: 'EC_KEY_check_key' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1030 |   if (!EC_KEY_check_key (key))
      |   ^~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1126:27: note: declared here
 1126 | OSSL_DEPRECATEDIN_3_0 int EC_KEY_check_key(const EC_KEY *key);
      |                           ^~~~~~~~~~~~~~~~
../vfs0090.c: In function 'sign2':
../vfs0090.c:1061:7: warning: 'ECDSA_do_sign' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1061 |       sig = ECDSA_do_sign (data, data_len, key);
      |       ^~~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1384:34: note: declared here
 1384 | OSSL_DEPRECATEDIN_3_0 ECDSA_SIG *ECDSA_do_sign(const unsigned char *dgst,
      |                                  ^~~~~~~~~~~~~
../vfs0090.c: In function 'handshake_ssm':
../vfs0090.c:1168:9: warning: 'EVP_PKEY_set1_EC_KEY' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1168 |         EVP_PKEY_set1_EC_KEY (priv, priv_key);
      |         ^~~~~~~~~~~~~~~~~~~~
In file included from ../vfs0090.c:33:
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/evp.h:1387:5: note: declared here
 1387 | int EVP_PKEY_set1_EC_KEY(EVP_PKEY *pkey, struct ec_key_st *key);
      |     ^~~~~~~~~~~~~~~~~~~~
../vfs0090.c:1170:9: warning: 'EVP_PKEY_set1_EC_KEY' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1170 |         EVP_PKEY_set1_EC_KEY (pub, pub_key);
      |         ^~~~~~~~~~~~~~~~~~~~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/evp.h:1387:5: note: declared here
 1387 | int EVP_PKEY_set1_EC_KEY(EVP_PKEY *pkey, struct ec_key_st *key);
      |     ^~~~~~~~~~~~~~~~~~~~
../vfs0090.c:1180:9: warning: 'ECDH_compute_key' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1180 |         if (!ECDH_compute_key (pre_master_secret, pre_master_secret_len, EC_KEY_get0_public_key (pub_key), priv_key, NULL))
      |         ^~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1315:27: note: declared here
 1315 | OSSL_DEPRECATEDIN_3_0 int ECDH_compute_key(void *out, size_t outlen,
      |                           ^~~~~~~~~~~~~~~~
../vfs0090.c:1180:9: warning: 'EC_KEY_get0_public_key' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1180 |         if (!ECDH_compute_key (pre_master_secret, pre_master_secret_len, EC_KEY_get0_public_key (pub_key), priv_key, NULL))
      |         ^~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1081:39: note: declared here
 1081 | OSSL_DEPRECATEDIN_3_0 const EC_POINT *EC_KEY_get0_public_key(const EC_KEY *key);
      |                                       ^~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c: In function 'led_blink_callback_with_ssm':
../vfs0090.c:1633:7: error: too many arguments to function 'fpi_ssm_next_state_delayed'
 1633 |       fpi_ssm_next_state_delayed (ssm, 200, NULL);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/drivers_api.h:33:
/nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/fpi-ssm.h:79:6: note: declared here
   79 | void fpi_ssm_next_state_delayed (FpiSsm *machine,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c: In function 'vfs_device_supports_capture':
../vfs0090.c:1658:3: warning: 'fp_device_supports_capture' is deprecated: Use 'fp_device_get_features' instead [-Wdeprecated-declarations]
 1658 |   if (!fp_device_supports_capture (dev))
      |   ^~
In file included from /nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/fpi-device.h:23,
                 from /nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/drivers_api.h:26:
/nix/store/dbcph0dkp4dzhfmjzqpvhc72pmkjiaba-libfprint-1.94.9/include/libfprint-2/fp-device.h:397:14: note: declared here
  397 | gboolean     fp_device_supports_capture (FpDevice *device);
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c: In function 'reactivate_ssm':
../vfs0090.c:2955:7: error: too many arguments to function 'fpi_ssm_next_state_delayed'
 2955 |       fpi_ssm_next_state_delayed (ssm, 100, NULL);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/fpi-ssm.h:79:6: note: declared here
   79 | void fpi_ssm_next_state_delayed (FpiSsm *machine,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.
~
~
~
lines 96-162/162 (END)
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1075:27: note: declared here
 1075 | OSSL_DEPRECATEDIN_3_0 int EC_KEY_set_private_key(EC_KEY *key, const BIGNUM *prv);
      |                           ^~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c:1030:3: warning: 'EC_KEY_check_key' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1030 |   if (!EC_KEY_check_key (key))
      |   ^~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1126:27: note: declared here
 1126 | OSSL_DEPRECATEDIN_3_0 int EC_KEY_check_key(const EC_KEY *key);
      |                           ^~~~~~~~~~~~~~~~
../vfs0090.c: In function 'sign2':
../vfs0090.c:1061:7: warning: 'ECDSA_do_sign' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1061 |       sig = ECDSA_do_sign (data, data_len, key);
      |       ^~~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1384:34: note: declared here
 1384 | OSSL_DEPRECATEDIN_3_0 ECDSA_SIG *ECDSA_do_sign(const unsigned char *dgst,
      |                                  ^~~~~~~~~~~~~
../vfs0090.c: In function 'handshake_ssm':
../vfs0090.c:1168:9: warning: 'EVP_PKEY_set1_EC_KEY' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1168 |         EVP_PKEY_set1_EC_KEY (priv, priv_key);
      |         ^~~~~~~~~~~~~~~~~~~~
In file included from ../vfs0090.c:33:
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/evp.h:1387:5: note: declared here
 1387 | int EVP_PKEY_set1_EC_KEY(EVP_PKEY *pkey, struct ec_key_st *key);
      |     ^~~~~~~~~~~~~~~~~~~~
../vfs0090.c:1170:9: warning: 'EVP_PKEY_set1_EC_KEY' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1170 |         EVP_PKEY_set1_EC_KEY (pub, pub_key);
      |         ^~~~~~~~~~~~~~~~~~~~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/evp.h:1387:5: note: declared here
 1387 | int EVP_PKEY_set1_EC_KEY(EVP_PKEY *pkey, struct ec_key_st *key);
      |     ^~~~~~~~~~~~~~~~~~~~
../vfs0090.c:1180:9: warning: 'ECDH_compute_key' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1180 |         if (!ECDH_compute_key (pre_master_secret, pre_master_secret_len, EC_KEY_get0_public_key (pub_key), priv_key,>
      |         ^~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1315:27: note: declared here
 1315 | OSSL_DEPRECATEDIN_3_0 int ECDH_compute_key(void *out, size_t outlen,
      |                           ^~~~~~~~~~~~~~~~
../vfs0090.c:1180:9: warning: 'EC_KEY_get0_public_key' is deprecated: Since OpenSSL 3.0 [-Wdeprecated-declarations]
 1180 |         if (!ECDH_compute_key (pre_master_secret, pre_master_secret_len, EC_KEY_get0_public_key (pub_key), priv_key,>
      |         ^~
/nix/store/9lq31bk3niis5sfaaqxw8z9rxnh0x3fj-openssl-3.4.1-dev/include/openssl/ec.h:1081:39: note: declared here
 1081 | OSSL_DEPRECATEDIN_3_0 const EC_POINT *EC_KEY_get0_public_key(const EC_KEY *key);
      |                                       ^~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c: In function 'led_blink_callback_with_ssm':
../vfs0090.c:1633:7: error: too many arguments to function 'fpi_ssm_next_state_delayed'
 1633 |       fpi_ssm_next_state_delayed (ssm, 200, NULL);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/driver>
/nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/fpi-ssm.h:79:6: note: declar>
   79 | void fpi_ssm_next_state_delayed (FpiSsm *machine,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c: In function 'vfs_device_supports_capture':
../vfs0090.c:1658:3: warning: 'fp_device_supports_capture' is deprecated: Use 'fp_device_get_features' instead [-Wdeprecated>
 1658 |   if (!fp_device_supports_capture (dev))
      |   ^~
In file included from /nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/fpi-de>
                 from /nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/driver>
/nix/store/dbcph0dkp4dzhfmjzqpvhc72pmkjiaba-libfprint-1.94.9/include/libfprint-2/fp-device.h:397:14: note: declared here
  397 | gboolean     fp_device_supports_capture (FpDevice *device);
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~
../vfs0090.c: In function 'reactivate_ssm':
../vfs0090.c:2955:7: error: too many arguments to function 'fpi_ssm_next_state_delayed'
 2955 |       fpi_ssm_next_state_delayed (ssm, 100, NULL);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7yl00rnp0vg9lh9vim67clf90f9x5p55-libfprint-tod-1.94.9+tod1/include/libfprint-2/tod-1/fpi-ssm.h:79:6: note: declar>
   79 | void fpi_ssm_next_state_delayed (FpiSsm *machine,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.
lines 96-162/162 (END)
```

### System metadata

>>> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 25.05 (Warbler), 25.05.20250305.d69ab0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/vuimuich/.config/nix/nix.conf:/nix/store/8y0qb0frmqwic9yr32clqv9pk5v6vrka-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/vuimuich/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/vuimuich/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/vuimuich/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - channels(vuimuich): `""`
 - nixpkgs: `/nix/store/b19xi89pgm1arig3l9xqn1h81zjd1j91-source`

### Notify maintainers

@Valodim

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390101
