From: "willifan" <willifan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: autofs5
Date: Fri, 27 Dec 2024 23:11:42 +0000
Message-ID: <368669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368669
X-GitHub-Login: willifan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build autofs5

## Build log

Build Log
```Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/0nq007978x35zpi6jjg6xvxy2na6j17d-autofs-5.1.9.tar.xz
source root is autofs-5.1.9
setting SOURCE_DATE_EPOCH to timestamp 1698972394 of file autofs-5.1.9/samples/rfc2307bis.schema
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/p08wpycwv9cqnln7jsdlcm8icajzqbwz-autofs-5.1.9-update-configure.patch
patching file configure
applying patch /nix/store/3d489h65mz0qmmqxabwbcjn3w5zw5bd1-autofs-5.1.9-fix-ldap_parse_page_control-check.patch
patching file aclocal.m4
patching file configure
applying patch /nix/store/kapf2pl4xak9bk6nnp8dmm2wj6h32m25-autofs-5.1.9-fix-crash-in-make_options_string.patch
patching file lib/mounts.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9 --enable-force-shutdown --enable-ignore-busy --with-path=/nix/store/gmhlgmbc9fdkyq68w601vnv9l09899hb-flex-2.6.4/bin:/nix/store/7rqx315mya6h7bf188w3c350czpmmwa9-gnum4-1.4.19/bin:/nix/store/divlf5r1szymxm91idm9v76nmawjsplz-bison-3.8.2/bin:/nix/store/mkf0x4qkrml9j1yp3szmhksa81gj607l-pkgconf-wrapper-2.3.0/bin:/nix/store/srfxqk119fijwnprgsqvn68ys9kiw0bn-patchelf-0.15.0/bin:/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin:/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/bin:/nix/store/1c6bmxrrhm8bd26ai2rjqld2yyjrxhds-glibc-2.40-36-bin/bin:/nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin:/nix/store/srcmmqi8kxjfygd0hyy42c8hv6cws83b-binutils-wrapper-2.43.1/bin:/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin:/nix/store/xdmmmg9cpbp207fgyviwdixc6pwgrm4c-krb5-1.21.3-dev/bin:/nix/store/zqkizm9zn19bf9n58xcfxl4ks7yfs8my-krb5-1.21.3-lib/bin:/nix/store/l0gvngj52vp9g2fc131rl6289kc3hwnl-krb5-1.21.3/bin:/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/bin:/nix/store/5g6g9dw135s2khr7ykn3b43i12xxzcna-libxml2-2.13.5-bin/bin:/nix/store/g8jb5nyk5ywm4lzx9ajrc3m0281h2kh6-kmod-31/bin:/nix/store/z8fypljf7ay2wfvgrybnli492bx08icv-openldap-2.6.9/bin:/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/bin:/nix/store/lygl27c44xv73kx1spskcgvzwq7z337c-openssl-3.3.2-bin/bin:/nix/store/4f6qs203g6j6s9nzva3kxmpcz90klq7f-cyrus-sasl-2.1.28-bin/bin:/nix/store/xzj6r6xk13dpp4dcxdwfmnzggbrs4pf9-rpcsvc-proto-1.4.4/bin:/nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin:/nix/store/jqrz1vq5nz4lnv9pqzydj0ir58wbjfy1-findutils-4.10.0/bin:/nix/store/00g69vw7c9lycy63h45ximy0wmzqx5y6-diffutils-3.10/bin:/nix/store/abm77lnrkrkb58z6xp1qwjcr1xgkcfwm-gnused-4.9/bin:/nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin:/nix/store/a3c47r5z1q2c4rz0kvq8hlilkhx2s718-gawk-5.3.1/bin:/nix/store/9cwwj1c9csmc85l2cqzs3h9hbf1vwl6c-gnutar-1.35/bin:/nix/store/nvvj6sk0k6px48436drlblf4gafgbvzr-gzip-1.13/bin:/nix/store/mglixp03lsp0w986svwdvm7vcy17rdax-bzip2-1.0.8-bin/bin:/nix/store/fp6cjl1zcmm6mawsnrb5yak1wkz2ma8l-gnumake-4.4.1/bin:/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin:/nix/store/5yja5dpk2qw1v5mbfbl2d7klcdfrh90w-patch-2.7.6/bin:/nix/store/h18s640fnhhj2qdh5vivcfbxvz377srg-xz-5.6.3-bin/bin:/nix/store/c4rj90r2m89rxs64hmm857mipwjhig5d-file-5.46/bin --with-libtirpc
checking for binaries in... /nix/store/gmhlgmbc9fdkyq68w601vnv9l09899hb-flex-2.6.4/bin:/nix/store/7rqx315mya6h7bf188w3c350czpmmwa9-gnum4-1.4.19/bin:/nix/store/divlf5r1szymxm91idm9v76nmawjsplz-bison-3.8.2/bin:/nix/store/mkf0x4qkrml9j1yp3szmhksa81gj607l-pkgconf-wrapper-2.3.0/bin:/nix/store/srfxqk119fijwnprgsqvn68ys9kiw0bn-patchelf-0.15.0/bin:/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin:/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/bin:/nix/store/1c6bmxrrhm8bd26ai2rjqld2yyjrxhds-glibc-2.40-36-bin/bin:/nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin:/nix/store/srcmmqi8kxjfygd0hyy42c8hv6cws83b-binutils-wrapper-2.43.1/bin:/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin:/nix/store/xdmmmg9cpbp207fgyviwdixc6pwgrm4c-krb5-1.21.3-dev/bin:/nix/store/zqkizm9zn19bf9n58xcfxl4ks7yfs8my-krb5-1.21.3-lib/bin:/nix/store/l0gvngj52vp9g2fc131rl6289kc3hwnl-krb5-1.21.3/bin:/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/bin:/nix/store/5g6g9dw135s2khr7ykn3b43i12xxzcna-libxml2-2.13.5-bin/bin:/nix/store/g8jb5nyk5ywm4lzx9ajrc3m0281h2kh6-kmod-31/bin:/nix/store/z8fypljf7ay2wfvgrybnli492bx08icv-openldap-2.6.9/bin:/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/bin:/nix/store/lygl27c44xv73kx1spskcgvzwq7z337c-openssl-3.3.2-bin/bin:/nix/store/4f6qs203g6j6s9nzva3kxmpcz90klq7f-cyrus-sasl-2.1.28-bin/bin:/nix/store/xzj6r6xk13dpp4dcxdwfmnzggbrs4pf9-rpcsvc-proto-1.4.4/bin:/nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin:/nix/store/jqrz1vq5nz4lnv9pqzydj0ir58wbjfy1-findutils-4.10.0/bin:/nix/store/00g69vw7c9lycy63h45ximy0wmzqx5y6-diffutils-3.10/bin:/nix/store/abm77lnrkrkb58z6xp1qwjcr1xgkcfwm-gnused-4.9/bin:/nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin:/nix/store/a3c47r5z1q2c4rz0kvq8hlilkhx2s718-gawk-5.3.1/bin:/nix/store/9cwwj1c9csmc85l2cqzs3h9hbf1vwl6c-gnutar-1.35/bin:/nix/store/nvvj6sk0k6px48436drlblf4gafgbvzr-gzip-1.13/bin:/nix/store/mglixp03lsp0w986svwdvm7vcy17rdax-bzip2-1.0.8-bin/bin:/nix/store/fp6cjl1zcmm6mawsnrb5yak1wkz2ma8l-gnumake-4.4.1/bin:/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin:/nix/store/5yja5dpk2qw1v5mbfbl2d7klcdfrh90w-patch-2.7.6/bin:/nix/store/h18s640fnhhj2qdh5vivcfbxvz377srg-xz-5.6.3-bin/bin:/nix/store/c4rj90r2m89rxs64hmm857mipwjhig5d-file-5.46/bin
checking for Linux proc filesystem... yes
checking location of the init.d directory... checking pkg-config is at least version 0.9.0... yes
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking for libsystemd... no
checking for sm_notify in -lsystemd... no
checking for autofs configuration file directory... 
checking for autofs maps directory... /etc
checking for autofs fifos directory... /run
checking for autofs flag file directory... /run
checking for libtirpc... yes
checking for getrpcbyname... yes
checking for getservbyname... yes
checking if malloc debugging is wanted... no
checking for mount... /nix/store/j6sjmxicxfxqzcj69risq6kmdrlklx8b-mount-util-linux-2.39.4/bin/mount
checking for mount.nfs... /nix/store/1qwqhj09pwm478x2wbrk33a49dbwv541-nfs-utils-2.7.1/bin/mount.nfs
checking for umount... /nix/store/8mbjr365m15vfdfk47lyikyn66q9m73y-umount-util-linux-2.39.4/bin/umount
checking for fsck.ext2... /nix/store/r4qdxspw1bv8vavjjz18lwfddpfpq8g7-e2fsprogs-1.47.1-bin/bin/fsck.ext2
checking for fsck.ext3... /nix/store/r4qdxspw1bv8vavjjz18lwfddpfpq8g7-e2fsprogs-1.47.1-bin/bin/fsck.ext3
checking for fsck.ext4... /nix/store/r4qdxspw1bv8vavjjz18lwfddpfpq8g7-e2fsprogs-1.47.1-bin/bin/fsck.ext4
checking for flex... /nix/store/gmhlgmbc9fdkyq68w601vnv9l09899hb-flex-2.6.4/bin/flex
checking for bison... /nix/store/divlf5r1szymxm91idm9v76nmawjsplz-bison-3.8.2/bin/bison
checking for ranlib... /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ranlib
checking for pipe2... yes
checking for innetgr... yes
checking if mount accepts the -s option... yes
checking if umount accepts the -c option... yes
checking for libxml-2.0... yes
checking for krb5-config... /nix/store/xdmmmg9cpbp207fgyviwdixc6pwgrm4c-krb5-1.21.3-dev/bin/krb5-config
checking for Kerberos library... yes
checking for krb5_principal_get_realm... no
checking for library containing versionsort... none required
checking for clock_gettime in -lrt... yes
checking for libnsl... yes
checking for res_query in -lresolv... yes
checking for libhesiod... no
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for rpcsvc/ypclnt.h... yes
checking for rpcsvc/nis.h... no
checking for ldap_initialize in -lldap... yes
checking for cyrus sasl support in openldap... yes
checking for ldap_create_page_control in -lldap... yes
checking for ldap_parse_page_control in -lldap... yes
checking for sasl_client_start in -lsasl2... yes
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C11 features... (cached) none needed
checking whether gcc -fPIE works... yes
configure: creating ./config.status
config.status: creating Makefile.conf
config.status: creating include/config.h
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
set -e; for i in lib daemon modules man; do make -C $i all; done 
make[1]: Entering directory '/build/autofs-5.1.9/lib'
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c cache.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c cat_path.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c rpc_subs.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c mounts.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c log.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c nsswitch.c
/nix/store/gmhlgmbc9fdkyq68w601vnv9l09899hb-flex-2.6.4/bin/flex -onss_tok.c -Pnss_ nss_tok.l
/nix/store/divlf5r1szymxm91idm9v76nmawjsplz-bison-3.8.2/bin/bison -v -d -p nss_ -b nss_parse nss_parse.y
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c nss_tok.c
nss_tok.c:1537:16: warning: 'input' defined but not used [-Wunused-function]
 1537 | #else
      |                ^    
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c nss_parse.tab.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c args.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c alarm.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c macros.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c defaults.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c parse_subs.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -c dev-ioctl-lib.c
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -I../include -fPIC -D_GNU_SOURCE -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -o libautofs.so cache.o cat_path.o rpc_subs.o mounts.o log.o nsswitch.o nss_tok.o nss_parse.tab.o args.o alarm.o macros.o defaults.o parse_subs.o dev-ioctl-lib.o -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt
strip --strip-debug libautofs.so
make[1]: Leaving directory '/build/autofs-5.1.9/lib'
make[1]: Entering directory '/build/autofs-5.1.9/daemon'
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c automount.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c indirect.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c direct.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c spawn.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c module.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c mount.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c master.c
/nix/store/gmhlgmbc9fdkyq68w601vnv9l09899hb-flex-2.6.4/bin/flex -omaster_tok.c -Pmaster_ master_tok.l
/nix/store/divlf5r1szymxm91idm9v76nmawjsplz-bison-3.8.2/bin/bison -v -d -p master_ -b master_parse master_parse.y
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c master_tok.c
master_tok.c:2925:16: warning: 'input' defined but not used [-Wunused-function]
 2925 | #else
      |                ^    
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c master_parse.tab.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c lookup.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c state.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -rdynamic -fPIE -D_GNU_SOURCE -I../include -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\"  -DAUTOFS_MAP_DIR=\"/etc\" -DAUTOFS_CONF_DIR=\"\" -DAUTOFS_FIFO_DIR=\"/run\" -DAUTOFS_FLAG_DIR=\"/run\" -DVERSION_STRING=\"5.1.9\" -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -c flag.c
gcc -pie -o automount automount.o indirect.o direct.o spawn.o module.o mount.o master.o master_tok.o master_parse.tab.o lookup.o state.o flag.o -s -rdynamic -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -ldl -lpthread -L/nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib -lxml2 -L../lib -lautofs
strip --strip-debug automount
make[1]: Leaving directory '/build/autofs-5.1.9/daemon'
make[1]: Entering directory '/build/autofs-5.1.9/modules'
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o lookup_file.so lookup_file.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug lookup_file.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o lookup_program.so lookup_program.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug lookup_program.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o lookup_userhome.so lookup_userhome.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug lookup_userhome.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o lookup_multi.so lookup_multi.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug lookup_multi.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o lookup_hosts.so lookup_hosts.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug lookup_hosts.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o lookup_dir.so lookup_dir.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug lookup_dir.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o parse_sun.so parse_sun.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug parse_sun.so
/nix/store/divlf5r1szymxm91idm9v76nmawjsplz-bison-3.8.2/bin/bison -v -d -p amd_ -b amd_parse amd_parse.y
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -c amd_parse.tab.c
/nix/store/gmhlgmbc9fdkyq68w601vnv9l09899hb-flex-2.6.4/bin/flex -oamd_tok.c -Pamd_ amd_tok.l
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -c amd_tok.c
amd_tok.c:2841:16: warning: 'input' defined but not used [-Wunused-function]
 2841 | #else
      |                ^    
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o parse_amd.so \
	parse_amd.c amd_parse.tab.o amd_tok.o -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug parse_amd.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o mount_generic.so mount_generic.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug mount_generic.so
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -c replicated.c
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o mount_nfs.so \
	mount_nfs.c replicated.o -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug mount_nfs.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o mount_afs.so mount_afs.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug mount_afs.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o mount_autofs.so mount_autofs.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug mount_autofs.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o mount_changer.so mount_changer.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug mount_changer.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o mount_bind.so mount_bind.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug mount_bind.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -o mount_ext2.so mount_ext2.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L../lib -lautofs
strip --strip-debug mount_ext2.so
gcc -shared -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -I/nix/store/72i5v5x0dayb6ri1bwn7rxipbywnh8gy-libnsl-2.0.1-dev/include -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -o lookup_yp.so \
	lookup_yp.c -s -lpthread -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -lrt -L/nix/store/xr6gsrf72gd48kr5zvrvwzrm2icrsdag-libnsl-2.0.1/lib -lnsl -L/nix/store/g4la2sginicxzkrzjh1qr05cc7wdpqjv-libtirpc-1.3.6/lib -ltirpc -L../lib -lautofs
strip --strip-debug lookup_yp.so
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -c dclist.c
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -c base64.c
base64.c: In function 'base64_encode':
base64.c:48:39: warning: pointer targets in passing argument 1 of '_base64_encode_triple' differ in signedness [-Wpointer-sign]
   48 |                 _base64_encode_triple(source, target);
      |                                       ^~~~~~
      |                                       |
      |                                       char *
base64.c:15:49: note: expected 'unsigned char *' but argument is of type 'char *'
   15 | static void _base64_encode_triple(unsigned char triple[3], char result[4])
      |                                   ~~~~~~~~~~~~~~^~~~~~~~~
gcc -O2 -Wall -D_REENTRANT -D_FILE_OFFSET_BITS=64 -I/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev/include/tirpc -DSSS_LIB_DIR=\"/nix/store/4rhc7vjpbs0aap0vq3sy0hfcx2v9j676-sssd-2.9.5/lib/sssd/modules\" -I../include -I../lib -fPIC -D_GNU_SOURCE -DAUTOFS_LIB_DIR=\"/nix/store/x686k0pdz0g26yh1nqjn9zpxhssfqkhg-autofs-5.1.9/lib/autofs\" -DAUTOFS_MAP_DIR=\"/etc\" -DLDAP_DEPRECATED=1 -I/nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include/libxml2 -DLDAP_THREAD_SAFE  -I/nix/store/xdmmmg9cpbp207fgyviwdixc6pwgrm4c-krb5-1.21.3-dev/include -c cyrus-sasl.c
cyrus-sasl.c:112:25: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(void *, int,  const char **, unsigned int *)' [-Wincompatible-pointer-types]
  112 |         { SASL_CB_USER, &getuser_func, NULL },
      |                         ^
cyrus-sasl.c:112:25: note: (near initialization for 'callbacks[0].proc')
cyrus-sasl.c:113:29: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(void *, int,  const char **, unsigned int *)' [-Wincompatible-pointer-types]
  113 |         { SASL_CB_AUTHNAME, &getuser_func, NULL },
      |                             ^
cyrus-sasl.c:113:29: note: (near initialization for 'callbacks[1].proc')
cyrus-sasl.c:114:25: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(sasl_conn_t *, void *, int,  sasl_secret_t **)' {aka 'int (*)(struct sasl_conn *, void *, int,  struct sasl_secret **)'} [-Wincompatible-pointer-types]
  114 |         { SASL_CB_PASS, &getpass_func, NULL },
      |                         ^
cyrus-sasl.c:114:25: note: (near initialization for 'callbacks[2].proc')
cyrus-sasl.c:119:24: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(void *, int,  const char *)' [-Wincompatible-pointer-types]
  119 |         { SASL_CB_LOG, &sasl_log_func, NULL },
      |                        ^
cyrus-sasl.c:119:24: note: (near initialization for 'debug_callbacks[0].proc')
cyrus-sasl.c:120:25: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(void *, int,  const char **, unsigned int *)' [-Wincompatible-pointer-types]
  120 |         { SASL_CB_USER, &getuser_func, NULL },
      |                         ^
cyrus-sasl.c:120:25: note: (near initialization for 'debug_callbacks[1].proc')
cyrus-sasl.c:121:29: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(void *, int,  const char **, unsigned int *)' [-Wincompatible-pointer-types]
  121 |         { SASL_CB_AUTHNAME, &getuser_func, NULL },
      |                             ^
cyrus-sasl.c:121:29: note: (near initialization for 'debug_callbacks[2].proc')
cyrus-sasl.c:122:25: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(sasl_conn_t *, void *, int,  sasl_secret_t **)' {aka 'int (*)(struct sasl_conn *, void *, int,  struct sasl_secret **)'} [-Wincompatible-pointer-types]
  122 |         { SASL_CB_PASS, &getpass_func, NULL },
      |                         ^
cyrus-sasl.c:122:25: note: (near initialization for 'debug_callbacks[3].proc')
make[1]: *** [Makefile:137: cyrus-sasl.o] Error 1
make[1]: Leaving directory '/build/autofs-5.1.9/modules'
make: *** [Makefile:14: daemon] Error 2
```
## Additional context

## Metadata

## Notify maintainers

---

No maintainer
Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368669
