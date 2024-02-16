From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.86.1 -> 1.86.2
Date: Fri, 16 Feb 2024 00:24:54 +0000
Message-ID: <289168.c1947552255@nixpkgs.nixlore.dev>
In-Reply-To: <289168@nixpkgs.nixlore.dev>
References: <289168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289168#issuecomment-1947552255
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/frp8ld9kcjncndwp38bm59m1ic89ms0k-code.desktop.drv
  /nix/store/gg5asf0l950sw09if4hp72hvnnz2jhwq-VSCode_1.86.2_linux-x64.tar.gz.drv
  /nix/store/yvwmclcy4p40jlamam582bwlg79xv6hy-code-url-handler.desktop.drv
  /nix/store/l96a4gwahdl0kh28ma54xaf741hfc1gg-vscode-1.86.2.drv
these 211 paths will be fetched (102.66 MiB download, 568.56 MiB unpacked):
  /nix/store/3ivh62ailk57r674fhk6nx1bg2nhirr7-alsa-lib-1.2.11
  /nix/store/zkxynxim51w651gmab8xpi26zmjjzim6-alsa-lib-1.2.11-dev
  /nix/store/hg0jlf87y9pk0l3n4lnyrz0rrf1lzf52-alsa-topology-conf-1.2.5.1
  /nix/store/fw11jkzajr9892r45l70q98wfc4rjhdk-alsa-ucm-conf-1.2.10
  /nix/store/cwxdcqv8yq7v5xjrqp30f73rp3ibl8iw-at-spi2-core-2.50.0
  /nix/store/c3j9ids4x88yj4frsc9zickk3n3a1pb2-at-spi2-core-2.50.0-dev
  /nix/store/igaaiclcvlk5rggxjw7lz0jr7x69j2vv-audit-3.1.2
  /nix/store/5pnnmpgy80mp8g5365pg56y3y90nynmb-auto-patchelf-hook
  /nix/store/n0x069q8phnxhzsgp6yhnbrfp8kkcpgn-avahi-0.8
  /nix/store/3avks95g4s9rij1s47ldzh7h93m43lss-binutils-wrapper-2.40
  /nix/store/sxwrxzz5kgk586zhcq1n8hc7lri40yxw-bzip2-1.0.8-dev
  /nix/store/1dp5ic3d61iggavkgnyh9fvsys50h6lc-cairo-1.18.0
  /nix/store/kwhbkg16gnlqsjyk943bn7inn48hcahp-cairo-1.18.0-dev
  /nix/store/b7hzq3g5842dyhfsm3n8lp2xc7wd521f-cracklib-2.9.11
  /nix/store/qqz6ssw4fn514h0glsi8ibmp9cf9ybiq-cryptsetup-2.7.0
  /nix/store/7lydarih6lwznlf4jkdm73bmqafhxa7j-cups-2.4.7
  /nix/store/3fdkriikh0d55gi3nssr8p4r2rpckmwr-cups-2.4.7-dev
  /nix/store/w657yg06adfxgq2ch0znq5gpwbp2w0yr-cups-2.4.7-lib
  /nix/store/1nxkdymqvwiqz4lfr8aagynixawgkllb-curl-8.6.0
  /nix/store/an88x4gd6z4611h53546ad9nadxsxnwn-curl-8.6.0-bin
  /nix/store/iwcm6ai73nahilw3k39ca913r7m96bw0-curl-8.6.0-dev
  /nix/store/m255w8wvmx1i9n795s79a0as987c292i-curl-8.6.0-man
  /nix/store/y5nirwimbxpm8f5j99kad5nyb0wm19vy-db-4.8.30
  /nix/store/3n8s5m00h7qqvbmahhr4fxskkbz85z03-dbus-1.14.10
  /nix/store/j3br8cdpcgm4hjgmvacwbsy7vbq7wal4-dbus-1.14.10-dev
  /nix/store/xg3ld3c3xip8fx9agx901r1bz3fmnchv-dbus-1.14.10-lib
  /nix/store/z925p7y3vwv0b8ahpbkahfng7y59z988-dconf-0.40.0-lib
  /nix/store/bp093jw37lgbvyizbpssf1v37ny5g1fc-dejavu-fonts-minimal-2.37
  /nix/store/21lyrldvswlx5q7d61zsji78135yq99v-desktop-file-utils-0.27
  /nix/store/8afdx4f12b80yjhwzi3hdzvww6grigyk-die-hook
  /nix/store/srkjnrsf8n84siw3rxvxnrbaxggy3l1k-dns-root-data-2023-11-27
  /nix/store/lc5bgbj3ggl717fcm1lw8dj22qkspkn8-electron-asar-3.2.4
  /nix/store/kb3jjkcfagqhk0p3nxc6fx9jfihj7d00-elfutils-0.190
  /nix/store/3j0pls3mz74n8hyp5s2a8dza9pw19xbb-expand-response-params
  /nix/store/s3yk6lzdw888p2v978qs1rcfmv6pq55h-expat-2.5.0-dev
  /nix/store/h94zphf2qc3c87i723fr4yxqfxymz6vy-fontconfig-2.15.0
  /nix/store/vk9qbmf1p2ni620dqqf292h4f98bpja5-fontconfig-2.15.0-bin
  /nix/store/5v0bc0s8y7jw4gf92xp4vw02bvd6abma-fontconfig-2.15.0-dev
  /nix/store/nx1c1mdc0ccr63i8335b165iciyx4m71-fontconfig-2.15.0-lib
  /nix/store/4lkmcj5vk3z67n5fj5jby1x78rc29j7g-freetype-2.13.2
  /nix/store/yh2s8hwx8nzzdkk46c7khv7x0g6afpyn-freetype-2.13.2-dev
  /nix/store/a6qzww5sxb0vx3n4kinf7nhzy8602nx4-fribidi-1.0.13
  /nix/store/7886x8kamh0bvpwc9sk4kcy6avalv7bl-fribidi-1.0.13-dev
  /nix/store/gw95v3bssdf1r1p3cm1dvdq0rpzcgak8-gdk-pixbuf-2.42.10
  /nix/store/law10inhx5i4av4clzhkn8y0prj7r5ir-gdk-pixbuf-2.42.10-dev
  /nix/store/hbdl12ck2ibhn5zsi8nsfa6v471pf0j6-glib-2.78.4
  /nix/store/g9gvacnr2p96zyizdzwlf24l899vdnwd-glib-2.78.4-bin
  /nix/store/2cmlvrk52m9xs4saln8ahcgd2a36vwdn-glib-2.78.4-dev
  /nix/store/r9ar62xlmqismp2f4s4l6inhixmb1a6z-glibc-iconv-2.38
  /nix/store/wanbfij8izz6kjxrqj21gh2fdcb93wg7-gmp-with-cxx-6.3.0
  /nix/store/b746gylq3ka958fc2wmwgbbzjm7ab6d1-gmp-with-cxx-6.3.0-dev
  /nix/store/jra8i7l2bl1ryh44j47rrdvysh3djd23-gnupg-2.4.4
  /nix/store/7ks4np0swj17090g38imjckl4xxbrfvi-gnutls-3.8.3
  /nix/store/5z0m3p67w9x4hymm31zjhhr4ckjr2929-gobject-introspection-1.78.1
  /nix/store/5scnbbbgz528bq7pxwh9fym6hjlkvq94-graphite2-1.3.14
  /nix/store/zn257j6255sr9yfp19bxzldpi0ngi0m9-graphite2-1.3.14-dev
  /nix/store/64rlw2q6qj873gi9dxij9v1wjm4fmbl2-gsettings-desktop-schemas-45.0
  /nix/store/rp383l10xlx4l8mqjk98zd2x8q0ilk7r-gtk+3-3.24.39
  /nix/store/5ns2aa5a9504v9jbgp3s0fwh9zb5k093-gtk+3-3.24.39-dev
  /nix/store/649pkpdac5530v3lhq5wh9gvz9ff698q-harfbuzz-7.3.0
  /nix/store/16bgz65mrmdv23c9x6fhp7bgnd60paji-harfbuzz-7.3.0-dev
  /nix/store/m6zwz4j8bkhjw0f6r71x62b7wviy3zsi-hwdata-0.378
  /nix/store/hqb16sf029wf4y6sxj3jwhnpkk8ank4k-icu4c-73.2
  /nix/store/3qycs443a4j51bbpjff1j12gv1wzpfah-icu4c-73.2-dev
  /nix/store/fc3f8x8hg5a0hj0vbxdc031l6jsqlclk-iptables-1.8.10
  /nix/store/d6xqrrdnicaciz2gn57skv10hdqg2cq4-iso-codes-4.16.0
  /nix/store/gi98mlif4q34c2yc0q7jk7qxikbb1yg9-json-c-0.17
  /nix/store/2vlrsw9wwvx9cincrmmp1x0w29m30llg-json-glib-1.8.0
  /nix/store/9l8785vc3w2jbmcvjw4gkgrszrkg103z-libGL-1.7.0
  /nix/store/2cnlkg8j4myvr95hbr9bax31d1mqwipp-libGL-1.7.0-dev
  /nix/store/brvh7b5b5wki0l75xzv20sg41akxjs82-libICE-1.1.1
  /nix/store/viv21i80gq42bb6vqp9c4pydwkc03v53-libICE-1.1.1-dev
  /nix/store/3c9ai90jaankxbc07fr21xmvcfq70p4q-libSM-1.2.4
  /nix/store/hgwvxyfk5j5fcfzwwjf474ih88f01d3p-libSM-1.2.4-dev
  /nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7
  /nix/store/lclgl38fv2iy17hych4b1135znyb4cqv-libX11-1.8.7-dev
  /nix/store/h58dxc846qg4y1x7kljnjra3ns1srrl1-libXScrnSaver-1.2.4
  /nix/store/xa6z5w0q7hg2yszmj992gzsbl6n35m4z-libXau-1.0.11
  /nix/store/zvf8n28azjs7macd10j2zk9pp4jphadp-libXau-1.0.11-dev
  /nix/store/cb2hrpm0wsydza0zdbhl4b3gkkmb3qml-libXcomposite-0.4.6
  /nix/store/8mqavqacq2nbk590b7b9myjjlcbkbgy9-libXcomposite-0.4.6-dev
  /nix/store/qi8sl8xihqxk6b6ipfnjm30nk2nyzzk7-libXcursor-1.2.1
  /nix/store/pg739zfw0ls8fp7smd0czzhgmnl6f6gf-libXcursor-1.2.1-dev
  /nix/store/gn66dj0lxkkh0xxpqhmshla0148y3ww7-libXdamage-1.1.6
  /nix/store/g8n9gynr8kr5df2y7zkz7vqn315yzgfd-libXdamage-1.1.6-dev
  /nix/store/2xlv1347nhy4pwwfvsm9m7p5p11g4x2b-libXdmcp-1.1.4
  /nix/store/d53qm45g7yban4xwhzsss55il56ba9w1-libXext-1.3.5
  /nix/store/grdq9mxpmpabskrfqlp0v091kzwscqma-libXext-1.3.5-dev
  /nix/store/4bhiy4xc6z97ib9acw8qgbgfgj7wxkcc-libXfixes-6.0.1
  /nix/store/njx2jkvqwwvxsxb9yvr8jfr796kig9ck-libXfixes-6.0.1-dev
  /nix/store/ahxqd1z964pnazgr5y55vbhn8023nkss-libXft-2.3.8
  /nix/store/c7lw9c96974vn4zaypzg30lggipylna4-libXft-2.3.8-dev
  /nix/store/2yalzi9hizxrb2hhf9aa21r8a303i3xn-libXi-1.8.1
  /nix/store/d5qfgrl7pjkky8d4b78l0gwmmkfxcz78-libXi-1.8.1-dev
  /nix/store/yizz4cmydc7m95raa13b24gm9dqbk1m1-libXinerama-1.1.5
  /nix/store/vpj6mq9rggq9s3f5dvnymasri7l7sbf1-libXinerama-1.1.5-dev
  /nix/store/1lrxqk96vfjpf62j3xq35n01higka3kz-libXrandr-1.5.4
  /nix/store/ydfhz0xzc0nv5x3zkf23r7dxc2myxlbq-libXrandr-1.5.4-dev
  /nix/store/wyi1rdb4kd69myfhjdb9pxvzg3kilc01-libXrender-0.9.11
  /nix/store/qc80byz5ikp3qdx2rr64lbx6vc3kmlfw-libXrender-0.9.11-dev
  /nix/store/xcikbdgdq71rds89558mwzgpd786lavq-libXtst-1.2.4
  /nix/store/afsp69ky90wapl0v91q8715b80sigcdr-libXxf86vm-1.1.5
  /nix/store/5qp5s6h4294ac47dz3m34rb1vlqqzag8-libXxf86vm-1.1.5-dev
  /nix/store/r6ca7yydyk91l36nvzcyh5j8kypk9my9-libapparmor-3.1.6
  /nix/store/idphcrwnqdnq493qizpkm6fysig55az2-libargon2-20190702
  /nix/store/fsdcx5nh18xqz9kx194f13yahhnrry4n-libassuan-2.5.6
  /nix/store/j09qk3b7ilrybkbgvbvjnbvdgmyjc3py-libbpf-1.3.0
  /nix/store/4dwfl6vwqipkpwnqzwm8lqvfm9cqnq3d-libcbor-0.10.2
  /nix/store/0crlbma0p9la19pl93x8wmvvw2yq3pb4-libdaemon-0.14
  /nix/store/x1m04ncch7pl5xsncyz7pbq9gfrxcxzv-libdatrie-2019-12-20-lib
  /nix/store/ic5vr7a9p6nd0gvnkp2jypp97hrc6x46-libdbusmenu-glib-16.04.0
  /nix/store/frwal1lffq0gyfvz69npi7rcc6zhbwfg-libdeflate-1.19
  /nix/store/nx2c1p91xnp726v7rqxx85snd0ljkzsd-libdrm-2.4.120
  /nix/store/ci7ndhp7zki9xqydrmn1pr68w60hngpw-libdrm-2.4.120-bin
  /nix/store/gmsrkxxww1gg87l4r3jf91w77chm79pn-libdrm-2.4.120-dev
  /nix/store/9zyf4drs56bxzfq9sjnnbsgxl5hjfs7c-libelf-0.8.13
  /nix/store/p74vc5hcxb0fjcc6av251d7pngfj7dgk-libepoxy-1.5.10
  /nix/store/w3cndim7lixczfwhgwvqgvcx4fndas8i-libevent-2.1.12
  /nix/store/x6rzcx9alvmmvyyd201ssrpkgljna7cr-libffi-3.4.4-dev
  /nix/store/yw7lbagjr6l14irv6359mhmz8fk5xmpy-libfido2-1.14.0
  /nix/store/g63wygwn9s2znf2xm390v16vx975kj9c-libgcrypt-1.10.3
  /nix/store/m3i46laviz11sywkad3xylq0ikwzfs29-libglvnd-1.7.0
  /nix/store/pisgw042jir3qzw19y34fjgb4521h3hh-libglvnd-1.7.0-dev
  /nix/store/p3ix89mqmkvcr4syk7gmps72d59ad4fk-libgpg-error-1.47
  /nix/store/m06f9ckrrgh3m8y7i6k8ciya6smy9ckp-libjpeg-turbo-3.0.2
  /nix/store/1b00k15qyv43ifjafqfwy29s0cwappfn-libjpeg-turbo-3.0.2-bin
  /nix/store/gsrgb2f69kml3zw73yjbvgnslv8r5ldf-libjpeg-turbo-3.0.2-dev
  /nix/store/r3d8ql1dzpzzf6w968qnhkrawrzna6hk-libkrb5-1.21.2
  /nix/store/qardg62av1r74limzx7b5zw1r2bi6sz0-libkrb5-1.21.2-dev
  /nix/store/fhd7ki5rw7h8pqj9w0d7v2r5ab6lcl1i-libmicrohttpd-0.9.71
  /nix/store/fwjpy73ikxlzvzagr1brpzfxb0p1c0pn-libmnl-1.0.5
  /nix/store/5wjj6k9dwsyk61kpn43z0kzxskpzx785-libnetfilter_conntrack-1.0.9
  /nix/store/p5qh49amlid8v5fpm7a475sl5z2zzcmz-libnfnetlink-1.0.2
  /nix/store/wnijqqg7wsnr2pxhaqkyqisrra3lc80v-libnftnl-1.2.6
  /nix/store/y4zbahkcx51lc24yfz92q4nzzsy7ps0i-libnl-3.8.0
  /nix/store/xlplyqlbpak2q6cqwg92cy4rjikcrp8l-libpaper-1.1.28
  /nix/store/p7xzmqd1lk5hlpfjl75y73wrbmjg70yf-libpcap-1.10.4
  /nix/store/8q49rd60dyds3p65wk0kraf83d2zsjh7-libpciaccess-0.17
  /nix/store/wmpmyzmnijgw6dy5vf2mlb4akqh3k6a2-libpng-apng-1.6.40
  /nix/store/ah534f54dn3qxi03c6za8w3jvvh3755h-libpng-apng-1.6.40-dev
  /nix/store/r7z5cyhqsapyh5r0vy7qidqr361p59xk-libpwquality-1.4.5-lib
  /nix/store/3prza0kcs8rpjrdyyqw2c2hb6qgcbp36-librsvg-2.57.1
  /nix/store/agj073lvjns7cwv8zmrp04qfmf2zzs8s-librsvg-2.57.1-dev
  /nix/store/jk6h5zr1d1bjk25l2a42y7la6vki59xi-libsecret-0.21.2
  /nix/store/fnmrv0q9yrdk4l62zn7gdhppfxv78pg1-libsecret-0.21.2-dev
  /nix/store/b3l48hkyy6l1xrh0r6z3xnh7gmqc1skd-libselinux-3.3
  /nix/store/bg24g10ii1bpp50b78k1r4pkh2k2d6ls-libsoup-2.74.3
  /nix/store/cl3nqjiwx66lsmadjm8h47lqy6zh09jy-libsoup-3.4.4
  /nix/store/ypjw507rvdr5i7a3vn8b7py2db61bd10-libssh2-1.11.0
  /nix/store/fdyxlcc967xa7xf0v9c8nci5vbg8xg41-libssh2-1.11.0-dev
  /nix/store/w115ji2d0cif9xsbnj4f9v2ghl1aan8q-libtasn1-4.19.0
  /nix/store/z4k4yz0w8bzawl9pi9qjxgmq0lj1dqhk-libthai-0.1.29
  /nix/store/m67gfc46dlplcj6iy8qb18syaz6cr0i1-libtiff-4.6.0
  /nix/store/af7lpq306xs5zamkr2srlg6x5hjlyjqv-libtiff-4.6.0-bin
  /nix/store/xfvy21w1ax8k74cfla35gf7382yzs842-libtiff-4.6.0-dev
  /nix/store/zp37j9pdwx9lwym350ljg9a6g5swsqxp-libusb-1.0.27
  /nix/store/2ybldl0wp9dyjq49ddb59gx08afky3x9-libuv-1.47.0
  /nix/store/zajbd64cxvqgimnskbzjdpz8zxrycfd1-libuv-1.47.0-dev
  /nix/store/3xk2qcmszdb3fapn7a0ys4nsxby65ir7-libxcb-1.16
  /nix/store/aymk4yx2fcp0fpjgsich264rwds9aiqw-libxcb-1.16-dev
  /nix/store/bmgmkchjs0j3ip3kfp2rvjfm0b0qwwxg-libxkbcommon-1.5.0
  /nix/store/nlhcdagr3hs8hdgxi429kr0sp1hss1ix-libxkbfile-1.1.2
  /nix/store/c5xx67yn3p2yfalimlzccjga18p5z301-libxkbfile-1.1.2-dev
  /nix/store/af3wvrxnxjqcws8ssbg0wdrbachlg1rz-libxshmfence-1.3.2
  /nix/store/5qdyzmwpjna3cn5w1d9w7ph22ad8dba3-libxshmfence-1.3.2-dev
  /nix/store/ir50xi3337xkbj8nd0jgzlb98pr3r03g-linux-pam-1.6.0
  /nix/store/qjqjvl0p32ypdn81wi9nwyxx8ybs7shh-lvm2-2.03.23-lib
  /nix/store/vj2ynzq8hdr21cp1s2v3n3vkhhdq24nx-make-shell-wrapper-hook
  /nix/store/q0vsspnhxy2ypy6yd3835qkv2ww4fzr7-mesa-23.3.5
  /nix/store/4nd1pbl5j40pap9fji2ac325xbxfr82y-mesa-23.3.5-dev
  /nix/store/n8fhqjs3123zlzcgzdhp0wvia45wq5nw-mirrors-list
  /nix/store/jvwnjnlry7mm6297la6bkj8hyn3n9fq4-nettle-3.9.1
  /nix/store/ff34iwv5zkcyg70cpixz2apzkhw7l3yp-nghttp2-1.59.0
  /nix/store/pi8xkljfs9fd9jlgjbz3m87yvsqmn5zj-nghttp2-1.59.0-dev
  /nix/store/698shlryspifskz651fcfqfc16pqz6y1-nghttp2-1.59.0-lib
  /nix/store/3k43a25ijnmfpkkyg94npv85ksc8nhly-nodejs-20.11.1
  /nix/store/f8q3b6c6jx79g5rs4q5sgf1lm0mwia1j-npth-1.6
  /nix/store/4v4ls15vi0jri1l9lqyjvmkmvsvhmrwd-nspr-4.35
  /nix/store/m4xi947fsw331vpwmipndvwxjk884g35-nspr-4.35-dev
  /nix/store/8q6brq4l01ghjn0sx5qhwyjp5d1pk64l-nss-3.90.1
  /nix/store/d3j1p69hhis40wvbcq4yrkbwrdr2l3f2-nss-3.90.1-dev
  /nix/store/iba01lpg3l1hifqa0rsznf57s7n89wx2-openssl-3.0.13
  /nix/store/lyn98k3wv44qja1imwr7m60dr321yya6-openssl-3.0.13-bin
  /nix/store/a1d3qs8iywd5z3z90sbil6vdrlpgj01v-openssl-3.0.13-dev
  /nix/store/gzpshj7964a8f88lbpz7d1jdw8qysjsc-p11-kit-0.25.3
  /nix/store/6grs6ljgh3a1z2g3gc0m8imhgqh4nq54-pango-1.51.0
  /nix/store/hjjjycxzk1grd8667m7656kq7q09731b-pango-1.51.0-bin
  /nix/store/addgkhi3an1zcns56sdgg47dbg9ar3bf-pango-1.51.0-dev
  /nix/store/ydq7i9bchp0xhbwv239vlrimbk4h9ja4-pcre-8.45
  /nix/store/13mc0s558v8v4yycrf5liirxkhm7z29m-pcsclite-2.0.1-lib
  /nix/store/s4dna14x5ba8j4lkhgndg3zjcz2vjg3p-pixman-0.43.2
  /nix/store/w6l3fs2xhgx4f8d5wk8a82p7y6zh8pli-python3-3.11.7-env
  /nix/store/f1vni0i79va72s8srpnb1rkcrljjg923-python3.11-pyelftools-0.30
  /nix/store/6nkv1js4ixlqirim1np0cbqsjgbzbwqr-qrencode-4.1.1
  /nix/store/9xpdms5914k3g15961xlm9dr02gkjydm-ripgrep-14.1.0
  /nix/store/rr5qa68aabj2jqxkmpmk7jkrnw1j030x-shared-mime-info-2.4
  /nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2
  /nix/store/ssdfmd0gpqj6699k39in5gb5b2vxp9nn-systemd-255.2-dev
  /nix/store/5a0l117cy3bv44l4gk2zqf18c9933sg9-systemd-minimal-libs-255.2
  /nix/store/bqjcm341lb1alf1ygjc5xr13w5p811q7-tpm2-tss-4.0.1
  /nix/store/yckddkd709amh86qfkky7wvlj50s3rzk-tracker-3.6.0
  /nix/store/lindx22nnbgh9wz3kll3cvja8ygbvyaq-unbound-1.19.0-lib
  /nix/store/g8hi5xhpjh86kzhy2k2xbl7sg76xsni0-unzip-6.0
  /nix/store/56nk74wwpamnnwpg89vwp22kwjw5lswd-wayland-1.22.0
  /nix/store/2kncw17a1k3jsni4n45qyz1xvjx94nc1-wayland-1.22.0-bin
  /nix/store/qg0gd6c1h5vcw6874avalj8nj0nfwdhv-wayland-1.22.0-dev
  /nix/store/7gi8cbhsx4yn9ja76b5jy2z2hrsmzia4-wayland-protocols-1.33
  /nix/store/q3y8rg01221pmc5aikq1hnbjzwcl49ha-wrap-gapps-hook
  /nix/store/27ni3fxn19ypl9q3b0rkx8xz3lw5psav-xkeyboard-config-2.40
  /nix/store/1n9gzxvlbiihbqlz9rq24xw9h71k9rnc-xorgproto-2023.2
  /nix/store/3gcv8kv676qfy5xpsbbp047rybnb127w-xz-5.4.6-dev
