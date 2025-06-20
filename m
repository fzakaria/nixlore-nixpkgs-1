From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liburing: 2.10 -> 2.11
Date: Fri, 20 Jun 2025 00:09:03 +0000
Message-ID: <418139.c2989446866@nixpkgs.nixlore.dev>
In-Reply-To: <418139@nixpkgs.nixlore.dev>
References: <418139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418139#issuecomment-2989446866
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418139`
Commit: `d1e870e1fa2d1c5b289948c0dfc349d3cf1812bf`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- conduwuit
- trojita

  :x: 2 packages failed to build:

- dragonflydb
- osmo-hnbgw

  :white_check_mark: 533 packages built:

- OVMFFull
- OVMFFull.fd
- adapta-gtk-theme
- alpine-make-vm-image
- amarok (amarok-kf5)
- amarok.doc (amarok-kf5.doc)
- automysqlbackup
- autotier
- barbicanclient (python312Packages.python-barbicanclient)
- barbicanclient.dist (python312Packages.python-barbicanclient.dist)
- bfs
- blockbook
- blockstream-electrs
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- chickenPackages_5.chickenEggs.rocksdb
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- cqrlog
- debos
- dnsdist
- ecapture
- electrs
- emilua (emiluaPlugins.emilua)
- emiluaPlugins.beast
- emiluaPlugins.bech32
- emiluaPlugins.botan
- emiluaPlugins.qt5
- emiluaPlugins.qt6
- emiluaPlugins.secp256k1
- emiluaPlugins.tdlib
- emiluaPlugins.this-thread
- fulcrum
- glanceclient (python312Packages.python-glanceclient)
- glanceclient.dist (python312Packages.python-glanceclient.dist)
- glusterfs
- gnome-boxes
- gnome-browser-connector
- gnome-builder
- gnome-builder.devdoc
- gnome-control-center
- gnome-control-center.debug
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- goldboot
- h2o
- h2o.dev
- h2o.lib
- h2o.man
- haskellPackages.haskoin-node
- haskellPackages.haskoin-node.doc
- haskellPackages.haskoin-store
- haskellPackages.haskoin-store.doc
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-haskell-jprupp.doc
- haskellPackages.rocksdb-haskell.doc
- haskellPackages.rocksdb-query
- haskellPackages.rocksdb-query.doc
- heatclient (python312Packages.python-heatclient)
- heatclient.dist (python312Packages.python-heatclient.dist)
- hot-resize
- ironicclient (python312Packages.python-ironicclient)
- ironicclient.dist (python312Packages.python-ironicclient.dist)
- kata-runtime
- kdePackages.akonadi
- kdePackages.akonadi-calendar
- kdePackages.akonadi-calendar-tools
- kdePackages.akonadi-calendar-tools.debug
- kdePackages.akonadi-calendar-tools.dev
- kdePackages.akonadi-calendar-tools.devtools
- kdePackages.akonadi-calendar.debug
- kdePackages.akonadi-calendar.dev
- kdePackages.akonadi-calendar.devtools
- kdePackages.akonadi-contacts
- kdePackages.akonadi-contacts.debug
- kdePackages.akonadi-contacts.dev
- kdePackages.akonadi-contacts.devtools
- kdePackages.akonadi-import-wizard
- kdePackages.akonadi-import-wizard.debug
- kdePackages.akonadi-import-wizard.dev
- kdePackages.akonadi-import-wizard.devtools
- kdePackages.akonadi-mime
- kdePackages.akonadi-mime.debug
- kdePackages.akonadi-mime.dev
- kdePackages.akonadi-mime.devtools
- kdePackages.akonadi-search
- kdePackages.akonadi-search.debug
- kdePackages.akonadi-search.dev
- kdePackages.akonadi-search.devtools
- kdePackages.akonadi.debug
- kdePackages.akonadi.dev
- kdePackages.akonadi.devtools
- kdePackages.akonadiconsole
- kdePackages.akonadiconsole.debug
- kdePackages.akonadiconsole.dev
- kdePackages.akonadiconsole.devtools
- kdePackages.akregator
- kdePackages.akregator.debug
- kdePackages.akregator.dev
- kdePackages.akregator.devtools
- kdePackages.calendarsupport
- kdePackages.calendarsupport.debug
- kdePackages.calendarsupport.dev
- kdePackages.calendarsupport.devtools
- kdePackages.eventviews
- kdePackages.eventviews.debug
- kdePackages.eventviews.dev
- kdePackages.eventviews.devtools
- kdePackages.grantlee-editor
- kdePackages.grantlee-editor.debug
- kdePackages.grantlee-editor.dev
- kdePackages.grantlee-editor.devtools
- kdePackages.incidenceeditor
- kdePackages.incidenceeditor.debug
- kdePackages.incidenceeditor.dev
- kdePackages.incidenceeditor.devtools
- kdePackages.kaddressbook
- kdePackages.kaddressbook.debug
- kdePackages.kaddressbook.dev
- kdePackages.kaddressbook.devtools
- kdePackages.kalarm
- kdePackages.kalarm.debug
- kdePackages.kalarm.dev
- kdePackages.kalarm.devtools
- kdePackages.kdepim-addons
- kdePackages.kdepim-addons.debug
- kdePackages.kdepim-addons.dev
- kdePackages.kdepim-addons.devtools
- kdePackages.kdepim-runtime
- kdePackages.kdepim-runtime.debug
- kdePackages.kdepim-runtime.dev
- kdePackages.kdepim-runtime.devtools
- kdePackages.kgpg
- kdePackages.kgpg.debug
- kdePackages.kgpg.dev
- kdePackages.kgpg.devtools
- kdePackages.kleopatra
- kdePackages.kleopatra.debug
- kdePackages.kleopatra.dev
- kdePackages.kleopatra.devtools
- kdePackages.kmail
- kdePackages.kmail-account-wizard
- kdePackages.kmail-account-wizard.debug
- kdePackages.kmail-account-wizard.dev
- kdePackages.kmail-account-wizard.devtools
- kdePackages.kmail.debug
- kdePackages.kmail.dev
- kdePackages.kmail.devtools
- kdePackages.kontact
- kdePackages.kontact.debug
- kdePackages.kontact.dev
- kdePackages.kontact.devtools
- kdePackages.korganizer
- kdePackages.korganizer.debug
- kdePackages.korganizer.dev
- kdePackages.korganizer.devtools
- kdePackages.libgravatar
- kdePackages.libgravatar.debug
- kdePackages.libgravatar.dev
- kdePackages.libgravatar.devtools
- kdePackages.libksieve
- kdePackages.libksieve.debug
- kdePackages.libksieve.dev
- kdePackages.libksieve.devtools
- kdePackages.mailcommon
- kdePackages.mailcommon.debug
- kdePackages.mailcommon.dev
- kdePackages.mailcommon.devtools
- kdePackages.mailimporter
- kdePackages.mailimporter.debug
- kdePackages.mailimporter.dev
- kdePackages.mailimporter.devtools
- kdePackages.mbox-importer
- kdePackages.mbox-importer.debug
- kdePackages.mbox-importer.dev
- kdePackages.mbox-importer.devtools
- kdePackages.merkuro
- kdePackages.merkuro.debug
- kdePackages.merkuro.dev
- kdePackages.merkuro.devtools
- kdePackages.messagelib
- kdePackages.messagelib.debug
- kdePackages.messagelib.dev
- kdePackages.messagelib.devtools
- kdePackages.pim-data-exporter
- kdePackages.pim-data-exporter.debug
- kdePackages.pim-data-exporter.dev
- kdePackages.pim-data-exporter.devtools
- kdePackages.pim-sieve-editor
- kdePackages.pim-sieve-editor.debug
- kdePackages.pim-sieve-editor.dev
- kdePackages.pim-sieve-editor.devtools
- kdePackages.pimcommon
- kdePackages.pimcommon.debug
- kdePackages.pimcommon.dev
- kdePackages.pimcommon.devtools
- kdePackages.zanshin
- kdePackages.zanshin.debug
- kdePackages.zanshin.dev
- kdePackages.zanshin.devtools
- kmymoney
- libdex
- libdex.dev
- libdex.devdoc
- libguestfs
- libguestfs.guestfsd
- libosmo-netif
- libosmo-sigtran
- libosmoabis
- libosmocore
- libsForQt5.akonadi (plasma5Packages.akonadi)
- libsForQt5.akonadi-calendar (plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-calendar-tools.dev (plasma5Packages.akonadi-calendar-tools.dev)
- libsForQt5.akonadi-calendar.dev (plasma5Packages.akonadi-calendar.dev)
- libsForQt5.akonadi-contacts (plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-contacts.dev (plasma5Packages.akonadi-contacts.dev)
- libsForQt5.akonadi-import-wizard (plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-import-wizard.dev (plasma5Packages.akonadi-import-wizard.dev)
- libsForQt5.akonadi-mime (plasma5Packages.akonadi-mime)
- libsForQt5.akonadi-mime.dev (plasma5Packages.akonadi-mime.dev)
- libsForQt5.akonadi-notes (plasma5Packages.akonadi-notes)
- libsForQt5.akonadi-notes.dev (plasma5Packages.akonadi-notes.dev)
- libsForQt5.akonadi-search (plasma5Packages.akonadi-search)
- libsForQt5.akonadi-search.dev (plasma5Packages.akonadi-search.dev)
- libsForQt5.akonadi.dev (plasma5Packages.akonadi.dev)
- libsForQt5.akonadiconsole (plasma5Packages.akonadiconsole)
- libsForQt5.akregator (plasma5Packages.akregator)
- libsForQt5.akregator.dev (plasma5Packages.akregator.dev)
- libsForQt5.calendarsupport (plasma5Packages.calendarsupport)
- libsForQt5.calendarsupport.dev (plasma5Packages.calendarsupport.dev)
- libsForQt5.eventviews (plasma5Packages.eventviews)
- libsForQt5.eventviews.dev (plasma5Packages.eventviews.dev)
- libsForQt5.incidenceeditor (plasma5Packages.incidenceeditor)
- libsForQt5.incidenceeditor.dev (plasma5Packages.incidenceeditor.dev)
- libsForQt5.kaddressbook (plasma5Packages.kaddressbook)
- libsForQt5.kalarm (plasma5Packages.kalarm)
- libsForQt5.kdepim-runtime (plasma5Packages.kdepim-runtime)
- libsForQt5.kgpg (plasma5Packages.kgpg)
- libsForQt5.kmail-account-wizard (plasma5Packages.kmail-account-wizard)
- libsForQt5.kmailtransport (plasma5Packages.kmailtransport)
- libsForQt5.kmailtransport.dev (plasma5Packages.kmailtransport.dev)
- libsForQt5.knotes (plasma5Packages.knotes)
- libsForQt5.korganizer (plasma5Packages.korganizer)
- libsForQt5.libgravatar (plasma5Packages.libgravatar)
- libsForQt5.libgravatar.dev (plasma5Packages.libgravatar.dev)
- libsForQt5.libkdepim (plasma5Packages.libkdepim)
- libsForQt5.libksieve (plasma5Packages.libksieve)
- libsForQt5.libksieve.dev (plasma5Packages.libksieve.dev)
- libsForQt5.mailcommon (plasma5Packages.mailcommon)
- libsForQt5.mailcommon.dev (plasma5Packages.mailcommon.dev)
- libsForQt5.mailimporter (plasma5Packages.mailimporter)
- libsForQt5.mauikit-calendar (plasma5Packages.mauikit-calendar)
- libsForQt5.mbox-importer (plasma5Packages.mbox-importer)
- libsForQt5.merkuro (plasma5Packages.merkuro)
- libsForQt5.messagelib (plasma5Packages.messagelib)
- libsForQt5.messagelib.dev (plasma5Packages.messagelib.dev)
- libsForQt5.pim-data-exporter (plasma5Packages.pim-data-exporter)
- libsForQt5.pim-sieve-editor (plasma5Packages.pim-sieve-editor)
- libsForQt5.pimcommon (plasma5Packages.pimcommon)
- libsForQt5.pimcommon.dev (plasma5Packages.pimcommon.dev)
- libsForQt5.tokodon (plasma5Packages.tokodon)
- libsForQt5.zanshin (plasma5Packages.zanshin)
- liburing
- liburing.bin
- liburing.debug
- liburing.dev
- liburing.man
- lima
- lua51Packages.luadbi-mysql
- luaPackages.luadbi-mysql (lua52Packages.luadbi-mysql)
- lua53Packages.luadbi-mysql
- lua54Packages.luadbi-mysql
- luajitPackages.luadbi-mysql
- lxd-lts
- magnumclient (python312Packages.python-magnumclient)
- magnumclient.dist (python312Packages.python-magnumclient.dist)
- magpie
- magpie.debug
- magpie.dev
- magpie.devdoc
- manilaclient (python312Packages.python-manilaclient)
- manilaclient.dist (python312Packages.python-manilaclient.dist)
- marble-shell-theme
- mariadb (mariadb_1011)
- mariadb-embedded
- mariadb-embedded.man
- mariadb.man (mariadb_1011.man)
- mariadb_106
- mariadb_106.man
- mariadb_114
- mariadb_114.man
- matrix-conduit
- matrix-continuwuity
- matrix-gtk-theme
- mistralclient (python312Packages.python-mistralclient)
- mistralclient.dist (python312Packages.python-mistralclient.dist)
- mojave-gtk-theme
- monitor
- mpd
- mpd-small
- mpd-small.doc
- mpd.doc
- mpd.man
- multipass
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter46 (pantheon.mutter)
- mutter46.debug (pantheon.mutter.debug)
- mutter46.dev (pantheon.mutter.dev)
- mutter46.devdoc (pantheon.mutter.devdoc)
- mutter46.man (pantheon.mutter.man)
- nanomq
- nemu
- ocsp-server
- open-watcom-bin
- open-watcom-bin-unwrapped
- openstackclient (python312Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python312Packages.python-openstackclient.dist)
- osmo-bsc
- osmo-bts
- osmo-ggsn
- osmo-hlr
- osmo-hnodeb
- osmo-iuh
- osmo-mgw
- osmo-msc
- osmo-pcu
- osmo-sgsn
- osmo-sip-connector
- out-of-tree
- pam_mysql
- pantheon-tweaks
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- perl538Packages.MySQLDiff
- perl538Packages.MySQLDiff.devdoc
- perl540Packages.MySQLDiff
- perl540Packages.MySQLDiff.devdoc
- phoc
- phosh
- phosh-mobile-settings
- plocate
- polkadot
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.openstacksdk
- python312Packages.openstacksdk.dist
- python312Packages.openstacksdk.man
- python312Packages.os-client-config
- python312Packages.os-client-config.dist
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.oslo-concurrency
- python312Packages.oslo-concurrency.dist
- python312Packages.oslo-db
- python312Packages.oslo-db.dist
- python312Packages.oslo-log
- python312Packages.oslo-log.dist
- python312Packages.oslo-metrics
- python312Packages.oslo-metrics.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-keystoneclient
- python312Packages.python-keystoneclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- swiftclient (python312Packages.python-swiftclient)
- swiftclient.dist (python312Packages.python-swiftclient.dist)
- troveclient (python312Packages.python-troveclient)
- troveclient.dist (python312Packages.python-troveclient.dist)
- watcherclient (python312Packages.python-watcherclient)
- watcherclient.dist (python312Packages.python-watcherclient.dist)
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- zunclient (python312Packages.python-zunclient)
- zunclient.dist (python312Packages.python-zunclient.dist)
- python312Packages.tempest
- python312Packages.tempest.dist
- qemu
- qemu-utils
- qemu-utils.debug
- qemu-utils.doc
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.doc
- qemu_test.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- rocksdb
- rocksdb.tools
- rocksdb_6_23
- rocksdb_6_23.tools
- rocksdb_7_10
- rocksdb_7_10.tools
- rocksdb_8_11
- rocksdb_8_11.tools
- rocksdb_8_3
- rocksdb_8_3.tools
- rocksdb_9_10
- rocksdb_9_10.tools
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- sbclPackages.cl-mysql
- sbclPackages.dbd-mysql
- shmig
- snipe-it
- sogo
- solana-cli
- solo5
- solo5.debug
- sope
- sortmerna
- stalwart-mail
- stalwart-mail-enterprise
- surrealdb
- sysprof
- sysprof.dev
- sysprof.lib
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- themechanger
- tokyonight-gtk-theme
- vagrant
- vala-language-server
- vimix-gtk-themes
- virt-v2v
- vmctl
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa
- zenoh-backend-filesystem
- zenoh-backend-rocksdb
- zoneminder
- zpool-auto-expand-partitions

---

Error logs: `x86_64-linux`

dragonflydb
<pre>Hunk #21 succeeded at 1767 (offset 18 lines).
Hunk #22 succeeded at 1829 (offset 18 lines).
Hunk #23 succeeded at 1858 (offset 18 lines).
Hunk #24 FAILED at 1894.
Hunk #25 FAILED at 2241.
Hunk #26 FAILED at 2341.
Hunk #27 FAILED at 2657.
Hunk #28 FAILED at 2676.
20 out of 28 hunks FAILED -- saving rejects to file src/logging.cc.rej
patching file src/raw_logging.cc
Hunk #1 succeeded at 146 (offset 23 lines).
patching file src/utilities.cc
Hunk #1 FAILED at 141.
1 out of 1 hunk FAILED -- saving rejects to file src/utilities.cc.rej
patching file src/vlog_is_on.cc
Hunk #1 FAILED at 43.
Hunk #2 FAILED at 60.
Hunk #3 succeeded at 116 with fuzz 2 (offset -16 lines).
Hunk #4 succeeded at 149 (offset -16 lines).
2 out of 4 hunks FAILED -- saving rejects to file src/vlog_is_on.cc.rej</pre>

osmo-hnbgw
<pre>      |                      ^~~~~~~~~~
mgw_fsm.c: In function 'mgw_fsm_crcx_msc_onenter':
mgw_fsm.c:376:9: warning: 'codecs' is deprecated: use ptmap[i].codec instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  376 |         mgw_info.codecs[0] = CODEC_IUFP;
      |         ^~~~~~~~
/nix/store/ql86s8ypz5j04g3fjssf2f1npis3v15z-osmo-mgw-1.14.0/include/osmocom/mgcp_client/mgcp_client_fsm.h:33:26: note: declared here
   33 |         enum mgcp_codecs codecs[MGCP_MAX_CODECS]
      |                          ^~~~~~
mgw_fsm.c:377:9: warning: 'codecs_len' is deprecated: use ptmap[] and ptmap_len instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  377 |         mgw_info.codecs_len = 1;
      |         ^~~~~~~~
/nix/store/ql86s8ypz5j04g3fjssf2f1npis3v15z-osmo-mgw-1.14.0/include/osmocom/mgcp_client/mgcp_client_fsm.h:35:22: note: declared here
   35 |         unsigned int codecs_len
      |                      ^~~~~~~~~~
make[3]: Leaving directory '/build/source/src/osmo-hnbgw'
make[2]: *** [Makefile:391: all-recursive] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:393: all] Error 2</pre>
