From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ibus-engines.table
Date: Mon, 19 May 2025 09:24:51 +0000
Message-ID: <408662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408662
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build ibus-engines.table.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: buildPhase
build flags: SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash
Making all in engine
make[1]: Entering directory '/build/source/engine'
rm -f ibus-table-createdb.1; \
docbook2man --sgml ibus-table-createdb.sgml; \
rm -f manpage.*
-:1: parser error : Start tag expected, '<' not found
/nix/store/g4p06k079d85qk8j66i66za3m5vl7wd2-docbook2X-0.8.8/bin/.sgml2xml-isoent
^
unable to parse -
Unable to recognise encoding of this document at /nix/store/4mj20w2bmx7f86xwfafv20iha725zh1n-perl5.40.0-XML-SAX-1.02/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/EncodingDetect.pm line 100.
Document requires an element [Ln: 1, Col: 0]
( \
        libexecdir=/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/libexec; \
        pkgdatadir=/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/ibus-table; \
        s=`cat table.xml.in`; \
        eval "echo \"${s}\""; \
) > table.xml
make[1]: Leaving directory '/build/source/engine'
Making all in icons
make[1]: Entering directory '/build/source/icons'
make[2]: Entering directory '/build/source/icons'
make[2]: Nothing to be done for 'all-am'.
make[2]: Leaving directory '/build/source/icons'
make[1]: Leaving directory '/build/source/icons'
Making all in m4
make[1]: Entering directory '/build/source/m4'
make[1]: Nothing to be done for 'all'.
make[1]: Leaving directory '/build/source/m4'
Making all in tables
make[1]: Entering directory '/build/source/tables'
make[2]: Entering directory '/build/source/tables'
make[2]: Nothing to be done for 'all-am'.
make[2]: Leaving directory '/build/source/tables'
make[1]: Leaving directory '/build/source/tables'
Making all in data
make[1]: Entering directory '/build/source/data'
make[1]: Nothing to be done for 'all'.
make[1]: Leaving directory '/build/source/data'
Making all in po
make[1]: Entering directory '/build/source/po'
test ! -f ./ibus-table.pot || \
  test -z "ca.gmo cs.gmo de.gmo es.gmo fr.gmo ja.gmo pt_BR.gmo uk.gmo zh_CN.gmo zh_TW.gmo zh_HK.gmo tr.gmo pt_PT.gmo fa.gmo si.gmo ka.gmo ru.gmo el.gmo kab.gmo ro.gmo" || make ca.gmo cs.gmo de.gmo es.gmo fr.gmo ja.gmo pt_BR.gmo uk.gmo zh_CN.gmo zh_TW.gmo zh_HK.gmo tr.gmo pt_PT.gmo fa.gmo si.gmo ka.gmo ru.gmo el.gmo kab.gmo ro.gmo
