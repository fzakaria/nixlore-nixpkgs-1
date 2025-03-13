From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfprint-tod-1.90.7
Date: Thu, 13 Mar 2025 19:49:29 +0000
Message-ID: <389620.c2722524941@nixpkgs.nixlore.dev>
In-Reply-To: <389620@nixpkgs.nixlore.dev>
References: <389620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389620#issuecomment-2722524941
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
kcynk@77a5a1[~]: sudo nixos-rebuild switch --upgrade-all
Place your finger on the fingerprint reader
unpacking 1 channels...
unpacking 1 channels...
building Nix...
building the system configuration...
evaluation warning: Plasma 5 has been deprecated and will be removed in NixOS 25.11. Please migrate your configuration to Plasma 6.
evaluation warning: The option `hardware.opengl.extraPackages' defined in `/etc/nixos/configuration.nix' has been renamed to `hardware.graphics.extraPackages'.
evaluation warning: The option `hardware.opengl.enable' defined in `/etc/nixos/configuration.nix' has been renamed to `hardware.graphics.enable'.
these 89 derivations will be built:
  /nix/store/q2sm307ivai0wd7qqwcjihn2w89430f6-libfprint-tod-1.90.7+git20210222+tod1.drv
  /nix/store/bv67yayzjmk9wkpgg8imf7zpih8yg0pr-fprintd-tod-1.90.9.drv
  /nix/store/10pkg4igsk0wxghskl5cjk45135mii88-systemd-user.pam.drv
  /nix/store/1hhs7kl9lg2j9s26hz0y8cpfcg0zqd88-libfprint-2-tod1-goodix-550a-0.0.9.drv
  /nix/store/1hkhdhdwdj92mqdangd3xfifxb7b1zhk-runuser-l.pam.drv
  /nix/store/6fkrbzigvyx3plk7vdq6sz6kp2lh49kv-breeze-plymouth-5.27.11.drv
  /nix/store/v8ws7d5dv44sqih2p9d5qya3hj1balcq-plymouth-themes.drv
  /nix/store/p423arcliv1r481m52z117kn11d5ll68-extra-utils.drv
  /nix/store/czhwgqbqmrij0c35zagbhdh1cazwxs9j-udev-rules.drv
  /nix/store/lgdhj6q431z46swx9bxw95fy9fhyp2sv-link-units.drv
  /nix/store/8yz6hhilih9axx2qw7kzzjk6apwm6vn9-stage-1-init.sh.drv
  /nix/store/vbqa2gz0y1cv7zalx3r9ql149w58qx2x-facetimehd-calibration-5.1.5769.drv
  /nix/store/cn59vsw9c84mvxs6ngx9j4adfbswgl9w-facetimehd-calibration-5.1.5769-zstd.drv
  /nix/store/qpf49wdywcv5ynx2076j8y1wdcg7lqfg-firmware.drv
  /nix/store/zcrxan68xnn5r4f6lnky0rc92c2cdp08-linux-6.12.18-modules-shrunk.drv
  /nix/store/1nvb1zq5b9jczp0wlblh0pjn0zsp77lq-initrd-linux-6.12.18.drv
  /nix/store/4j7rl4g6mawczfrsznifff27lylliis0-appimage-run-bwrap.drv
  /nix/store/snyyjf6d1aizq4rq7wdqpqr1dz8q3xds-appimage-run.drv
  /nix/store/v2l5jmf24wfqar2mr60fl9ksvh050640-X-Restart-Triggers-systemd-binfmt.drv
  /nix/store/20iskn2b04a49ldnww65ry1v7j43a2kv-unit-systemd-binfmt.service.drv
  /nix/store/22g2xf000xpj793qjf2hd86zn4i1mpjw-discord-0.0.87.drv
  /nix/store/dynigdvk2gnf3rf4bijmqwgr7ckr3wk5-xserver.conf.drv
  /nix/store/2cx4ba82gh5a2bqj8w5551gf3b7x6rp0-xserver-wrapper.drv
  /nix/store/ll65j869i9g6qm6ig1cm6xm1yjy99i6r-udev-rules.drv
  /nix/store/3h03x442yj67jd48wjdy4pr4p614sg1b-X-Restart-Triggers-systemd-udevd.drv
  /nix/store/4b1w8c7nfzxms3ygvywdmp9jb166vjmn-userdel.pam.drv
  /nix/store/by02w33xw7dpj95fw4r4zig9ab47zkm7-onlyoffice-desktopeditors-8.3.0-bwrap.drv
  /nix/store/ljdi7if8k0cvb72v5x49xyib07scwmbv-onlyoffice-desktopeditors-8.3.0.drv
  /nix/store/swkf7pinnwr1y68fn9vk5q7yk0bc6nqa-ticktick-6.0.21.drv
  /nix/store/lxc00m6rphk19r9gkrys5hv6kv4jbnzk-system-path.drv
  /nix/store/4zj9qsip49bzm1yglvs7kaw36j43w73n-unit-accounts-daemon.service.drv
  /nix/store/550vcwkylz09h8qs1s6a8la5x5wyd0yr-unit-fprintd.service.drv
  /nix/store/bkvm70wa9prxdik0nsc7n014z21w66fr-unit-script-nixos-activation-start.drv
  /nix/store/56jgsx88j8dfmiz0kj0rza094alxzrhm-unit-nixos-activation.service.drv
  /nix/store/5xiyqck5jisfqqvly7kyfpcfn5kjjl7r-passwd.pam.drv
  /nix/store/6cqsria4j75b8qxr59ni28r89x4b0apr-unit-systemd-udevd.service.drv
  /nix/store/i2h2s2jhj99116r53c8kk302hidnzd33-desktops.drv
  /nix/store/6dlcmbvbjbmyaz73cw3d5sclmhqr55pp-etc-pam-environment.drv
  /nix/store/8hyjm6kxr69wbmc4pl9hqr64wzm7sjx4-useradd.pam.drv
  /nix/store/gp9a1wddqz56kdi82a19vfbjm3v4ncfl-unit-wireplumber.service.drv
  /nix/store/frphk9nqs748c1m78d6x3lja8wdyhncf-unit-script-plasma-early-setup-start.drv
  /nix/store/i0jxksna9bsz7dbd02xyv48razlnvbld-unit-plasma-early-setup.service.drv
  /nix/store/nh801l1v31819z1qmx3n5pfr8503gbdw-unit-script-plasma-run-with-systemd-start.drv
  /nix/store/nl8rzggp2z13r2497xvla2h59jncjbms-unit-plasma-run-with-systemd.service.drv
  /nix/store/nqh4ix44vi06plllz3453vpw7fh1g5yc-dbus-1.drv
  /nix/store/81jb3ngf8qsm28714n7ql3dc06dlb3k2-X-Restart-Triggers-dbus.drv
  /nix/store/rvjawdn77jvyvs5nqp0wz8zr0885hj10-unit-dbus.service.drv
  /nix/store/arcavl19056fwhxcmvz64h3jz5d6slws-user-units.drv
  /nix/store/b8gg9p5bp0b5vdjlb8ax93ic1x6y2zp6-runuser.pam.drv
  /nix/store/bwljp8bcsnq12jmx9i5isqlbal5sljqz-set-environment.drv
  /nix/store/bx0a4mri22hbx5rsvb32n9mbl9wrab1q-etc-profile.drv
  /nix/store/f26mp015gbsq852y7l94m6awap8f8808-login.pam.drv
  /nix/store/f6ggkg8y9vvivqcllzddgcczfswjnq6i-usermod.pam.drv
  /nix/store/gk5v0lvc2gya431idnchj9jgvly5jgc9-su.pam.drv
  /nix/store/chyaicij9m182l9b8wa8yq8mq6b131h4-unit-script-suid-sgid-wrappers-start.drv
  /nix/store/8b1qnpdhv4vd1ss37njhii7c6rzpq4i7-unit-suid-sgid-wrappers.service.drv
  /nix/store/bwrmgsa76d3n8qb65n4z6df6yxwcsr95-X-Restart-Triggers-polkit.drv
  /nix/store/9ki3cnmjnhcrs0k7ifzmm386cw1pih3q-unit-polkit.service.drv
  /nix/store/fzmdnghl56g2kqjjdf402vf44ixmvxph-unit-dbus.service.drv
  /nix/store/cpgmcv5djwlsba56ffsrqyx28a5hbqdg-nixos-tmpfiles.d.drv
  /nix/store/xzrqymma9jcdbndbr524dx9r47zsd20c-tmpfiles.d.drv
  /nix/store/zjlf0878y1b88gl5njn55pay75jahm0l-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
  /nix/store/wkjnjy0ns6qb720a0vdnij16dlimbf4k-unit-systemd-tmpfiles-resetup.service.drv
  /nix/store/is0xrglsl0bjf34i7gdsnipd0b37sq9y-system-units.drv
  /nix/store/j4pm4b666053v4gpp7vb60l76a18qabb-chpasswd.pam.drv
  /nix/store/jc12ildsjxjw57ylg6ypksqdzmgavzqg-user-generators.drv
  /nix/store/ks6j2grd0py0kv6cwamjmfccmfx3yc7k-i3lock-color.pam.drv
  /nix/store/l2fn3hli0mpw31nfkf7spzw71qza03vi-vlock.pam.drv
  /nix/store/lfarmx3kmfn9q3843b82a24h12plspxa-groupmod.pam.drv
  /nix/store/mbg0zgdjigsflvh3grzxwcw9jprh40na-hwdb.bin.drv
  /nix/store/mkd0pv3ly31qbjlqc7nk6xvsd83k75m6-groupmems.pam.drv
  /nix/store/mrk4lf87ixgpy82dmj8ncrv861nnfj6h-xscreensaver.pam.drv
  /nix/store/nv6pkk3crvm7snxvbzyx7a1791n9iiba-i3lock.pam.drv
  /nix/store/p3b6w61arj2zjb5f9264w4a3f7s2jffh-groupdel.pam.drv
  /nix/store/ph7db688dgvmcvdhipj7iwwr1lcbcx37-etc-modprobe.d-firmware.conf.drv
  /nix/store/qmpzm1fs4yxpws8ssz5mqywr5n7ybcs9-chsh.pam.drv
  /nix/store/qrr30ch9gch80vhvk4bmlq5l90bdvp76-polkit-1.pam.drv
  /nix/store/r5n90rzhn21qn0bnlgl7cjzwa6qbz1iy-xlock.pam.drv
  /nix/store/sg1v2z88nwni75bqknggdpzz7g8yj9gw-chfn.pam.drv
  /nix/store/v9mlz16ll3rczgbl7gaqrcphpwi3p36v-sudo.pam.drv
  /nix/store/vyxkhajnnr0dxsnkq3mqrl2vl2mhivcx-sddm.conf.drv
  /nix/store/w0bhjhyacs3v9c9yrf9w20y29zdp0ici-etc-alsa-conf.d-49-pipewire-modules.conf.drv
  /nix/store/w494s65m5rwb2xlpgpgwy0w66l36wjm4-kde.pam.drv
  /nix/store/w90kmxznaiqslyfxrfcjyabvky8b26hn-system-generators.drv
  /nix/store/xzp59p628mx7vvdr7bxgmh5a8699fpik-system-shutdown.drv
  /nix/store/z5vy4x4qylhgdyv3l3qynncwqn21c3jf-groupadd.pam.drv
  /nix/store/aqvqdjz2p4dzbq6w3v1433q2qxvspm8s-etc.drv
  /nix/store/lf362yrhikcmb190yj0qjh4cw5b9awp5-boot.json.drv
  /nix/store/7gx6qd46l0bjh6xl73bzjayi7723a1q7-nixos-system-77a5a1-25.05beta767267.6607cf789e54.drv
