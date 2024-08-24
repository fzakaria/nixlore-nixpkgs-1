From: "JustAnotherCodemonkey" <JustAnotherCodemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: NVIDIA-x11
Date: Sat, 24 Aug 2024 16:46:53 +0000
Message-ID: <337049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337049
X-GitHub-Login: JustAnotherCodemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First time posting an issue here but this just happened to me. I really want to upgrade the system to fix a hopefully fixed broken package on unstable (probably X11, XMonad, or Nvidia driver) but then this happened. I can't upgrade my system and I haven't seen another posting of this issue here yet.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Use nvidia drivers and X11 in configuration.
2. sudo nixos-rebuild switch --upgrade

### Build log
```console
unpacking channels...
building Nix...
building the system configuration...
these 65 derivations will be built:
  /nix/store/s0d4cc7wpy4b4ipmk1i6gsjsisngs9pa-nvidia-x11-555.58.02-6.6.47.drv
  /nix/store/15la0yc1yw3l7bvpa26bkpashm9ckgfz-xserver.conf.drv
  /nix/store/bx66ksyydiqry5pxb1c6mrm15jdy337h-graphics-drivers.drv
  /nix/store/rcgsi42qxyvdqh8zi2dz09pnb3amz2wn-graphics-drivers-32bit.drv
  /nix/store/1gwsgnjfzx54bw3fl6y5mbw8ldpydjhz-graphics-driver.conf.drv
  /nix/store/c62vdpzj5rb1blb85mgdqaq3xhc0xddn-firmware.drv
  /nix/store/iw59acazp66j9qv7g82yaifl0zwiysph-linux-6.6.47-modules.drv
  /nix/store/h4kzbp84a2dwx6s48dp9pwpp2fs8vfyx-linux-6.6.47-modules-shrunk.drv
  /nix/store/72nkwhpjzvzcr7bs55rirs48rjz20wry-initrd-linux-6.6.47.drv
  /nix/store/1j2nga4jmq2i5a72qd9s7pfyfda9a6zw-boot.json.drv
  /nix/store/3vj0x8kp6pjlqir9k7pq93rqy6lj4my4-tlp-1.6.1.drv
  /nix/store/1wq8zsk9gzmr1cg4h702k7fpccnirphd-hwdb.bin.drv
  /nix/store/7bk6ijmqwiim3fz9k9r8av9mp165dgf9-nvidia-settings-555.58.02.drv
  /nix/store/245k07hf3ng0x864pkx8340jnjd83bbh-system-path.drv
  /nix/store/35nk3pbmpx1w121xwzwdz9vhlsswcxhj-xserver.conf.drv
  /nix/store/pp281y2mh2b4fbcbmnbd5z2ri3gv2jwr-xserver-wrapper.drv
  /nix/store/2mkf2lzrd6k3ajns2jalsly5znyv05g5-lightdm.conf.drv
  /nix/store/wylbrbi14a2kwn4zfh5xl39l8j3ic0j6-system-path.drv
  /nix/store/xm6x5cisjvcw7w1z18gky080bvk4dl6v-dbus-1.drv
  /nix/store/b9amr2wj3by67hklcz61cyd09r2d7qyb-X-Restart-Triggers-dbus.drv
  /nix/store/4amf1lqfrlzh5rd8kpx0ci5fxqc9vi42-unit-dbus.service.drv
  /nix/store/phkbrpwii0qb8x86nl765h0csw7f3na2-librewolf-unwrapped-129.0.1-1.drv
  /nix/store/m5jczdsczn4wkk2slf7x4w1srf0p5fh5-librewolf-129.0.1-1.drv
  /nix/store/6srx35q0mchl291r7ilmmmnj6hxggm3w-user-environment.drv
  /nix/store/a4k43s3xgpnnj0rdw046zrxw2jxaqp0c-xserver-wrapper.drv
  /nix/store/7x2gccysm8cmwcp9ran3kvlqqjm07ngv-lightdm.conf.drv
  /nix/store/az140lbf376nihj3gs30rw0v3jkydk30-user-generators.drv
  /nix/store/xkxnr0azycr1m2zd7gfnb5jsq139msm9-dbus-1.drv
  /nix/store/drya70c9543zak3a29aphlm76l1g7vdk-X-Restart-Triggers-dbus.drv
  /nix/store/xy0f26kahdxryivh4qz2xmvpgd8gslsk-unit-dbus.service.drv
  /nix/store/bgpsbz10ap5d9cwf7ndmvajbl2fq7qn5-user-units.drv
  /nix/store/bhx0y8lwk9w3hb53407rfq0530262x57-system-generators.drv
  /nix/store/5bn6yv9ckkcy8x4za1rhfkz4vsm8iiz4-unit-nvidia-hibernate.service.drv
  /nix/store/gihygxcylin0p09qa7pyf28pg59bz0j7-X-Restart-Triggers-systemd-udevd.drv
  /nix/store/91jl0n44zqlwr5m9b0za4mjj36m7kg52-unit-systemd-udevd.service.drv
  /nix/store/b17bail88f34fjrfj1cfqsvkijlhqhs0-unit-nvidia-resume.service.drv
  /nix/store/c7yvhbkvypw89swyajf5xdlf83d4nv52-unit-nvidia-suspend.service.drv
  /nix/store/k8gc4n1h7fm17dmqy1cy3cbfnwpcb554-X-Restart-Triggers-polkit.drv
  /nix/store/cnflq98dyafrhl9891721gpchavfh40n-unit-polkit.service.drv
  /nix/store/df4y6aa1c7qdjn16w4liphga08prjp8l-unit-dbus.service.drv
  /nix/store/w0kd3nk2w4amxrpj21qdr46djinbqwra-cloud-hypervisor-41.0.drv
  /nix/store/fkwzsrimp8jkrcx7jk4hipwys4pk4yx2-unit-virtchd.service.drv
  /nix/store/gzh62zy7s1rzffsaym0qsm1976w55ap8-unit-nvidia-powerd.service.drv
  /nix/store/y2d9wns45x1r1xq0wkm9xsdwwjgiyd54-tmpfiles.d.drv
  /nix/store/ni1d8g63xabdx6lzya68kgah1zig4z4q-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
  /nix/store/ip236pmw98w4vk6dhs5jzcvkwj1dx35m-unit-systemd-tmpfiles-resetup.service.drv
  /nix/store/wqbzc6lfwkblwi1qyifx0k1aaz1qwp1h-unit-accounts-daemon.service.drv
  /nix/store/bl08gasl7ik7saydg4zwa8xc1id2r6my-system-units.drv
  /nix/store/l83nr9rnn019dz40d093d3al9nnii7fa-opensubdiv-3.6.0.drv
  /nix/store/7v4d42s08y505b9g3mx5l9liwvyvhb1f-blender-4.2.0.drv
  /nix/store/h24h97zm10j2vj8da783w4zk427357r4-user-environment.drv
  /nix/store/jlby2g1cdmzqwmgfqqs0081nxc98ixyn-system-shutdown.drv
  /nix/store/m1y253nzjwc11hns89v0d00vws2rbwi8-udev-rules.drv
  /nix/store/xvjn6vbra4jxfr22navq53lrwamrd0fn-etc-modprobe.d-firmware.conf.drv
  /nix/store/4ih1fgksyqz4fzx2jdmxvjn70zmazmng-etc.drv
  /nix/store/60dnj9fqbs59iyb86v8m5mf88wa14lms-X-Restart-Triggers-polkit.drv
  /nix/store/81hfz91knak4xx25qa8373rbd3f4jw6q-unit-dbus.service.drv
  /nix/store/cc02n7w3ylr5q0nz8mww0kcbjgsd99md-boot.json.drv
  /nix/store/cdnild4smcy1r3zg56vd6pk9dn0vsi3p-unit-accounts-daemon.service.drv
  /nix/store/cs6vzc4r9mhnq0idjd7if2ym6ngylrr4-unit-polkit.service.drv
  /nix/store/nn5bfr9liylw91adywmk0ad46kh0zs1p-user-units.drv
  /nix/store/xyz5grb007ycdkms4q7hwyzp6wi6bvw5-system-units.drv
  /nix/store/rnvjrmkg1mai9msw6zc1dvm7v083m00b-etc.drv
  /nix/store/jy7idwn00lgarxv228lfyjgijb01556n-nixos-system-nixos-multimonitor-24.11pre669741.c374d94f1536.drv
  /nix/store/xwffwn5i0lfnm34rx42vrxx7bgjz1l0s-nixos-system-nixos-24.11pre669741.c374d94f1536.drv
building '/nix/store/3vj0x8kp6pjlqir9k7pq93rqy6lj4my4-tlp-1.6.1.drv'...
building '/nix/store/w0kd3nk2w4amxrpj21qdr46djinbqwra-cloud-hypervisor-41.0.drv'...
building '/nix/store/s0d4cc7wpy4b4ipmk1i6gsjsisngs9pa-nvidia-x11-555.58.02-6.6.47.drv'...
building '/nix/store/phkbrpwii0qb8x86nl765h0csw7f3na2-librewolf-unwrapped-129.0.1-1.drv'...
building '/nix/store/l83nr9rnn019dz40d093d3al9nnii7fa-opensubdiv-3.6.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/7rzq5ns53pzhw3skylziz0l5wyj0mgg1-source
source root is source
Running phase: patchPhase
applying patch /nix/store/83l9pq53bzp2a3wkd10m5fjwr7mjwryx-0001-makefile-correctly-sed-paths.patch
patching file Makefile
applying patch /nix/store/8f5c657f1bmkw6zhjm3k7wfz93nz2bn6-0002-reintroduce-tlp-sleep-service.patch
patching file Makefile
patching file tlp-sleep.service.in
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash TLP_NO_INIT=1 TLP_WITH_ELOGIND=0 TLP_WITH_SYSTEMD=1 DESTDIR=/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1 TLP_BATD=/share/tlp/bat.d TLP_BIN=/bin TLP_CONFDEF=/share/tlp/defaults.conf TLP_CONFREN=/share/tlp/rename.conf TLP_FLIB=/share/tlp/func.d TLP_MAN=/share/man TLP_META=/share/metainfo TLP_SBIN=/sbin TLP_SHCPL=/share/bash-completion/completions TLP_TLIB=/share/tlp
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp.in > tlp
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp.conf.in > tlp.conf
Running phase: unpackPhase
unpacking source archive /nix/store/rjyj7nxy0mkmp8a3maw4yi0zmbwvpbf6-source
source root is source
Executing cargoSetupPostUnpackHook
Running phase: unpackPhase
Creating directory NVIDIA-Linux-x86_64-555.58.02
Verifying archive integrity... OK
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp-func-base.in > tlp-func-base
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp-rdw-nm.in > tlp-rdw-nm
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp-rdw.rules.in > tlp-rdw.rules
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp-rdw-udev.in > tlp-rdw-udev
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp-rdw.in > tlp-rdw
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp-rf.in > tlp-rf
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp.rules.in > tlp.rules
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp-readconfs.in > tlp-readconfs
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp-run-on.in > tlp-run-on
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp-sleep.service.in > tlp-sleep.service
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp.service.in > tlp.service
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp-stat.in > tlp-stat
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp.upstart.in > tlp.upstart
sed -e "s|@TLPVER@|1.6.1|g" -e "s|@TLP_SBIN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/sbin|g" -e "s|@TLP_TLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp|g" -e "s|@TLP_FLIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/func.d|g" -e "s|@TLP_ULIB@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/lib/udev|g" -e "s|@TLP_BATD@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/bat.d|g" -e "s|@TLP_CONFUSR@|/etc/tlp.conf|g" -e "s|@TLP_CONFDIR@|/etc/tlp.d|g" -e "s|@TLP_CONFDEF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/defaults.conf|g" -e "s|@TLP_CONFREN@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/rename.conf|g" -e "s|@TLP_CONFDPR@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/usr/share/tlp/deprecated.conf|g" -e "s|@TLP_CONF@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/etc/default/tlp|g" -e "s|@TLP_RUN@|/run/tlp|g" -e "s|@TLP_VAR@|/var/lib/tlp|g" -e "s|@TPACPIBAT@|/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1/share/tlp/tpacpi-bat|g" tlp-usb-udev.in > tlp-usb-udev
Running phase: checkPhase
check flags: SHELL=/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash TLP_NO_INIT=1 TLP_WITH_ELOGIND=0 TLP_WITH_SYSTEMD=1 DESTDIR=/nix/store/islvsb5bh5f6dj2lhhgzfw7kqdywdixw-tlp-1.6.1 TLP_BATD=/share/tlp/bat.d TLP_BIN=/bin TLP_CONFDEF=/share/tlp/defaults.conf TLP_CONFREN=/share/tlp/rename.conf TLP_FLIB=/share/tlp/func.d TLP_MAN=/share/man TLP_META=/share/metainfo TLP_SBIN=/sbin TLP_SHCPL=/share/bash-completion/completions TLP_TLIB=/share/tlp VERBOSE=y checkall
*** checkbashisms ***************************************************************************
Sourcing setup-cuda-hook
Running phase: unpackPhase
unpacking source archive /nix/store/79hjfyrkj5rsyh8zjqidajirkgg50la3-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing setupCUDAToolkitCompilers
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/pg1wx5ln2znhzi3zqla8959vhqdi2m9k-opensubdiv-3.6.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/pg1wx5ln2znhzi3zqla8959vhqdi2m9k-opensubdiv-3.6.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/pg1wx5ln2znhzi3zqla8959vhqdi2m9k-opensubdiv-3.6.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/pg1wx5ln2znhzi3zqla8959vhqdi2m9k-opensubdiv-3.6.0/share/doc/OpenSubdiv -DCMAKE_INSTALL_INFODIR=/nix/store/pg1wx5ln2znhzi3zqla8959vhqdi2m9k-opensubdiv-3.6.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/pg1wx5ln2znhzi3zqla8959vhqdi2m9k-opensubdiv-3.6.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/7z19r2risdd66jbhicbrwr9yhm0k368b-opensubdiv-3.6.0-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7z19r2risdd66jbhicbrwr9yhm0k368b-opensubdiv-3.6.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/pg1wx5ln2znhzi3zqla8959vhqdi2m9k-opensubdiv-3.6.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/pg1wx5ln2znhzi3zqla8959vhqdi2m9k-opensubdiv-3.6.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/pg1wx5ln2znhzi3zqla8959vhqdi2m9k-opensubdiv-3.6.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/pg1wx5ln2znhzi3zqla8959vhqdi2m9k-opensubdiv-3.6.0 -DNO_TUTORIALS=1 -DNO_REGRESSION=1 -DNO_EXAMPLES=1 -DNO_METAL:BOOL=TRUE -DNO_OPENCL:BOOL=TRUE -DNO_CUDA:BOOL=FALSE -DGLEW_INCLUDE_DIR=/nix/store/nyivpiz6bgj80hjpg54wgpkb28inc529-glew-2.2.0-dev/include -DGLEW_LIBRARY=/nix/store/nyivpiz6bgj80hjpg54wgpkb28inc529-glew-2.2.0-dev/lib -DCUDAToolkit_INCLUDE_DIR=/nix/store/g3lm43qx482al7zjgjbqcih26xrhg55r-cuda_cudart-12.2.140-dev/include;/nix/store/slx40i35cmd7kb3wvdqzckfww8smcy6s-cuda_nvcc-12.2.140/include -DCUDAToolkit_ROOT=/nix/store/xljda075jq4kbkvl1w9yp1yaw7qd6al2-cuda_cudart-12.2.140;/nix/store/d9n4b6n3zd8zwnxcriq3ynmfrnqrxp3z-cuda_cudart-12.2.140-static;/nix/store/2israwp27hbccb6dld6mcwfiirpykl87-cuda_cudart-12.2.140-lib;/nix/store/69rx4k303z6b2pwsnc54m6lznkaqrp03-cuda_nvcc-12.2.140-static;/nix/store/g3lm43qx482al7zjgjbqcih26xrhg55r-cuda_cudart-12.2.140-dev;/nix/store/x9yyiz5117gjq53gz6mj66vah982y3mh-cuda_cudart-12.2.140-stubs;/nix/store/slx40i35cmd7kb3wvdqzckfww8smcy6s-cuda_nvcc-12.2.140 -DCUDA_HOST_COMPILER=/nix/store/frpjfb3m951x9vjgpmdf15kdarr2lh6a-gcc-wrapper-12.4.0/bin/c++ -DCMAKE_CUDA_HOST_COMPILER=/nix/store/frpjfb3m951x9vjgpmdf15kdarr2lh6a-gcc-wrapper-12.4.0/bin/c++ -DOSD_CUDA_NVCC_FLAGS=-gencode=arch=compute_60,code=sm_60 -gencode=arch=compute_61,code=sm_61 -gencode=arch=compute_70,code=sm_70 -gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_89,code=sm_89 -gencode=arch=compute_90,code=sm_90 -gencode=arch=compute_90a,code=sm_90a -gencode=arch=compute_90a,code=compute_90a
-- The C compiler identification is GNU 13.3.0
-- The CXX compiler identification is GNU 13.3.0
-- Detecting C compiler ABI info
Running phase: unpackPhase
unpacking source archive /nix/store/yvfbccqmlyz22aygk7pg6s83lpx5nx4n-firefox-129.0.1.source.tar.xz
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
Uncompressing NVIDIA Accelerated Graphics Driver for Linux-x86_64 555.58.02........................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
source root is NVIDIA-Linux-x86_64-555.58.02
-- Check for working CXX compiler: /nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Compiling OpenSubdiv version v3_6_0
-- Using cmake version 3.29.6
setting SOURCE_DATE_EPOCH to timestamp 1719284268 of file NVIDIA-Linux-x86_64-555.58.02/nvidia-bug-report.sh
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Building linux driver against kernel: /nix/store/chalmld7wyb6r5n4cya0z5cyv509kfrg-linux-6.6.47-dev
make[1]: Entering directory '/nix/store/chalmld7wyb6r5n4cya0z5cyv509kfrg-linux-6.6.47-dev/lib/modules/6.6.47/source'
make[2]: Entering directory '/nix/store/chalmld7wyb6r5n4cya0z5cyv509kfrg-linux-6.6.47-dev/lib/modules/6.6.47/build'
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
++ env CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc HOST_CXX=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ cargo build -j 1 --target x86_64-unknown-linux-gnu --offline --profile release
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
-- Found OpenMP_C: -fopenmp (found version "4.5")
-- Found OpenMP_CXX: -fopenmp (found version "4.5")
-- Found OpenMP: TRUE (found version "4.5")
CMake Warning at CMakeLists.txt:356 (find_package):
  By not providing "FindTBB.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "TBB", but
  CMake did not find one.

  Could not find a package configuration file provided by "TBB" (requested
  version 2018) with any of the following names:

    TBBConfig.cmake
    tbb-config.cmake

  Add the installation prefix of "TBB" to CMAKE_PREFIX_PATH or set "TBB_DIR"
  to a directory containing one of the above files.  If "TBB" provides a
  separate development package or SDK, be sure it has been installed.


-- Found OpenGL: /nix/store/lnqwj5a3rl82rp96kxzxqdhzvz98scwb-libglvnd-1.7.0/lib/libOpenGL.so
CMake Warning (dev) at CMakeLists.txt:373 (find_package):
  Policy CMP0146 is not set: The FindCUDA module is removed.  Run "cmake
  --help-policy CMP0146" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found CUDA: /nix/store/slx40i35cmd7kb3wvdqzckfww8smcy6s-cuda_nvcc-12.2.140 (found suitable version "12.2", minimum required is "4.0")
   Compiling proc-macro2 v1.0.85
-- Found X11: /nix/store/gzzj21wr78w6bcvmbam5afab6gm9kgqm-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/qp943rnqymvqx3w57xrvgiamsr57hhf2-libX11-1.8.10/lib/libX11.so;/nix/store/2v4bfd7r9m98mqn2r2h6z6bnl78rjgmz-libXext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/qp943rnqymvqx3w57xrvgiamsr57hhf2-libX11-1.8.10/lib/libX11.so;/nix/store/2v4bfd7r9m98mqn2r2h6z6bnl78rjgmz-libXext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
   Compiling unicode-ident v1.0.12
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Could NOT find GLFW (missing: GLFW_INCLUDE_DIR GLFW_LIBRARIES) (Required is at least version "3.0.0")
-- Could NOT find PTex (missing: PTEX_INCLUDE_DIR PTEX_LIBRARY) (Required is at least version "2.0")
-- Could NOT find ZLIB (missing: ZLIB_LIBRARY ZLIB_INCLUDE_DIR) (Required is at least version "1.2")
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE) (Required is at least version "1.8.4")
-- Could NOT find Docutils (missing: RST2HTML_EXECUTABLE DOCUTILS_VERSION) (Required is at least version "0.9")
-- Found Python: /nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/bin/python3.12 (found version "3.12.4") found components: Interpreter
CMake Warning at CMakeLists.txt:447 (message):
  TBB was not found : support for TBB parallel compute kernels will be
  disabled in Osd.  If your environment supports TBB, please make sure that
  TBB's CMake config is available in the find_package() search path.


CMake Warning at CMakeLists.txt:631 (message):
  Ptex was not found : the OpenSubdiv Ptex example will not be available.  If
  you do have Ptex installed and see this message, please add your Ptex path
  to FindPTex.cmake in /build/source/cmake or set it through the
  PTEX_LOCATION cmake command line argument or environment variable.


CMake Warning at documentation/CMakeLists.txt:52 (message):
  Doxyen was not found : support for Doxygen automated API documentation is
  disabled.


-- Configuring done (2.7s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    CUDAToolkit_INCLUDE_DIR
    CUDAToolkit_ROOT
    GLEW_LIBRARY


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j1 SHELL=/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash
[  1%] Building CXX object glLoader/CMakeFiles/glLoader_obj.dir/glLoader.cpp.o
[  2%] Building CXX object glLoader/CMakeFiles/glLoader_obj.dir/glApi.cpp.o
   Compiling quote v1.0.36
   Compiling syn v2.0.66
[  2%] Built target glLoader_obj
[  3%] Building CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/cpuEvaluator.cpp.o
[  4%] Building CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/cpuKernel.cpp.o
[  5%] Building CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/cpuPatchTable.cpp.o
[  6%] Building CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/cpuVertexBuffer.cpp.o
[  8%] Building CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/ompEvaluator.cpp.o
[  9%] Building CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/ompKernel.cpp.o
   Compiling libc v0.2.155
[  9%] Built target osd_cpu_obj
[ 10%] Building CXX object opensubdiv/sdc/CMakeFiles/sdc_obj.dir/crease.cpp.o
[ 11%] Building CXX object opensubdiv/sdc/CMakeFiles/sdc_obj.dir/typeTraits.cpp.o
[ 11%] Built target sdc_obj
[ 12%] Building CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/fvarLevel.cpp.o
possible bashism in func.d/tlp-func-stat line 778 (test with unary -a (should be -e)):
        $UDEVADM test -a change "$_psdev" 2>&1 | grep -E '^Reading rules file: .*tlp.rules$'
possible bashism in func.d/tlp-func-stat line 779 (test with unary -a (should be -e)):
        if $UDEVADM test -a change "$_psdev" 2> /dev/null | grep -E '^run: .*tlp auto'; then
possible bashism in func.d/tlp-func-stat line 793 (test with unary -a (should be -e)):
        $UDEVADM test -a add "$ud" 2>&1 | grep -E '^Reading rules file: .*tlp.rules$'
possible bashism in func.d/tlp-func-stat line 794 (test with unary -a (should be -e)):
        if $UDEVADM test -a add "$ud" 2> /dev/null | grep -E '^run: .*tlp-usb-udev usb'; then
   Compiling serde v1.0.203
   Compiling serde_derive v1.0.203
[ 13%] Building CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/fvarRefinement.cpp.o
[ 14%] Building CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/level.cpp.o
[ 16%] Building CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/quadRefinement.cpp.o
[ 17%] Building CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/refinement.cpp.o
[ 18%] Building CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/sparseSelector.cpp.o
[ 19%] Building CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/triRefinement.cpp.o
[ 19%] Built target vtr_obj
[ 20%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/bilinearPatchBuilder.cpp.o
[ 21%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/catmarkPatchBuilder.cpp.o
[ 22%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/error.cpp.o
[ 24%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/loopPatchBuilder.cpp.o
   Compiling bitflags v1.3.2
   Compiling thiserror v1.0.62
 CONFTEST: hash__remap_4k_pfn
   Compiling thiserror-impl v1.0.62
 CONFTEST: set_pages_uc
 CONFTEST: list_is_first
 CONFTEST: set_memory_uc
 CONFTEST: set_memory_array_uc
[ 25%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchBasis.cpp.o
 CONFTEST: set_pages_array_uc
 CONFTEST: ioremap_cache
 CONFTEST: ioremap_wc
 CONFTEST: ioremap_driver_hardened
[ 26%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchBuilder.cpp.o
 CONFTEST: ioremap_driver_hardened_wc
   Compiling vmm-sys-util v0.12.1
/build/source/opensubdiv/far/patchBuilder.cpp: In member function 'int OpenSubdiv::v3_6_0::Far::PatchBuilder::gatherIrregularSourcePoints(int, OpenSubdiv::v3_6_0::Far::Index, const OpenSubdiv::v3_6_0::Vtr::internal::Level::VSpan*, OpenSubdiv::v3_6_0::Far::SourcePatch&, OpenSubdiv::v3_6_0::Far::Index*, int) const':
/build/source/opensubdiv/far/patchBuilder.cpp:1192:13: warning: variable 'sourceRingSize' set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-but-set-variable-Wunused-but-set-variable8;;]
 1192 |         int sourceRingSize = 0;
      |             ^~~~~~~~~~~~~~
 CONFTEST: ioremap_cache_shared
 CONFTEST: pci_get_domain_bus_and_slot
   Compiling arc-swap v1.7.1
 CONFTEST: get_num_physpages
[ 27%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchDescriptor.cpp.o
[ 28%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchMap.cpp.o
   Compiling vm-memory v0.14.1
 CONFTEST: pde_data
[ 29%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchTable.cpp.o
 CONFTEST: xen_ioemu_inject_msi
 CONFTEST: phys_to_dma
   Compiling log v0.4.22
   Compiling byteorder v1.5.0
 CONFTEST: get_dma_ops
   Compiling bitflags v2.6.0
   Compiling zerocopy-derive v0.7.35
 CONFTEST: dma_attr_macros
[ 31%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchTableFactory.cpp.o
source root is firefox-129.0.1
 CONFTEST: dma_map_page_attrs
 CONFTEST: write_cr4
 CONFTEST: of_find_node_by_phandle
   Compiling fnv v1.0.7
 CONFTEST: of_node_to_nid
   Compiling strsim v0.11.1
   Compiling ident_case v1.0.1
 CONFTEST: pnv_pci_get_npu_dev
   Compiling darling_core v0.20.10
[ 32%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/ptexIndices.cpp.o
 CONFTEST: of_get_ibm_chip_id
[ 33%] Building CXX object opensubdiv/far/CMakeFiles/far_obj.dir/stencilTable.cpp.o
setting SOURCE_DATE_EPOCH to timestamp 1723466949 of file firefox-129.0.1/sourcestamp.txt
Running phase: patchPhase
applying patch /nix/store/9lx1746yy56pn3dpc35l1xr6l3lykbin-env_var_for_system_dir-ff111.patch
patching file toolkit/xre/nsXREDirProvider.cpp
Hunk #2 succeeded at 313 (offset 3 lines).
applying patch /nix/store/6wsdh6246xbmlv3jr5q7qpl9ay3acq04-no-buildconfig-ffx121.patch
patching file docshell/base/nsAboutRedirector.cpp
patching file toolkit/content/jar.mn
Hunk #1 succeeded at 44 (offset 3 lines).
applying patch /nix/store/14gmmaq28hb5892lvwap2yblww7afgpz-cbindgen-0.27.0-compat.patch
patching file servo/components/style_traits/values.rs
Hunk #1 succeeded at 383 (offset -1 lines).
Hunk #2 succeeded at 408 (offset -1 lines).
patching file servo/ports/geckolib/cbindgen.toml
Hunk #1 succeeded at 355 (offset -2 lines).
applying patch /nix/store/idkwbyzx5hv6cjbmq6aplxpkxyji0n4x-mozbz-1898476-1.patch
patching file widget/gtk/MozContainerWayland.cpp
patching file widget/gtk/MozContainerWayland.h
patching file widget/gtk/moz.build
patching file widget/gtk/MozContainerSurfaceLock.cpp
patching file widget/gtk/MozContainerSurfaceLock.h
applying patch /nix/store/n6drjva08mkxwrx0ikz9xkzby4zsfail-mozbz-1898476-2.patch
patching file widget/gtk/GtkCompositorWidget.cpp
patching file widget/gtk/GtkCompositorWidget.h
patching file widget/gtk/nsWindow.cpp
patching file widget/gtk/nsWindow.h
applying patch /nix/store/7f249yx91fri3wb2nwgy1k8l8ms4sqm9-mozbz-1898476-3.patch
patching file gfx/webrender_bindings/RenderCompositorEGL.cpp
patching script interpreter paths in mach build
mach: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/bin/python3"
build/pgo/profileserver.py: interpreter directive changed from "#!/usr/bin/python" to "/nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/bin/python"
build/cargo-linker: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/bin/python3"
build/vs/generate_yaml.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/bin/python3"
build/cargo-host-linker: interpreter directive changed from "#!/bin/sh" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/sh"
build/clang-plugin/import_mozilla_checks.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/bin/python3"
build/macosx/xcrun: interpreter directive changed from "#!/bin/sh" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/sh"
build/autoconf/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/sh"
build/autoconf/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/sh"
build/autoconf/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/sh"
build/unix/build-binutils/build-binutils.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash"
build/unix/build-hfsplus/build-hfsplus.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash"
build/unix/build-gcc/build-gcc.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash"
build/unix/print-non-newline.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/sh"
build/package/mac_osx/make-diskimage: interpreter directive changed from "#!/bin/sh" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/sh"
build/package/mac_osx/unpack-diskimage: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash"
 CONFTEST: pci_bus_address
build/qemu-wrap: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash"
build/checksums.py: interpreter directive changed from "#!/usr/bin/python" to "/nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/bin/python"
build/build-clang/build-clang.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/bin/python3"
applying LibreWolf patch: patches/allow-JXL-in-non-nightly-browser.patch
patching file toolkit/moz.configure
Hunk #1 succeeded at 905 (offset 202 lines).
applying LibreWolf patch: patches/allow-ubo-private-mode.patch
patching file toolkit/components/extensions/Extension.sys.mjs
Hunk #1 succeeded at 3717 (offset 431 lines).
applying LibreWolf patch: patches/bootstrap.patch
patching file python/mozversioncontrol/mozversioncontrol/__init__.py
Hunk #1 succeeded at 1137 (offset 118 lines).
applying LibreWolf patch: patches/context-menu.patch
patching file browser/base/content/browser-context.inc
applying LibreWolf patch: patches/custom-ubo-assets-bootstrap-location.patch
patching file toolkit/components/extensions/parent/ext-storage.js
Hunk #1 succeeded at 344 (offset 167 lines).
applying LibreWolf patch: patches/dbus_name.patch
patching file toolkit/components/remote/nsDBusRemoteClient.cpp
Hunk #3 succeeded at 114 (offset -1 lines).
Hunk #4 succeeded at 125 (offset -1 lines).
patching file toolkit/components/remote/nsDBusRemoteServer.cpp
Hunk #1 succeeded at 29 (offset 1 line).
Hunk #2 succeeded at 39 (offset 1 line).
Hunk #3 succeeded at 130 (offset 1 line).
Hunk #4 succeeded at 204 (offset 2 lines).
Hunk #5 succeeded at 218 (offset 2 lines).
applying LibreWolf patch: patches/devtools-bypass.patch
patching file devtools/server/actors/thread.js
patching file devtools/server/actors/webconsole/listeners/console-api.js
applying LibreWolf patch: patches/disable-data-reporting-at-compile-time.patch
patching file browser/moz.configure
patching file python/mach/mach/telemetry.py
applying LibreWolf patch: patches/flatpak-autoconf.patch
patching file extensions/pref/autoconfig/src/nsReadConfig.cpp
applying LibreWolf patch: patches/fullpage-translations-customization.patch
patching file browser/base/content/main-popupset.inc.xhtml
patching file browser/base/content/main-popupset.js
patching file browser/components/preferences/main.inc.xhtml
patching file browser/components/preferences/main.js
patching file browser/components/translations/content/fullPageTranslationsPanel.js
patching file browser/locales/en-US/browser/translations.ftl
applying LibreWolf patch: patches/fullpage-translations.patch
patching file services/settings/Attachments.sys.mjs
Hunk #1 succeeded at 146 (offset 2 lines).
Hunk #2 succeeded at 206 (offset 2 lines).
Hunk #3 succeeded at 267 (offset 11 lines).
Hunk #4 succeeded at 438 (offset 11 lines).
Hunk #5 succeeded at 447 (offset 11 lines).
Hunk #6 succeeded at 500 (offset 11 lines).
Hunk #7 succeeded at 516 (offset 11 lines).
patching file services/settings/RemoteSettingsClient.sys.mjs
Hunk #4 succeeded at 610 (offset 1 line).
patching file toolkit/components/translations/actors/TranslationsParent.sys.mjs
Hunk #1 succeeded at 1217 (offset 183 lines).
Hunk #2 succeeded at 1605 (offset 183 lines).
Hunk #3 succeeded at 1685 (offset 209 lines).
Hunk #4 succeeded at 1711 (offset 209 lines).
Hunk #5 succeeded at 2006 (offset 337 lines).
applying LibreWolf patch: patches/hide-passwordmgr.patch
patching file browser/base/content/browser-init.js
patching file browser/components/preferences/privacy.js
Hunk #1 succeeded at 1274 (offset 60 lines).
applying LibreWolf patch: patches/librewolf-prefs.patch
patching file browser/app/profile/firefox.js
applying LibreWolf patch: patches/mozilla_dirs.patch
patching file toolkit/xre/nsXREDirProvider.cpp
Hunk #1 succeeded at 301 with fuzz 1 (offset 1 line).
Hunk #2 succeeded at 383 (offset 12 lines).
Hunk #3 succeeded at 415 (offset 4 lines).
Hunk #4 succeeded at 1134 (offset 20 lines).
Hunk #5 succeeded at 1400 (offset 37 lines).
Hunk #6 succeeded at 1410 (offset 37 lines).
applying LibreWolf patch: patches/msix.patch
patching file browser/installer/windows/msix/AppxManifest.xml.in
Hunk #1 succeeded at 30 (offset 1 line).
Hunk #2 succeeded at 120 (offset 11 lines).
patching file python/mozbuild/mozbuild/mach_commands.py
Hunk #1 succeeded at 2620 (offset 109 lines).
Hunk #2 succeeded at 2779 (offset 131 lines).
patching file python/mozbuild/mozbuild/repackaging/msix.py
Hunk #2 succeeded at 354 (offset -1 lines).
Hunk #3 succeeded at 480 (offset -29 lines).
applying LibreWolf patch: patches/nvidia-wayland-backported-fixes-0001-Bug-1898476-Wayland-Move-MozContainerSurfaceLock-fro.patch
The next patch would create the file widget/gtk/MozContainerSurfaceLock.cpp,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored
The next patch would create the file widget/gtk/MozContainerSurfaceLock.h,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored
patching file widget/gtk/MozContainerWayland.cpp
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file widget/gtk/MozContainerWayland.cpp.rej
patching file widget/gtk/MozContainerWayland.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file widget/gtk/MozContainerWayland.h.rej
patching file widget/gtk/moz.build
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file widget/gtk/moz.build.rej
error: builder for '/nix/store/phkbrpwii0qb8x86nl765h0csw7f3na2-librewolf-unwrapped-129.0.1-1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/m5jczdsczn4wkk2slf7x4w1srf0p5fh5-librewolf-129.0.1-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6srx35q0mchl291r7ilmmmnj6hxggm3w-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4ih1fgksyqz4fzx2jdmxvjn70zmazmng-etc.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-nvidia-x11-555.58.02-6.6.47.drv-2/build/NVIDIA-Linux-x86_64-555.58.02': Directory not empty
error: 1 dependencies of derivation '/nix/store/rnvjrmkg1mai9msw6zc1dvm7v083m00b-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xwffwn5i0lfnm34rx42vrxx7bgjz1l0s-nixos-system-nixos-24.11pre669741.c374d94f1536.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@stuebinm was the last to touch the nvidia options file.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.45, NixOS, 24.11 (Vicuna), 24.11pre666839.c3aa7b8938b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337049