make[2]: Entering directory '/build/source/po'
rm -f ca.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o ca.gmo ca.po
ca.po:8: warning: header field 'Project-Id-Version' still has the initial default value
130 translated messages, 3 fuzzy translations, 19 untranslated messages.
rm -f cs.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o cs.gmo cs.po
cs.po:6: warning: header field 'Project-Id-Version' still has the initial default value
60 translated messages, 3 fuzzy translations, 89 untranslated messages.
rm -f de.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o de.gmo de.po
de.po:8: warning: header field 'Project-Id-Version' still has the initial default value
152 translated messages.
rm -f es.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o es.gmo es.po
es.po:9: warning: header field 'Project-Id-Version' still has the initial default value
152 translated messages.
rm -f fr.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o fr.gmo fr.po
fr.po:9: warning: header field 'Project-Id-Version' still has the initial default value
152 translated messages.
rm -f ja.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o ja.gmo ja.po
ja.po:6: warning: header field 'Project-Id-Version' still has the initial default value
73 translated messages, 4 fuzzy translations, 75 untranslated messages.
rm -f pt_BR.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o pt_BR.gmo pt_BR.po
pt_BR.po:8: warning: header field 'Project-Id-Version' still has the initial default value
152 translated messages.
rm -f uk.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o uk.gmo uk.po
uk.po:5: warning: header field 'Project-Id-Version' still has the initial default value
152 translated messages.
rm -f zh_CN.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o zh_CN.gmo zh_CN.po
zh_CN.po:9: warning: header field 'Project-Id-Version' still has the initial default value
138 translated messages, 4 fuzzy translations, 10 untranslated messages.
rm -f zh_TW.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o zh_TW.gmo zh_TW.po
zh_TW.po:6: warning: header field 'Project-Id-Version' still has the initial default value
152 translated messages.
rm -f zh_HK.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o zh_HK.gmo zh_HK.po
22 translated messages, 39 fuzzy translations, 91 untranslated messages.
rm -f tr.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o tr.gmo tr.po
tr.po:9: warning: header field 'Project-Id-Version' still has the initial default value
152 translated messages.
rm -f pt_PT.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o pt_PT.gmo pt_PT.po
pt_PT.po:8: warning: header field 'Project-Id-Version' still has the initial default value
114 translated messages, 5 fuzzy translations, 33 untranslated messages.
rm -f fa.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o fa.gmo fa.po
fa.po:8: warning: header field 'Project-Id-Version' still has the initial default value
18 translated messages, 2 fuzzy translations, 132 untranslated messages.
rm -f si.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o si.gmo si.po
si.po:6: warning: header field 'Project-Id-Version' still has the initial default value
15 translated messages, 1 fuzzy translation, 136 untranslated messages.
rm -f ka.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o ka.gmo ka.po
ka.po:6: warning: header field 'Project-Id-Version' still has the initial default value
65 translated messages, 1 fuzzy translation, 86 untranslated messages.
rm -f ru.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o ru.gmo ru.po
ru.po:7: warning: header field 'Project-Id-Version' still has the initial default value
150 translated messages, 2 untranslated messages.
rm -f el.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o el.gmo el.po
el.po:7: warning: header field 'Project-Id-Version' still has the initial default value
26 translated messages, 1 fuzzy translation, 125 untranslated messages.
rm -f kab.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o kab.gmo kab.po
kab.po:7: warning: header field 'Project-Id-Version' still has the initial default value
44 translated messages, 1 fuzzy translation, 107 untranslated messages.
rm -f ro.gmo && /nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt -c --statistics -o ro.gmo ro.po
ro.po:7: warning: header field 'Project-Id-Version' still has the initial default value
19 translated messages, 133 untranslated messages.
make[2]: Leaving directory '/build/source/po'
touch stamp-po
make[1]: Leaving directory '/build/source/po'
Making all in setup
make[1]: Entering directory '/build/source/setup'
( \
        PKGDATADIR=/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/ibus-table; \
        LIBEXECDIR=/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/libexec; \
        s=`cat ibus-setup-table.desktop.in.in`; \
        eval "echo \"${s}\""; \
) > ibus-setup-table.desktop.in
/nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt --desktop --template ibus-setup-table.desktop.in -d ../po -o ibus-setup-table.desktop
make[1]: Leaving directory '/build/source/setup'
Making all in tests
make[1]: Entering directory '/build/source/tests'
make[1]: Nothing to be done for 'all'.
make[1]: Leaving directory '/build/source/tests'
make[1]: Entering directory '/build/source'
/nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt --xml --template org.freedesktop.ibus.engine.table.metainfo.xml.in -d ./po --output-file org.freedesktop.ibus.engine.table.metainfo.xml
make[1]: Leaving directory '/build/source'
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
install flags: SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash gsettingsschemadir=/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/gsettings-schemas/ibus-table-1.17.12/glib-2.0/schemas/ gsettingsschemadir=/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/gsettings-schemas/ibus-table-1.17.12/glib-2.0/schemas/ gsettingsschemadir=/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/gsettings-schemas/ibus-table-1.17.12/glib-2.0/schemas/ install
Making install in engine
make[1]: Entering directory '/build/source/engine'
rm -f ibus-table-createdb.1; \
docbook2man --sgml ibus-table-createdb.sgml; \
rm -f manpage.*
-:1: parser error : Start tag expected, '<' not found
/nix/store/g4p06k079d85qk8j66i66za3m5vl7wd2-docbook2X-0.8.8/bin/.sgml2xml-isoent
^
unable to parse -
Unable to recognise encoding of this document at /nix/store/4mj20w2bmx7f86xwfafv20iha725zh1n-perl5.40.0-XML-SAX-1.02/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/EncodingDetect.pm line 100.
Document requires an element [Ln: 1, Col: 0]
make[2]: Entering directory '/build/source/engine'
 /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/mkdir -p '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/bin'
 /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/install -c ibus-table-createdb '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/bin'
 /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/mkdir -p '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/libexec'
 /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/install -c ibus-engine-table '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/libexec'
 /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/mkdir -p '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/ibus/component'
 /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/install -c -m 644 table.xml '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/ibus/component'
 /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/mkdir -p '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/ibus-table/engine'
 /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/install -c -m 644 chinese_variants.py ibus_table_location.py factory.py main.py table.py tabcreatedb.py tabsqlitedb.py it_util.py it_active_window.py it_sound.py version.py '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/ibus-table/engine'
Byte-compiling python modules...
chinese_variants.pyibus_table_location.pyfactory.pymain.pytable.pytabcreatedb.pytabsqlitedb.pyit_util.pyit_active_window.pyit_sound.pyversion.py
Byte-compiling python modules (optimized versions) ...
chinese_variants.pyibus_table_location.pyfactory.pymain.pytable.pytabcreatedb.pytabsqlitedb.pyit_util.pyit_active_window.pyit_sound.pyversion.py
rm -f ibus-table-createdb.1; \
docbook2man --sgml ibus-table-createdb.sgml; \
rm -f manpage.*
-:1: parser error : Start tag expected, '<' not found
/nix/store/g4p06k079d85qk8j66i66za3m5vl7wd2-docbook2X-0.8.8/bin/.sgml2xml-isoent
^
unable to parse -
Unable to recognise encoding of this document at /nix/store/4mj20w2bmx7f86xwfafv20iha725zh1n-perl5.40.0-XML-SAX-1.02/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/EncodingDetect.pm line 100.
Document requires an element [Ln: 1, Col: 0]
 /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/mkdir -p '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/man/man1'
 /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/install -c -m 644 ./ibus-table-createdb.1 '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/man/man1'
install: cannot stat './ibus-table-createdb.1': No such file or directory
make[2]: *** [Makefile:520: install-man1] Error 1
make[2]: Leaving directory '/build/source/engine'
make[1]: *** [Makefile:655: install-am] Error 2
make[1]: Leaving directory '/build/source/engine'
make: *** [Makefile:558: install-recursive] Error 1
error: builder for '/nix/store/s43xs6fwi3izwi0na8dghza9zimghijm-ibus-table-1.17.12.drv' failed with exit code 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.05 (Warbler), 25.05pre799423.adaa24fbf467`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vxgvkqagqdy0nr1dgsl8zr10c2j27g66-nixos/nixos`

### Notify maintainers

@laMudri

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408662