copying path '/nix/store/bp093jw37lgbvyizbpssf1v37ny5g1fc-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/1n9gzxvlbiihbqlz9rq24xw9h71k9rnc-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hg0jlf87y9pk0l3n4lnyrz0rrf1lzf52-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fw11jkzajr9892r45l70q98wfc4rjhdk-alsa-ucm-conf-1.2.10' from 'https://cache.nixos.org'...
copying path '/nix/store/igaaiclcvlk5rggxjw7lz0jr7x69j2vv-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/8afdx4f12b80yjhwzi3hdzvww6grigyk-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/64rlw2q6qj873gi9dxij9v1wjm4fmbl2-gsettings-desktop-schemas-45.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9xpdms5914k3g15961xlm9dr02gkjydm-ripgrep-14.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g8hi5xhpjh86kzhy2k2xbl7sg76xsni0-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/56nk74wwpamnnwpg89vwp22kwjw5lswd-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7gi8cbhsx4yn9ja76b5jy2z2hrsmzia4-wayland-protocols-1.33' from 'https://cache.nixos.org'...
copying path '/nix/store/y5nirwimbxpm8f5j99kad5nyb0wm19vy-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/srkjnrsf8n84siw3rxvxnrbaxggy3l1k-dns-root-data-2023-11-27' from 'https://cache.nixos.org'...
copying path '/nix/store/kb3jjkcfagqhk0p3nxc6fx9jfihj7d00-elfutils-0.190' from 'https://cache.nixos.org'...
copying path '/nix/store/3j0pls3mz74n8hyp5s2a8dza9pw19xbb-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/d6xqrrdnicaciz2gn57skv10hdqg2cq4-iso-codes-4.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sxwrxzz5kgk586zhcq1n8hc7lri40yxw-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b7hzq3g5842dyhfsm3n8lp2xc7wd521f-cracklib-2.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/m255w8wvmx1i9n795s79a0as987c292i-curl-8.6.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/s3yk6lzdw888p2v978qs1rcfmv6pq55h-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h94zphf2qc3c87i723fr4yxqfxymz6vy-fontconfig-2.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a6qzww5sxb0vx3n4kinf7nhzy8602nx4-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/3avks95g4s9rij1s47ldzh7h93m43lss-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/r9ar62xlmqismp2f4s4l6inhixmb1a6z-glibc-iconv-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/wanbfij8izz6kjxrqj21gh2fdcb93wg7-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5scnbbbgz528bq7pxwh9fym6hjlkvq94-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/m6zwz4j8bkhjw0f6r71x62b7wviy3zsi-hwdata-0.378' from 'https://cache.nixos.org'...
copying path '/nix/store/hqb16sf029wf4y6sxj3jwhnpkk8ank4k-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3ivh62ailk57r674fhk6nx1bg2nhirr7-alsa-lib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/gi98mlif4q34c2yc0q7jk7qxikbb1yg9-json-c-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/brvh7b5b5wki0l75xzv20sg41akxjs82-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xa6z5w0q7hg2yszmj992gzsbl6n35m4z-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/2xlv1347nhy4pwwfvsm9m7p5p11g4x2b-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/r6ca7yydyk91l36nvzcyh5j8kypk9my9-libapparmor-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/idphcrwnqdnq493qizpkm6fysig55az2-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/7886x8kamh0bvpwc9sk4kcy6avalv7bl-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4dwfl6vwqipkpwnqzwm8lqvfm9cqnq3d-libcbor-0.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/j09qk3b7ilrybkbgvbvjnbvdgmyjc3py-libbpf-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zn257j6255sr9yfp19bxzldpi0ngi0m9-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b746gylq3ka958fc2wmwgbbzjm7ab6d1-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0crlbma0p9la19pl93x8wmvvw2yq3pb4-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/x1m04ncch7pl5xsncyz7pbq9gfrxcxzv-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/frwal1lffq0gyfvz69npi7rcc6zhbwfg-libdeflate-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/9zyf4drs56bxzfq9sjnnbsgxl5hjfs7c-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/w3cndim7lixczfwhgwvqgvcx4fndas8i-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/viv21i80gq42bb6vqp9c4pydwkc03v53-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zkxynxim51w651gmab8xpi26zmjjzim6-alsa-lib-1.2.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3c9ai90jaankxbc07fr21xmvcfq70p4q-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/zvf8n28azjs7macd10j2zk9pp4jphadp-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x6rzcx9alvmmvyyd201ssrpkgljna7cr-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p3ix89mqmkvcr4syk7gmps72d59ad4fk-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/m06f9ckrrgh3m8y7i6k8ciya6smy9ckp-libjpeg-turbo-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/r3d8ql1dzpzzf6w968qnhkrawrzna6hk-libkrb5-1.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fwjpy73ikxlzvzagr1brpzfxb0p1c0pn-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/p5qh49amlid8v5fpm7a475sl5z2zzcmz-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/y4zbahkcx51lc24yfz92q4nzzsy7ps0i-libnl-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wmpmyzmnijgw6dy5vf2mlb4akqh3k6a2-libpng-apng-1.6.40' from 'https://cache.nixos.org'...
copying path '/nix/store/8q49rd60dyds3p65wk0kraf83d2zsjh7-libpciaccess-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/xlplyqlbpak2q6cqwg92cy4rjikcrp8l-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/z4k4yz0w8bzawl9pi9qjxgmq0lj1dqhk-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/2ybldl0wp9dyjq49ddb59gx08afky3x9-libuv-1.47.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w115ji2d0cif9xsbnj4f9v2ghl1aan8q-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hgwvxyfk5j5fcfzwwjf474ih88f01d3p-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3xk2qcmszdb3fapn7a0ys4nsxby65ir7-libxcb-1.16' from 'https://cache.nixos.org'...
copying path '/nix/store/wnijqqg7wsnr2pxhaqkyqisrra3lc80v-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/nx2c1p91xnp726v7rqxx85snd0ljkzsd-libdrm-2.4.120' from 'https://cache.nixos.org'...
copying path '/nix/store/g63wygwn9s2znf2xm390v16vx975kj9c-libgcrypt-1.10.3' from 'https://cache.nixos.org'...
copying path '/nix/store/5wjj6k9dwsyk61kpn43z0kzxskpzx785-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/fsdcx5nh18xqz9kx194f13yahhnrry4n-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/af3wvrxnxjqcws8ssbg0wdrbachlg1rz-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4lkmcj5vk3z67n5fj5jby1x78rc29j7g-freetype-2.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ah534f54dn3qxi03c6za8w3jvvh3755h-libpng-apng-1.6.40-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zajbd64cxvqgimnskbzjdpz8zxrycfd1-libuv-1.47.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ir50xi3337xkbj8nd0jgzlb98pr3r03g-linux-pam-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vj2ynzq8hdr21cp1s2v3n3vkhhdq24nx-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/p7xzmqd1lk5hlpfjl75y73wrbmjg70yf-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/n8fhqjs3123zlzcgzdhp0wvia45wq5nw-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/jvwnjnlry7mm6297la6bkj8hyn3n9fq4-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/698shlryspifskz651fcfqfc16pqz6y1-nghttp2-1.59.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/f8q3b6c6jx79g5rs4q5sgf1lm0mwia1j-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/4v4ls15vi0jri1l9lqyjvmkmvsvhmrwd-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/ff34iwv5zkcyg70cpixz2apzkhw7l3yp-nghttp2-1.59.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5qdyzmwpjna3cn5w1d9w7ph22ad8dba3-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ci7ndhp7zki9xqydrmn1pr68w60hngpw-libdrm-2.4.120-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/gzpshj7964a8f88lbpz7d1jdw8qysjsc-p11-kit-0.25.3' from 'https://cache.nixos.org'...
copying path '/nix/store/1b00k15qyv43ifjafqfwy29s0cwappfn-libjpeg-turbo-3.0.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/iba01lpg3l1hifqa0rsznf57s7n89wx2-openssl-3.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/m67gfc46dlplcj6iy8qb18syaz6cr0i1-libtiff-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/q0vsspnhxy2ypy6yd3835qkv2ww4fzr7-mesa-23.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/aymk4yx2fcp0fpjgsich264rwds9aiqw-libxcb-1.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pi8xkljfs9fd9jlgjbz3m87yvsqmn5zj-nghttp2-1.59.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gmsrkxxww1gg87l4r3jf91w77chm79pn-libdrm-2.4.120-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ydq7i9bchp0xhbwv239vlrimbk4h9ja4-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/gsrgb2f69kml3zw73yjbvgnslv8r5ldf-libjpeg-turbo-3.0.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jra8i7l2bl1ryh44j47rrdvysh3djd23-gnupg-2.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/13mc0s558v8v4yycrf5liirxkhm7z29m-pcsclite-2.0.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/m4xi947fsw331vpwmipndvwxjk884g35-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fc3f8x8hg5a0hj0vbxdc031l6jsqlclk-iptables-1.8.10' from 'https://cache.nixos.org'...
copying path '/nix/store/nx1c1mdc0ccr63i8335b165iciyx4m71-fontconfig-2.15.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/yh2s8hwx8nzzdkk46c7khv7x0g6afpyn-freetype-2.13.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f1vni0i79va72s8srpnb1rkcrljjg923-python3.11-pyelftools-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/s4dna14x5ba8j4lkhgndg3zjcz2vjg3p-pixman-0.43.2' from 'https://cache.nixos.org'...
copying path '/nix/store/6nkv1js4ixlqirim1np0cbqsjgbzbwqr-qrencode-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qardg62av1r74limzx7b5zw1r2bi6sz0-libkrb5-1.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5a0l117cy3bv44l4gk2zqf18c9933sg9-systemd-minimal-libs-255.2' from 'https://cache.nixos.org'...
copying path '/nix/store/r7z5cyhqsapyh5r0vy7qidqr361p59xk-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/b3l48hkyy6l1xrh0r6z3xnh7gmqc1skd-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/bqjcm341lb1alf1ygjc5xr13w5p811q7-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/af7lpq306xs5zamkr2srlg6x5hjlyjqv-libtiff-4.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/lindx22nnbgh9wz3kll3cvja8ygbvyaq-unbound-1.19.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/2kncw17a1k3jsni4n45qyz1xvjx94nc1-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/vk9qbmf1p2ni620dqqf292h4f98bpja5-fontconfig-2.15.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/lclgl38fv2iy17hych4b1135znyb4cqv-libX11-1.8.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d53qm45g7yban4xwhzsss55il56ba9w1-libXext-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/cb2hrpm0wsydza0zdbhl4b3gkkmb3qml-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/xg3ld3c3xip8fx9agx901r1bz3fmnchv-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/27ni3fxn19ypl9q3b0rkx8xz3lw5psav-xkeyboard-config-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/4bhiy4xc6z97ib9acw8qgbgfgj7wxkcc-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wyi1rdb4kd69myfhjdb9pxvzg3kilc01-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/5v0bc0s8y7jw4gf92xp4vw02bvd6abma-fontconfig-2.15.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/grdq9mxpmpabskrfqlp0v091kzwscqma-libXext-1.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h58dxc846qg4y1x7kljnjra3ns1srrl1-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/nlhcdagr3hs8hdgxi429kr0sp1hss1ix-libxkbfile-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2yalzi9hizxrb2hhf9aa21r8a303i3xn-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3n8s5m00h7qqvbmahhr4fxskkbz85z03-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/yizz4cmydc7m95raa13b24gm9dqbk1m1-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ahxqd1z964pnazgr5y55vbhn8023nkss-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/qc80byz5ikp3qdx2rr64lbx6vc3kmlfw-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1lrxqk96vfjpf62j3xq35n01higka3kz-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/afsp69ky90wapl0v91q8715b80sigcdr-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/hbdl12ck2ibhn5zsi8nsfa6v471pf0j6-glib-2.78.4' from 'https://cache.nixos.org'...
copying path '/nix/store/3qycs443a4j51bbpjff1j12gv1wzpfah-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c5xx67yn3p2yfalimlzccjga18p5z301-libxkbfile-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7ks4np0swj17090g38imjckl4xxbrfvi-gnutls-3.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/m3i46laviz11sywkad3xylq0ikwzfs29-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yw7lbagjr6l14irv6359mhmz8fk5xmpy-libfido2-1.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vpj6mq9rggq9s3f5dvnymasri7l7sbf1-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zp37j9pdwx9lwym350ljg9a6g5swsqxp-libusb-1.0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/5qp5s6h4294ac47dz3m34rb1vlqqzag8-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/njx2jkvqwwvxsxb9yvr8jfr796kig9ck-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gn66dj0lxkkh0xxpqhmshla0148y3ww7-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/xcikbdgdq71rds89558mwzgpd786lavq-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/qi8sl8xihqxk6b6ipfnjm30nk2nyzzk7-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qjqjvl0p32ypdn81wi9nwyxx8ybs7shh-lvm2-2.03.23-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/c7lw9c96974vn4zaypzg30lggipylna4-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j3br8cdpcgm4hjgmvacwbsy7vbq7wal4-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ydfhz0xzc0nv5x3zkf23r7dxc2myxlbq-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9l8785vc3w2jbmcvjw4gkgrszrkg103z-libGL-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pisgw042jir3qzw19y34fjgb4521h3hh-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fhd7ki5rw7h8pqj9w0d7v2r5ab6lcl1i-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/ypjw507rvdr5i7a3vn8b7py2db61bd10-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8mqavqacq2nbk590b7b9myjjlcbkbgy9-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bmgmkchjs0j3ip3kfp2rvjfm0b0qwwxg-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g8n9gynr8kr5df2y7zkz7vqn315yzgfd-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d5qfgrl7pjkky8d4b78l0gwmmkfxcz78-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p74vc5hcxb0fjcc6av251d7pngfj7dgk-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/3k43a25ijnmfpkkyg94npv85ksc8nhly-nodejs-20.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8q6brq4l01ghjn0sx5qhwyjp5d1pk64l-nss-3.90.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lyn98k3wv44qja1imwr7m60dr321yya6-openssl-3.0.13-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qg0gd6c1h5vcw6874avalj8nj0nfwdhv-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w6l3fs2xhgx4f8d5wk8a82p7y6zh8pli-python3-3.11.7-env' from 'https://cache.nixos.org'...
copying path '/nix/store/3gcv8kv676qfy5xpsbbp047rybnb127w-xz-5.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pg739zfw0ls8fp7smd0czzhgmnl6f6gf-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4nd1pbl5j40pap9fji2ac325xbxfr82y-mesa-23.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qqz6ssw4fn514h0glsi8ibmp9cf9ybiq-cryptsetup-2.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1nxkdymqvwiqz4lfr8aagynixawgkllb-curl-8.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2cnlkg8j4myvr95hbr9bax31d1mqwipp-libGL-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5pnnmpgy80mp8g5365pg56y3y90nynmb-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/a1d3qs8iywd5z3z90sbil6vdrlpgj01v-openssl-3.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d3j1p69hhis40wvbcq4yrkbwrdr2l3f2-nss-3.90.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n0x069q8phnxhzsgp6yhnbrfp8kkcpgn-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/z925p7y3vwv0b8ahpbkahfng7y59z988-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/1dp5ic3d61iggavkgnyh9fvsys50h6lc-cairo-1.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/21lyrldvswlx5q7d61zsji78135yq99v-desktop-file-utils-0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/gw95v3bssdf1r1p3cm1dvdq0rpzcgak8-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/g9gvacnr2p96zyizdzwlf24l899vdnwd-glib-2.78.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/649pkpdac5530v3lhq5wh9gvz9ff698q-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2vlrsw9wwvx9cincrmmp1x0w29m30llg-json-glib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jk6h5zr1d1bjk25l2a42y7la6vki59xi-libsecret-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bg24g10ii1bpp50b78k1r4pkh2k2d6ls-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/cl3nqjiwx66lsmadjm8h47lqy6zh09jy-libsoup-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/an88x4gd6z4611h53546ad9nadxsxnwn-curl-8.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/xfvy21w1ax8k74cfla35gf7382yzs842-libtiff-4.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2cmlvrk52m9xs4saln8ahcgd2a36vwdn-glib-2.78.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rr5qa68aabj2jqxkmpmk7jkrnw1j030x-shared-mime-info-2.4' from 'https://cache.nixos.org'...
building '/nix/store/yvwmclcy4p40jlamam582bwlg79xv6hy-code-url-handler.desktop.drv'...
building '/nix/store/frp8ld9kcjncndwp38bm59m1ic89ms0k-code.desktop.drv'...
copying path '/nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fdyxlcc967xa7xf0v9c8nci5vbg8xg41-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w657yg06adfxgq2ch0znq5gpwbp2w0yr-cups-2.4.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/iwcm6ai73nahilw3k39ca913r7m96bw0-curl-8.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ic5vr7a9p6nd0gvnkp2jypp97hrc6x46-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
/nix/store/2pydxbdl8mvgajb096rjmszf2qrljzja-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/agvqqaa1k85vizcvv4j6ndhymp6qbfg1-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/5z0m3p67w9x4hymm31zjhhr4ckjr2929-gobject-introspection-1.78.1' from 'https://cache.nixos.org'...
copying path '/nix/store/16bgz65mrmdv23c9x6fhp7bgnd60paji-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6grs6ljgh3a1z2g3gc0m8imhgqh4nq54-pango-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/law10inhx5i4av4clzhkn8y0prj7r5ir-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fnmrv0q9yrdk4l62zn7gdhppfxv78pg1-libsecret-0.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kwhbkg16gnlqsjyk943bn7inn48hcahp-cairo-1.18.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7lydarih6lwznlf4jkdm73bmqafhxa7j-cups-2.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/lc5bgbj3ggl717fcm1lw8dj22qkspkn8-electron-asar-3.2.4' from 'https://cache.nixos.org'...
building '/nix/store/gg5asf0l950sw09if4hp72hvnnz2jhwq-VSCode_1.86.2_linux-x64.tar.gz.drv'...
copying path '/nix/store/3prza0kcs8rpjrdyyqw2c2hb6qgcbp36-librsvg-2.57.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hjjjycxzk1grd8667m7656kq7q09731b-pango-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/yckddkd709amh86qfkky7wvlj50s3rzk-tracker-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cwxdcqv8yq7v5xjrqp30f73rp3ibl8iw-at-spi2-core-2.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ssdfmd0gpqj6699k39in5gb5b2vxp9nn-systemd-255.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3fdkriikh0d55gi3nssr8p4r2rpckmwr-cups-2.4.7-dev' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.86.2/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   163  100   163    0     0   1652      0 --:--:-- --:--:-- --:--:--  1663
copying path '/nix/store/addgkhi3an1zcns56sdgg47dbg9ar3bf-pango-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rp383l10xlx4l8mqjk98zd2x8q0ilk7r-gtk+3-3.24.39' from 'https://cache.nixos.org'...
copying path '/nix/store/c3j9ids4x88yj4frsc9zickk3n3a1pb2-at-spi2-core-2.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/agj073lvjns7cwv8zmrp04qfmf2zzs8s-librsvg-2.57.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5ns2aa5a9504v9jbgp3s0fwh9zb5k093-gtk+3-3.24.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/q3y8rg01221pmc5aikq1hnbjzwcl49ha-wrap-gapps-hook' from 'https://cache.nixos.org'...
100  133M  100  133M    0     0  46.5M      0  0:00:02  0:00:02 --:--:-- 58.4M
building '/nix/store/l96a4gwahdl0kh28ma54xaf741hfc1gg-vscode-1.86.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/chsdmmf15l2kbmc9n33xj7vq4s03cl2y-VSCode_1.86.2_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1707853307 of file VSCode-linux-x64/resources/app/node_modules.asar
Running phase: patchPhase
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'resources/app/node_modules/@vscode/sudo-prompt/index.js')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Running phase: glibPreFixupPhase
Running phase: glibPreFixupPhase
Running phase: glibPreFixupPhase
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
Wrapping program '/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/code
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/libEGL.so
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/libGLESv2.so
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/libvulkan.so.1
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/libffmpeg.so
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/chrome-sandbox
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/bin/code-tunnel
checking for references to /build/ in /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2...
patching script interpreter paths in /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/sh"
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/sh"
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/sh"
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/sh"
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/sh"
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/sh"
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/sh"
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/sh"
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/g8hi5xhpjh86kzhy2k2xbl7sg76xsni0-unzip-6.0/lib'),
          PosixPath('/nix/store/5pnnmpgy80mp8g5365pg56y3y90nynmb-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/3avks95g4s9rij1s47ldzh7h93m43lss-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/lc5bgbj3ggl717fcm1lw8dj22qkspkn8-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/q3y8rg01221pmc5aikq1hnbjzwcl49ha-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/vj2ynzq8hdr21cp1s2v3n3vkhhdq24nx-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/8afdx4f12b80yjhwzi3hdzvww6grigyk-die-hook/lib'),
          PosixPath('/nix/store/5ns2aa5a9504v9jbgp3s0fwh9zb5k093-gtk+3-3.24.39-dev/lib'),
          PosixPath('/nix/store/c3j9ids4x88yj4frsc9zickk3n3a1pb2-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/j3br8cdpcgm4hjgmvacwbsy7vbq7wal4-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/s3yk6lzdw888p2v978qs1rcfmv6pq55h-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/yr1ijy4qw4kwf76j6gk8jkf37j1syb9a-expat-2.5.0/lib'),
          PosixPath('/nix/store/xg3ld3c3xip8fx9agx901r1bz3fmnchv-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/3n8s5m00h7qqvbmahhr4fxskkbz85z03-dbus-1.14.10/lib'),
          PosixPath('/nix/store/2cmlvrk52m9xs4saln8ahcgd2a36vwdn-glib-2.78.4-dev/lib'),
          PosixPath('/nix/store/fhrwzmzvkj5yjsb4mb37w6smbg6banrs-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/ilr7br1ck7i6wcgfkynwpnjp7n964h38-zlib-1.3.1/lib'),
          PosixPath('/nix/store/x6rzcx9alvmmvyyd201ssrpkgljna7cr-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/zabxhfpsgkb9c4sb7fy50pn1l1kczzv2-libffi-3.4.4/lib'),
          PosixPath('/nix/store/jdnaqlh1s0rhd0i8qsh9lprxqbw4b7xc-gettext-0.21.1/lib'),
          PosixPath('/nix/store/r9ar62xlmqismp2f4s4l6inhixmb1a6z-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/g9gvacnr2p96zyizdzwlf24l899vdnwd-glib-2.78.4-bin/lib'),
          PosixPath('/nix/store/hbdl12ck2ibhn5zsi8nsfa6v471pf0j6-glib-2.78.4/lib'),
          PosixPath('/nix/store/cwxdcqv8yq7v5xjrqp30f73rp3ibl8iw-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/kwhbkg16gnlqsjyk943bn7inn48hcahp-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/5v0bc0s8y7jw4gf92xp4vw02bvd6abma-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/yh2s8hwx8nzzdkk46c7khv7x0g6afpyn-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/sxwrxzz5kgk586zhcq1n8hc7lri40yxw-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/v3hp6kidlb9yz6j51a0wlbnpclqpi94f-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/m85lbihyh8ryq7pls2cijn9c4rk6m6cm-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/awb42givdjnvv3dr9v6g1jagzhch9v78-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/g8dkw32r6r47yc1dl3bsrscs88nrqzlh-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/1pn4d5ga9a5gzq21dlm0ibcx0gbxbpqm-brotli-1.1.0/lib'),
          PosixPath('/nix/store/ah534f54dn3qxi03c6za8w3jvvh3755h-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/wmpmyzmnijgw6dy5vf2mlb4akqh3k6a2-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/4lkmcj5vk3z67n5fj5jby1x78rc29j7g-freetype-2.13.2/lib'),
          PosixPath('/nix/store/vk9qbmf1p2ni620dqqf292h4f98bpja5-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/nx1c1mdc0ccr63i8335b165iciyx4m71-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/s4dna14x5ba8j4lkhgndg3zjcz2vjg3p-pixman-0.43.2/lib'),
          PosixPath('/nix/store/grdq9mxpmpabskrfqlp0v091kzwscqma-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/1n9gzxvlbiihbqlz9rq24xw9h71k9rnc-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/zvf8n28azjs7macd10j2zk9pp4jphadp-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/xa6z5w0q7hg2yszmj992gzsbl6n35m4z-libXau-1.0.11/lib'),
          PosixPath('/nix/store/d53qm45g7yban4xwhzsss55il56ba9w1-libXext-1.3.5/lib'),
          PosixPath('/nix/store/qc80byz5ikp3qdx2rr64lbx6vc3kmlfw-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/lclgl38fv2iy17hych4b1135znyb4cqv-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/aymk4yx2fcp0fpjgsich264rwds9aiqw-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/3xk2qcmszdb3fapn7a0ys4nsxby65ir7-libxcb-1.16/lib'),
          PosixPath('/nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7/lib'),
          PosixPath('/nix/store/wyi1rdb4kd69myfhjdb9pxvzg3kilc01-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/1dp5ic3d61iggavkgnyh9fvsys50h6lc-cairo-1.18.0/lib'),
          PosixPath('/nix/store/7886x8kamh0bvpwc9sk4kcy6avalv7bl-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/a6qzww5sxb0vx3n4kinf7nhzy8602nx4-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/law10inhx5i4av4clzhkn8y0prj7r5ir-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/xfvy21w1ax8k74cfla35gf7382yzs842-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/frwal1lffq0gyfvz69npi7rcc6zhbwfg-libdeflate-1.19/lib'),
          PosixPath('/nix/store/gsrgb2f69kml3zw73yjbvgnslv8r5ldf-libjpeg-turbo-3.0.2-dev/lib'),
          PosixPath('/nix/store/1b00k15qyv43ifjafqfwy29s0cwappfn-libjpeg-turbo-3.0.2-bin/lib'),
          PosixPath('/nix/store/m06f9ckrrgh3m8y7i6k8ciya6smy9ckp-libjpeg-turbo-3.0.2/lib'),
          PosixPath('/nix/store/3gcv8kv676qfy5xpsbbp047rybnb127w-xz-5.4.6-dev/lib'),
          PosixPath('/nix/store/h8vfiwhq6kmvrnj96w52n36c6qm4lbyl-xz-5.4.6-bin/lib'),
          PosixPath('/nix/store/z0xikv2jhbv0wllxzshi63a5v3b90fll-xz-5.4.6/lib'),
          PosixPath('/nix/store/af7lpq306xs5zamkr2srlg6x5hjlyjqv-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/m67gfc46dlplcj6iy8qb18syaz6cr0i1-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/gw95v3bssdf1r1p3cm1dvdq0rpzcgak8-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/64rlw2q6qj873gi9dxij9v1wjm4fmbl2-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/viv21i80gq42bb6vqp9c4pydwkc03v53-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/brvh7b5b5wki0l75xzv20sg41akxjs82-libICE-1.1.1/lib'),
          PosixPath('/nix/store/hgwvxyfk5j5fcfzwwjf474ih88f01d3p-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/3c9ai90jaankxbc07fr21xmvcfq70p4q-libSM-1.2.4/lib'),
          PosixPath('/nix/store/8mqavqacq2nbk590b7b9myjjlcbkbgy9-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/njx2jkvqwwvxsxb9yvr8jfr796kig9ck-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/4bhiy4xc6z97ib9acw8qgbgfgj7wxkcc-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/cb2hrpm0wsydza0zdbhl4b3gkkmb3qml-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/pg739zfw0ls8fp7smd0czzhgmnl6f6gf-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/qi8sl8xihqxk6b6ipfnjm30nk2nyzzk7-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/g8n9gynr8kr5df2y7zkz7vqn315yzgfd-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/gn66dj0lxkkh0xxpqhmshla0148y3ww7-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/d5qfgrl7pjkky8d4b78l0gwmmkfxcz78-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/2yalzi9hizxrb2hhf9aa21r8a303i3xn-libXi-1.8.1/lib'),
          PosixPath('/nix/store/ydfhz0xzc0nv5x3zkf23r7dxc2myxlbq-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/1lrxqk96vfjpf62j3xq35n01higka3kz-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/addgkhi3an1zcns56sdgg47dbg9ar3bf-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/16bgz65mrmdv23c9x6fhp7bgnd60paji-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/zn257j6255sr9yfp19bxzldpi0ngi0m9-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/5scnbbbgz528bq7pxwh9fym6hjlkvq94-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/649pkpdac5530v3lhq5wh9gvz9ff698q-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/c7lw9c96974vn4zaypzg30lggipylna4-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/ahxqd1z964pnazgr5y55vbhn8023nkss-libXft-2.3.8/lib'),
          PosixPath('/nix/store/hjjjycxzk1grd8667m7656kq7q09731b-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/6grs6ljgh3a1z2g3gc0m8imhgqh4nq54-pango-1.51.0/lib'),
          PosixPath('/nix/store/2cnlkg8j4myvr95hbr9bax31d1mqwipp-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/9l8785vc3w2jbmcvjw4gkgrszrkg103z-libGL-1.7.0/lib'),
          PosixPath('/nix/store/m3i46laviz11sywkad3xylq0ikwzfs29-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/pisgw042jir3qzw19y34fjgb4521h3hh-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/qg0gd6c1h5vcw6874avalj8nj0nfwdhv-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/2kncw17a1k3jsni4n45qyz1xvjx94nc1-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/56nk74wwpamnnwpg89vwp22kwjw5lswd-wayland-1.22.0/lib'),
          PosixPath('/nix/store/7gi8cbhsx4yn9ja76b5jy2z2hrsmzia4-wayland-protocols-1.33/lib'),
          PosixPath('/nix/store/vpj6mq9rggq9s3f5dvnymasri7l7sbf1-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/yizz4cmydc7m95raa13b24gm9dqbk1m1-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/3fdkriikh0d55gi3nssr8p4r2rpckmwr-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/b746gylq3ka958fc2wmwgbbzjm7ab6d1-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/wanbfij8izz6kjxrqj21gh2fdcb93wg7-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/w657yg06adfxgq2ch0znq5gpwbp2w0yr-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/7lydarih6lwznlf4jkdm73bmqafhxa7j-cups-2.4.7/lib'),
          PosixPath('/nix/store/rp383l10xlx4l8mqjk98zd2x8q0ilk7r-gtk+3-3.24.39/lib'),
          PosixPath('/nix/store/agj073lvjns7cwv8zmrp04qfmf2zzs8s-librsvg-2.57.1-dev/lib'),
          PosixPath('/nix/store/3prza0kcs8rpjrdyyqw2c2hb6qgcbp36-librsvg-2.57.1/lib'),
          PosixPath('/nix/store/v3b4la4kh5l7dqzdyraqb1lyfrajfl5w-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/z0183a8ybgjd0rm6a222xjz47j70f4yq-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/wzdsbnv2ba3nj91aql8jjdddfmkkdh7h-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wmknncrif06fqxa16hpdldhixk95nds0-strip.sh/lib'),
          PosixPath('/nix/store/4cjqvbp1jbkps185wl8qnbjpf8bdy8j9-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/c53f8hagyblvx52zylsnqcc0b3nxbrcl-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/z925p7y3vwv0b8ahpbkahfng7y59z988-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/fnmrv0q9yrdk4l62zn7gdhppfxv78pg1-libsecret-0.21.2-dev/lib'),
          PosixPath('/nix/store/jk6h5zr1d1bjk25l2a42y7la6vki59xi-libsecret-0.21.2/lib'),
          PosixPath('/nix/store/h58dxc846qg4y1x7kljnjra3ns1srrl1-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/5qdyzmwpjna3cn5w1d9w7ph22ad8dba3-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/af3wvrxnxjqcws8ssbg0wdrbachlg1rz-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/zkxynxim51w651gmab8xpi26zmjjzim6-alsa-lib-1.2.11-dev/lib'),
          PosixPath('/nix/store/3ivh62ailk57r674fhk6nx1bg2nhirr7-alsa-lib-1.2.11/lib'),
          PosixPath('/nix/store/lhwphj1r4gmd87v0vs77qzjinaqlklph-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/4nd1pbl5j40pap9fji2ac325xbxfr82y-mesa-23.3.5-dev/lib'),
          PosixPath('/nix/store/5qp5s6h4294ac47dz3m34rb1vlqqzag8-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/afsp69ky90wapl0v91q8715b80sigcdr-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/gmsrkxxww1gg87l4r3jf91w77chm79pn-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/ci7ndhp7zki9xqydrmn1pr68w60hngpw-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/nx2c1p91xnp726v7rqxx85snd0ljkzsd-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/q0vsspnhxy2ypy6yd3835qkv2ww4fzr7-mesa-23.3.5/lib'),
          PosixPath('/nix/store/d3j1p69hhis40wvbcq4yrkbwrdr2l3f2-nss-3.90.1-dev/lib'),
          PosixPath('/nix/store/m4xi947fsw331vpwmipndvwxjk884g35-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/4v4ls15vi0jri1l9lqyjvmkmvsvhmrwd-nspr-4.35/lib'),
          PosixPath('/nix/store/8q6brq4l01ghjn0sx5qhwyjp5d1pk64l-nss-3.90.1/lib'),
          PosixPath('/nix/store/ssdfmd0gpqj6699k39in5gb5b2vxp9nn-systemd-255.2-dev/lib'),
          PosixPath('/nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib'),
          PosixPath('/nix/store/c5xx67yn3p2yfalimlzccjga18p5z301-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/nlhcdagr3hs8hdgxi429kr0sp1hss1ix-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/g8hi5xhpjh86kzhy2k2xbl7sg76xsni0-unzip-6.0/lib'),
          PosixPath('/nix/store/5pnnmpgy80mp8g5365pg56y3y90nynmb-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/3avks95g4s9rij1s47ldzh7h93m43lss-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/lc5bgbj3ggl717fcm1lw8dj22qkspkn8-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/q3y8rg01221pmc5aikq1hnbjzwcl49ha-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/vj2ynzq8hdr21cp1s2v3n3vkhhdq24nx-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/8afdx4f12b80yjhwzi3hdzvww6grigyk-die-hook/lib'),
          PosixPath('/nix/store/5ns2aa5a9504v9jbgp3s0fwh9zb5k093-gtk+3-3.24.39-dev/lib'),
          PosixPath('/nix/store/c3j9ids4x88yj4frsc9zickk3n3a1pb2-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/j3br8cdpcgm4hjgmvacwbsy7vbq7wal4-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/s3yk6lzdw888p2v978qs1rcfmv6pq55h-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/yr1ijy4qw4kwf76j6gk8jkf37j1syb9a-expat-2.5.0/lib'),
          PosixPath('/nix/store/xg3ld3c3xip8fx9agx901r1bz3fmnchv-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/3n8s5m00h7qqvbmahhr4fxskkbz85z03-dbus-1.14.10/lib'),
          PosixPath('/nix/store/2cmlvrk52m9xs4saln8ahcgd2a36vwdn-glib-2.78.4-dev/lib'),
          PosixPath('/nix/store/fhrwzmzvkj5yjsb4mb37w6smbg6banrs-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/ilr7br1ck7i6wcgfkynwpnjp7n964h38-zlib-1.3.1/lib'),
          PosixPath('/nix/store/x6rzcx9alvmmvyyd201ssrpkgljna7cr-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/zabxhfpsgkb9c4sb7fy50pn1l1kczzv2-libffi-3.4.4/lib'),
          PosixPath('/nix/store/jdnaqlh1s0rhd0i8qsh9lprxqbw4b7xc-gettext-0.21.1/lib'),
          PosixPath('/nix/store/r9ar62xlmqismp2f4s4l6inhixmb1a6z-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/g9gvacnr2p96zyizdzwlf24l899vdnwd-glib-2.78.4-bin/lib'),
          PosixPath('/nix/store/hbdl12ck2ibhn5zsi8nsfa6v471pf0j6-glib-2.78.4/lib'),
          PosixPath('/nix/store/cwxdcqv8yq7v5xjrqp30f73rp3ibl8iw-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/kwhbkg16gnlqsjyk943bn7inn48hcahp-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/5v0bc0s8y7jw4gf92xp4vw02bvd6abma-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/yh2s8hwx8nzzdkk46c7khv7x0g6afpyn-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/sxwrxzz5kgk586zhcq1n8hc7lri40yxw-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/v3hp6kidlb9yz6j51a0wlbnpclqpi94f-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/m85lbihyh8ryq7pls2cijn9c4rk6m6cm-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/awb42givdjnvv3dr9v6g1jagzhch9v78-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/g8dkw32r6r47yc1dl3bsrscs88nrqzlh-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/1pn4d5ga9a5gzq21dlm0ibcx0gbxbpqm-brotli-1.1.0/lib'),
          PosixPath('/nix/store/ah534f54dn3qxi03c6za8w3jvvh3755h-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/wmpmyzmnijgw6dy5vf2mlb4akqh3k6a2-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/4lkmcj5vk3z67n5fj5jby1x78rc29j7g-freetype-2.13.2/lib'),
          PosixPath('/nix/store/vk9qbmf1p2ni620dqqf292h4f98bpja5-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/nx1c1mdc0ccr63i8335b165iciyx4m71-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/s4dna14x5ba8j4lkhgndg3zjcz2vjg3p-pixman-0.43.2/lib'),
          PosixPath('/nix/store/grdq9mxpmpabskrfqlp0v091kzwscqma-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/1n9gzxvlbiihbqlz9rq24xw9h71k9rnc-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/zvf8n28azjs7macd10j2zk9pp4jphadp-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/xa6z5w0q7hg2yszmj992gzsbl6n35m4z-libXau-1.0.11/lib'),
          PosixPath('/nix/store/d53qm45g7yban4xwhzsss55il56ba9w1-libXext-1.3.5/lib'),
          PosixPath('/nix/store/qc80byz5ikp3qdx2rr64lbx6vc3kmlfw-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/lclgl38fv2iy17hych4b1135znyb4cqv-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/aymk4yx2fcp0fpjgsich264rwds9aiqw-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/3xk2qcmszdb3fapn7a0ys4nsxby65ir7-libxcb-1.16/lib'),
          PosixPath('/nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7/lib'),
          PosixPath('/nix/store/wyi1rdb4kd69myfhjdb9pxvzg3kilc01-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/1dp5ic3d61iggavkgnyh9fvsys50h6lc-cairo-1.18.0/lib'),
          PosixPath('/nix/store/7886x8kamh0bvpwc9sk4kcy6avalv7bl-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/a6qzww5sxb0vx3n4kinf7nhzy8602nx4-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/law10inhx5i4av4clzhkn8y0prj7r5ir-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/xfvy21w1ax8k74cfla35gf7382yzs842-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/frwal1lffq0gyfvz69npi7rcc6zhbwfg-libdeflate-1.19/lib'),
          PosixPath('/nix/store/gsrgb2f69kml3zw73yjbvgnslv8r5ldf-libjpeg-turbo-3.0.2-dev/lib'),
          PosixPath('/nix/store/1b00k15qyv43ifjafqfwy29s0cwappfn-libjpeg-turbo-3.0.2-bin/lib'),
          PosixPath('/nix/store/m06f9ckrrgh3m8y7i6k8ciya6smy9ckp-libjpeg-turbo-3.0.2/lib'),
          PosixPath('/nix/store/3gcv8kv676qfy5xpsbbp047rybnb127w-xz-5.4.6-dev/lib'),
          PosixPath('/nix/store/h8vfiwhq6kmvrnj96w52n36c6qm4lbyl-xz-5.4.6-bin/lib'),
          PosixPath('/nix/store/z0xikv2jhbv0wllxzshi63a5v3b90fll-xz-5.4.6/lib'),
          PosixPath('/nix/store/af7lpq306xs5zamkr2srlg6x5hjlyjqv-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/m67gfc46dlplcj6iy8qb18syaz6cr0i1-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/gw95v3bssdf1r1p3cm1dvdq0rpzcgak8-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/64rlw2q6qj873gi9dxij9v1wjm4fmbl2-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/viv21i80gq42bb6vqp9c4pydwkc03v53-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/brvh7b5b5wki0l75xzv20sg41akxjs82-libICE-1.1.1/lib'),
          PosixPath('/nix/store/hgwvxyfk5j5fcfzwwjf474ih88f01d3p-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/3c9ai90jaankxbc07fr21xmvcfq70p4q-libSM-1.2.4/lib'),
          PosixPath('/nix/store/8mqavqacq2nbk590b7b9myjjlcbkbgy9-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/njx2jkvqwwvxsxb9yvr8jfr796kig9ck-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/4bhiy4xc6z97ib9acw8qgbgfgj7wxkcc-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/cb2hrpm0wsydza0zdbhl4b3gkkmb3qml-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/pg739zfw0ls8fp7smd0czzhgmnl6f6gf-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/qi8sl8xihqxk6b6ipfnjm30nk2nyzzk7-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/g8n9gynr8kr5df2y7zkz7vqn315yzgfd-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/gn66dj0lxkkh0xxpqhmshla0148y3ww7-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/d5qfgrl7pjkky8d4b78l0gwmmkfxcz78-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/2yalzi9hizxrb2hhf9aa21r8a303i3xn-libXi-1.8.1/lib'),
          PosixPath('/nix/store/ydfhz0xzc0nv5x3zkf23r7dxc2myxlbq-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/1lrxqk96vfjpf62j3xq35n01higka3kz-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/addgkhi3an1zcns56sdgg47dbg9ar3bf-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/16bgz65mrmdv23c9x6fhp7bgnd60paji-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/zn257j6255sr9yfp19bxzldpi0ngi0m9-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/5scnbbbgz528bq7pxwh9fym6hjlkvq94-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/649pkpdac5530v3lhq5wh9gvz9ff698q-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/c7lw9c96974vn4zaypzg30lggipylna4-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/ahxqd1z964pnazgr5y55vbhn8023nkss-libXft-2.3.8/lib'),
          PosixPath('/nix/store/hjjjycxzk1grd8667m7656kq7q09731b-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/6grs6ljgh3a1z2g3gc0m8imhgqh4nq54-pango-1.51.0/lib'),
          PosixPath('/nix/store/2cnlkg8j4myvr95hbr9bax31d1mqwipp-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/9l8785vc3w2jbmcvjw4gkgrszrkg103z-libGL-1.7.0/lib'),
          PosixPath('/nix/store/m3i46laviz11sywkad3xylq0ikwzfs29-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/pisgw042jir3qzw19y34fjgb4521h3hh-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/qg0gd6c1h5vcw6874avalj8nj0nfwdhv-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/2kncw17a1k3jsni4n45qyz1xvjx94nc1-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/56nk74wwpamnnwpg89vwp22kwjw5lswd-wayland-1.22.0/lib'),
          PosixPath('/nix/store/7gi8cbhsx4yn9ja76b5jy2z2hrsmzia4-wayland-protocols-1.33/lib'),
          PosixPath('/nix/store/vpj6mq9rggq9s3f5dvnymasri7l7sbf1-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/yizz4cmydc7m95raa13b24gm9dqbk1m1-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/3fdkriikh0d55gi3nssr8p4r2rpckmwr-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/b746gylq3ka958fc2wmwgbbzjm7ab6d1-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/wanbfij8izz6kjxrqj21gh2fdcb93wg7-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/w657yg06adfxgq2ch0znq5gpwbp2w0yr-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/7lydarih6lwznlf4jkdm73bmqafhxa7j-cups-2.4.7/lib'),
          PosixPath('/nix/store/rp383l10xlx4l8mqjk98zd2x8q0ilk7r-gtk+3-3.24.39/lib'),
          PosixPath('/nix/store/agj073lvjns7cwv8zmrp04qfmf2zzs8s-librsvg-2.57.1-dev/lib'),
          PosixPath('/nix/store/3prza0kcs8rpjrdyyqw2c2hb6qgcbp36-librsvg-2.57.1/lib'),
          PosixPath('/nix/store/v3b4la4kh5l7dqzdyraqb1lyfrajfl5w-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/z0183a8ybgjd0rm6a222xjz47j70f4yq-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/wzdsbnv2ba3nj91aql8jjdddfmkkdh7h-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wmknncrif06fqxa16hpdldhixk95nds0-strip.sh/lib'),
          PosixPath('/nix/store/4cjqvbp1jbkps185wl8qnbjpf8bdy8j9-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/c53f8hagyblvx52zylsnqcc0b3nxbrcl-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/z925p7y3vwv0b8ahpbkahfng7y59z988-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/fnmrv0q9yrdk4l62zn7gdhppfxv78pg1-libsecret-0.21.2-dev/lib'),
          PosixPath('/nix/store/jk6h5zr1d1bjk25l2a42y7la6vki59xi-libsecret-0.21.2/lib'),
          PosixPath('/nix/store/h58dxc846qg4y1x7kljnjra3ns1srrl1-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/5qdyzmwpjna3cn5w1d9w7ph22ad8dba3-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/af3wvrxnxjqcws8ssbg0wdrbachlg1rz-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/zkxynxim51w651gmab8xpi26zmjjzim6-alsa-lib-1.2.11-dev/lib'),
          PosixPath('/nix/store/3ivh62ailk57r674fhk6nx1bg2nhirr7-alsa-lib-1.2.11/lib'),
          PosixPath('/nix/store/lhwphj1r4gmd87v0vs77qzjinaqlklph-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/4nd1pbl5j40pap9fji2ac325xbxfr82y-mesa-23.3.5-dev/lib'),
          PosixPath('/nix/store/5qp5s6h4294ac47dz3m34rb1vlqqzag8-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/afsp69ky90wapl0v91q8715b80sigcdr-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/gmsrkxxww1gg87l4r3jf91w77chm79pn-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/ci7ndhp7zki9xqydrmn1pr68w60hngpw-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/nx2c1p91xnp726v7rqxx85snd0ljkzsd-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/q0vsspnhxy2ypy6yd3835qkv2ww4fzr7-mesa-23.3.5/lib'),
          PosixPath('/nix/store/d3j1p69hhis40wvbcq4yrkbwrdr2l3f2-nss-3.90.1-dev/lib'),
          PosixPath('/nix/store/m4xi947fsw331vpwmipndvwxjk884g35-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/4v4ls15vi0jri1l9lqyjvmkmvsvhmrwd-nspr-4.35/lib'),
          PosixPath('/nix/store/8q6brq4l01ghjn0sx5qhwyjp5d1pk64l-nss-3.90.1/lib'),
          PosixPath('/nix/store/ssdfmd0gpqj6699k39in5gb5b2vxp9nn-systemd-255.2-dev/lib'),
          PosixPath('/nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib'),
          PosixPath('/nix/store/c5xx67yn3p2yfalimlzccjga18p5z301-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/nlhcdagr3hs8hdgxi429kr0sp1hss1ix-libxkbfile-1.1.2/lib')],
 'paths': [PosixPath('/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib'),
                          PosixPath('/nix/store/nx1c1mdc0ccr63i8335b165iciyx4m71-fontconfig-2.15.0-lib/lib'),
                          PosixPath('/nix/store/ic5vr7a9p6nd0gvnkp2jypp97hrc6x46-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/56nk74wwpamnnwpg89vwp22kwjw5lswd-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/jk6h5zr1d1bjk25l2a42y7la6vki59xi-libsecret-0.21.2/lib')]}
