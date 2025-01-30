From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bluez
Date: Thu, 30 Jan 2025 10:40:38 +0000
Message-ID: <377945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377945
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. update flake to latest (9d3ae80)
2. rebuild

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287129727

### Relevant log output

```console
============================================================================
Testsuite summary for bluez 5.79
============================================================================
# TOTAL: 32
# PASS:  31
# SKIP:  1
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
============================================================================
checkPhase completed in 41 seconds
Running phase: glibPreInstallPhase
Running phase: installPhase
install flags: -j2 SHELL=/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash rulesdir=/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/udev/rules.d gsettingsschemadir=/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/gsettings-schemas/bluez-5.79/glib-2.0/schemas/ pkgconfigdir=/nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev/lib/pkgconfig m4datadir=/nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev/share/aclocal aclocaldir=/nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev/share/aclocal statedir=\$\(TMPDIR\)/var/lib/bluetooth install
make --no-print-directory install-am
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib'
 /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool   --mode=install /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c   lib/libbluetooth.la '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/etc/bluetooth'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 src/main.conf profiles/input/input.conf profiles/network/network.conf mesh/mesh-main.conf '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/etc/bluetooth'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/dbus-1/system.d'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 src/bluetooth.conf mesh/bluetooth-mesh.conf '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/dbus-1/system.d'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/dbus-1/services'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 obexd/src/org.bluez.obex.service '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/dbus-1/services'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/dbus-1/system-services'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 src/org.bluez.service mesh/org.bluez.mesh.service '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/dbus-1/system-services'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/zsh/site-functions'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 completion/zsh/_bluetoothctl '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/zsh/site-functions'
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c lib/.libs/libbluetooth.so.3.19.15 /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/libbluetooth.so.3.19.15
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/man/man1'
libtool: install: (cd /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib && { ln -s -f libbluetooth.so.3.19.15 libbluetooth.so.3 || { rm -f libbluetooth.so.3 && ln -s libbluetooth.so.3.19.15 libbluetooth.so.3; }; })
libtool: install: (cd /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib && { ln -s -f libbluetooth.so.3.19.15 libbluetooth.so || { rm -f libbluetooth.so && ln -s libbluetooth.so.3.19.15 libbluetooth.so; }; })
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 monitor/btmon.1 tools/rctest.1 tools/l2ping.1 tools/btattach.1 tools/isotest.1 tools/btmgmt.1 client/bluetoothctl.1 client/bluetoothctl-mgmt.1 client/bluetoothctl-monitor.1 client/bluetoothctl-admin.1 client/bluetoothctl-advertise.1 client/bluetoothctl-endpoint.1 client/bluetoothctl-gatt.1 client/bluetoothctl-player.1 client/bluetoothctl-scan.1 client/bluetoothctl-transport.1 client/bluetoothctl-assistant.1 tools/hciattach.1 tools/hciconfig.1 tools/hcitool.1 tools/hcidump.1 tools/rfcomm.1 tools/sdptool.1 tools/ciptool.1 tools/hid2hci.1 '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/man/man1'
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c lib/.libs/libbluetooth.lai /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/libbluetooth.la
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/man/man5'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 doc/org.bluez.Adapter.5 doc/org.bluez.Device.5 doc/org.bluez.DeviceSet.5 doc/org.bluez.AgentManager.5 doc/org.bluez.Agent.5 doc/org.bluez.ProfileManager.5 doc/org.bluez.Profile.5 doc/org.bluez.NetworkServer.5 doc/org.bluez.Network.5 doc/org.bluez.Input.5 doc/org.bluez.BatteryProviderManager.5 doc/org.bluez.BatteryProvider.5 doc/org.bluez.Battery.5 doc/org.bluez.AdminPolicySet.5 doc/org.bluez.AdminPolicyStatus.5 doc/org.bluez.Media.5 doc/org.bluez.MediaControl.5 doc/org.bluez.MediaPlayer.5 doc/org.bluez.MediaFolder.5 doc/org.bluez.MediaItem.5 doc/org.bluez.MediaEndpoint.5 doc/org.bluez.MediaTransport.5 doc/org.bluez.MediaAssistant.5 doc/org.bluez.GattManager.5 doc/org.bluez.GattProfile.5 doc/org.bluez.GattService.5 doc/org.bluez.GattCharacteristic.5 doc/org.bluez.GattDescriptor.5 doc/org.bluez.LEAdvertisingManager.5 doc/org.bluez.LEAdvertisement.5 doc/org.bluez.AdvertisementMonitorManager.5 doc/org.bluez.AdvertisementMonitor.5 doc/org.bluez.obex.Client.5 doc/org.bluez.obex.Session.5 doc/org.bluez.obex.Transfer.5 doc/org.bluez.obex.ObjectPush.5 doc/org.bluez.obex.FileTransfer.5 doc/org.bluez.obex.Synchronization.5 doc/org.bluez.obex.PhonebookAccess.5 doc/org.bluez.obex.MessageAccess.5 '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/man/man5'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 doc/org.bluez.obex.Message.5 doc/org.bluez.obex.AgentManager.5 doc/org.bluez.obex.Agent.5 doc/org.bluez.obex.Image.5 '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/man/man5'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/man/man7'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 doc/hci.7 doc/l2cap.7 doc/rfcomm.7 '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/man/man7'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/man/man8'
libtool: finish: PATH="/nix/store/ff16dlg45i2n8cpdz6j02vlx28111wkb-python3.12-docutils-0.21.2/bin:/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin:/nix/store/zbpskag55c4qvpzjvwrlxqs40lj65mwn-pkg-config-wrapper-0.29.2/bin:/nix/store/9ggg75ri025mi4glcbagyg0s7qjinlzr-python3.12-pygments-2.19.1/bin:/nix/store/f04zhapn8n8w6yrd35s8sd9qmjp8g9ry-patchelf-0.15.0/bin:/nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/bin:/nix/store/zs2gq6fkglrd28g1nxlb8waqq37cdc2z-gcc-14-20241116/bin:/nix/store/9lcg6rsqbmx6s35jzy86b86pkj0qhxjl-glibc-2.40-66-bin/bin:/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin:/nix/store/vrkxj51s4a1awh7m4p4f1w29wad5s20m-binutils-wrapper-2.43.1/bin:/nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin:/nix/store/crzf75f33p8jaids1brwsqg5psx01g5f-alsa-lib-1.2.13/bin:/nix/store/xgc7hmrxmjcqzxv9ck85csk5xx2nhbij-expat-2.6.4-dev/bin:/nix/store/gimhlpcv0qzrlxqnbwh67ab3x1nvdnxv-dbus-1.14.10-lib/bin:/nix/store/0mr2annxs94qbs8l0rcmkd5b4mbnbc2h-dbus-1.14.10/bin:/nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/bin:/nix/store/r48y0ydp5f92if0ribjln4hcg2jkqif5-gettext-0.22.5/bin:/nix/store/dhk9rjvrblcbsv68mw32jjlaw9v08j1d-glib-2.82.4-bin/bin:/nix/store/91afpjpyajqkly06m6jv823rdqshjxhl-ncurses-6.4.20221231-dev/bin:/nix/store/x9lgx9pd242kw0sdvdmwvmgj6igw8h8k-ncurses-6.4.20221231/bin:/nix/store/hnnmxmq0dypban4ygm9xbd5d033nvgs1-readline-8.2p13/bin:/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin:/nix/store/032xw8dchwjipwqh6b3h70yc3mcmsqld-findutils-4.10.0/bin:/nix/store/dd7xqz1qwl0di4zb8rzj7r1ds8np9xqs-diffutils-3.10/bin:/nix/store/bffnm1211li6y431irplzbjbccr0k884-gnused-4.9/bin:/nix/store/4lbfasv335vpk8rbcf3pgkag4rhg8jx8-gnugrep-3.11/bin:/nix/store/xpzl2sf58fqfpl64b1fy1ihxay7k71li-gawk-5.3.1/bin:/nix/store/zlmk040fc3jax9s3gldwp5rfwc1hhajc-gnutar-1.35/bin:/nix/store/chwdy9qaxd13q8zvl0zd5r7ql2q116di-gzip-1.13/bin:/nix/store/hpppxlcfvjzrvvcvhcm47divp65gbwq1-bzip2-1.0.8-bin/bin:/nix/store/y0akgyz13jgxwm968bs8kay47zbxx638-gnumake-4.4.1/bin:/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin:/nix/store/apqwjgbjj646wk2jkzr67l26djamn481-patch-2.7.6/bin:/nix/store/rrv4bd5i7rp2m7j8ix4kl8bzijhh8gd3-xz-5.6.3-bin/bin:/nix/store/qraqns84wjffzd8d3dgbdcyxg41czbd6-file-5.46/bin:/sbin" ldconfig -n /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib
----------------------------------------------------------------------
Libraries have been installed in:
   /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the '-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the 'LD_LIBRARY_PATH' environment variable
     during execution
   - add LIBDIR to the 'LD_RUN_PATH' environment variable
     during linking
   - use the '-Wl,-rpath -Wl,LIBDIR' linker flag

See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev/lib/pkgconfig'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 src/bluetoothd.8 mesh/bluetooth-meshd.8 '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/man/man8'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 lib/bluez.pc '/nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev/lib/pkgconfig'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev/include/bluetooth'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 lib/bluetooth.h lib/hci.h lib/hci_lib.h lib/sco.h lib/l2cap.h lib/sdp.h lib/sdp_lib.h lib/rfcomm.h lib/bnep.h lib/cmtp.h lib/hidp.h '/nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev/include/bluetooth'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/udev/rules.d'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 tools/97-hid2hci.rules '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/udev/rules.d'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/etc/systemd/system'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/etc/systemd/user'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 src/bluetooth.service tools/bluetooth-logger.service mesh/bluetooth-mesh.service '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/etc/systemd/system'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 tools/mpris-proxy.service obexd/src/obex.service '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/etc/systemd/user'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/udev'
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin'
  /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool   --mode=install /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/hid2hci '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/udev'
  /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool   --mode=install /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c client/bluetoothctl monitor/btmon tools/rctest tools/l2test tools/l2ping tools/bluemoon tools/hex2hcd tools/mpris-proxy tools/btattach tools/isotest tools/meshctl tools/mesh-cfgclient tools/mesh-cfgtest tools/hciattach tools/hciconfig tools/hcitool tools/hcidump tools/rfcomm tools/sdptool tools/ciptool '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin'
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/hid2hci /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/udev/hid2hci
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/libexec/bluetooth'
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c client/bluetoothctl /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/bluetoothctl
  /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool   --mode=install /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c src/bluetoothd tools/btmon-logger obexd/src/obexd mesh/bluetooth-meshd '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/libexec/bluetooth'
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c monitor/btmon /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btmon
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/rctest /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/rctest
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/l2test /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/l2test
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/l2ping /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/l2ping
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c src/bluetoothd /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/libexec/bluetooth/bluetoothd
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/bluemoon /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/bluemoon
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/btmon-logger /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/libexec/bluetooth/btmon-logger
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/hex2hcd /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hex2hcd
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c obexd/src/obexd /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/libexec/bluetooth/obexd
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/mpris-proxy /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/mpris-proxy
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c mesh/bluetooth-meshd /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/libexec/bluetooth/bluetooth-meshd
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/btattach /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btattach
 /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/cups/backend'
  /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool   --mode=install /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c profiles/cups/bluetooth '/nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/cups/backend'
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/isotest /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/isotest
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/meshctl /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/meshctl
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/mesh-cfgclient /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/mesh-cfgclient
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/mesh-cfgtest /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/mesh-cfgtest
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c profiles/cups/bluetooth /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/cups/backend/bluetooth
make --no-print-directory install-data-hook
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/hciattach /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hciattach
ln -s -f obex.service /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/etc/systemd/user/dbus-org.bluez.obex.service
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/hciconfig /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hciconfig
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/hcitool /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hcitool
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/hcidump /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hcidump
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/rfcomm /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/rfcomm
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/sdptool /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/sdptool
libtool: install: /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c tools/ciptool /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/ciptool
/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test /build/bluez-5.79
/build/bluez-5.79
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/example-gatt-server'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/example-advertisement'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-health-sink'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/simple-endpoint'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-gatt-profile'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/ftp-client'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-manager'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/example-gatt-client'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-nap'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/pbap-client'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-device'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-network'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/monitor-bluetooth'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/opp-client'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/simple-player'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-profile'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-health'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/agent.py'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-sap-server'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/map-client'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/simple-agent'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-adapter'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-mesh'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-discovery'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/list-devices'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-hfp'...
Running phase: fixupPhase
Patching '/nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev/lib/pkgconfig/bluez.pc' includedir to output /nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/libexec/bluetooth/bluetooth-meshd
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/libexec/bluetooth/obexd
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/libexec/bluetooth/bluetoothd
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/libexec/bluetooth/btmon-logger
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btpclient
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hex2hcd
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/nokfw
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btgatt-client
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/check-selftest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/create-image
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/isotest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hid2hci
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/gatt-service
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/bluemoon
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hciconfig
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/scotest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/mesh-cfgclient
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/mcaptest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/rtlfw
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btmon-logger
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btconfig
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/test-runner
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btproxy
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btgatt-server
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/sdptool
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/bneptest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/avtest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/bluetooth-player
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/eddystone
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btpclientctl
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hcitool
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/bluetoothctl
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/oobtest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btsnoop
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/rfcomm
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/bdaddr
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/gatttool
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/seq2bseq
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/l2ping
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hcidump
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/mesh-cfgtest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hciattach
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/bcmfw
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btiotest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hcisecfilter
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/rctest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/mpris-proxy
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/obexctl
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btattach
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btmon
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/amptest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btinfo
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/cltest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/btmgmt
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/obex-server-tool
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/advtest
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/avinfo
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/ibeacon
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/meshctl
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hcieventmask
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/obex-client-tool
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/hwdb
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/l2test
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin/ciptool
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/udev/hid2hci
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/libbluetooth.so.3.19.15
shrinking /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib/cups/backend/bluetooth
checking for references to /build/ in /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79...
gzipping man pages under /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/share/man/
moving /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/sbin/* to /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin
patching script interpreter paths in /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79
stripping (with command strip and flags -S -p) in  /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/lib /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/libexec /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/bin /nix/store/r75wz1wn90vc70f8qssjhih6ng7ib6p7-bluez-5.79/sbin
shrinking RPATHs of ELF executables and libraries in /nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev
checking for references to /build/ in /nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev...
patching script interpreter paths in /nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev
stripping (with command strip and flags -S -p) in  /nix/store/z83vci86hlhg80nv2w7i3w85bivx2bgc-bluez-5.79-dev/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test
checking for references to /build/ in /nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test...
patching script interpreter paths in /nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test
stripping (with command strip and flags -S -p) in  /nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/bin/bluez-test-thermometer points to a missing target /nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-thermometer
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

### Additional context

Got to this because hyprsplit failed to build (for some reason??). Because of this, the logs from the failed build are directly copy-pasted from the Hydra build job.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`

### Notify maintainers

[[ No maintainers ]]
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377945