these 298 paths will be fetched (594.71 MiB download, 2310.34 MiB unpacked):
  /nix/store/rgkd361jmlx9m0kcqjfxjwa24mfidk82-NetworkManager-fortisslvpn-gnome-1.4.0
  /nix/store/dw80rdz3dl4arrkmcvhai02y2khmfjm6-NetworkManager-iodine-gnome-1.2.0-unstable-2024-11-02
  /nix/store/cmjs98fm6gf7fg835ga6jhydsxf53f0c-NetworkManager-l2tp-gnome-1.20.20
  /nix/store/pan4mvzpaknf17s6c2jb7za7d4r7s7xw-NetworkManager-openconnect-1.2.10
  /nix/store/3mgvjdppc8mdhi7qa0s96ljzx78946gy-NetworkManager-openvpn-1.12.0
  /nix/store/n032m0442bkphlmwfv0hxbibsm6ji9q4-NetworkManager-sstp-gnome-1.3.2
  /nix/store/hk9y4sqj9xw1935p371amkq6lnd8viiz-NetworkManager-vpnc-1.4.0
  /nix/store/8jvmmxjgxhcgpddd2mnqyqcpj3hg40cq-SDL-1.2.15
  /nix/store/hl43xpzy25qxw840hnmyrl326z7w4544-SDL2_image-2.8.4
  /nix/store/9zjhimlfflapsjh06a4b18whxicgqmai-SDL2_mixer-2.8.1
  /nix/store/573kw5hpwbcb747ch4s088v19gdv05fr-SDL2_ttf-2.24.0
  /nix/store/ws3l1s0zg2xw980xvxwsjxn0v2hc2l35-accounts-qt-1.17
  /nix/store/76y6v432axlnc4bgwywg3zspgmnxai8z-alsa-lib-1.2.13
  /nix/store/56mcxx9a3b5pzfj5yn1m889j4ixbpxxp-alsa-plugins-1.2.12
  /nix/store/n80pplikp9b53z9240z3vi8ykczlja6y-alsa-ucm-conf-1.2.12
  /nix/store/ym4j4l7vm6xjsrl28gzq38jhgaykrsfh-appimage-run-fhsenv-rootfs
  /nix/store/w334lym26g3kk47k4hgmd2abznddmgxh-ark-23.08.5
  /nix/store/23i029cm7dz8r9pqbqdcwhs59zxgyhm4-avahi-0.8
  /nix/store/15lw95splm5rk5gxx8d9q1xad46jay70-baloo-5.116.0
  /nix/store/ap0qlkx91p70yfxdy0gbk5d0gycx0b44-baloo-widgets-23.08.5
  /nix/store/6bl4p783lk3nplpc271viikrhn6nkykl-bluedevil-5.27.11
  /nix/store/1lksdv15r6vb9f4bjhxiz8nqas2qj19a-bluez-5.79
  /nix/store/pj6rbyrl168xcp423lnzfhyjbir0hq1q-breeze-gtk-5.27.11
  /nix/store/110im5g9rl4n8cxxp76plz19f4x59737-breeze-qt5-5.27.11
  /nix/store/av799600npv41p6rvh4zzgxf3z0i3qhr-breeze-qt5-5.27.11-bin
  /nix/store/15l3d87bhd0b72gg2klc1vq77dil5sv7-cairo-1.18.2
  /nix/store/632rc8c0mkw0b9dqw4n4h3pxiwqqqrjr-chromaprint-1.5.1
  /nix/store/4ksq1aj9az27b49achrs0c9nqpf0y15c-cracklib-2.10.0
  /nix/store/qhg491g20qk8p6iwn7vjga8r2h35z4d2-cryptsetup-2.7.5
  /nix/store/v6lwwl5zpcr965j0sjyviqiwylil3m5i-curl-8.12.1
  /nix/store/l6fkp8d9pggw8gl8l338rc176cvvmmm2-dbus-1.14.10-lib
  /nix/store/k78d4c4dmiw87l9iv8hkxa97li0jdlyr-dconf-0.40.0-lib
  /nix/store/iw4n172biy9dcb0l3wjzk13wbyx4nq4p-dolphin-23.08.5
  /nix/store/4rqschqfr5skhan839d66icfi9h87mv1-dolphin-plugins-23.08.5
  /nix/store/cz683xmipnlx1hiw3819qk18xhy5m56p-elfutils-0.192
  /nix/store/0824xmx19il912bwsv0lw78s4kdf5xrv-espeak-ng-1.51.1
  /nix/store/2xkmhxksz4njzfvq8bw8hxy7kip8nc6y-ffado-2.4.9
  /nix/store/m3lgsk3i2mvf3n5dksbpadx83nj6x4ms-ffmpeg-4.4.5-lib
  /nix/store/dgvm3vn3siid51iih6rq6qghibg1l5zb-ffmpeg-7.1-lib
  /nix/store/fb229wlfw7925m1ym9h1y3c99jibkx7m-ffmpeg-headless-7.1-lib
  /nix/store/5ibvlxfvw6r3mxi4h3c7pyvymvx345p0-ffmpegthumbs-23.08.5
  /nix/store/p7m97dsz1bv69v3in2xsq5v91paa3a4x-file-5.46
  /nix/store/2a9jd491gajbrwxjh1c7559x09aj65k2-fontconfig-2.16.0-lib
  /nix/store/g6730pwhy1d9w0pcd2ri9y7ar7kcx76d-frameworkintegration-5.116.0
  /nix/store/jlmdmwhswas81vscfyvkpn1l34fhmlnc-freetype-2.13.3
  /nix/store/2xrs3k5vqv2g6pfksnmyql17ql3iblz6-gcr-4.3.1
  /nix/store/hrsc5yjidz99z8jh484iqd9wwa506vbl-glib-2.82.4
  /nix/store/824501k31wfirrl7j6ikki6wdg5zvfyc-glibmm-2.66.7
  /nix/store/9qfcv9b0vvxan8a92ia0nyzvhx7fyqcv-gnutls-3.8.9
  /nix/store/3r6lkka5a52psqr9gw4na00rkgyiwr89-graphene-1.10.8
  /nix/store/yk12n1bpikv4222xp2lf2kqifw989dfk-gst-plugins-bad-1.24.10
  /nix/store/f4dinwk38wxklncsclcrnn9zrsy9alsc-gst-plugins-base-1.24.10
  /nix/store/498jhp2ijqasjmz5kn0clhfa6d8mfr0w-gstreamer-1.24.10
  /nix/store/jhn7xd5w2gxc65gynyagdfj3q2p7105a-gtk4-4.16.12
  /nix/store/y94m7s391a63628mlhf0gqdkczxrlcrn-gwenview-23.08.5
  /nix/store/688bj2la6cw9yn6by1c5m61390g288fd-harfbuzz-10.2.0
  /nix/store/pja0411ghl17aypvmlrcl21l5sni2yxp-ibus-1.5.31
  /nix/store/dclnz747qq9nna562q7ph6mh0k80lzcz-kaccounts-integration-23.08.5
  /nix/store/dr8s7c2ppk42c3hfcffma6va1hn5zvq6-kactivities-5.116.0-bin
  /nix/store/1dqs4icj5w0n4m9ld0p22q7mwapx2jxm-kactivitymanagerd-5.27.11
  /nix/store/izc0cwhy1z6xwglyif6gaq1lf24s3yqr-kauth-5.116.0
  /nix/store/n7b79jrw667d8gs9wv8bswhh4hxa4axs-kbd-2.7.1
  /nix/store/vdgln9zfpj47ncibzm0bxr85gzxplnzj-kbookmarks-5.116.0
  /nix/store/pn2di8m89zrljsgcrz7jcm2yp0sni9r9-kcalc-24.12.3
  /nix/store/3afw9f0d6d0wjxcvk7qnrd0rccchspbw-kcmutils-5.116.0
  /nix/store/2mpa0rp05xpqcr0k6bq9fypkvkq126qc-kcmutils-5.116.0-bin
  /nix/store/50z8aqlqns8spmn9sb9skg6241nd9hcv-kcodecs-6.11.0
  /nix/store/y1rlcjkgr6iicdcfcfzgwfaj4km5hbyr-kcolorscheme-6.11.0
  /nix/store/45db9pr9hs6c2vy629r1a17wdclf7y09-kcompletion-6.11.0
  /nix/store/8jljy2w120mnwc43pwrmwpgjryh4fz1f-kconfig-5.116.0-bin
  /nix/store/m6yfk9nl23bc2v68pvdbh2vr82fql7ym-kconfig-6.11.0
  /nix/store/chx5rpww6nxf3fn8cyl9nlz3xlqlyzq2-kconfigwidgets-5.116.0
  /nix/store/274dfim37dsil82s4xgb8sfq5k8ps5q0-kconfigwidgets-6.11.0
  /nix/store/34ngnlk0zv878kvw382v2f7c6w175y29-kcoreaddons-5.116.0-bin
  /nix/store/w1h5g6rja06f8siq8gwdrmj7amw0sq0g-kcoreaddons-6.11.0
  /nix/store/2ndbpd8f9j36zg62r9rnk3pacc2lh70y-kcrash-6.11.0
  /nix/store/flbnxppp9f63mw235x19kgfkr7hm8xb6-kdbusaddons-5.116.0-bin
  /nix/store/ayqjrbrwn3jqd5ggf4d9qar2yvm37y0z-kde-cli-tools-5.27.11
  /nix/store/khy34r91hfgyqbyjcg09863swpwp5a7b-kde-gtk-config-5.27.11
  /nix/store/5v84y4hlibydhfw87xz1y50mzjwymwdl-kde-inotify-survey-23.08.5
  /nix/store/29pl1ab92l08x03hia915jlv74p85p3r-kdeclarative-5.116.0
  /nix/store/8mbyxwsvsscz5xbg51w6lry182ly1b35-kdeclarative-5.116.0-bin
  /nix/store/qnln35iqmmfb1fw9k2bzhzj9l48ypj4n-kded-5.116.0
  /nix/store/ii0whp9h93k8ry90jdjyh76alv5z46c4-kdegraphics-thumbnailers-23.08.5
  /nix/store/5bblzdcynys7v7n2r8nykms451bzi2l3-kdelibs4support-5.116.0
  /nix/store/8c4ysrbkxsw4x0sr2mk1k0g6kb6sb287-kdeplasma-addons-5.27.11
  /nix/store/hzq781617bb0l2mi69spwm344yv5crj4-kdesu-5.116.0
  /nix/store/zpv9fj5zf6vimjn49kjc3kg8yhwncrp5-kdoctools-5.116.0
  /nix/store/fazwvhx086mi4p0j4957cx5k4xn3ab6w-kdoctools-6.11.0
  /nix/store/6hk8b77cpcgm2szmk2g5gmvjrhcxky7h-keepassxc-2.7.10
  /nix/store/q087xxbqazqsp5backzx72l43gx8avvr-kexec-tools-2.0.29
  /nix/store/z14v1b6ndci08ils1n5m79k5kpbzap3l-kfilemetadata-5.116.0-bin
  /nix/store/k4vr4wj9yi3y9c8lqyg8pihrliin3m61-kgamma5-5.27.11
  /nix/store/1pxa7ian18pw3rh09ry6rjdq4knrbd96-kglobalaccel-5.116.0
  /nix/store/mppg687n8gmhk9dflb0365wpdhsbglab-kglobalaccel-6.11.0
  /nix/store/ag99y6v727nbipkb9qqfs61hb5kh5gl2-kguiaddons-5.116.0
  /nix/store/m1fvl2qx1pkms78mwdcvkmhx7ckdyx08-kguiaddons-6.11.0
  /nix/store/23ngsgqcfka6larwi3fgziiqbv1lfpa3-khotkeys-5.27.11
  /nix/store/m9yjd686pngfm36k3rpjyyd4l3bhx3q3-khotkeys-5.27.11-bin
  /nix/store/vl5w4ra5j3rkpifivnak0najp1fjl99l-khtml-5.116.0
  /nix/store/2ra53k8xsk70bnia4xr9k11qmj3zzg7i-khtml-5.116.0-bin
  /nix/store/3cg56qi139j4gixa9jcppqbsjsqdjm6y-ki18n-6.11.0
  /nix/store/7rjc1ff5m4dh41xk5r9x5k60f55v3kjg-kiconthemes-5.116.0
  /nix/store/79s00gwn4jj64dhydy5md1cljcikf1fv-kiconthemes-5.116.0-bin
  /nix/store/xyla180swqq8bsjpssqm07y1q2qf40ay-kiconthemes-6.11.0
  /nix/store/2dn2ldhkclq226ncbdndg6y7d3qcn631-kidletime-5.116.0-bin
  /nix/store/fig6czngaawcim44lwb2p0z9ljxcfckk-kinfocenter-5.27.11
  /nix/store/nmplsd197kysxs6mld7abk501brd323r-kinit-5.116.0
  /nix/store/gbdzr2q2phsdy9y6zixyan9fyi3dni4s-kio-5.116.0
  /nix/store/5ib3w7ij9hcm2hmcfjzrnwkwgrghb3ka-kio-admin-23.08.5
  /nix/store/m13yzlnk6a6d57ngc9yc0i1im9dhv5g0-kio-extras-23.08.5
  /nix/store/9chjarc9gcjbr93nw4vv3hdn7dkjzaaq-kipi-plugins-23.08.5
  /nix/store/a2xhlv878ml0q27s4ym26mrsdls0cy82-kitemviews-6.11.0
  /nix/store/8rczdhrlvdcsi9bz1yakgv8pvxyxmv8q-kmenuedit-5.27.11
  /nix/store/csyx3ra5pnfz5rn30c8jmbgpb4m1y742-kmod-31
  /nix/store/3pahkznm7l44dplpbnyh1fnhjwqx00jd-kmod-31-lib
  /nix/store/his4zbj4znhsgrqli56g0xlr1s819b76-knewstuff-5.116.0
  /nix/store/s7q2b8lm8dy2hiqhx9wassdjsblj7skv-knewstuff-5.116.0-bin
  /nix/store/qwakd9wyi2d7a6gpjd9yx3czvfcvv6xq-knotifications-6.11.0
  /nix/store/vf9fa2l7wf0qmfrkyhs2adgnvlrq3hy6-knotifyconfig-5.116.0
  /nix/store/ppwyzxp893qpr7kwcblph4r56j7l365n-konsole-23.08.5
  /nix/store/2g0nlqairk2ldpbim0blhk9pp27zpphv-kpackage-5.116.0-bin
  /nix/store/ki4faz8r1h2aqrpx35fyr7ah7d1iyhfz-kparts-5.116.0
  /nix/store/dbkkjw64jmvj0lh3jzivsmvik3fwm70h-kpipewire-5.27.11
  /nix/store/7frn1iymb35a6sqmg001hbzxw6mkdkn1-krunner-5.116.0
  /nix/store/557x1dh5snckjwp155cg3gnmphvdsmba-krunner-5.116.0-bin
  /nix/store/c1cj9hza9f8blqv5v1hsd0fp5m2ayrii-kscreen-5.27.11
  /nix/store/6j67l02hgg6wvlc8w7swqsv1iqf526xm-kscreenlocker-5.27.11
  /nix/store/bmzdpsv05b623asxljbf5srwhx7kzf6l-kservice-5.116.0-bin
  /nix/store/0gzjb7d334bhc9nj3ga46f6wx5xkzmc0-ksshaskpass-5.27.11
  /nix/store/42s6b7i9s75bzb9s7ly5cd4h0glvfwn5-ksystemstats-5.27.11
  /nix/store/f1ihg2s0j9xinwah0h6adk5ximsc9zzg-ktexteditor-5.116.0
  /nix/store/zzsf4vhnz3mrv5p61fz2kpxz7sivqiq6-ktexteditor-5.116.0-bin
  /nix/store/d16ip6j59f575dgc3cdnsknp5gr134vy-ktextwidgets-5.116.0
  /nix/store/g6ggfxa0f3jh1fkdzx0v95s2gzqfh1p2-ktextwidgets-5.116.0-bin
  /nix/store/xx1cdg8hn0zivary5jbg66zr4ljfivfk-ktextwidgets-6.11.0
  /nix/store/cz881r4ysrk09y20zdj1dyvd7njq8ymd-kwallet-5.116.0-bin
  /nix/store/57kf2aiqvjjsxybqpffiwfb8qx0h1v35-kwallet-pam-5.27.11
  /nix/store/y1sydcfdcg6p30cncvyww5dnrdhhsxm5-kwalletmanager-23.08.5
  /nix/store/m26k0dr8v072c9bcin5y3s3j9qyq9225-kwayland-5.116.0
  /nix/store/kjj84b4vwnr4xp9m9bhrbv6hymszqn84-kwayland-integration-5.27.11
  /nix/store/k7mzykszfklbwrqq2ancb8h7hcw31nh4-kwidgetsaddons-6.11.0
  /nix/store/71zfbgi5h94pmd6vhl1xifynbijpqgx6-kwin-5.27.11
  /nix/store/qng1gi6fghf5x5p9lmfvk3l93l38z6i0-kwrited-5.27.11
  /nix/store/bcn5l5za7dydysbmxq699f7i6mqpfk8a-kxmlgui-5.116.0
  /nix/store/s9niqyjhd00424zwgp7l2dnxg44fmi7j-kxmlgui-5.116.0-bin
  /nix/store/9b74ivpnifc7ig4rm3w7s065mmm50lyr-kxmlgui-6.11.0
  /nix/store/bq81dbdkzvfxd5klzphm2mywjjc0sx83-kxmlrpcclient-5.116.0
  /nix/store/kavcxmmy44bhpg3p0acgn83yn2w2mpvn-layer-shell-qt-5.27.11
  /nix/store/d40mnfla9mq1qalmz46xkmxm99i8lvr3-ldb-2.9.2
  /nix/store/3ywq2ijwj0mdyq6d5j2zgbbzhbkbzjyi-libXft-2.3.8
  /nix/store/fqlka7r3yafcx3zlzs133b4s828cb0zx-libadwaita-1.6.4
  /nix/store/s63993q32a5k3mc7sfxvpzsxirczd6bb-libao-1.2.2
  /nix/store/pihlh8xgffd48b9v4a9lv739sdb7srfp-libarchive-3.7.7-lib
  /nix/store/mjkw5n4rcddw39vi1zij8s286k6zhwrz-libass-0.17.3
  /nix/store/h90zh32vwcwxbd9w67nrgij7v3gahn1w-libbluray-1.3.4
  /nix/store/ing1vn525hdazlss5k835az9ds68k32y-libbpf-1.5.0
  /nix/store/6zz0dc2wyrgw0h84m0fk84kgkn5m6ipg-libcamera-0.4.0
  /nix/store/a6bbqkwc8kmcwrv648a4inq56jkg3avj-libcanberra-0.30
  /nix/store/d419m7pzylgjyq96y6b0fzlficpiijj6-libdrm-2.4.124
  /nix/store/vbrmhpbr573947b6x9rfivm27v8rfxir-libfido2-1.15.0
  /nix/store/i2q7zzmxvw2p7hl06602zg6348imyz29-libical-3.0.19
  /nix/store/w43vnpybxhdsw20g9avzl5wh3wk637gx-libjack2-1.9.22
  /nix/store/nnrqnmkizkp13i9k8h0f1v5268aarzd5-libkipi-23.08.5
  /nix/store/mjlkyin349vpqbpi7ly2yr54z22h8s0f-libkscreen-5.27.11
  /nix/store/s53pr60zyy7kivwxwlm3cy146xk8bjq1-libksysguard-5.27.11
  /nix/store/sys4iwijcsq5h7gd886jkmjxb40nrryr-libksysguard-5.27.11-bin
  /nix/store/8xz71c5pwbk2iz64syrav4hprjpj1sr9-libmicrohttpd-1.0.1
  /nix/store/i7dmfcxmjhf2gcbbrnjbppbmsg8dyfmv-libmysofa-1.3.3
  /nix/store/4bx50ps217xiacs4hgvip9504l6gkxn5-libnma-1.10.6
  /nix/store/bbwgpmardmxjca2q3d4gbj06i3jgm3pr-libnma-1.10.6
  /nix/store/2lj4g2rkxw5z6fy7p9bv04clfc0vjp2a-libopenmpt-0.7.13
  /nix/store/p0r88cchcqgacijh53wbqaw9lik1k47z-libpciaccess-0.18.1
  /nix/store/9qkg5xlhlahrbr7n9dmq5klzpkj4vm74-libpng-apng-1.6.46
  /nix/store/czzhpbnc8xwjpcg8gxm0awdqlzvx9w7q-libpulseaudio-17.0
  /nix/store/h1bphkqimadq2jf9jwdsdnh1i26nnm5h-libpwquality-1.4.5-lib
  /nix/store/8dk3z52i8yldgmi72whkh3xm6d8wryzf-librewolf-136.0-2
  /nix/store/a3hhd835zs6hdi5qfkbdwl33xszqcdrb-libssh-0.11.1
  /nix/store/97jrj38x2rj7p1lgmnqbar9w6h1dax7v-libssh2-1.11.1
  /nix/store/78sb1v0wlpbbwbr226amy2fli20mxql3-libtiff-4.7.0
  /nix/store/idc61r6cb1rwnqaybzv75yriwzq5153b-libunwind-1.8.1
  /nix/store/2snj2n5q6anxap4kip52mab1cqqhchdr-libusb-1.0.27
  /nix/store/pnbkax12cx7zv3iilp54r0ngkb2wbsdv-libva-minimal-2.22.0
  /nix/store/q2ysps0qk4m9457z7ri867fx280sw1r1-libvisual-0.4.2
  /nix/store/xz6nn9hfsiwaajl85qpscv54bi3h59y4-libvlc-3.0.21
  /nix/store/b7g2dsqs6zph0wyj4mnfvnsm5dq37786-libwebp-1.5.0
  /nix/store/h1bdrwizalgqrdiwl595vya1vbp867q3-libwebp-1.5.0
  /nix/store/phrgql22r8ckrl1fwa2wcbpzcli017hc-libxml++-3.0.1
  /nix/store/prwbgspy450rb403qr6rbhnjc0r7h260-lilv-0.24.24
  /nix/store/4kqan0fbbnzykjnfzpfdlfswb7i30jjg-lvm2-2.03.30-lib
  /nix/store/q2bw91j13k48qdrd7lw3m9n378y3gj1a-milou-5.27.11
  /nix/store/mm11h9ywpdzflw4xh2r0ld6zjca7knff-mpg123-1.32.10
  /nix/store/1fbfqdyj6hg9f90ricw3pdhgxk0fshc5-networkmanager-1.52.0
  /nix/store/lsvrmgrjbv782636pszb6hywz4k4gfk9-networkmanager-qt-5.116.0
  /nix/store/0hmybvaw8h8p48xwf7fnj3gh85d6vv9v-okular-23.08.5
  /nix/store/0d57531s4j7ly4y6vqcz545425p4gjdp-onlyoffice-desktopeditors-8.3.0-fhsenv-rootfs
  /nix/store/6v5zygqnfja2qmz4rmkwsccnsj7hxsl9-openconnect-9.12
  /nix/store/ap5jiqs4xsxbicf9mbpnsfqls6bydkl7-openjpeg-2.5.2
  /nix/store/36ibgzxn0y2jv5sfwx6cjqbx3idcs298-pango-1.56.1
  /nix/store/m2m5mxn4a50qynblgfd798k9d5xcl4fs-phonon-backend-vlc-0.11.3
  /nix/store/nrl8v4pb3pifnlp3pmgbafjsk4nypff4-pipewire-1.4.0
  /nix/store/cd3cjqv5n5wl93qcyj3faw6cfa033cma-plasma-browser-integration-5.27.11
  /nix/store/fy03b4kd03frx3i94jpsxwwslh9fbg3x-plasma-desktop-5.27.11
  /nix/store/0mlsbmfiifsnzrv0bm0hyf0ikshx4chn-plasma-framework-5.116.0
  /nix/store/bivagi90vmjrd8bjrb5l1862a16n5bj6-plasma-framework-5.116.0-bin
  /nix/store/v220lygbjxjqcl35pk1p8lr0p978wvrk-plasma-integration-5.27.11
  /nix/store/y5pl2if53sp4f3qyhjma1x2fq1gngipv-plasma-nm-5.27.11
  /nix/store/slb84jyamfqyl445xixxzb9ncmbiwwvv-plasma-pa-5.27.11
  /nix/store/khwhm15nmfjzqmdfymyzikz2iyfahsmj-plasma-systemmonitor-5.27.11
  /nix/store/6pg128i6s6dvwr78gdwayqxh1fw7aa6g-plasma-workspace-5.27.11.1
  /nix/store/zn3i940wy35f6y662zhfqq8ixvkbvagw-polkit-kde-agent-1-5.27.11
  /nix/store/ih5dssijh2yprkc3d9ic8gb08rmcb7pd-powerdevil-5.27.11
  /nix/store/xbxjlgdk89rskix16lc7xyklf776vjib-print-manager-23.08.5
  /nix/store/ykcd5l3i6xs044adrbnbzb96psybm6q7-purpose-5.116.0-bin
  /nix/store/bdcqhdanpkvqxsvcb58k3m61088hccbl-python3-3.12.9
  /nix/store/vp5lxsxfxmknbahckfkdw1a30hzkmhl8-qqc2-breeze-style-5.27.11
  /nix/store/865llbdvvrvaag2x06vz56qdyscgh7ap-qqc2-desktop-style-5.116.0-bin
  /nix/store/bj3843hrcw8yf73hgp853690b17bci9n-qt5compat-6.8.2
  /nix/store/r7hji4yv0adg9k24a7x7h1xdnylxrmf9-qtbase-6.8.2-only-plugins-qml
  /nix/store/szal094jchi5pwmfp358jp59gqivz6c3-qtdeclarative-6.8.2
  /nix/store/fkanzfv80vfhz5bibjxp1zczmcqwmx61-qtmultimedia-6.8.2
  /nix/store/g2979a80rgfnlkklbz5hwji2bbx77gdh-qtquick3d-6.8.2
  /nix/store/3wl1vk7pj3zgkzy2injislz06sd6wl50-qtquickcontrols-5.15.16-dev
  /nix/store/iddbnp595k9j518i8fgsyp89rlbsdc0r-qtshadertools-6.8.2
  /nix/store/0kkyjijd0c7pmcar1wz8n1498z7syriw-qtspeech-6.8.2
  /nix/store/q6j0mpzf5wssa3cimrxx7ai81grwv7hf-qtsvg-6.8.2
  /nix/store/ikz5ldxqvmhs2s56dqiwh40pfymwp3dv-qttools-6.8.2
  /nix/store/fgfpivjc2yysfizhp3qhn74aynik9nr2-qtwayland-5.15.16-bin
  /nix/store/218h2zj0qk5lgby2hsaz0250vf3w29qa-qtwayland-5.15.16-dev
  /nix/store/9ks6b1wsavswhal1i0jrpzrgmwxmim7s-qtwayland-6.8.2
  /nix/store/3vnfjra8in52kc2pmiwh3a9hmivvgdsh-qtwayland-6.8.2-only-plugins-qml
  /nix/store/379wdxfnkxbfjk01a7qirlvnwx4fv4im-qtwebengine-5.15.18
  /nix/store/p2qb8psdwmhvk4nb7ivywlhhcf9fa922-qtwebengine-5.15.18-bin
  /nix/store/c0wj8dwjhqjnprh483mkqm1qcwjg1b88-roc-toolkit-0.4.0
  /nix/store/h2ay7v4dr3cb6rcy0srkxb1gjxxp04a0-samba-4.20.4
  /nix/store/icii8cbn4id83w3g5cpynl4awkkcsw38-sddm-wrapped
  /nix/store/ydbds9fki1bn2mnz9ff36h8pqk9zkn2c-security-wrapper-kwin_wayland-x86_64-unknown-linux-musl
  /nix/store/6v0rc2bw82jkmf0bcg6khym0h17g86n2-signond-8.61-unstable-2023-11-24
  /nix/store/2s42xd17ihzglpnvg7mbkkqxdgjnjlab-solid-5.116.0-bin
  /nix/store/qr2swhwsl3v2qc6yyp4mzn06jjdz4547-sonnet-5.116.0-bin
  /nix/store/nb2bzljybws8q4ni54qr759cangzgkhn-sonnet-6.11.0
  /nix/store/0k0v7baim97g10qj74bclkff9hkzh19x-sord-0.16.18
  /nix/store/j22gvd3sw8flgs7cfnhdgk5c757h0y6d-sox-unstable-2021-05-09-lib
  /nix/store/7waxp7n3wchd3z15g91wmwmmbp3ncqjc-spectacle-23.08.5
  /nix/store/8wy9ysiyz91zdfx50c68ccbs5mqsfqhw-speech-dispatcher-0.11.5
  /nix/store/csmns72ymizgyk89m4qsbqcfc5gdph4f-sqlite-3.48.0
  /nix/store/g2s4mr0na78j7ld5bjqwyi8dvp7sypgs-sratom-0.6.18
  /nix/store/p49svvw9nws5bh4f2l7dkc1facr5d346-syndication-5.116.0
  /nix/store/yxln1nhsj3dhsyz326yywqli1v1dhg99-syntax-highlighting-5.116.0
  /nix/store/zb464lib9x9sfg54vlzyh3w25gm87r62-syntax-highlighting-5.116.0-bin
  /nix/store/rd809f10y9kcgcfnvlm0jwmwwcnx8h1b-systemd-257.3
  /nix/store/hdzj3v99c6xdrs4vnnw5vcbfawcg0nnj-systemd-minimal-257.3
  /nix/store/4ay57xh3d3q6c1zcw3pj7xrnffjhyafd-systemd-minimal-libs-257.3
  /nix/store/l43cvjkdf9hbb2ci53bqf80wzqg8zy3h-systemsettings-5.27.11
  /nix/store/1jyf7rxjkkp16frjns0i2qdl3nfy5482-systemsettings-5.27.11-bin
  /nix/store/zn7rzkda9n2q737mmvpv8xvj65wqvqxj-talloc-2.4.3
  /nix/store/nb5sgqiyg4k19dn4q03yk7fgfv9w3w30-tdb-1.4.13
  /nix/store/b7ik0cfvnhfsww7h03x1ncm9pr112ir3-tevent-0.16.1
  /nix/store/d4kkcpa8smcp57mbzp0qqdr02xc7ncc1-threadweaver-5.116.0
  /nix/store/7ydxp784kv9c8nj7hsnw789vnnn689nj-throttled-0.11
  /nix/store/99slanj8h24gfbq5l6g3g9jy4grigfkl-tpm2-pkcs11-1.9.1-bin
  /nix/store/2v4shs1p571fm9ddkcqhd5bl1v88zjp8-tpm2-tss-4.1.3
  /nix/store/0v1g9ls096ghpb0qykfjjghfkkwr3zjl-tremor-unstable-2018-03-16
  /nix/store/f1bnjqp6yr2dyp4r74w4yphxjy7x6f0l-unbound-1.22.0-lib
  /nix/store/p4q0dqrqly06z910dx9zq527gc6ikbl5-unrar-wrapper-1.0.0
  /nix/store/q7928ab8dm505g1kbl4ywk92b0m7q9db-util-linux-minimal-2.40.4-lib
  /nix/store/1zs96mgp7qfk5f4c2ff0fnh2z9138aw9-util-linux-minimal-2.40.4-login
  /nix/store/pxa6c7a6gryyx3fw752si9vswrvrhxv6-util-linux-minimal-2.40.4-mount
  /nix/store/06jkv2z5jkba1rifrwvb5r8kcfknv1ly-util-linux-minimal-2.40.4-swap
  /nix/store/ljsah59a5lvw7df6mw4y54bsbc9j1rdg-v4l-utils-1.24.1
  /nix/store/58di7kyicn4by1q64l4l756x78f7gcb6-vid.stab-unstable-2022-05-30
  /nix/store/x05jlak2q1zmq9kq1imjl1y22fz518b1-vlc-3.0.21
  /nix/store/73g4pgz208s1smgdvsyfsqaaynsxnbgp-vulkan-loader-1.4.304.0
  /nix/store/q7l3gbh3px85vsanfwpzaxh1irhl11rf-wavpack-5.8.1
  /nix/store/ar14w8l60q0y8izzvlj0yqhzk65s0lq3-wayland-1.23.1
  /nix/store/hq5jav2gfl5gzri0wjpblld6w5vca36k-webkitgtk-2.46.6+abi=4.1
  /nix/store/309l6k30ijbrv9p78yrhfddfd8464pnd-webrtc-audio-processing-1.3
  /nix/store/3ybxqf1f6q6my66vc3gc141s5ah507rh-wireplumber-0.5.8
  /nix/store/0rr6m294zc0f8whyv6j512plcjd0ryd6-wrap-gapps-hook
  /nix/store/8bainq18m15ppbc3v2k0f865gq6ikdip-wrap-qt5-apps-hook
  /nix/store/6rzjmhp1v27f1r4627q9dp45y576sm6f-x264-0-unstable-2025-01-03-lib
  /nix/store/5gyj9fdjr2wjb67q8aa519rnl35795jn-x265-4.1
  /nix/store/gylsvknsbxbdqa9sgk2yc99gsww9pz37-xdg-desktop-portal-1.20.0
  /nix/store/2s3ddbzprgm4wwpfi7x88hq4bk7grhik-xdg-desktop-portal-kde-5.27.11
  /nix/store/kk66gdhkmfl3ccndssw4n5kmd91zsmd6-xf86-input-libinput-1.5.0
  /nix/store/p2hdizknagkh274nh79gspf7dqc0fa5s-xorg-server-21.1.16
  /nix/store/jwzl8p67pmgb6aw8i5bffpmiixv7fa77-xvidcore-1.3.7
  /nix/store/9kxngr8ikrqbkmfn7a7az2rn54qng96c-xwayland-24.1.6
  /nix/store/j7jpvwm8lifbwm0npjwnbsxzzn5ddbmj-xz-5.6.4
  /nix/store/fj8dq14k5sy85jdf9hdbf41cjych7w85-xz-5.6.4-bin
  /nix/store/hfb058r8ffibhc7qi2rsxw9nzgmhjr2y-zenity-4.0.5
  /nix/store/59prfpm309551md0kdz9pb3b844wnfh8-zimg-3.0.5
  /nix/store/zkq9vwz6yz0cv5wmdrkwcbis53cg7fmz-zix-0.4.2
  /nix/store/g2684iligwvl2j9dz4l9jncm60pqa0if-zlib-1.3.1
  /nix/store/cammdp64qaybwp2r52ff4hll91g009xw-zotero-7.0.11
  /nix/store/97filk8faa75k1qiw3460sk566qdsg47-zstd-1.5.6
  /nix/store/lfxxn7d3awrd0aiz36bxpnga63czm65i-zstd-1.5.6-bin
  /nix/store/cr521m38cjg9brhfp7zc6rqm36hbgfc6-zvbi-0.2.43
