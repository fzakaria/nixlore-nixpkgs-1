From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apacheHttpd: 2.6.62 -> 2.6.65
Date: Fri, 11 Jul 2025 17:52:36 +0000
Message-ID: <424369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424369
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-53020, CVE-2025-49812, CVE-2025-49630, CVE-2025-23048, CVE-2024-47252, CVE-2024-43204 and CVE-2024-42516.

https://dlcdn.apache.org/httpd/CHANGES_2.4.64
https://dlcdn.apache.org/httpd/CHANGES_2.4.65

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424369`
Commit: `29b0c5917810b65a71c6cb75960dac182a7bdeec`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- apacheHttpdPackages.mod_python (apacheHttpdPackages_2_4.mod_python)
- perl538Packages.libapreq2
- perl540Packages.libapreq2

  :white_check_mark: 82 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
- apacheHttpd.dev (apacheHttpdPackages.apacheHttpd.dev, apacheHttpdPackages_2_4.apacheHttpd.dev, apacheHttpd_2_4.dev)
- apacheHttpd.doc (apacheHttpdPackages.apacheHttpd.doc, apacheHttpdPackages_2_4.apacheHttpd.doc, apacheHttpd_2_4.doc)
- apacheHttpd.man (apacheHttpdPackages.apacheHttpd.man, apacheHttpdPackages_2_4.apacheHttpd.man, apacheHttpd_2_4.man)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_dnssd (apacheHttpdPackages_2_4.mod_dnssd)
- apacheHttpdPackages.mod_fastcgi (apacheHttpdPackages_2_4.mod_fastcgi)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- budgie-control-center
- budgie-control-center.debug
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- eiciel
- eiciel.nautilusExtension
- file-roller
- gnome-control-center
- gnome-control-center.debug
- gnome-terminal
- gnome-user-share
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- mapcache
- mate.mate-user-share
- modsecurity_standalone
- modsecurity_standalone.nginx
- nautilus
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nautilus-open-in-blackbox
- nautilus-python
- nautilus-python.dev
- nautilus-python.devdoc
- nautilus-python.doc
- nautilus.dev
- nautilus.devdoc
- neko
- nemo-fileroller
- nemo-with-extensions
- pantheon.file-roller-contract
- papers
- papers.dev
- papers.devdoc
- perl538Packages.GoferTransporthttp
- perl538Packages.GoferTransporthttp.devdoc
- perl538Packages.mod_perl2
- perl538Packages.mod_perl2.devdoc
- perl540Packages.GoferTransporthttp
- perl540Packages.GoferTransporthttp.devdoc
- perl540Packages.mod_perl2
- perl540Packages.mod_perl2.devdoc
- phosh
- phosh-mobile-settings
- themechanger
- xsecurelock

---

Error logs: `aarch64-linux`

apacheHttpdPackages.mod_python
<pre>config.status: creating scripts/mod_python
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash
make[1]: Entering directory '/build/source/src'

Building mod_python.so.

/nix/store/1kq40scv7l461wq0m0bnyyvl6y9a6kjl-apache-httpd-2.4.65-dev/bin/apxs -I/build/source/src/include -I/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/include/python3.13 -I/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/include/python3.13   -c mod_python.c _apachemodule.c requestobject.c tableobject.c util.c serverobject.c connobject.c filterobject.c hlist.c hlistobject.c finfoobject.c version.c include/_apachemodule.h  include/filterobject.h  include/hlist.h include/mod_python.h  include/psp_flex.h include/psp_parser.h include/requestobject.h include/tableobject.h include/connobject.h include/finfoobject.h include/hlistobject.h include/mp_version.h include/_pspmodule.h  include/psp_string.h  include/serverobject.h include/util.h -L/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/lib -lpython3.13 -ldl -L/nix/store/xyh4yq0vxrs03d3jlc5n6v1a9szcvnjc-libxcrypt-4.4.38/lib -lm
/nix/store/8r152axzcb35ssb0pm4jwyi2yij51mlc-apr-1.7.6-dev/share/build/libtool --silent --mode=compile gcc -prefer-pic   -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -I/nix/store/1kq40scv7l461wq0m0bnyyvl6y9a6kjl-apache-httpd-2.4.65-dev/include  -I/nix/store/8r152axzcb35ssb0pm4jwyi2yij51mlc-apr-1.7.6-dev/include   -I/nix/store/1y1hbs88vgz1zjjsibaj5jhmwl5590r4-apr-util-1.6.3-dev/include -I/nix/store/5i2b3p7l3q2g12arpdjfknbng9l9wjif-openssl-3.5.1-dev/include -I/nix/store/zcwp4ssa70qfjiilnlai62gdhyyxgwf1-db-5.3.28-dev/include -I/nix/store/hzdy6fb258gp4xqz3s8m8d48yw2yi9m7-expat-2.7.1-dev/include -I/build/source/src/include -I/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/include/python3.13 -I/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/include/python3.13  -c -o mod_python.lo mod_python.c && touch mod_python.slo
/nix/store/8r152axzcb35ssb0pm4jwyi2yij51mlc-apr-1.7.6-dev/share/build/libtool --silent --mode=compile gcc -prefer-pic   -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -I/nix/store/1kq40scv7l461wq0m0bnyyvl6y9a6kjl-apache-httpd-2.4.65-dev/include  -I/nix/store/8r152axzcb35ssb0pm4jwyi2yij51mlc-apr-1.7.6-dev/include   -I/nix/store/1y1hbs88vgz1zjjsibaj5jhmwl5590r4-apr-util-1.6.3-dev/include -I/nix/store/5i2b3p7l3q2g12arpdjfknbng9l9wjif-openssl-3.5.1-dev/include -I/nix/store/zcwp4ssa70qfjiilnlai62gdhyyxgwf1-db-5.3.28-dev/include -I/nix/store/hzdy6fb258gp4xqz3s8m8d48yw2yi9m7-expat-2.7.1-dev/include -I/build/source/src/include -I/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/include/python3.13 -I/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/include/python3.13  -c -o _apachemodule.lo _apachemodule.c && touch _apachemodule.slo
_apachemodule.c: In function '_apache_module_init':
_apachemodule.c:857:5: error: implicit declaration of function '_PyImport_FixupExtensionObject' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  857 |     _PyImport_FixupExtensionObject(m, name, name
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
apxs:Error: Command failed with rc=65536
.
make[1]: *** [Makefile:57: mod_python.so] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:34: do_dso] Error 2</pre>

perl538Packages.libapreq2
<pre>/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/1kq40scv7l461wq0m0bnyyvl6y9a6kjl-apache-httpd-2.4.65-dev/include  -I/nix/store/8r152axzcb35ssb0pm4jwyi2yij51mlc-apr-1.7.6-dev/include  -I/nix/store/1y1hbs88vgz1zjjsibaj5jhmwl5590r4-apr-util-1.6.3-dev/include -I/nix/store/5i2b3p7l3q2g12arpdjfknbng9l9wjif-openssl-3.5.1-dev/include -I/nix/store/zcwp4ssa70qfjiilnlai62gdhyyxgwf1-db-5.3.28-dev/include -I/nix/store/hzdy6fb258gp4xqz3s8m8d48yw2yi9m7-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o handle.lo handle.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/1kq40scv7l461wq0m0bnyyvl6y9a6kjl-apache-httpd-2.4.65-dev/include -I/nix/store/8r152axzcb35ssb0pm4jwyi2yij51mlc-apr-1.7.6-dev/include -I/nix/store/1y1hbs88vgz1zjjsibaj5jhmwl5590r4-apr-util-1.6.3-dev/include -I/nix/store/5i2b3p7l3q2g12arpdjfknbng9l9wjif-openssl-3.5.1-dev/include -I/nix/store/zcwp4ssa70qfjiilnlai62gdhyyxgwf1-db-5.3.28-dev/include -I/nix/store/hzdy6fb258gp4xqz3s8m8d48yw2yi9m7-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c handle.c  -fPIC -DPIC -o .libs/handle.o
/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/1kq40scv7l461wq0m0bnyyvl6y9a6kjl-apache-httpd-2.4.65-dev/include  -I/nix/store/8r152axzcb35ssb0pm4jwyi2yij51mlc-apr-1.7.6-dev/include  -I/nix/store/1y1hbs88vgz1zjjsibaj5jhmwl5590r4-apr-util-1.6.3-dev/include -I/nix/store/5i2b3p7l3q2g12arpdjfknbng9l9wjif-openssl-3.5.1-dev/include -I/nix/store/zcwp4ssa70qfjiilnlai62gdhyyxgwf1-db-5.3.28-dev/include -I/nix/store/hzdy6fb258gp4xqz3s8m8d48yw2yi9m7-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o filter.lo filter.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/1kq40scv7l461wq0m0bnyyvl6y9a6kjl-apache-httpd-2.4.65-dev/include -I/nix/store/8r152axzcb35ssb0pm4jwyi2yij51mlc-apr-1.7.6-dev/include -I/nix/store/1y1hbs88vgz1zjjsibaj5jhmwl5590r4-apr-util-1.6.3-dev/include -I/nix/store/5i2b3p7l3q2g12arpdjfknbng9l9wjif-openssl-3.5.1-dev/include -I/nix/store/zcwp4ssa70qfjiilnlai62gdhyyxgwf1-db-5.3.28-dev/include -I/nix/store/hzdy6fb258gp4xqz3s8m8d48yw2yi9m7-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c filter.c  -fPIC -DPIC -o .libs/filter.o
/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --libs`  /nix/store/h2qyrcp5kjna53kg75rss0j7wxj52ssm-apr-1.7.6/lib/libapr-1.la /nix/store/wqikwcjjxjmlxhp4hap3g9jxipprgkyx-apr-util-1.6.3/lib/libaprutil-1.la  -o mod_apreq2.la -rpath `apxs -q LIBEXECDIR` handle.lo filter.lo
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: ( cd ".libs" && rm -f "mod_apreq2.la" && ln -s "../mod_apreq2.la" "mod_apreq2.la" )
make[2]: Leaving directory '/build/libapreq2-2.17/module/apache2'
make[2]: Entering directory '/build/libapreq2-2.17/module'
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/8r152axzcb35ssb0pm4jwyi2yij51mlc-apr-1.7.6-dev/include  -I/nix/store/1y1hbs88vgz1zjjsibaj5jhmwl5590r4-apr-util-1.6.3-dev/include -I/nix/store/5i2b3p7l3q2g12arpdjfknbng9l9wjif-openssl-3.5.1-dev/include -I/nix/store/zcwp4ssa70qfjiilnlai62gdhyyxgwf1-db-5.3.28-dev/include -I/nix/store/hzdy6fb258gp4xqz3s8m8d48yw2yi9m7-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o test_cgi.o test_cgi.c
/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/wqikwcjjxjmlxhp4hap3g9jxipprgkyx-apr-util-1.6.3/lib -laprutil-1 -L/nix/store/nxgc9iw2hpd4djf68qg4bpvxx1kjbm3y-openssl-3.5.1/lib -L/nix/store/f265cd2rav3q0xcyymrwnv54m2bnn9zd-db-5.3.28/lib -L/nix/store/6bkandddyycyc9yb8h91vqfww4ixrmh4-expat-2.7.1/lib -L/nix/store/h2qyrcp5kjna53kg75rss0j7wxj52ssm-apr-1.7.6/lib -lapr-1  -o test_cgi test_cgi.o
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/6bkandddyycyc9yb8h91vqfww4ixrmh4-expat-2.7.1/lib/libexpat.so -L/nix/store/wqikwcjjxjmlxhp4hap3g9jxipprgkyx-apr-util-1.6.3/lib /nix/store/wqikwcjjxjmlxhp4hap3g9jxipprgkyx-apr-util-1.6.3/lib/libaprutil-1.so -L/nix/store/nxgc9iw2hpd4djf68qg4bpvxx1kjbm3y-openssl-3.5.1/lib -L/nix/store/f265cd2rav3q0xcyymrwnv54m2bnn9zd-db-5.3.28/lib -L/nix/store/6bkandddyycyc9yb8h91vqfww4ixrmh4-expat-2.7.1/lib -L/nix/store/h2qyrcp5kjna53kg75rss0j7wxj52ssm-apr-1.7.6/lib /nix/store/h2qyrcp5kjna53kg75rss0j7wxj52ssm-apr-1.7.6/lib/libapr-1.so
/nix/store/5lx6wcf1i09vywwbg2rp4ig1dqikjii6-binutils-2.44/bin/ld: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory '/build/libapreq2-2.17/module'
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory '/build/libapreq2-2.17/module'
make: *** [Makefile:500: all-recursive] Error 1</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424369`
Commit: `29b0c5917810b65a71c6cb75960dac182a7bdeec`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- apacheHttpdPackages.mod_python
- apacheHttpdPackages.mod_tile
- perl538Packages.libapreq2
- perl540Packages.libapreq2

  :white_check_mark: 84 packages built:

- apacheHttpd
- apacheHttpd.dev
- apacheHttpd.doc
- apacheHttpd.man
- apacheHttpdPackages.mod_auth_mellon
- apacheHttpdPackages.mod_ca
- apacheHttpdPackages.mod_crl
- apacheHttpdPackages.mod_cspnonce
- apacheHttpdPackages.mod_csr
- apacheHttpdPackages.mod_dnssd
- apacheHttpdPackages.mod_fastcgi
- apacheHttpdPackages.mod_itk
- apacheHttpdPackages.mod_jk
- apacheHttpdPackages.mod_mbtiles
- apacheHttpdPackages.mod_ocsp
- apacheHttpdPackages.mod_perl
- apacheHttpdPackages.mod_pkcs12
- apacheHttpdPackages.mod_scep
- apacheHttpdPackages.mod_spkac
- apacheHttpdPackages.mod_timestamp
- apacheHttpdPackages.mod_wsgi3
- apacheHttpdPackages.subversion
- apacheHttpdPackages.subversion.dev
- apacheHttpdPackages.subversion.man
- budgie-control-center
- budgie-control-center.debug
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- file-roller
- gnome-control-center
- gnome-control-center.debug
- gnome-terminal
- gnome-user-share
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- haxePackages.hxcpp
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- insync-nautilus
- mapcache
- mate.mate-user-share
- modsecurity_standalone
- modsecurity_standalone.nginx
- nautilus
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nautilus-open-in-blackbox
- nautilus-python
- nautilus-python.dev
- nautilus-python.devdoc
- nautilus-python.doc
- nautilus.dev
- nautilus.devdoc
- neko
- nemo-fileroller
- nemo-with-extensions
- pantheon.file-roller-contract
- papers
- papers.dev
- papers.devdoc
- perl538Packages.GoferTransporthttp
- perl538Packages.GoferTransporthttp.devdoc
- perl538Packages.mod_perl2
- perl538Packages.mod_perl2.devdoc
- perl540Packages.GoferTransporthttp
- perl540Packages.GoferTransporthttp.devdoc
- perl540Packages.mod_perl2
- perl540Packages.mod_perl2.devdoc
- phosh
- phosh-mobile-settings
- themechanger
- xsecurelock

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_python
<pre>config.status: creating scripts/mod_python
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash
make[1]: Entering directory '/build/source/src'

Building mod_python.so.

/nix/store/l991dpw43yi6vqxqj9ijcyc6gcxf6rv6-apache-httpd-2.4.65-dev/bin/apxs -I/build/source/src/include -I/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/include/python3.13 -I/nix/store/djck7mx6jad1w
/nix/store/dcmjhviarj3fy56bcd57f54zhjb4mjks-apr-1.7.6-dev/share/build/libtool --silent --mode=compile gcc -prefer-pic   -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -I/nix/store/l991dpw43yi6vqxqj9ijcyc6gcxf6rv6-apao
/nix/store/dcmjhviarj3fy56bcd57f54zhjb4mjks-apr-1.7.6-dev/share/build/libtool --silent --mode=compile gcc -prefer-pic   -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -I/nix/store/l991dpw43yi6vqxqj9ijcyc6gcxf6rv6-apao
_apachemodule.c: In function '_apache_module_init':
_apachemodule.c:857:5: error: implicit declaration of function '_PyImport_FixupExtensionObject' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplic]
  857 |     _PyImport_FixupExtensionObject(m, name, name
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
apxs:Error: Command failed with rc=65536
.
make[1]: *** [Makefile:57: mod_python.so] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:34: do_dso] Error 2</pre>

apacheHttpdPackages.mod_tile
<pre>21/25 Test #19: status_and_dirty_webp ............   Passed    3.37 sec
      Start 20: remove_tile_webp
22/25 Test #20: remove_tile_webp .................   Passed    0.01 sec
      Start 23: stop_renderd
23/25 Test #23: stop_renderd .....................   Passed    0.11 sec
      Start 24: stop_httpd
24/25 Test #24: stop_httpd .......................   Passed    0.03 sec
      Start 25: clear_dirs
25/25 Test #25: clear_dirs .......................   Passed    0.07 sec

88% tests passed, 3 tests failed out of 25

Total Test time (real) = 211.27 sec

The following tests FAILED:
	  6 - render_expired (Timeout)
	  7 - render_list (Timeout)
	  8 - render_old (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

perl538Packages.libapreq2
<pre>/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/l991dpw43yi6vqxqj9ijcyc6gcxf6rv6-apache-httpd-c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/l991dpw43yi6vqxqj9ijcyc6gcxf6rv6-apache-httpd-2.4.65-dev/include -I/nix/store/dcmjhviarj3fy56bcd57f54zhjb4mjks-apr-1.7.6-dev/include -I/nixo
/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/l991dpw43yi6vqxqj9ijcyc6gcxf6rv6-apache-httpd-2.4.6c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/l991dpw43yi6vqxqj9ijcyc6gcxf6rv6-apache-httpd-2.4.65-dev/include -I/nix/store/dcmjhviarj3fy56bcd57f54zhjb4mjks-apr-1.7.6-dev/include -I/nixo
/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --lib
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: ( cd ".libs" && rm -f "mod_apreq2.la" && ln -s "../mod_apreq2.la" "mod_apreq2.la" )
make[2]: Leaving directory '/build/libapreq2-2.17/module/apache2'
make[2]: Entering directory '/build/libapreq2-2.17/module'
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/dcmjhviarj3fy56bcd57f54zhjb4mjks-apr-1.7.6-dev/include  -I/nix/store/bb2c3d2lq849i68m76zjm60hinvcj46y-apr-util-1.6.3-dev/include -I/nix/store/jyi9ix8mpg6zb22d14c
/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/j5qgnj70q499mxqvkd1fayv09s847lai
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/4ciq67pdwyc43a5y1h63wcipl54f938w-expat-2.7.1/lib/libexpat.so -L/nix/store/j5qgnj70q49o
/nix/store/x7w0rmkaam7aikclyhwdbn8wmmq29ma6-binutils-2.44/bin/ld: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory '/build/libapreq2-2.17/module'
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory '/build/libapreq2-2.17/module'
make: *** [Makefile:500: all-recursive] Error 1</pre>

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424369
base-commit: e7d3e2b887672249fe81cced8c8b2cfcd371a23c