setting interpreter of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/code
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/code
    libffmpeg.so -> found: /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/hbdl12ck2ibhn5zsi8nsfa6v471pf0j6-glib-2.78.4/lib
    libglib-2.0.so.0 -> found: /nix/store/hbdl12ck2ibhn5zsi8nsfa6v471pf0j6-glib-2.78.4/lib
    libgio-2.0.so.0 -> found: /nix/store/hbdl12ck2ibhn5zsi8nsfa6v471pf0j6-glib-2.78.4/lib
    libnss3.so -> found: /nix/store/8q6brq4l01ghjn0sx5qhwyjp5d1pk64l-nss-3.90.1/lib
    libnssutil3.so -> found: /nix/store/8q6brq4l01ghjn0sx5qhwyjp5d1pk64l-nss-3.90.1/lib
    libsmime3.so -> found: /nix/store/8q6brq4l01ghjn0sx5qhwyjp5d1pk64l-nss-3.90.1/lib
    libnspr4.so -> found: /nix/store/4v4ls15vi0jri1l9lqyjvmkmvsvhmrwd-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/cwxdcqv8yq7v5xjrqp30f73rp3ibl8iw-at-spi2-core-2.50.0/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/cwxdcqv8yq7v5xjrqp30f73rp3ibl8iw-at-spi2-core-2.50.0/lib
    libdbus-1.so.3 -> found: /nix/store/xg3ld3c3xip8fx9agx901r1bz3fmnchv-dbus-1.14.10-lib/lib
    libdrm.so.2 -> found: /nix/store/nx2c1p91xnp726v7rqxx85snd0ljkzsd-libdrm-2.4.120/lib
    libgtk-3.so.0 -> found: /nix/store/rp383l10xlx4l8mqjk98zd2x8q0ilk7r-gtk+3-3.24.39/lib
    libpango-1.0.so.0 -> found: /nix/store/6grs6ljgh3a1z2g3gc0m8imhgqh4nq54-pango-1.51.0/lib
    libcairo.so.2 -> found: /nix/store/1dp5ic3d61iggavkgnyh9fvsys50h6lc-cairo-1.18.0/lib
    libX11.so.6 -> found: /nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7/lib
    libXcomposite.so.1 -> found: /nix/store/cb2hrpm0wsydza0zdbhl4b3gkkmb3qml-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/gn66dj0lxkkh0xxpqhmshla0148y3ww7-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/d53qm45g7yban4xwhzsss55il56ba9w1-libXext-1.3.5/lib
    libXfixes.so.3 -> found: /nix/store/4bhiy4xc6z97ib9acw8qgbgfgj7wxkcc-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/1lrxqk96vfjpf62j3xq35n01higka3kz-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/q0vsspnhxy2ypy6yd3835qkv2ww4fzr7-mesa-23.3.5/lib
    libexpat.so.1 -> found: /nix/store/yr1ijy4qw4kwf76j6gk8jkf37j1syb9a-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/3xk2qcmszdb3fapn7a0ys4nsxby65ir7-libxcb-1.16/lib
    libxkbcommon.so.0 -> found: /nix/store/bmgmkchjs0j3ip3kfp2rvjfm0b0qwwxg-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/3ivh62ailk57r674fhk6nx1bg2nhirr7-alsa-lib-1.2.11/lib
    libatspi.so.0 -> found: /nix/store/cwxdcqv8yq7v5xjrqp30f73rp3ibl8iw-at-spi2-core-2.50.0/lib
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib:/nix/store/nx1c1mdc0ccr63i8335b165iciyx4m71-fontconfig-2.15.0-lib/lib:/nix/store/ic5vr7a9p6nd0gvnkp2jypp97hrc6x46-libdbusmenu-glib-16.04.0/lib:/nix/store/56nk74wwpamnnwpg89vwp22kwjw5lswd-wayland-1.22.0/lib:/nix/store/jk6h5zr1d1bjk25l2a42y7la6vki59xi-libsecret-0.21.2/lib:/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode:/nix/store/hbdl12ck2ibhn5zsi8nsfa6v471pf0j6-glib-2.78.4/lib:/nix/store/8q6brq4l01ghjn0sx5qhwyjp5d1pk64l-nss-3.90.1/lib:/nix/store/4v4ls15vi0jri1l9lqyjvmkmvsvhmrwd-nspr-4.35/lib:/nix/store/cwxdcqv8yq7v5xjrqp30f73rp3ibl8iw-at-spi2-core-2.50.0/lib:/nix/store/xg3ld3c3xip8fx9agx901r1bz3fmnchv-dbus-1.14.10-lib/lib:/nix/store/nx2c1p91xnp726v7rqxx85snd0ljkzsd-libdrm-2.4.120/lib:/nix/store/rp383l10xlx4l8mqjk98zd2x8q0ilk7r-gtk+3-3.24.39/lib:/nix/store/6grs6ljgh3a1z2g3gc0m8imhgqh4nq54-pango-1.51.0/lib:/nix/store/1dp5ic3d61iggavkgnyh9fvsys50h6lc-cairo-1.18.0/lib:/nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7/lib:/nix/store/cb2hrpm0wsydza0zdbhl4b3gkkmb3qml-libXcomposite-0.4.6/lib:/nix/store/gn66dj0lxkkh0xxpqhmshla0148y3ww7-libXdamage-1.1.6/lib:/nix/store/d53qm45g7yban4xwhzsss55il56ba9w1-libXext-1.3.5/lib:/nix/store/4bhiy4xc6z97ib9acw8qgbgfgj7wxkcc-libXfixes-6.0.1/lib:/nix/store/1lrxqk96vfjpf62j3xq35n01higka3kz-libXrandr-1.5.4/lib:/nix/store/q0vsspnhxy2ypy6yd3835qkv2ww4fzr7-mesa-23.3.5/lib:/nix/store/yr1ijy4qw4kwf76j6gk8jkf37j1syb9a-expat-2.5.0/lib:/nix/store/3xk2qcmszdb3fapn7a0ys4nsxby65ir7-libxcb-1.16/lib:/nix/store/bmgmkchjs0j3ip3kfp2rvjfm0b0qwwxg-libxkbcommon-1.5.0/lib:/nix/store/3ivh62ailk57r674fhk6nx1bg2nhirr7-alsa-lib-1.2.11/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib:/nix/store/nx1c1mdc0ccr63i8335b165iciyx4m71-fontconfig-2.15.0-lib/lib:/nix/store/ic5vr7a9p6nd0gvnkp2jypp97hrc6x46-libdbusmenu-glib-16.04.0/lib:/nix/store/56nk74wwpamnnwpg89vwp22kwjw5lswd-wayland-1.22.0/lib:/nix/store/jk6h5zr1d1bjk25l2a42y7la6vki59xi-libsecret-0.21.2/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7/lib
    libXext.so.6 -> found: /nix/store/d53qm45g7yban4xwhzsss55il56ba9w1-libXext-1.3.5/lib
    libxcb.so.1 -> found: /nix/store/3xk2qcmszdb3fapn7a0ys4nsxby65ir7-libxcb-1.16/lib
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7/lib:/nix/store/d53qm45g7yban4xwhzsss55il56ba9w1-libXext-1.3.5/lib:/nix/store/3xk2qcmszdb3fapn7a0ys4nsxby65ir7-libxcb-1.16/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib:/nix/store/nx1c1mdc0ccr63i8335b165iciyx4m71-fontconfig-2.15.0-lib/lib:/nix/store/ic5vr7a9p6nd0gvnkp2jypp97hrc6x46-libdbusmenu-glib-16.04.0/lib:/nix/store/56nk74wwpamnnwpg89vwp22kwjw5lswd-wayland-1.22.0/lib:/nix/store/jk6h5zr1d1bjk25l2a42y7la6vki59xi-libsecret-0.21.2/lib
setting interpreter of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/ilr7br1ck7i6wcgfkynwpnjp7n964h38-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/1s98ricsglmfjjqkfnpvywnip5z7gp9q-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib:/nix/store/nx1c1mdc0ccr63i8335b165iciyx4m71-fontconfig-2.15.0-lib/lib:/nix/store/ic5vr7a9p6nd0gvnkp2jypp97hrc6x46-libdbusmenu-glib-16.04.0/lib:/nix/store/56nk74wwpamnnwpg89vwp22kwjw5lswd-wayland-1.22.0/lib:/nix/store/jk6h5zr1d1bjk25l2a42y7la6vki59xi-libsecret-0.21.2/lib:/nix/store/ilr7br1ck7i6wcgfkynwpnjp7n964h38-zlib-1.3.1/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib:/nix/store/1s98ricsglmfjjqkfnpvywnip5z7gp9q-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/nlhcdagr3hs8hdgxi429kr0sp1hss1ix-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7/lib:/nix/store/nlhcdagr3hs8hdgxi429kr0sp1hss1ix-libxkbfile-1.1.2/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/ilr7br1ck7i6wcgfkynwpnjp7n964h38-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/1s98ricsglmfjjqkfnpvywnip5z7gp9q-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib:/nix/store/nx1c1mdc0ccr63i8335b165iciyx4m71-fontconfig-2.15.0-lib/lib:/nix/store/ic5vr7a9p6nd0gvnkp2jypp97hrc6x46-libdbusmenu-glib-16.04.0/lib:/nix/store/56nk74wwpamnnwpg89vwp22kwjw5lswd-wayland-1.22.0/lib:/nix/store/jk6h5zr1d1bjk25l2a42y7la6vki59xi-libsecret-0.21.2/lib:/nix/store/ilr7br1ck7i6wcgfkynwpnjp7n964h38-zlib-1.3.1/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib:/nix/store/1s98ricsglmfjjqkfnpvywnip5z7gp9q-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/f7ccfxfhkcrvqx6j99wlsp36xa801vih-libkrb5-1.21.2/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/nlhcdagr3hs8hdgxi429kr0sp1hss1ix-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/ga17mlfsss2fndyvp2s1m0s2rx2b4i9s-libX11-1.8.7/lib:/nix/store/nlhcdagr3hs8hdgxi429kr0sp1hss1ix-libxkbfile-1.1.2/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/ilr7br1ck7i6wcgfkynwpnjp7n964h38-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib:/nix/store/nx1c1mdc0ccr63i8335b165iciyx4m71-fontconfig-2.15.0-lib/lib:/nix/store/ic5vr7a9p6nd0gvnkp2jypp97hrc6x46-libdbusmenu-glib-16.04.0/lib:/nix/store/56nk74wwpamnnwpg89vwp22kwjw5lswd-wayland-1.22.0/lib:/nix/store/jk6h5zr1d1bjk25l2a42y7la6vki59xi-libsecret-0.21.2/lib:/nix/store/ilr7br1ck7i6wcgfkynwpnjp7n964h38-zlib-1.3.1/lib:/nix/store/rvbxpzrx4rzizcxpa1xy3gnm96lmb3wz-gcc-13.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/kc52bwqmjrm1vv6iprzdfaf341xr8psx-vscode-1.86.2
```