copying path '/nix/store/2dn2ldhkclq226ncbdndg6y7d3qcn631-kidletime-5.116.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/d4kkcpa8smcp57mbzp0qqdr02xc7ncc1-threadweaver-5.116.0' from 'https://cache.nixos.org'...
copying path '/nix/store/99slanj8h24gfbq5l6g3g9jy4grigfkl-tpm2-pkcs11-1.9.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/7ydxp784kv9c8nj7hsnw789vnnn689nj-throttled-0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/3ybxqf1f6q6my66vc3gc141s5ah507rh-wireplumber-0.5.8' from 'https://cache.nixos.org'...
copying path '/nix/store/p2hdizknagkh274nh79gspf7dqc0fa5s-xorg-server-21.1.16' from 'https://cache.nixos.org'...
copying path '/nix/store/gylsvknsbxbdqa9sgk2yc99gsww9pz37-xdg-desktop-portal-1.20.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kk66gdhkmfl3ccndssw4n5kmd91zsmd6-xf86-input-libinput-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cammdp64qaybwp2r52ff4hll91g009xw-zotero-7.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/m3lgsk3i2mvf3n5dksbpadx83nj6x4ms-ffmpeg-4.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/dgvm3vn3siid51iih6rq6qghibg1l5zb-ffmpeg-7.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/50z8aqlqns8spmn9sb9skg6241nd9hcv-kcodecs-6.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mppg687n8gmhk9dflb0365wpdhsbglab-kglobalaccel-6.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a2xhlv878ml0q27s4ym26mrsdls0cy82-kitemviews-6.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/k7mzykszfklbwrqq2ancb8h7hcw31nh4-kwidgetsaddons-6.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/m26k0dr8v072c9bcin5y3s3j9qyq9225-kwayland-5.116.0' from 'https://cache.nixos.org'...
building '/nix/store/q2sm307ivai0wd7qqwcjihn2w89430f6-libfprint-tod-1.90.7+git20210222+tod1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/fj13460syvp1a7g14wrlr3yv521fzx81-source
source root is source
Running phase: patchPhase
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
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1 --libdir=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1/lib --libexecdir=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1/libexec --bindir=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1/bin --sbindir=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1/sbin --includedir=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1/include --mandir=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1/share/man --infodir=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1/share/info --localedir=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Ddrivers=all -Dudev_hwdb_dir=/nix/store/6c95jgb02nijri0vbd3gv399p69b6aw5-libfprint-tod-1.90.7+git20210222+tod1/lib/udev/hwdb.d
The Meson build system
Version: 1.7.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: libfprint
Project version: 1.90.7+git20210222+tod1
C compiler for the host machine: gcc (gcc 14.2.1 "gcc (GCC) 14.2.1 20241116")
C linker for the host machine: gcc ld.bfd 2.43.1
copying path '/nix/store/hl43xpzy25qxw840hnmyrl326z7w4544-SDL2_image-2.8.4' from 'https://cache.nixos.org'...
C++ compiler for the host machine: g++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20241116")
C++ linker for the host machine: g++ ld.bfd 2.43.1
copying path '/nix/store/9zjhimlfflapsjh06a4b18whxicgqmai-SDL2_mixer-2.8.1' from 'https://cache.nixos.org'...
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
copying path '/nix/store/573kw5hpwbcb747ch4s088v19gdv05fr-SDL2_ttf-2.24.0' from 'https://cache.nixos.org'...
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
copying path '/nix/store/kavcxmmy44bhpg3p0acgn83yn2w2mpvn-layer-shell-qt-5.27.11' from 'https://cache.nixos.org'...
Compiler for C supports arguments -Wstrict-prototypes: YES 
copying path '/nix/store/0d57531s4j7ly4y6vqcz545425p4gjdp-onlyoffice-desktopeditors-8.3.0-fhsenv-rootfs' from 'https://cache.nixos.org'...
Compiler for C supports arguments -Werror=implicit: YES 
Compiler for C supports arguments -Werror=pointer-to-int-cast: YES 
meson.build:67: WARNING: Consider using the built-in warning_level option instead of using "-Wall".
meson.build:68: WARNING: Consider using the built-in warning_level option instead of using "-Wall".
copying path '/nix/store/6v5zygqnfja2qmz4rmkwsccnsj7hxsl9-openconnect-9.12' from 'https://cache.nixos.org'...
Found pkg-config: YES (/nix/store/8cczxvv6hpngc9mxal0wx0lzny4vjp4n-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
copying path '/nix/store/r7hji4yv0adg9k24a7x7h1xdnylxrmf9-qtbase-6.8.2-only-plugins-qml' from 'https://cache.nixos.org'...
Run-time dependency glib-2.0 found: YES 2.82.4
copying path '/nix/store/3wl1vk7pj3zgkzy2injislz06sd6wl50-qtquickcontrols-5.15.16-dev' from 'https://cache.nixos.org'...
Run-time dependency gio-unix-2.0 found: YES 2.82.4
Run-time dependency gobject-2.0 found: YES 2.82.4
copying path '/nix/store/iddbnp595k9j518i8fgsyp89rlbsdc0r-qtshadertools-6.8.2' from 'https://cache.nixos.org'...
Run-time dependency gusb found: YES 0.4.9
copying path '/nix/store/q6j0mpzf5wssa3cimrxx7ai81grwv7hf-qtsvg-6.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fgfpivjc2yysfizhp3qhn74aynik9nr2-qtwayland-5.15.16-bin' from 'https://cache.nixos.org'...
Library m found: YES
Run-time dependency cairo found: YES 1.18.2
Run-time dependency pixman-1 found: YES 0.44.2
Dependency pixman-1 found: YES 0.44.2 (cached)
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency nss found: NO (tried pkgconfig and cmake)

meson.build:161:12: ERROR: Problem encountered: NSS is required for the URU4000/URU4500 driver

A full log can be found at /build/source/build/meson-logs/meson-log.txt
error: builder for '/nix/store/q2sm307ivai0wd7qqwcjihn2w89430f6-libfprint-tod-1.90.7+git20210222+tod1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/bv67yayzjmk9wkpgg8imf7zpih8yg0pr-fprintd-tod-1.90.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1hhs7kl9lg2j9s26hz0y8cpfcg0zqd88-libfprint-2-tod1-goodix-550a-0.0.9.drv' failed to build
copying path '/nix/store/p49svvw9nws5bh4f2l7dkc1facr5d346-syndication-5.116.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yxln1nhsj3dhsyz326yywqli1v1dhg99-syntax-highlighting-5.116.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0v1g9ls096ghpb0qykfjjghfkkwr3zjl-tremor-unstable-2018-03-16' from 'https://cache.nixos.org'...
copying path '/nix/store/4ay57xh3d3q6c1zcw3pj7xrnffjhyafd-systemd-minimal-libs-257.3' from 'https://cache.nixos.org'...
copying path '/nix/store/p4q0dqrqly06z910dx9zq527gc6ikbl5-unrar-wrapper-1.0.0' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/sg1v2z88nwni75bqknggdpzz7g8yj9gw-chfn.pam.drv' failed to build
copying path '/nix/store/58di7kyicn4by1q64l4l756x78f7gcb6-vid.stab-unstable-2022-05-30' from 'https://cache.nixos.org'...
copying path '/nix/store/f1bnjqp6yr2dyp4r74w4yphxjy7x6f0l-unbound-1.22.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/1zs96mgp7qfk5f4c2ff0fnh2z9138aw9-util-linux-minimal-2.40.4-login' from 'https://cache.nixos.org'...
copying path '/nix/store/73g4pgz208s1smgdvsyfsqaaynsxnbgp-vulkan-loader-1.4.304.0' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/nqh4ix44vi06plllz3453vpw7fh1g5yc-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lxc00m6rphk19r9gkrys5hv6kv4jbnzk-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7gx6qd46l0bjh6xl73bzjayi7723a1q7-nixos-system-77a5a1-25.05beta767267.6607cf789e54.drv' failed to build


```
