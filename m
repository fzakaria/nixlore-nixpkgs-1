From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.95.1 -> 1.95.2
Date: Fri, 08 Nov 2024 00:33:07 +0000
Message-ID: <354363.c2463489318@nixpkgs.nixlore.dev>
In-Reply-To: <354363@nixpkgs.nixlore.dev>
References: <354363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354363#issuecomment-2463489318
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/0bjansrdnjlgilazpzfzcm5qmxhzhpxy-code.desktop.drv
  /nix/store/crgqhinz6xhibrs9vgfr9kb4wk7akb93-code-url-handler.desktop.drv
  /nix/store/y27bhc0pbilj9xadabbzqm4n2s39mj84-VSCode_1.95.2_linux-x64.tar.gz.drv
  /nix/store/hgs9klfp6lj6vsmca2gxjgf1yy11qz9z-vscode-1.95.2.drv
these 221 paths will be fetched (193.42 MiB download, 1100.90 MiB unpacked):
  /nix/store/kglz9jdh55p7ygd6c2253qjchrkv3zy3-alsa-lib-1.2.12
  /nix/store/j39v3sgsy19h2x1kp2a6kn8wkyrzsiql-alsa-lib-1.2.12-dev
  /nix/store/wflbhrzr2dwpbk9vzh2qsq2jrj0lj4mz-alsa-topology-conf-1.2.5.1
  /nix/store/l78486ay0nl1jk2haarsam268bb6b984-alsa-ucm-conf-1.2.12
  /nix/store/3jpjspgw046agqz55fkppx8jgx7m6pxg-at-spi2-core-2.54.0
  /nix/store/59knjxjaqd279yp8z8miw2kis2szql9n-at-spi2-core-2.54.0-dev
  /nix/store/515aba55q2b288xzamgb2xl1y1x4sk13-audit-4.0
  /nix/store/1g6vsyrgkq9a4x9s1kxnhn6mqskia34s-auto-patchelf-0-unstable-2024-08-14
  /nix/store/i4yb369vfw5m353hbwq0a1g1kr2n5bpl-auto-patchelf-hook
  /nix/store/gc4s51ksbm026n2wcb68i1myk333zwdr-avahi-0.8
  /nix/store/cf0flv60jrp9p4cpbzl59zm0b77zsgnd-binutils-wrapper-2.43.1
  /nix/store/z941y5ja7n937hw7y9m35ywq58812c0i-bzip2-1.0.8-dev
  /nix/store/ydh8c59mzliwy6pvjbrmzvgirryn96qh-cairo-1.18.2
  /nix/store/56888ikq130wkwzg8jdm40r3787ysqgd-cairo-1.18.2-dev
  /nix/store/2ipifyy7fsml9h90v85xkpk6wmf6hsrk-copy-desktop-items-hook
  /nix/store/r9a2brg6cq6dydzcfx2mdrc5m2ij0nc4-cracklib-2.10.0
  /nix/store/kq6bm8p3cv8r14bk481k17m8zq118mhj-cryptsetup-2.7.5
  /nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11
  /nix/store/gpk9rnndipq776hbk49jv8933axi9qm9-cups-2.4.11-dev
  /nix/store/ivbsicn5yzqqhvr64x9d88l8dz4m6n76-cups-2.4.11-lib
  /nix/store/x938qgdb5wwpgsl9ba9iv5mn6bnk6lsh-curl-8.10.1
  /nix/store/911xmh6my7fr4l1ay4dh2v4yhnys55hk-curl-8.10.1-bin
  /nix/store/20fswr78ls9xs99fdj6zs3a90w26riq7-curl-8.10.1-dev
  /nix/store/iwxmr425ybi44j62lcsib8j7c4rxwzms-curl-8.10.1-man
  /nix/store/lbx3j21p2dsr1rc5j2s8zaprkkwlrq5x-db-4.8.30
  /nix/store/ii86djqx6kb39qqhzsbwd5hmqf276xzz-dbus-1.14.10
  /nix/store/dzadpismx1a9mn895fcswdl9m683dfg4-dbus-1.14.10-dev
  /nix/store/mpwzncl2rnvybrlcn1m6f3ixs08kj2rm-dbus-1.14.10-lib
  /nix/store/sm3dq2zlf5p8shf4xir4hdpl9fgwy2yv-dconf-0.40.0-lib
  /nix/store/6rvfplkwwbipv2ky3zcab0w9fvib9cgc-dejavu-fonts-minimal-2.37
  /nix/store/c9mqjbsqydk8g6r29l3bgncbnrxmrxbg-desktop-file-utils-0.27
  /nix/store/fxapb0kr84gjcc71kr3i5ik9h52xkya5-die-hook
  /nix/store/bcl5fxfdw4h562in7kgyz3m5xjx0wcc3-dns-root-data-2024-06-20
  /nix/store/jradwdf23pxjwx4vvzypsd0b7rnz5lmh-electron-asar-3.2.4
  /nix/store/p2i9dd3fslfhsc593h2xfs4s75lzbpki-elfutils-0.191
  /nix/store/3v9w1c28aj7lyj2n64b5w1h4vhjfhxms-expand-response-params
  /nix/store/vl8sjsq5mkb9vgwy75divdjv4yf9fidf-expat-2.6.3-dev
  /nix/store/8afqxzzfwf3kfr117ficqzla55az8fcm-fontconfig-2.15.0
  /nix/store/acfzgv5979c3lmhxa95gi6qfmqw1z1m1-fontconfig-2.15.0-bin
  /nix/store/6k3dxq8hhb5l278n6icl79njcgykjcy5-fontconfig-2.15.0-dev
  /nix/store/znz0rdiqy03vx45mhayrxfhq2winhd9m-fontconfig-2.15.0-lib
  /nix/store/pg8kdhlacrhv0nsfpx91x9f56gaxqqvv-freetype-2.13.3
  /nix/store/l1shggh8syl6kra49whf8mpjhhd73360-freetype-2.13.3-dev
  /nix/store/gqjxnid611hzc9lr36l1p7aywavz1ccs-fribidi-1.0.16
  /nix/store/xyjm13v0f03brnl96mn9kdl4yc1jxpq4-fribidi-1.0.16-dev
  /nix/store/fhyych2v4y5p9pm13rwqcayf19gzdkcj-gdk-pixbuf-2.42.12
  /nix/store/wmbg435clgdlqn4rrn8h5f4jhmhbk24f-gdk-pixbuf-2.42.12-dev
  /nix/store/hql3c9ylksa8hzavl1xr675ry4fqj1hb-getent-glibc-2.40-36
  /nix/store/zxglqixhhlfppn5z4sszil1cj27ip2jx-giflib-5.2.2
  /nix/store/ipqijizc7rqsxifxc6ky16hr5l0hpls2-glib-2.82.1
  /nix/store/1aarnpr08jzcilrkwawdpr40xyfn7cj1-glib-2.82.1-bin
  /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev
  /nix/store/az5vszpdy3i53lksl8rbjai7bc88r5zs-glibc-2.40-36-getent
  /nix/store/iap3ggsrjhgwn2p2n5y6qdv1r4m43gzq-glibc-iconv-2.40
  /nix/store/avd3viplh1hsz0xcvi86wcfqxycrv2wd-gmp-with-cxx-6.3.0
  /nix/store/g5pla62i42xr0pk1qlab06qnalriw6wh-gmp-with-cxx-6.3.0-dev
  /nix/store/bnqm0ms7q2jr12pv75azkwsvv4i1bvix-gnupg-2.4.5
  /nix/store/d4n6v15i5sl6yxr4qkcw0dq3nmb85kb8-gnutls-3.8.6
  /nix/store/0fg6i30w8brzbksvivvp8wqawxvzfjqm-gobject-introspection-1.82.0
  /nix/store/yawjs3s2g7wf3w76ps9qrfgmw28zdlzx-graphite2-1.3.14
  /nix/store/8rnglxqis2dp82571wxp8ahbbn0xclj0-graphite2-1.3.14-dev
  /nix/store/h42324qxqnmmmpjg3skvvmllr1l75cma-gsettings-desktop-schemas-47.1
  /nix/store/3xs715zn5mm3isblz1qxa78zwnlhhjgx-gtk+3-3.24.43
  /nix/store/slm7mb2626vbl9qwq9cgp1ix6szcyqvw-gtk+3-3.24.43-dev
  /nix/store/rkwmdzjgn1giq1rfgy38r54fynvh56gp-harfbuzz-9.0.0
  /nix/store/sv5fvv7pimim1z48yyy4fs0amr93qg4q-harfbuzz-9.0.0-dev
  /nix/store/h6fm5y6yd9yz40a7yx4p9crb256ka7lf-hwdata-0.388
  /nix/store/lqafrbq3phvvvpw3fahzn7vbvl01xibw-icu4c-74.2-dev
  /nix/store/s3c3f413yjjhr9jqwqmiz62dq50n4bjh-iptables-1.8.10
  /nix/store/289nxg2117brsdk5rcl5vwx4iqw3qdb2-iso-codes-4.17.0
  /nix/store/jsz1k8b5yiz08hi9mbv6sbblcrj1qi7l-json-c-0.17
  /nix/store/6afvraa2w72n2dam56gkp0aw7s1chq5k-json-glib-1.10.0
  /nix/store/n3c0dpm00k7s7wgq35b6w025g2ixg20r-kbd-2.6.4
  /nix/store/q8h3pgwxqcgr5v5m7a53hy64vn4n9s79-kexec-tools-2.0.29
  /nix/store/grmqrfmxxkbxk83vkki5s45dch8z58yf-kmod-31
  /nix/store/pkh3j1nsqlq0gqiqbsdw7s1pjg5i9nb4-kmod-31-lib
  /nix/store/0gd6y7a0ipx4hcw65xmw7in517mdx41r-krb5-1.21.3
  /nix/store/qc9br1py75yc2v5nfgkhn0ks5zcx544r-krb5-1.21.3-dev
  /nix/store/f0pqmxph4mm5bqfksl7q0dhd4ggwvsax-krb5-1.21.3-lib
  /nix/store/qyax1vn63hxggnj0fzbr2xyri3rikpgh-lerc-4.0.0
  /nix/store/ww7q95lqp62aa4d4ss2g5mblzagqz4c4-libICE-1.1.1
  /nix/store/89bdpbiximchmyg11hz1g2vy367fznxg-libICE-1.1.1-dev
  /nix/store/r97qr0giscd7576l0177inhrvj9xw00v-libSM-1.2.4
  /nix/store/0kqp06736p09xl43vf7y9br68pw0ckb2-libSM-1.2.4-dev
  /nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10
  /nix/store/xrjakm88sn8q139d5m5jknf7yhyavb53-libX11-1.8.10-dev
  /nix/store/p34q705a3mk6rihi9lg3l7m8fr9qb0bv-libXScrnSaver-1.2.4
  /nix/store/7ch80860hzh4hk2xlni7aikdv4nx5jjl-libXau-1.0.11
  /nix/store/2r9mscvzk9vfa3whzfzhlk20hbi243ws-libXau-1.0.11-dev
  /nix/store/a69yaz4q41r1gfyn52qdh7fkg365rvjg-libXcomposite-0.4.6
  /nix/store/0hqmx97nqc92nyq2zg4ana7lhlpwp74w-libXcomposite-0.4.6-dev
  /nix/store/2ia53llilwlvpry9x3007zdmz5ia5iww-libXcursor-1.2.2
  /nix/store/yljb6ycq6f9pd7i3z7pynjzmhqgi0l2p-libXcursor-1.2.2-dev
  /nix/store/7231mal40h9k1w8fhiklqp1lgrgv02af-libXdamage-1.1.6
  /nix/store/aq67say4l1adhv1ynfrc9hdvmd59qyfd-libXdamage-1.1.6-dev
  /nix/store/6rpcqg6k1kdjnvbcnfx7nm4p185bp2dr-libXdmcp-1.1.5
  /nix/store/d7fhpn9bhzcn521clna2wffmq3ww21zs-libXext-1.3.6
  /nix/store/sv0aaycvf23n7yynvfaisb77srbbyvww-libXext-1.3.6-dev
  /nix/store/bfwz47kg4390y51lmb8qz7jslydgmh6v-libXfixes-6.0.1
  /nix/store/i0bm1dmc1s9bkxgnlk4jdrq0ipdsjh27-libXfixes-6.0.1-dev
  /nix/store/ll28hcgl9ry7wwjmfkc0734hbnl3jxwg-libXft-2.3.8
  /nix/store/7ryf8l3cwy6y6xq3156wz8zmmzikc7x8-libXft-2.3.8-dev
  /nix/store/q3ps359c38plpb3qafn7dw3sjyizi17k-libXi-1.8.2
  /nix/store/gjkq07qj8rhzqb8qvhxds0nxi8ff3pri-libXi-1.8.2-dev
  /nix/store/sy77qk9s7z161if1q2jppxikvcyn3lhv-libXinerama-1.1.5
  /nix/store/9509n53fm8c1z4dcn1ijyq93zk4a9g13-libXinerama-1.1.5-dev
  /nix/store/wzgb4pfxzr05qsc8f10bqvvldcd1q6sv-libXrandr-1.5.4
  /nix/store/bnlyrw11ayxqcawiwc5fhd40ibzrp6k9-libXrandr-1.5.4-dev
  /nix/store/rindram6f9gwanvazd2x543gis4yzqks-libXrender-0.9.11
  /nix/store/akzcx4v9z316h8ddbzflysryw3lrpyzl-libXrender-0.9.11-dev
  /nix/store/414cxmwgzky1vkm6kc1drvr2w62r6l4x-libXtst-1.2.5
  /nix/store/h2cnilfxm6c6i06ylyiwj71jj4ypyqa4-libapparmor-4.0.3
  /nix/store/s0wnw21mv2z5gazm5vbc6fkvsb08s2k9-libassuan-2.5.7
  /nix/store/abyk6vsv7758yikz23j8n5kqh7psvavn-libbpf-1.4.6
  /nix/store/ycavj0wxnz72h0n7csvplbgfcrq25x5f-libcap-2.70-lib
  /nix/store/6za9akflyhk61kjfpa1xah0p1d80wa9k-libcbor-0.11.0
  /nix/store/r5s8n5fr61562pgrl5in513v9ww336wf-libdaemon-0.14
  /nix/store/mwzkqfgs7flgaw95s10s283wlfah2g5b-libdatrie-2019-12-20-lib
  /nix/store/8g6pprl9njx3dd15ky7s5z3sr7qffd51-libdbusmenu-glib-16.04.0
  /nix/store/m8wfhgwjzi8kw3kcbwr241kp1k1nn8jb-libdeflate-1.22
  /nix/store/sbm8cmk0i6xz6af63cgmhqr26gfdcjgq-libdrm-2.4.123
  /nix/store/lb3rz65fx62a6yh5s34x9f1yg4wr7p6l-libdrm-2.4.123-bin
  /nix/store/lp2mk0k2qx41y2hln8vdbi003i434vr3-libdrm-2.4.123-dev
  /nix/store/n4kcll5jhrq30kz04a5fw0k9kpcyfbkj-libepoxy-1.5.10
  /nix/store/qq5ksis6nqh587vl72xj484l8fivaajw-libevent-2.1.12
  /nix/store/rhl22j48423aazmhjkwndpr1syzq5l46-libffi-3.4.6-dev
  /nix/store/s6f3ik5fs4mcal0hrpm231h0njspsm12-libfido2-1.15.0
  /nix/store/pb0fkljg4qslacidigflbs4b6fmck777-libgcrypt-1.10.3-lib
  /nix/store/hinb0m8if8ic0dgm4h6dr2x3yk1f0qcr-libglvnd-1.7.0
  /nix/store/hbg7illckfcpcav62gafgcdibjpjyqfm-libglvnd-1.7.0-dev
  /nix/store/fw40zl1p9w9sr8j7szj0ljhxglsr5f4n-libgpg-error-1.50
  /nix/store/d73s0l3nbc9bpl4c8cg9j12bak5n2d5f-libjpeg-turbo-3.0.3
  /nix/store/kz4p6wrz5q8xc56f39wmh9w4pzfac8w7-libjpeg-turbo-3.0.3-bin
  /nix/store/gdccq1dnaqibc14v8dhj09mpimbpsr3q-libjpeg-turbo-3.0.3-dev
  /nix/store/yycd9vr1vfrwd032sfysw0x3pwpibc6d-libmicrohttpd-1.0.1
  /nix/store/npk2slp36nrs7589g0iannrcp7r5mpyq-libmnl-1.0.5
  /nix/store/makj6njnaw9lzr083z9rwazhmxmq5sc0-libnetfilter_conntrack-1.1.0
  /nix/store/d7nk9dssxw1xkjfndn2hsv6nxwxwgfw8-libnfnetlink-1.0.2
  /nix/store/sgld5kfv6lh0i7w5jy125hif0m6cdhfj-libnftnl-1.2.8
  /nix/store/4x7img2jwbnl4qv2c78a4lp9hgj0gjaj-libnl-3.10.0
  /nix/store/7vw61y339hgb9s457ga3il7crhh3zh53-libpaper-1.1.29
  /nix/store/jirvyz9xv7a6zh9rrajd12aiph5lhb72-libpcap-1.10.5
  /nix/store/59vh4ywckvq6v7bafkl369wc5pfynp0i-libpciaccess-0.18.1
  /nix/store/d497qsaaabx4nqchkrrzvaimad6mp22l-libpng-apng-1.6.43
  /nix/store/w4fjaz34v3w4wipnh3inbdpzss43cx59-libpng-apng-1.6.43-dev
  /nix/store/022w6aj3lcffpcn3mjzl40sf8p80vzif-libpwquality-1.4.5-lib
  /nix/store/cv4g9nqisvl8vv9hfwlgaw76p2159zpx-librsvg-2.58.3
  /nix/store/qrwgj7jhyazhs1kgr61y9k48v4dljxjb-librsvg-2.58.3-dev
  /nix/store/4fkcizmy5ra9x42vncnnaw9lb5aiiyhv-libsecret-0.21.4
  /nix/store/ck2v916hll6rvqzsb5s7sxzamzhk83np-libsecret-0.21.4-dev
  /nix/store/grvlmx3gv28yrq4dygr17ks24bd2m62n-libselinux-3.7
  /nix/store/067l2v7p6fp8dh7gi6zjszkvgwpdjm20-libsoup-3.6.0
  /nix/store/9gay8ra8v8356v146igw2ihi7lz2fvb4-libssh2-1.11.0
  /nix/store/jvzdx09kv9ra83i7vl00g7fa8qh4y33b-libssh2-1.11.0-dev
  /nix/store/7fy5ikjlzx691lhrhwizwzlsqychdpwg-libtasn1-4.19.0
  /nix/store/vf77gmypi56qc8q0rgbv5nksbr4pywpz-libthai-0.1.29
  /nix/store/b9mvbvsns7zk6kssxq2891cjqybvghis-libtiff-4.7.0
  /nix/store/8nga6faa90nv0ay2v0y4lvwnh7jg5dlw-libtiff-4.7.0-bin
  /nix/store/rhrin3nq4iy3rjh9f6w5498k8zsj745z-libtiff-4.7.0-dev
  /nix/store/adymqivyn5f261v88wwi3myn3kc4wx7h-libusb-1.0.27
  /nix/store/4km89rsvqzi32vqja3lxgi66yqbr3lx8-libuv-1.48.0
  /nix/store/8cxyn5lwjcvvjzxb856xpn640535lfk2-libuv-1.48.0-dev
  /nix/store/nhgd3jrrkcy9fssnhjc04w56phcw7md1-libwebp-1.4.0
  /nix/store/425hrsfq6nxy7mdwd09v9r439vf3qhkk-libxcb-1.17.0
  /nix/store/l77hg7iaih1i81fqb3lypq2zci229gmy-libxcb-1.17.0-dev
  /nix/store/plc649w1wgw59ag1x20j5xacf32li398-libxkbcommon-1.7.0
  /nix/store/vaschdvqmhjm82n6aachdhwksxizqbsf-libxkbfile-1.1.3
  /nix/store/8kl88hkp4sm41sf9h86s5s5wcl3f0ryi-libxkbfile-1.1.3-dev
  /nix/store/26vd1gcyvprda5fgizk7pix1kcgqldh5-libxshmfence-1.3.2
  /nix/store/a8fzh4d4pf1i5vmfs85r9bzjlfqdcbvz-libxshmfence-1.3.2-dev
  /nix/store/8b0f1lj164bzy7y36wxg57qfrb8yz742-linux-pam-1.6.1
  /nix/store/xl8c208rjj0027l3i00ckchvim74qbf5-llvm-18.1.8-lib
  /nix/store/7g0z2mxp6n3m9rhrj461fx08jyk1s4fr-lm-sensors-3.6.0
  /nix/store/i01if3wbl3s0pj5ihgmlfhakpxnjiymb-lvm2-2.03.27-lib
  /nix/store/h6nfn9199lssr5f15dgjjgaw7ai60jz8-make-shell-wrapper-hook
  /nix/store/v82vp13jf8lxaljmlar0qpl2z9pfsypi-mesa-24.2.5
  /nix/store/jblzyd8dzz5vwmw6z3p6bzkxxkwffayf-mesa-24.2.5-dev
  /nix/store/424pw3w57wmfzv3l4w1zp1pihkhzzjzp-mirrors-list
  /nix/store/2damawsadpx1djd1bz21l44h7llzaxji-nettle-3.10
  /nix/store/iqhih33rar40l3ddisdl64q9ig1s8bh2-nghttp2-1.63.0
  /nix/store/q832znxkqhl4whzbkppnc51l5ahrjlms-nghttp2-1.63.0-dev
  /nix/store/wny6rvsj0jqlcbz5sqja9frq1pqb133i-nghttp2-1.63.0-lib
  /nix/store/jz54v1m0ldqivx5i45q8i05pz5clf842-nodejs-20.18.0
  /nix/store/vwglcl1clrhf0dwkc117jaxqxiilacna-npth-1.7
  /nix/store/y23cagpycbm8g1bdb7chvin3ykibixc3-nspr-4.35
  /nix/store/afs8wdmf4jflmrxgp41hhvf0pfrfg62l-nspr-4.35-dev
  /nix/store/m2916xwh1lw9m8v21r1p12ydqhx3hsn8-nss-3.101.2
  /nix/store/xybcj4lrgqqyc4fdvc27cx79109pl79c-nss-3.101.2-dev
  /nix/store/837amsj2ix04jfwyvs9wf2kx77jsi4h2-openssl-3.3.2
  /nix/store/1mybbmafdr78xyl4nf9garqq593jvb5f-openssl-3.3.2-bin
  /nix/store/r7flal4p7ssbz48s9m5w848phzpfw1iv-openssl-3.3.2-dev
  /nix/store/gqk69c3b19w439pvw9rhzq21jkhlsd9d-p11-kit-0.25.5
  /nix/store/10k33rnk8606ig3wbw0pbry0r12pcnv9-pango-1.54.0
  /nix/store/kd79d69bpr1fjz1hhf3sc7mhwx230rm6-pango-1.54.0-bin
  /nix/store/774vgpw939f69xb47f2wz31j6di094bp-pango-1.54.0-dev
  /nix/store/wkcjn8xhdhqqiwk8anav9lw6d8iws3f0-pcsclite-2.3.0-lib
  /nix/store/5si486bhpwp5zpvkbs1fwfzd3wzx2nf7-pixman-0.43.4
  /nix/store/spa9vzcw99a2ck7hps1m1c241bzfvjbs-python3.12-pyelftools-0.31
  /nix/store/90zawdlx21qcrvz7ackmx5p2d7590lyp-qrencode-4.1.1
  /nix/store/mylhaqsd9mxs2ihl02kc75nlg4cd07rz-ripgrep-14.1.1
  /nix/store/a2md0q3b9gxvm3fpwlga0387f28gmhcl-shared-mime-info-2.4
  /nix/store/7bvzsk07az1d9hnpy9d5cpvnizbzmdcd-systemd-256.7
  /nix/store/qy7rfm4gzga4r12s9l08g7b9ca8r3n8a-systemd-256.7-dev
  /nix/store/fqd2pjar09wpad84nnngh2rwfzpz7k0x-systemd-minimal-256.7
  /nix/store/d6vkx8r7x989n00zk9i5yjdyhiypqgmv-systemd-minimal-libs-256.7
  /nix/store/km7s77k66rh16wlr2azsrklg8lvmsczm-tinysparql-3.8.0
  /nix/store/vrybm161z01kr4by0znygadpxznv07bh-tpm2-tss-4.1.3
  /nix/store/blljh4gmw1c260jmmn6q9ycbwds90dxv-unbound-1.21.1-lib
  /nix/store/v1hi7wr01snfk7asm9ns6shx4z0a1801-unzip-6.0
  /nix/store/2qdrzz3izjbs5z0hk2ahj40fcmiybk6j-util-linux-minimal-2.39.4-lib
  /nix/store/61m0ig5xdc23r78s9sj2g98wqrwcyvdn-util-linux-minimal-2.39.4-login
  /nix/store/wkqaqjbf8dyz056qkqynx49cf7jbs55c-util-linux-minimal-2.39.4-mount
  /nix/store/85jfmy6p9wl0rhsfmy6fr46jzplwmgx1-util-linux-minimal-2.39.4-swap
  /nix/store/7zs0kjr48n1i2g9h6l44g8mkcaa0ribw-vulkan-loader-1.3.296.0
  /nix/store/4ww21zy3041wchq1np9bca78r866sw6y-wayland-1.23.1
  /nix/store/3336f1n8bj16f9pypnxmkjang2w8vcah-wayland-1.23.1-dev
  /nix/store/75q7iq9n3g67lczrl3jnrm7j0ay7nwgy-wayland-protocols-1.38
  /nix/store/lcch1h457ppswjiidlfxfs7z91nnziqw-wrap-gapps-hook
  /nix/store/x0fhf03s4yprml8a0m3yzpxsq11anar8-xkeyboard-config-2.43
  /nix/store/dx8n1ab4h1gvzn17kpbyizgjr8hnsmf1-xorgproto-2024.1
  /nix/store/1dgk5dl7gd0qii91l0hv7amdzhqj8fcv-xz-5.6.3-dev
copying path '/nix/store/2ipifyy7fsml9h90v85xkpk6wmf6hsrk-copy-desktop-items-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/6rvfplkwwbipv2ky3zcab0w9fvib9cgc-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/dx8n1ab4h1gvzn17kpbyizgjr8hnsmf1-xorgproto-2024.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wflbhrzr2dwpbk9vzh2qsq2jrj0lj4mz-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l78486ay0nl1jk2haarsam268bb6b984-alsa-ucm-conf-1.2.12' from 'https://cache.nixos.org'...
copying path '/nix/store/515aba55q2b288xzamgb2xl1y1x4sk13-audit-4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fxapb0kr84gjcc71kr3i5ik9h52xkya5-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/h42324qxqnmmmpjg3skvvmllr1l75cma-gsettings-desktop-schemas-47.1' from 'https://cache.nixos.org'...
copying path '/nix/store/mylhaqsd9mxs2ihl02kc75nlg4cd07rz-ripgrep-14.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/75q7iq9n3g67lczrl3jnrm7j0ay7nwgy-wayland-protocols-1.38' from 'https://cache.nixos.org'...
copying path '/nix/store/v1hi7wr01snfk7asm9ns6shx4z0a1801-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4ww21zy3041wchq1np9bca78r866sw6y-wayland-1.23.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lbx3j21p2dsr1rc5j2s8zaprkkwlrq5x-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/bcl5fxfdw4h562in7kgyz3m5xjx0wcc3-dns-root-data-2024-06-20' from 'https://cache.nixos.org'...
copying path '/nix/store/p2i9dd3fslfhsc593h2xfs4s75lzbpki-elfutils-0.191' from 'https://cache.nixos.org'...
copying path '/nix/store/3v9w1c28aj7lyj2n64b5w1h4vhjfhxms-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/z941y5ja7n937hw7y9m35ywq58812c0i-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r9a2brg6cq6dydzcfx2mdrc5m2ij0nc4-cracklib-2.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/iwxmr425ybi44j62lcsib8j7c4rxwzms-curl-8.10.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/vl8sjsq5mkb9vgwy75divdjv4yf9fidf-expat-2.6.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gqjxnid611hzc9lr36l1p7aywavz1ccs-fribidi-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/8afqxzzfwf3kfr117ficqzla55az8fcm-fontconfig-2.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/az5vszpdy3i53lksl8rbjai7bc88r5zs-glibc-2.40-36-getent' from 'https://cache.nixos.org'...
copying path '/nix/store/cf0flv60jrp9p4cpbzl59zm0b77zsgnd-binutils-wrapper-2.43.1' from 'https://cache.nixos.org'...
copying path '/nix/store/avd3viplh1hsz0xcvi86wcfqxycrv2wd-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xyjm13v0f03brnl96mn9kdl4yc1jxpq4-fribidi-1.0.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yawjs3s2g7wf3w76ps9qrfgmw28zdlzx-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/zxglqixhhlfppn5z4sszil1cj27ip2jx-giflib-5.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/iap3ggsrjhgwn2p2n5y6qdv1r4m43gzq-glibc-iconv-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/lqafrbq3phvvvpw3fahzn7vbvl01xibw-icu4c-74.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h6fm5y6yd9yz40a7yx4p9crb256ka7lf-hwdata-0.388' from 'https://cache.nixos.org'...
copying path '/nix/store/289nxg2117brsdk5rcl5vwx4iqw3qdb2-iso-codes-4.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kglz9jdh55p7ygd6c2253qjchrkv3zy3-alsa-lib-1.2.12' from 'https://cache.nixos.org'...
copying path '/nix/store/jsz1k8b5yiz08hi9mbv6sbblcrj1qi7l-json-c-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/n3c0dpm00k7s7wgq35b6w025g2ixg20r-kbd-2.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/q8h3pgwxqcgr5v5m7a53hy64vn4n9s79-kexec-tools-2.0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/grmqrfmxxkbxk83vkki5s45dch8z58yf-kmod-31' from 'https://cache.nixos.org'...
copying path '/nix/store/pkh3j1nsqlq0gqiqbsdw7s1pjg5i9nb4-kmod-31-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/qyax1vn63hxggnj0fzbr2xyri3rikpgh-lerc-4.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hql3c9ylksa8hzavl1xr675ry4fqj1hb-getent-glibc-2.40-36' from 'https://cache.nixos.org'...
copying path '/nix/store/ww7q95lqp62aa4d4ss2g5mblzagqz4c4-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8rnglxqis2dp82571wxp8ahbbn0xclj0-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7ch80860hzh4hk2xlni7aikdv4nx5jjl-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/g5pla62i42xr0pk1qlab06qnalriw6wh-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6rpcqg6k1kdjnvbcnfx7nm4p185bp2dr-libXdmcp-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ycavj0wxnz72h0n7csvplbgfcrq25x5f-libcap-2.70-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/abyk6vsv7758yikz23j8n5kqh7psvavn-libbpf-1.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/h2cnilfxm6c6i06ylyiwj71jj4ypyqa4-libapparmor-4.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/6za9akflyhk61kjfpa1xah0p1d80wa9k-libcbor-0.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/j39v3sgsy19h2x1kp2a6kn8wkyrzsiql-alsa-lib-1.2.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r5s8n5fr61562pgrl5in513v9ww336wf-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/mwzkqfgs7flgaw95s10s283wlfah2g5b-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/89bdpbiximchmyg11hz1g2vy367fznxg-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m8wfhgwjzi8kw3kcbwr241kp1k1nn8jb-libdeflate-1.22' from 'https://cache.nixos.org'...
copying path '/nix/store/qq5ksis6nqh587vl72xj484l8fivaajw-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/rhl22j48423aazmhjkwndpr1syzq5l46-libffi-3.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fw40zl1p9w9sr8j7szj0ljhxglsr5f4n-libgpg-error-1.50' from 'https://cache.nixos.org'...
copying path '/nix/store/d73s0l3nbc9bpl4c8cg9j12bak5n2d5f-libjpeg-turbo-3.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/npk2slp36nrs7589g0iannrcp7r5mpyq-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/2r9mscvzk9vfa3whzfzhlk20hbi243ws-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7vw61y339hgb9s457ga3il7crhh3zh53-libpaper-1.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/d7nk9dssxw1xkjfndn2hsv6nxwxwgfw8-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/59vh4ywckvq6v7bafkl369wc5pfynp0i-libpciaccess-0.18.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7fy5ikjlzx691lhrhwizwzlsqychdpwg-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vf77gmypi56qc8q0rgbv5nksbr4pywpz-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/grvlmx3gv28yrq4dygr17ks24bd2m62n-libselinux-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/d497qsaaabx4nqchkrrzvaimad6mp22l-libpng-apng-1.6.43' from 'https://cache.nixos.org'...
copying path '/nix/store/4x7img2jwbnl4qv2c78a4lp9hgj0gjaj-libnl-3.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4km89rsvqzi32vqja3lxgi66yqbr3lx8-libuv-1.48.0' from 'https://cache.nixos.org'...
copying path '/nix/store/425hrsfq6nxy7mdwd09v9r439vf3qhkk-libxcb-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sgld5kfv6lh0i7w5jy125hif0m6cdhfj-libnftnl-1.2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/makj6njnaw9lzr083z9rwazhmxmq5sc0-libnetfilter_conntrack-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/26vd1gcyvprda5fgizk7pix1kcgqldh5-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xl8c208rjj0027l3i00ckchvim74qbf5-llvm-18.1.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/sbm8cmk0i6xz6af63cgmhqr26gfdcjgq-libdrm-2.4.123' from 'https://cache.nixos.org'...
copying path '/nix/store/w4fjaz34v3w4wipnh3inbdpzss43cx59-libpng-apng-1.6.43-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s0wnw21mv2z5gazm5vbc6fkvsb08s2k9-libassuan-2.5.7' from 'https://cache.nixos.org'...
copying path '/nix/store/pg8kdhlacrhv0nsfpx91x9f56gaxqqvv-freetype-2.13.3' from 'https://cache.nixos.org'...
copying path '/nix/store/8b0f1lj164bzy7y36wxg57qfrb8yz742-linux-pam-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8cxyn5lwjcvvjzxb856xpn640535lfk2-libuv-1.48.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pb0fkljg4qslacidigflbs4b6fmck777-libgcrypt-1.10.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/kz4p6wrz5q8xc56f39wmh9w4pzfac8w7-libjpeg-turbo-3.0.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/a8fzh4d4pf1i5vmfs85r9bzjlfqdcbvz-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7g0z2mxp6n3m9rhrj461fx08jyk1s4fr-lm-sensors-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nhgd3jrrkcy9fssnhjc04w56phcw7md1-libwebp-1.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lb3rz65fx62a6yh5s34x9f1yg4wr7p6l-libdrm-2.4.123-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/h6nfn9199lssr5f15dgjjgaw7ai60jz8-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/424pw3w57wmfzv3l4w1zp1pihkhzzjzp-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10' from 'https://cache.nixos.org'...
copying path '/nix/store/jirvyz9xv7a6zh9rrajd12aiph5lhb72-libpcap-1.10.5' from 'https://cache.nixos.org'...
copying path '/nix/store/l77hg7iaih1i81fqb3lypq2zci229gmy-libxcb-1.17.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2damawsadpx1djd1bz21l44h7llzaxji-nettle-3.10' from 'https://cache.nixos.org'...
copying path '/nix/store/iqhih33rar40l3ddisdl64q9ig1s8bh2-nghttp2-1.63.0' from 'https://cache.nixos.org'...
copying path '/nix/store/znz0rdiqy03vx45mhayrxfhq2winhd9m-fontconfig-2.15.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/l1shggh8syl6kra49whf8mpjhhd73360-freetype-2.13.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wny6rvsj0jqlcbz5sqja9frq1pqb133i-nghttp2-1.63.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/jz54v1m0ldqivx5i45q8i05pz5clf842-nodejs-20.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vwglcl1clrhf0dwkc117jaxqxiilacna-npth-1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/gdccq1dnaqibc14v8dhj09mpimbpsr3q-libjpeg-turbo-3.0.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lp2mk0k2qx41y2hln8vdbi003i434vr3-libdrm-2.4.123-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/022w6aj3lcffpcn3mjzl40sf8p80vzif-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/y23cagpycbm8g1bdb7chvin3ykibixc3-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/b9mvbvsns7zk6kssxq2891cjqybvghis-libtiff-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/837amsj2ix04jfwyvs9wf2kx77jsi4h2-openssl-3.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/s3c3f413yjjhr9jqwqmiz62dq50n4bjh-iptables-1.8.10' from 'https://cache.nixos.org'...
copying path '/nix/store/gqk69c3b19w439pvw9rhzq21jkhlsd9d-p11-kit-0.25.5' from 'https://cache.nixos.org'...
copying path '/nix/store/xrjakm88sn8q139d5m5jknf7yhyavb53-libX11-1.8.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a69yaz4q41r1gfyn52qdh7fkg365rvjg-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/d7fhpn9bhzcn521clna2wffmq3ww21zs-libXext-1.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/bfwz47kg4390y51lmb8qz7jslydgmh6v-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bnqm0ms7q2jr12pv75azkwsvv4i1bvix-gnupg-2.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/acfzgv5979c3lmhxa95gi6qfmqw1z1m1-fontconfig-2.15.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rindram6f9gwanvazd2x543gis4yzqks-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/vaschdvqmhjm82n6aachdhwksxizqbsf-libxkbfile-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/q832znxkqhl4whzbkppnc51l5ahrjlms-nghttp2-1.63.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wkcjn8xhdhqqiwk8anav9lw6d8iws3f0-pcsclite-2.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/afs8wdmf4jflmrxgp41hhvf0pfrfg62l-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8nga6faa90nv0ay2v0y4lvwnh7jg5dlw-libtiff-4.7.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5si486bhpwp5zpvkbs1fwfzd3wzx2nf7-pixman-0.43.4' from 'https://cache.nixos.org'...
copying path '/nix/store/spa9vzcw99a2ck7hps1m1c241bzfvjbs-python3.12-pyelftools-0.31' from 'https://cache.nixos.org'...
copying path '/nix/store/90zawdlx21qcrvz7ackmx5p2d7590lyp-qrencode-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/p34q705a3mk6rihi9lg3l7m8fr9qb0bv-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/7231mal40h9k1w8fhiklqp1lgrgv02af-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/6k3dxq8hhb5l278n6icl79njcgykjcy5-fontconfig-2.15.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2ia53llilwlvpry9x3007zdmz5ia5iww-libXcursor-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/sv0aaycvf23n7yynvfaisb77srbbyvww-libXext-1.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i0bm1dmc1s9bkxgnlk4jdrq0ipdsjh27-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/q3ps359c38plpb3qafn7dw3sjyizi17k-libXi-1.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ll28hcgl9ry7wwjmfkc0734hbnl3jxwg-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/sy77qk9s7z161if1q2jppxikvcyn3lhv-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/wzgb4pfxzr05qsc8f10bqvvldcd1q6sv-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/akzcx4v9z316h8ddbzflysryw3lrpyzl-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f0pqmxph4mm5bqfksl7q0dhd4ggwvsax-krb5-1.21.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/hinb0m8if8ic0dgm4h6dr2x3yk1f0qcr-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9gay8ra8v8356v146igw2ihi7lz2fvb4-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8kl88hkp4sm41sf9h86s5s5wcl3f0ryi-libxkbfile-1.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m2916xwh1lw9m8v21r1p12ydqhx3hsn8-nss-3.101.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1mybbmafdr78xyl4nf9garqq593jvb5f-openssl-3.3.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/1g6vsyrgkq9a4x9s1kxnhn6mqskia34s-auto-patchelf-0-unstable-2024-08-14' from 'https://cache.nixos.org'...
copying path '/nix/store/0hqmx97nqc92nyq2zg4ana7lhlpwp74w-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/aq67say4l1adhv1ynfrc9hdvmd59qyfd-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yljb6ycq6f9pd7i3z7pynjzmhqgi0l2p-libXcursor-1.2.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gjkq07qj8rhzqb8qvhxds0nxi8ff3pri-libXi-1.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9509n53fm8c1z4dcn1ijyq93zk4a9g13-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/414cxmwgzky1vkm6kc1drvr2w62r6l4x-libXtst-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/d6vkx8r7x989n00zk9i5yjdyhiypqgmv-systemd-minimal-libs-256.7' from 'https://cache.nixos.org'...
copying path '/nix/store/bnlyrw11ayxqcawiwc5fhd40ibzrp6k9-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7ryf8l3cwy6y6xq3156wz8zmmzikc7x8-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/blljh4gmw1c260jmmn6q9ycbwds90dxv-unbound-1.21.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/x938qgdb5wwpgsl9ba9iv5mn6bnk6lsh-curl-8.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/0gd6y7a0ipx4hcw65xmw7in517mdx41r-krb5-1.21.3' from 'https://cache.nixos.org'...
copying path '/nix/store/i4yb369vfw5m353hbwq0a1g1kr2n5bpl-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/2qdrzz3izjbs5z0hk2ahj40fcmiybk6j-util-linux-minimal-2.39.4-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/n4kcll5jhrq30kz04a5fw0k9kpcyfbkj-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/hbg7illckfcpcav62gafgcdibjpjyqfm-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r7flal4p7ssbz48s9m5w848phzpfw1iv-openssl-3.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/61m0ig5xdc23r78s9sj2g98wqrwcyvdn-util-linux-minimal-2.39.4-login' from 'https://cache.nixos.org'...
copying path '/nix/store/7zs0kjr48n1i2g9h6l44g8mkcaa0ribw-vulkan-loader-1.3.296.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3336f1n8bj16f9pypnxmkjang2w8vcah-wayland-1.23.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xybcj4lrgqqyc4fdvc27cx79109pl79c-nss-3.101.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s6f3ik5fs4mcal0hrpm231h0njspsm12-libfido2-1.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/adymqivyn5f261v88wwi3myn3kc4wx7h-libusb-1.0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/i01if3wbl3s0pj5ihgmlfhakpxnjiymb-lvm2-2.03.27-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/x0fhf03s4yprml8a0m3yzpxsq11anar8-xkeyboard-config-2.43' from 'https://cache.nixos.org'...
copying path '/nix/store/911xmh6my7fr4l1ay4dh2v4yhnys55hk-curl-8.10.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/d4n6v15i5sl6yxr4qkcw0dq3nmb85kb8-gnutls-3.8.6' from 'https://cache.nixos.org'...
copying path '/nix/store/qc9br1py75yc2v5nfgkhn0ks5zcx544r-krb5-1.21.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1dgk5dl7gd0qii91l0hv7amdzhqj8fcv-xz-5.6.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jvzdx09kv9ra83i7vl00g7fa8qh4y33b-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ipqijizc7rqsxifxc6ky16hr5l0hpls2-glib-2.82.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r97qr0giscd7576l0177inhrvj9xw00v-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/vrybm161z01kr4by0znygadpxznv07bh-tpm2-tss-4.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/wkqaqjbf8dyz056qkqynx49cf7jbs55c-util-linux-minimal-2.39.4-mount' from 'https://cache.nixos.org'...
copying path '/nix/store/85jfmy6p9wl0rhsfmy6fr46jzplwmgx1-util-linux-minimal-2.39.4-swap' from 'https://cache.nixos.org'...
copying path '/nix/store/kq6bm8p3cv8r14bk481k17m8zq118mhj-cryptsetup-2.7.5' from 'https://cache.nixos.org'...
copying path '/nix/store/rhrin3nq4iy3rjh9f6w5498k8zsj745z-libtiff-4.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0kqp06736p09xl43vf7y9br68pw0ckb2-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/20fswr78ls9xs99fdj6zs3a90w26riq7-curl-8.10.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fqd2pjar09wpad84nnngh2rwfzpz7k0x-systemd-minimal-256.7' from 'https://cache.nixos.org'...
copying path '/nix/store/yycd9vr1vfrwd032sfysw0x3pwpibc6d-libmicrohttpd-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/plc649w1wgw59ag1x20j5xacf32li398-libxkbcommon-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jradwdf23pxjwx4vvzypsd0b7rnz5lmh-electron-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ydh8c59mzliwy6pvjbrmzvgirryn96qh-cairo-1.18.2' from 'https://cache.nixos.org'...
copying path '/nix/store/sm3dq2zlf5p8shf4xir4hdpl9fgwy2yv-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/c9mqjbsqydk8g6r29l3bgncbnrxmrxbg-desktop-file-utils-0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/fhyych2v4y5p9pm13rwqcayf19gzdkcj-gdk-pixbuf-2.42.12' from 'https://cache.nixos.org'...
copying path '/nix/store/1aarnpr08jzcilrkwawdpr40xyfn7cj1-glib-2.82.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rkwmdzjgn1giq1rfgy38r54fynvh56gp-harfbuzz-9.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4fkcizmy5ra9x42vncnnaw9lb5aiiyhv-libsecret-0.21.4' from 'https://cache.nixos.org'...
copying path '/nix/store/6afvraa2w72n2dam56gkp0aw7s1chq5k-json-glib-1.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/067l2v7p6fp8dh7gi6zjszkvgwpdjm20-libsoup-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a2md0q3b9gxvm3fpwlga0387f28gmhcl-shared-mime-info-2.4' from 'https://cache.nixos.org'...
building '/nix/store/y27bhc0pbilj9xadabbzqm4n2s39mj84-VSCode_1.95.2_linux-x64.tar.gz.drv'...
copying path '/nix/store/7bvzsk07az1d9hnpy9d5cpvnizbzmdcd-systemd-256.7' from 'https://cache.nixos.org'...
building '/nix/store/crgqhinz6xhibrs9vgfr9kb4wk7akb93-code-url-handler.desktop.drv'...
building '/nix/store/0bjansrdnjlgilazpzfzcm5qmxhzhpxy-code.desktop.drv'...
copying path '/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.95.2/linux-x64/stable
copying path '/nix/store/8g6pprl9njx3dd15ky7s5z3sr7qffd51-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
/nix/store/wgy72km0sdvldnfv3jpmq6l1pmlsiwrv-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
running post-build-hook '/home/runner/work/_temp/cachix-daemon-XXXXXX5Q13N7/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
100   163  100   163    0     0   1237      0 --:--:-- --:--:-- --:--:--  1244
/nix/store/zkhqpspvl9jhqlm7q3vfgyvv1b97m5s5-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/0fg6i30w8brzbksvivvp8wqawxvzfjqm-gobject-introspection-1.82.0' from 'https://cache.nixos.org'...
running post-build-hook '/home/runner/work/_temp/cachix-daemon-XXXXXX5Q13N7/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
copying path '/nix/store/10k33rnk8606ig3wbw0pbry0r12pcnv9-pango-1.54.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sv5fvv7pimim1z48yyy4fs0amr93qg4q-harfbuzz-9.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mpwzncl2rnvybrlcn1m6f3ixs08kj2rm-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/cv4g9nqisvl8vv9hfwlgaw76p2159zpx-librsvg-2.58.3' from 'https://cache.nixos.org'...
copying path '/nix/store/kd79d69bpr1fjz1hhf3sc7mhwx230rm6-pango-1.54.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/56888ikq130wkwzg8jdm40r3787ysqgd-cairo-1.18.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ck2v916hll6rvqzsb5s7sxzamzhk83np-libsecret-0.21.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wmbg435clgdlqn4rrn8h5f4jhmhbk24f-gdk-pixbuf-2.42.12-dev' from 'https://cache.nixos.org'...
100  141M  100  141M    0     0   182M      0 --:--:-- --:--:-- --:--:--  182M
running post-build-hook '/home/runner/work/_temp/cachix-daemon-XXXXXX5Q13N7/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
copying path '/nix/store/774vgpw939f69xb47f2wz31j6di094bp-pango-1.54.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ii86djqx6kb39qqhzsbwd5hmqf276xzz-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/gc4s51ksbm026n2wcb68i1myk333zwdr-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/qy7rfm4gzga4r12s9l08g7b9ca8r3n8a-systemd-256.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3jpjspgw046agqz55fkppx8jgx7m6pxg-at-spi2-core-2.54.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dzadpismx1a9mn895fcswdl9m683dfg4-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ivbsicn5yzqqhvr64x9d88l8dz4m6n76-cups-2.4.11-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/km7s77k66rh16wlr2azsrklg8lvmsczm-tinysparql-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qrwgj7jhyazhs1kgr61y9k48v4dljxjb-librsvg-2.58.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/59knjxjaqd279yp8z8miw2kis2szql9n-at-spi2-core-2.54.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11' from 'https://cache.nixos.org'...
copying path '/nix/store/3xs715zn5mm3isblz1qxa78zwnlhhjgx-gtk+3-3.24.43' from 'https://cache.nixos.org'...
copying path '/nix/store/gpk9rnndipq776hbk49jv8933axi9qm9-cups-2.4.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/slm7mb2626vbl9qwq9cgp1ix6szcyqvw-gtk+3-3.24.43-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lcch1h457ppswjiidlfxfs7z91nnziqw-wrap-gapps-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/v82vp13jf8lxaljmlar0qpl2z9pfsypi-mesa-24.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/jblzyd8dzz5vwmw6z3p6bzkxxkwffayf-mesa-24.2.5-dev' from 'https://cache.nixos.org'...
building '/nix/store/hgs9klfp6lj6vsmca2gxjgf1yy11qz9z-vscode-1.95.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/wl56i5gi2vigp7asgkfb2yr3k9adcrxj-VSCode_1.95.2_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1730980362 of file VSCode-linux-x64/resources/app/node_modules.asar
Running phase: patchPhase
substituteStream() in derivation vscode-1.95.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'resources/app/node_modules/@vscode/sudo-prompt/index.js')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Copying '/nix/store/zkhqpspvl9jhqlm7q3vfgyvv1b97m5s5-code.desktop/share/applications/code.desktop' into '/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/share/applications'
Copying '/nix/store/wgy72km0sdvldnfv3jpmq6l1pmlsiwrv-code-url-handler.desktop/share/applications/code-url-handler.desktop' into '/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/share/applications'
Running phase: glibPreFixupPhase
Running phase: glibPreFixupPhase
Running phase: glibPreFixupPhase
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
Wrapping program '/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/libGLESv2.so
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/code
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/libvulkan.so.1
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@vscode/deviceid/build/Release/windows.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/chrome-sandbox
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/bin/code-tunnel
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/libEGL.so
shrinking /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/libffmpeg.so
checking for references to /build/ in /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2...
patching script interpreter paths in /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/sh"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/jschardet/scripts/show-size-changes.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/jschardet/scripts/run-workflow.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/sh"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/sh"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/sh"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/sh"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/sh"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/sh"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/sh"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/sh"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash"
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/v1hi7wr01snfk7asm9ns6shx4z0a1801-unzip-6.0/lib'),
          PosixPath('/nix/store/i4yb369vfw5m353hbwq0a1g1kr2n5bpl-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/1g6vsyrgkq9a4x9s1kxnhn6mqskia34s-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/spa9vzcw99a2ck7hps1m1c241bzfvjbs-python3.12-pyelftools-0.31/lib'),
          PosixPath('/nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/lib'),
          PosixPath('/nix/store/cf0flv60jrp9p4cpbzl59zm0b77zsgnd-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/jradwdf23pxjwx4vvzypsd0b7rnz5lmh-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/2ipifyy7fsml9h90v85xkpk6wmf6hsrk-copy-desktop-items-hook/lib'),
          PosixPath('/nix/store/lcch1h457ppswjiidlfxfs7z91nnziqw-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/h6nfn9199lssr5f15dgjjgaw7ai60jz8-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/fxapb0kr84gjcc71kr3i5ik9h52xkya5-die-hook/lib'),
          PosixPath('/nix/store/slm7mb2626vbl9qwq9cgp1ix6szcyqvw-gtk+3-3.24.43-dev/lib'),
          PosixPath('/nix/store/59knjxjaqd279yp8z8miw2kis2szql9n-at-spi2-core-2.54.0-dev/lib'),
          PosixPath('/nix/store/dzadpismx1a9mn895fcswdl9m683dfg4-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/vl8sjsq5mkb9vgwy75divdjv4yf9fidf-expat-2.6.3-dev/lib'),
          PosixPath('/nix/store/cnmw0v80xbp4ldc79an5kb2p8a3ia6k5-expat-2.6.3/lib'),
          PosixPath('/nix/store/mpwzncl2rnvybrlcn1m6f3ixs08kj2rm-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/ii86djqx6kb39qqhzsbwd5hmqf276xzz-dbus-1.14.10/lib'),
          PosixPath('/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/lib'),
          PosixPath('/nix/store/cir85maag3aj3sddq35y59m0wmcr50wk-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/ncjma3lhr1sf6mqaczl9mfhjmp6ix58w-zlib-1.3.1/lib'),
          PosixPath('/nix/store/rhl22j48423aazmhjkwndpr1syzq5l46-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/0qiyy7llb8ldillvlvjz1pyawhs5cvpk-libffi-3.4.6/lib'),
          PosixPath('/nix/store/rv0w5c2wp24a2s7yfhqqk7w23k2j90kx-gettext-0.21.1/lib'),
          PosixPath('/nix/store/iap3ggsrjhgwn2p2n5y6qdv1r4m43gzq-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/1aarnpr08jzcilrkwawdpr40xyfn7cj1-glib-2.82.1-bin/lib'),
          PosixPath('/nix/store/ipqijizc7rqsxifxc6ky16hr5l0hpls2-glib-2.82.1/lib'),
          PosixPath('/nix/store/3jpjspgw046agqz55fkppx8jgx7m6pxg-at-spi2-core-2.54.0/lib'),
          PosixPath('/nix/store/56888ikq130wkwzg8jdm40r3787ysqgd-cairo-1.18.2-dev/lib'),
          PosixPath('/nix/store/6k3dxq8hhb5l278n6icl79njcgykjcy5-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/l1shggh8syl6kra49whf8mpjhhd73360-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/z941y5ja7n937hw7y9m35ywq58812c0i-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/0kxxaix9l5dbih90491mv96zajsac57q-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/6amvjdayglsifq4lb2lrj4q5gwf4dicd-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/w6qhkwgdiwd0krzafw26wrn1f6m8xz13-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/q4hiqvr973mpf0g4jpqg8xa5r8p8qa18-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/226wphs248dr5jyajl7a792dcrmd10pv-brotli-1.1.0/lib'),
          PosixPath('/nix/store/w4fjaz34v3w4wipnh3inbdpzss43cx59-libpng-apng-1.6.43-dev/lib'),
          PosixPath('/nix/store/d497qsaaabx4nqchkrrzvaimad6mp22l-libpng-apng-1.6.43/lib'),
          PosixPath('/nix/store/pg8kdhlacrhv0nsfpx91x9f56gaxqqvv-freetype-2.13.3/lib'),
          PosixPath('/nix/store/acfzgv5979c3lmhxa95gi6qfmqw1z1m1-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/znz0rdiqy03vx45mhayrxfhq2winhd9m-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/5si486bhpwp5zpvkbs1fwfzd3wzx2nf7-pixman-0.43.4/lib'),
          PosixPath('/nix/store/sv0aaycvf23n7yynvfaisb77srbbyvww-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/dx8n1ab4h1gvzn17kpbyizgjr8hnsmf1-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/2r9mscvzk9vfa3whzfzhlk20hbi243ws-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/7ch80860hzh4hk2xlni7aikdv4nx5jjl-libXau-1.0.11/lib'),
          PosixPath('/nix/store/d7fhpn9bhzcn521clna2wffmq3ww21zs-libXext-1.3.6/lib'),
          PosixPath('/nix/store/akzcx4v9z316h8ddbzflysryw3lrpyzl-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/xrjakm88sn8q139d5m5jknf7yhyavb53-libX11-1.8.10-dev/lib'),
          PosixPath('/nix/store/l77hg7iaih1i81fqb3lypq2zci229gmy-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/425hrsfq6nxy7mdwd09v9r439vf3qhkk-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10/lib'),
          PosixPath('/nix/store/rindram6f9gwanvazd2x543gis4yzqks-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/ydh8c59mzliwy6pvjbrmzvgirryn96qh-cairo-1.18.2/lib'),
          PosixPath('/nix/store/xyjm13v0f03brnl96mn9kdl4yc1jxpq4-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/gqjxnid611hzc9lr36l1p7aywavz1ccs-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/wmbg435clgdlqn4rrn8h5f4jhmhbk24f-gdk-pixbuf-2.42.12-dev/lib'),
          PosixPath('/nix/store/rhrin3nq4iy3rjh9f6w5498k8zsj745z-libtiff-4.7.0-dev/lib'),
          PosixPath('/nix/store/m8wfhgwjzi8kw3kcbwr241kp1k1nn8jb-libdeflate-1.22/lib'),
          PosixPath('/nix/store/gdccq1dnaqibc14v8dhj09mpimbpsr3q-libjpeg-turbo-3.0.3-dev/lib'),
          PosixPath('/nix/store/kz4p6wrz5q8xc56f39wmh9w4pzfac8w7-libjpeg-turbo-3.0.3-bin/lib'),
          PosixPath('/nix/store/d73s0l3nbc9bpl4c8cg9j12bak5n2d5f-libjpeg-turbo-3.0.3/lib'),
          PosixPath('/nix/store/nhgd3jrrkcy9fssnhjc04w56phcw7md1-libwebp-1.4.0/lib'),
          PosixPath('/nix/store/1dgk5dl7gd0qii91l0hv7amdzhqj8fcv-xz-5.6.3-dev/lib'),
          PosixPath('/nix/store/g0ih6cb93dm4n18bah982gsmayah3amy-xz-5.6.3-bin/lib'),
          PosixPath('/nix/store/wp5xd6g6v3mafvdh2185v19diqqf0cm2-xz-5.6.3/lib'),
          PosixPath('/nix/store/h9185p3s0q345sd8m2vsgbhij7n74iif-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/ah32d19s3nfffv8hr7br48wj4q3r79d0-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/5hg6h4zjxc3ax7j4ywn6ksd509yl4pmd-zstd-1.5.6/lib'),
          PosixPath('/nix/store/8nga6faa90nv0ay2v0y4lvwnh7jg5dlw-libtiff-4.7.0-bin/lib'),
          PosixPath('/nix/store/b9mvbvsns7zk6kssxq2891cjqybvghis-libtiff-4.7.0/lib'),
          PosixPath('/nix/store/fhyych2v4y5p9pm13rwqcayf19gzdkcj-gdk-pixbuf-2.42.12/lib'),
          PosixPath('/nix/store/h42324qxqnmmmpjg3skvvmllr1l75cma-gsettings-desktop-schemas-47.1/lib'),
          PosixPath('/nix/store/89bdpbiximchmyg11hz1g2vy367fznxg-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/ww7q95lqp62aa4d4ss2g5mblzagqz4c4-libICE-1.1.1/lib'),
          PosixPath('/nix/store/0kqp06736p09xl43vf7y9br68pw0ckb2-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/r97qr0giscd7576l0177inhrvj9xw00v-libSM-1.2.4/lib'),
          PosixPath('/nix/store/0hqmx97nqc92nyq2zg4ana7lhlpwp74w-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/i0bm1dmc1s9bkxgnlk4jdrq0ipdsjh27-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/bfwz47kg4390y51lmb8qz7jslydgmh6v-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/a69yaz4q41r1gfyn52qdh7fkg365rvjg-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/yljb6ycq6f9pd7i3z7pynjzmhqgi0l2p-libXcursor-1.2.2-dev/lib'),
          PosixPath('/nix/store/2ia53llilwlvpry9x3007zdmz5ia5iww-libXcursor-1.2.2/lib'),
          PosixPath('/nix/store/aq67say4l1adhv1ynfrc9hdvmd59qyfd-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/7231mal40h9k1w8fhiklqp1lgrgv02af-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/gjkq07qj8rhzqb8qvhxds0nxi8ff3pri-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/q3ps359c38plpb3qafn7dw3sjyizi17k-libXi-1.8.2/lib'),
          PosixPath('/nix/store/bnlyrw11ayxqcawiwc5fhd40ibzrp6k9-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/wzgb4pfxzr05qsc8f10bqvvldcd1q6sv-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/774vgpw939f69xb47f2wz31j6di094bp-pango-1.54.0-dev/lib'),
          PosixPath('/nix/store/sv5fvv7pimim1z48yyy4fs0amr93qg4q-harfbuzz-9.0.0-dev/lib'),
          PosixPath('/nix/store/8rnglxqis2dp82571wxp8ahbbn0xclj0-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/yawjs3s2g7wf3w76ps9qrfgmw28zdlzx-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/rkwmdzjgn1giq1rfgy38r54fynvh56gp-harfbuzz-9.0.0/lib'),
          PosixPath('/nix/store/7ryf8l3cwy6y6xq3156wz8zmmzikc7x8-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/ll28hcgl9ry7wwjmfkc0734hbnl3jxwg-libXft-2.3.8/lib'),
          PosixPath('/nix/store/kd79d69bpr1fjz1hhf3sc7mhwx230rm6-pango-1.54.0-bin/lib'),
          PosixPath('/nix/store/10k33rnk8606ig3wbw0pbry0r12pcnv9-pango-1.54.0/lib'),
          PosixPath('/nix/store/hbg7illckfcpcav62gafgcdibjpjyqfm-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/hinb0m8if8ic0dgm4h6dr2x3yk1f0qcr-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/3336f1n8bj16f9pypnxmkjang2w8vcah-wayland-1.23.1-dev/lib'),
          PosixPath('/nix/store/4ww21zy3041wchq1np9bca78r866sw6y-wayland-1.23.1/lib'),
          PosixPath('/nix/store/75q7iq9n3g67lczrl3jnrm7j0ay7nwgy-wayland-protocols-1.38/lib'),
          PosixPath('/nix/store/9509n53fm8c1z4dcn1ijyq93zk4a9g13-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/sy77qk9s7z161if1q2jppxikvcyn3lhv-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/gpk9rnndipq776hbk49jv8933axi9qm9-cups-2.4.11-dev/lib'),
          PosixPath('/nix/store/g5pla62i42xr0pk1qlab06qnalriw6wh-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/avd3viplh1hsz0xcvi86wcfqxycrv2wd-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/ivbsicn5yzqqhvr64x9d88l8dz4m6n76-cups-2.4.11-lib/lib'),
          PosixPath('/nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11/lib'),
          PosixPath('/nix/store/3xs715zn5mm3isblz1qxa78zwnlhhjgx-gtk+3-3.24.43/lib'),
          PosixPath('/nix/store/qrwgj7jhyazhs1kgr61y9k48v4dljxjb-librsvg-2.58.3-dev/lib'),
          PosixPath('/nix/store/cv4g9nqisvl8vv9hfwlgaw76p2159zpx-librsvg-2.58.3/lib'),
          PosixPath('/nix/store/r9gxdanbg938b9vimis7akyawkyb0yax-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/7hsml574k621n842nwnl8qhix3i2q6mv-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/12lvf0c7xric9cny7slvf9cmhypl1p67-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh/lib'),
          PosixPath('/nix/store/hgw57m0jh2w10jsv8x86ng267pm5sla8-gcc-wrapper-13.3.0/lib'),
          PosixPath('/nix/store/l13l2ipc1xn5npjrw511y0yfh4ghinmf-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/sm3dq2zlf5p8shf4xir4hdpl9fgwy2yv-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/ck2v916hll6rvqzsb5s7sxzamzhk83np-libsecret-0.21.4-dev/lib'),
          PosixPath('/nix/store/4fkcizmy5ra9x42vncnnaw9lb5aiiyhv-libsecret-0.21.4/lib'),
          PosixPath('/nix/store/p34q705a3mk6rihi9lg3l7m8fr9qb0bv-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/a8fzh4d4pf1i5vmfs85r9bzjlfqdcbvz-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/26vd1gcyvprda5fgizk7pix1kcgqldh5-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/j39v3sgsy19h2x1kp2a6kn8wkyrzsiql-alsa-lib-1.2.12-dev/lib'),
          PosixPath('/nix/store/kglz9jdh55p7ygd6c2253qjchrkv3zy3-alsa-lib-1.2.12/lib'),
          PosixPath('/nix/store/3qsh70qa9mg8a5d7nngqv5608fxg654y-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/nns4azjdb9ly7c4mjd5bhnj9zbr03fr0-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/s2xcsy5qy1k1bhx856nrbha69k171pxl-krb5-1.21.3/lib'),
          PosixPath('/nix/store/jblzyd8dzz5vwmw6z3p6bzkxxkwffayf-mesa-24.2.5-dev/lib'),
          PosixPath('/nix/store/lp2mk0k2qx41y2hln8vdbi003i434vr3-libdrm-2.4.123-dev/lib'),
          PosixPath('/nix/store/lb3rz65fx62a6yh5s34x9f1yg4wr7p6l-libdrm-2.4.123-bin/lib'),
          PosixPath('/nix/store/sbm8cmk0i6xz6af63cgmhqr26gfdcjgq-libdrm-2.4.123/lib'),
          PosixPath('/nix/store/v82vp13jf8lxaljmlar0qpl2z9pfsypi-mesa-24.2.5/lib'),
          PosixPath('/nix/store/xybcj4lrgqqyc4fdvc27cx79109pl79c-nss-3.101.2-dev/lib'),
          PosixPath('/nix/store/afs8wdmf4jflmrxgp41hhvf0pfrfg62l-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/y23cagpycbm8g1bdb7chvin3ykibixc3-nspr-4.35/lib'),
          PosixPath('/nix/store/m2916xwh1lw9m8v21r1p12ydqhx3hsn8-nss-3.101.2/lib'),
          PosixPath('/nix/store/qy7rfm4gzga4r12s9l08g7b9ca8r3n8a-systemd-256.7-dev/lib'),
          PosixPath('/nix/store/7bvzsk07az1d9hnpy9d5cpvnizbzmdcd-systemd-256.7/lib'),
          PosixPath('/nix/store/8kl88hkp4sm41sf9h86s5s5wcl3f0ryi-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/vaschdvqmhjm82n6aachdhwksxizqbsf-libxkbfile-1.1.3/lib'),
          PosixPath('/nix/store/v1hi7wr01snfk7asm9ns6shx4z0a1801-unzip-6.0/lib'),
          PosixPath('/nix/store/i4yb369vfw5m353hbwq0a1g1kr2n5bpl-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/1g6vsyrgkq9a4x9s1kxnhn6mqskia34s-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/spa9vzcw99a2ck7hps1m1c241bzfvjbs-python3.12-pyelftools-0.31/lib'),
          PosixPath('/nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/lib'),
          PosixPath('/nix/store/cf0flv60jrp9p4cpbzl59zm0b77zsgnd-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/jradwdf23pxjwx4vvzypsd0b7rnz5lmh-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/2ipifyy7fsml9h90v85xkpk6wmf6hsrk-copy-desktop-items-hook/lib'),
          PosixPath('/nix/store/lcch1h457ppswjiidlfxfs7z91nnziqw-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/h6nfn9199lssr5f15dgjjgaw7ai60jz8-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/fxapb0kr84gjcc71kr3i5ik9h52xkya5-die-hook/lib'),
          PosixPath('/nix/store/slm7mb2626vbl9qwq9cgp1ix6szcyqvw-gtk+3-3.24.43-dev/lib'),
          PosixPath('/nix/store/59knjxjaqd279yp8z8miw2kis2szql9n-at-spi2-core-2.54.0-dev/lib'),
          PosixPath('/nix/store/dzadpismx1a9mn895fcswdl9m683dfg4-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/vl8sjsq5mkb9vgwy75divdjv4yf9fidf-expat-2.6.3-dev/lib'),
          PosixPath('/nix/store/cnmw0v80xbp4ldc79an5kb2p8a3ia6k5-expat-2.6.3/lib'),
          PosixPath('/nix/store/mpwzncl2rnvybrlcn1m6f3ixs08kj2rm-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/ii86djqx6kb39qqhzsbwd5hmqf276xzz-dbus-1.14.10/lib'),
          PosixPath('/nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/lib'),
          PosixPath('/nix/store/cir85maag3aj3sddq35y59m0wmcr50wk-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/ncjma3lhr1sf6mqaczl9mfhjmp6ix58w-zlib-1.3.1/lib'),
          PosixPath('/nix/store/rhl22j48423aazmhjkwndpr1syzq5l46-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/0qiyy7llb8ldillvlvjz1pyawhs5cvpk-libffi-3.4.6/lib'),
          PosixPath('/nix/store/rv0w5c2wp24a2s7yfhqqk7w23k2j90kx-gettext-0.21.1/lib'),
          PosixPath('/nix/store/iap3ggsrjhgwn2p2n5y6qdv1r4m43gzq-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/1aarnpr08jzcilrkwawdpr40xyfn7cj1-glib-2.82.1-bin/lib'),
          PosixPath('/nix/store/ipqijizc7rqsxifxc6ky16hr5l0hpls2-glib-2.82.1/lib'),
          PosixPath('/nix/store/3jpjspgw046agqz55fkppx8jgx7m6pxg-at-spi2-core-2.54.0/lib'),
          PosixPath('/nix/store/56888ikq130wkwzg8jdm40r3787ysqgd-cairo-1.18.2-dev/lib'),
          PosixPath('/nix/store/6k3dxq8hhb5l278n6icl79njcgykjcy5-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/l1shggh8syl6kra49whf8mpjhhd73360-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/z941y5ja7n937hw7y9m35ywq58812c0i-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/0kxxaix9l5dbih90491mv96zajsac57q-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/6amvjdayglsifq4lb2lrj4q5gwf4dicd-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/w6qhkwgdiwd0krzafw26wrn1f6m8xz13-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/q4hiqvr973mpf0g4jpqg8xa5r8p8qa18-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/226wphs248dr5jyajl7a792dcrmd10pv-brotli-1.1.0/lib'),
          PosixPath('/nix/store/w4fjaz34v3w4wipnh3inbdpzss43cx59-libpng-apng-1.6.43-dev/lib'),
          PosixPath('/nix/store/d497qsaaabx4nqchkrrzvaimad6mp22l-libpng-apng-1.6.43/lib'),
          PosixPath('/nix/store/pg8kdhlacrhv0nsfpx91x9f56gaxqqvv-freetype-2.13.3/lib'),
          PosixPath('/nix/store/acfzgv5979c3lmhxa95gi6qfmqw1z1m1-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/znz0rdiqy03vx45mhayrxfhq2winhd9m-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/5si486bhpwp5zpvkbs1fwfzd3wzx2nf7-pixman-0.43.4/lib'),
          PosixPath('/nix/store/sv0aaycvf23n7yynvfaisb77srbbyvww-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/dx8n1ab4h1gvzn17kpbyizgjr8hnsmf1-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/2r9mscvzk9vfa3whzfzhlk20hbi243ws-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/7ch80860hzh4hk2xlni7aikdv4nx5jjl-libXau-1.0.11/lib'),
          PosixPath('/nix/store/d7fhpn9bhzcn521clna2wffmq3ww21zs-libXext-1.3.6/lib'),
          PosixPath('/nix/store/akzcx4v9z316h8ddbzflysryw3lrpyzl-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/xrjakm88sn8q139d5m5jknf7yhyavb53-libX11-1.8.10-dev/lib'),
          PosixPath('/nix/store/l77hg7iaih1i81fqb3lypq2zci229gmy-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/425hrsfq6nxy7mdwd09v9r439vf3qhkk-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10/lib'),
          PosixPath('/nix/store/rindram6f9gwanvazd2x543gis4yzqks-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/ydh8c59mzliwy6pvjbrmzvgirryn96qh-cairo-1.18.2/lib'),
          PosixPath('/nix/store/xyjm13v0f03brnl96mn9kdl4yc1jxpq4-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/gqjxnid611hzc9lr36l1p7aywavz1ccs-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/wmbg435clgdlqn4rrn8h5f4jhmhbk24f-gdk-pixbuf-2.42.12-dev/lib'),
          PosixPath('/nix/store/rhrin3nq4iy3rjh9f6w5498k8zsj745z-libtiff-4.7.0-dev/lib'),
          PosixPath('/nix/store/m8wfhgwjzi8kw3kcbwr241kp1k1nn8jb-libdeflate-1.22/lib'),
          PosixPath('/nix/store/gdccq1dnaqibc14v8dhj09mpimbpsr3q-libjpeg-turbo-3.0.3-dev/lib'),
          PosixPath('/nix/store/kz4p6wrz5q8xc56f39wmh9w4pzfac8w7-libjpeg-turbo-3.0.3-bin/lib'),
          PosixPath('/nix/store/d73s0l3nbc9bpl4c8cg9j12bak5n2d5f-libjpeg-turbo-3.0.3/lib'),
          PosixPath('/nix/store/nhgd3jrrkcy9fssnhjc04w56phcw7md1-libwebp-1.4.0/lib'),
          PosixPath('/nix/store/1dgk5dl7gd0qii91l0hv7amdzhqj8fcv-xz-5.6.3-dev/lib'),
          PosixPath('/nix/store/g0ih6cb93dm4n18bah982gsmayah3amy-xz-5.6.3-bin/lib'),
          PosixPath('/nix/store/wp5xd6g6v3mafvdh2185v19diqqf0cm2-xz-5.6.3/lib'),
          PosixPath('/nix/store/h9185p3s0q345sd8m2vsgbhij7n74iif-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/ah32d19s3nfffv8hr7br48wj4q3r79d0-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/5hg6h4zjxc3ax7j4ywn6ksd509yl4pmd-zstd-1.5.6/lib'),
          PosixPath('/nix/store/8nga6faa90nv0ay2v0y4lvwnh7jg5dlw-libtiff-4.7.0-bin/lib'),
          PosixPath('/nix/store/b9mvbvsns7zk6kssxq2891cjqybvghis-libtiff-4.7.0/lib'),
          PosixPath('/nix/store/fhyych2v4y5p9pm13rwqcayf19gzdkcj-gdk-pixbuf-2.42.12/lib'),
          PosixPath('/nix/store/h42324qxqnmmmpjg3skvvmllr1l75cma-gsettings-desktop-schemas-47.1/lib'),
          PosixPath('/nix/store/89bdpbiximchmyg11hz1g2vy367fznxg-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/ww7q95lqp62aa4d4ss2g5mblzagqz4c4-libICE-1.1.1/lib'),
          PosixPath('/nix/store/0kqp06736p09xl43vf7y9br68pw0ckb2-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/r97qr0giscd7576l0177inhrvj9xw00v-libSM-1.2.4/lib'),
          PosixPath('/nix/store/0hqmx97nqc92nyq2zg4ana7lhlpwp74w-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/i0bm1dmc1s9bkxgnlk4jdrq0ipdsjh27-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/bfwz47kg4390y51lmb8qz7jslydgmh6v-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/a69yaz4q41r1gfyn52qdh7fkg365rvjg-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/yljb6ycq6f9pd7i3z7pynjzmhqgi0l2p-libXcursor-1.2.2-dev/lib'),
          PosixPath('/nix/store/2ia53llilwlvpry9x3007zdmz5ia5iww-libXcursor-1.2.2/lib'),
          PosixPath('/nix/store/aq67say4l1adhv1ynfrc9hdvmd59qyfd-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/7231mal40h9k1w8fhiklqp1lgrgv02af-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/gjkq07qj8rhzqb8qvhxds0nxi8ff3pri-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/q3ps359c38plpb3qafn7dw3sjyizi17k-libXi-1.8.2/lib'),
          PosixPath('/nix/store/bnlyrw11ayxqcawiwc5fhd40ibzrp6k9-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/wzgb4pfxzr05qsc8f10bqvvldcd1q6sv-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/774vgpw939f69xb47f2wz31j6di094bp-pango-1.54.0-dev/lib'),
          PosixPath('/nix/store/sv5fvv7pimim1z48yyy4fs0amr93qg4q-harfbuzz-9.0.0-dev/lib'),
          PosixPath('/nix/store/8rnglxqis2dp82571wxp8ahbbn0xclj0-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/yawjs3s2g7wf3w76ps9qrfgmw28zdlzx-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/rkwmdzjgn1giq1rfgy38r54fynvh56gp-harfbuzz-9.0.0/lib'),
          PosixPath('/nix/store/7ryf8l3cwy6y6xq3156wz8zmmzikc7x8-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/ll28hcgl9ry7wwjmfkc0734hbnl3jxwg-libXft-2.3.8/lib'),
          PosixPath('/nix/store/kd79d69bpr1fjz1hhf3sc7mhwx230rm6-pango-1.54.0-bin/lib'),
          PosixPath('/nix/store/10k33rnk8606ig3wbw0pbry0r12pcnv9-pango-1.54.0/lib'),
          PosixPath('/nix/store/hbg7illckfcpcav62gafgcdibjpjyqfm-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/hinb0m8if8ic0dgm4h6dr2x3yk1f0qcr-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/3336f1n8bj16f9pypnxmkjang2w8vcah-wayland-1.23.1-dev/lib'),
          PosixPath('/nix/store/4ww21zy3041wchq1np9bca78r866sw6y-wayland-1.23.1/lib'),
          PosixPath('/nix/store/75q7iq9n3g67lczrl3jnrm7j0ay7nwgy-wayland-protocols-1.38/lib'),
          PosixPath('/nix/store/9509n53fm8c1z4dcn1ijyq93zk4a9g13-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/sy77qk9s7z161if1q2jppxikvcyn3lhv-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/gpk9rnndipq776hbk49jv8933axi9qm9-cups-2.4.11-dev/lib'),
          PosixPath('/nix/store/g5pla62i42xr0pk1qlab06qnalriw6wh-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/avd3viplh1hsz0xcvi86wcfqxycrv2wd-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/ivbsicn5yzqqhvr64x9d88l8dz4m6n76-cups-2.4.11-lib/lib'),
          PosixPath('/nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11/lib'),
          PosixPath('/nix/store/3xs715zn5mm3isblz1qxa78zwnlhhjgx-gtk+3-3.24.43/lib'),
          PosixPath('/nix/store/qrwgj7jhyazhs1kgr61y9k48v4dljxjb-librsvg-2.58.3-dev/lib'),
          PosixPath('/nix/store/cv4g9nqisvl8vv9hfwlgaw76p2159zpx-librsvg-2.58.3/lib'),
          PosixPath('/nix/store/r9gxdanbg938b9vimis7akyawkyb0yax-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/7hsml574k621n842nwnl8qhix3i2q6mv-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/12lvf0c7xric9cny7slvf9cmhypl1p67-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh/lib'),
          PosixPath('/nix/store/hgw57m0jh2w10jsv8x86ng267pm5sla8-gcc-wrapper-13.3.0/lib'),
          PosixPath('/nix/store/l13l2ipc1xn5npjrw511y0yfh4ghinmf-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/sm3dq2zlf5p8shf4xir4hdpl9fgwy2yv-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/ck2v916hll6rvqzsb5s7sxzamzhk83np-libsecret-0.21.4-dev/lib'),
          PosixPath('/nix/store/4fkcizmy5ra9x42vncnnaw9lb5aiiyhv-libsecret-0.21.4/lib'),
          PosixPath('/nix/store/p34q705a3mk6rihi9lg3l7m8fr9qb0bv-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/a8fzh4d4pf1i5vmfs85r9bzjlfqdcbvz-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/26vd1gcyvprda5fgizk7pix1kcgqldh5-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/j39v3sgsy19h2x1kp2a6kn8wkyrzsiql-alsa-lib-1.2.12-dev/lib'),
          PosixPath('/nix/store/kglz9jdh55p7ygd6c2253qjchrkv3zy3-alsa-lib-1.2.12/lib'),
          PosixPath('/nix/store/3qsh70qa9mg8a5d7nngqv5608fxg654y-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/nns4azjdb9ly7c4mjd5bhnj9zbr03fr0-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/s2xcsy5qy1k1bhx856nrbha69k171pxl-krb5-1.21.3/lib'),
          PosixPath('/nix/store/jblzyd8dzz5vwmw6z3p6bzkxxkwffayf-mesa-24.2.5-dev/lib'),
          PosixPath('/nix/store/lp2mk0k2qx41y2hln8vdbi003i434vr3-libdrm-2.4.123-dev/lib'),
          PosixPath('/nix/store/lb3rz65fx62a6yh5s34x9f1yg4wr7p6l-libdrm-2.4.123-bin/lib'),
          PosixPath('/nix/store/sbm8cmk0i6xz6af63cgmhqr26gfdcjgq-libdrm-2.4.123/lib'),
          PosixPath('/nix/store/v82vp13jf8lxaljmlar0qpl2z9pfsypi-mesa-24.2.5/lib'),
          PosixPath('/nix/store/xybcj4lrgqqyc4fdvc27cx79109pl79c-nss-3.101.2-dev/lib'),
          PosixPath('/nix/store/afs8wdmf4jflmrxgp41hhvf0pfrfg62l-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/y23cagpycbm8g1bdb7chvin3ykibixc3-nspr-4.35/lib'),
          PosixPath('/nix/store/m2916xwh1lw9m8v21r1p12ydqhx3hsn8-nss-3.101.2/lib'),
          PosixPath('/nix/store/qy7rfm4gzga4r12s9l08g7b9ca8r3n8a-systemd-256.7-dev/lib'),
          PosixPath('/nix/store/7bvzsk07az1d9hnpy9d5cpvnizbzmdcd-systemd-256.7/lib'),
          PosixPath('/nix/store/8kl88hkp4sm41sf9h86s5s5wcl3f0ryi-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/vaschdvqmhjm82n6aachdhwksxizqbsf-libxkbfile-1.1.3/lib')],
 'paths': [PosixPath('/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/7bvzsk07az1d9hnpy9d5cpvnizbzmdcd-systemd-256.7/lib'),
                          PosixPath('/nix/store/znz0rdiqy03vx45mhayrxfhq2winhd9m-fontconfig-2.15.0-lib/lib'),
                          PosixPath('/nix/store/8g6pprl9njx3dd15ky7s5z3sr7qffd51-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/4ww21zy3041wchq1np9bca78r866sw6y-wayland-1.23.1/lib'),
                          PosixPath('/nix/store/4fkcizmy5ra9x42vncnnaw9lb5aiiyhv-libsecret-0.21.4/lib')]}
setting interpreter of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/7bvzsk07az1d9hnpy9d5cpvnizbzmdcd-systemd-256.7/lib:/nix/store/znz0rdiqy03vx45mhayrxfhq2winhd9m-fontconfig-2.15.0-lib/lib:/nix/store/8g6pprl9njx3dd15ky7s5z3sr7qffd51-libdbusmenu-glib-16.04.0/lib:/nix/store/4ww21zy3041wchq1np9bca78r866sw6y-wayland-1.23.1/lib:/nix/store/4fkcizmy5ra9x42vncnnaw9lb5aiiyhv-libsecret-0.21.4/lib:/nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10/lib
    libXext.so.6 -> found: /nix/store/d7fhpn9bhzcn521clna2wffmq3ww21zs-libXext-1.3.6/lib
    libxcb.so.1 -> found: /nix/store/425hrsfq6nxy7mdwd09v9r439vf3qhkk-libxcb-1.17.0/lib
    libdrm.so.2 -> found: /nix/store/sbm8cmk0i6xz6af63cgmhqr26gfdcjgq-libdrm-2.4.123/lib
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10/lib:/nix/store/d7fhpn9bhzcn521clna2wffmq3ww21zs-libXext-1.3.6/lib:/nix/store/425hrsfq6nxy7mdwd09v9r439vf3qhkk-libxcb-1.17.0/lib:/nix/store/sbm8cmk0i6xz6af63cgmhqr26gfdcjgq-libdrm-2.4.123/lib:/nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting interpreter of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/code
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/code
    libffmpeg.so -> found: /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode
    libglib-2.0.so.0 -> found: /nix/store/ipqijizc7rqsxifxc6ky16hr5l0hpls2-glib-2.82.1/lib
    libgobject-2.0.so.0 -> found: /nix/store/ipqijizc7rqsxifxc6ky16hr5l0hpls2-glib-2.82.1/lib
    libgio-2.0.so.0 -> found: /nix/store/ipqijizc7rqsxifxc6ky16hr5l0hpls2-glib-2.82.1/lib
    libnss3.so -> found: /nix/store/m2916xwh1lw9m8v21r1p12ydqhx3hsn8-nss-3.101.2/lib
    libnssutil3.so -> found: /nix/store/m2916xwh1lw9m8v21r1p12ydqhx3hsn8-nss-3.101.2/lib
    libsmime3.so -> found: /nix/store/m2916xwh1lw9m8v21r1p12ydqhx3hsn8-nss-3.101.2/lib
    libnspr4.so -> found: /nix/store/y23cagpycbm8g1bdb7chvin3ykibixc3-nspr-4.35/lib
    libdbus-1.so.3 -> found: /nix/store/mpwzncl2rnvybrlcn1m6f3ixs08kj2rm-dbus-1.14.10-lib/lib
    libatk-1.0.so.0 -> found: /nix/store/3jpjspgw046agqz55fkppx8jgx7m6pxg-at-spi2-core-2.54.0/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/3jpjspgw046agqz55fkppx8jgx7m6pxg-at-spi2-core-2.54.0/lib
    libdrm.so.2 -> found: /nix/store/sbm8cmk0i6xz6af63cgmhqr26gfdcjgq-libdrm-2.4.123/lib
    libgdk_pixbuf-2.0.so.0 -> found: /nix/store/fhyych2v4y5p9pm13rwqcayf19gzdkcj-gdk-pixbuf-2.42.12/lib
    libgtk-3.so.0 -> found: /nix/store/3xs715zn5mm3isblz1qxa78zwnlhhjgx-gtk+3-3.24.43/lib
    libpango-1.0.so.0 -> found: /nix/store/10k33rnk8606ig3wbw0pbry0r12pcnv9-pango-1.54.0/lib
    libcairo.so.2 -> found: /nix/store/ydh8c59mzliwy6pvjbrmzvgirryn96qh-cairo-1.18.2/lib
    libX11.so.6 -> found: /nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10/lib
    libXcomposite.so.1 -> found: /nix/store/a69yaz4q41r1gfyn52qdh7fkg365rvjg-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/7231mal40h9k1w8fhiklqp1lgrgv02af-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/d7fhpn9bhzcn521clna2wffmq3ww21zs-libXext-1.3.6/lib
    libXfixes.so.3 -> found: /nix/store/bfwz47kg4390y51lmb8qz7jslydgmh6v-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/wzgb4pfxzr05qsc8f10bqvvldcd1q6sv-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/v82vp13jf8lxaljmlar0qpl2z9pfsypi-mesa-24.2.5/lib
    libexpat.so.1 -> found: /nix/store/cnmw0v80xbp4ldc79an5kb2p8a3ia6k5-expat-2.6.3/lib
    libxcb.so.1 -> found: /nix/store/425hrsfq6nxy7mdwd09v9r439vf3qhkk-libxcb-1.17.0/lib
    libxkbcommon.so.0 -> found: /nix/store/plc649w1wgw59ag1x20j5xacf32li398-libxkbcommon-1.7.0/lib
    libasound.so.2 -> found: /nix/store/kglz9jdh55p7ygd6c2253qjchrkv3zy3-alsa-lib-1.2.12/lib
    libatspi.so.0 -> found: /nix/store/3jpjspgw046agqz55fkppx8jgx7m6pxg-at-spi2-core-2.54.0/lib
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/7bvzsk07az1d9hnpy9d5cpvnizbzmdcd-systemd-256.7/lib:/nix/store/znz0rdiqy03vx45mhayrxfhq2winhd9m-fontconfig-2.15.0-lib/lib:/nix/store/8g6pprl9njx3dd15ky7s5z3sr7qffd51-libdbusmenu-glib-16.04.0/lib:/nix/store/4ww21zy3041wchq1np9bca78r866sw6y-wayland-1.23.1/lib:/nix/store/4fkcizmy5ra9x42vncnnaw9lb5aiiyhv-libsecret-0.21.4/lib:/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode:/nix/store/ipqijizc7rqsxifxc6ky16hr5l0hpls2-glib-2.82.1/lib:/nix/store/m2916xwh1lw9m8v21r1p12ydqhx3hsn8-nss-3.101.2/lib:/nix/store/y23cagpycbm8g1bdb7chvin3ykibixc3-nspr-4.35/lib:/nix/store/mpwzncl2rnvybrlcn1m6f3ixs08kj2rm-dbus-1.14.10-lib/lib:/nix/store/3jpjspgw046agqz55fkppx8jgx7m6pxg-at-spi2-core-2.54.0/lib:/nix/store/sbm8cmk0i6xz6af63cgmhqr26gfdcjgq-libdrm-2.4.123/lib:/nix/store/fhyych2v4y5p9pm13rwqcayf19gzdkcj-gdk-pixbuf-2.42.12/lib:/nix/store/3xs715zn5mm3isblz1qxa78zwnlhhjgx-gtk+3-3.24.43/lib:/nix/store/10k33rnk8606ig3wbw0pbry0r12pcnv9-pango-1.54.0/lib:/nix/store/ydh8c59mzliwy6pvjbrmzvgirryn96qh-cairo-1.18.2/lib:/nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10/lib:/nix/store/a69yaz4q41r1gfyn52qdh7fkg365rvjg-libXcomposite-0.4.6/lib:/nix/store/7231mal40h9k1w8fhiklqp1lgrgv02af-libXdamage-1.1.6/lib:/nix/store/d7fhpn9bhzcn521clna2wffmq3ww21zs-libXext-1.3.6/lib:/nix/store/bfwz47kg4390y51lmb8qz7jslydgmh6v-libXfixes-6.0.1/lib:/nix/store/wzgb4pfxzr05qsc8f10bqvvldcd1q6sv-libXrandr-1.5.4/lib:/nix/store/v82vp13jf8lxaljmlar0qpl2z9pfsypi-mesa-24.2.5/lib:/nix/store/cnmw0v80xbp4ldc79an5kb2p8a3ia6k5-expat-2.6.3/lib:/nix/store/425hrsfq6nxy7mdwd09v9r439vf3qhkk-libxcb-1.17.0/lib:/nix/store/plc649w1wgw59ag1x20j5xacf32li398-libxkbcommon-1.7.0/lib:/nix/store/kglz9jdh55p7ygd6c2253qjchrkv3zy3-alsa-lib-1.2.12/lib:/nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting interpreter of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/7bvzsk07az1d9hnpy9d5cpvnizbzmdcd-systemd-256.7/lib:/nix/store/znz0rdiqy03vx45mhayrxfhq2winhd9m-fontconfig-2.15.0-lib/lib:/nix/store/8g6pprl9njx3dd15ky7s5z3sr7qffd51-libdbusmenu-glib-16.04.0/lib:/nix/store/4ww21zy3041wchq1np9bca78r866sw6y-wayland-1.23.1/lib:/nix/store/4fkcizmy5ra9x42vncnnaw9lb5aiiyhv-libsecret-0.21.4/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting interpreter of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/bin/code-tunnel
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/7bvzsk07az1d9hnpy9d5cpvnizbzmdcd-systemd-256.7/lib:/nix/store/znz0rdiqy03vx45mhayrxfhq2winhd9m-fontconfig-2.15.0-lib/lib:/nix/store/8g6pprl9njx3dd15ky7s5z3sr7qffd51-libdbusmenu-glib-16.04.0/lib:/nix/store/4ww21zy3041wchq1np9bca78r866sw6y-wayland-1.23.1/lib:/nix/store/4fkcizmy5ra9x42vncnnaw9lb5aiiyhv-libsecret-0.21.4/lib:/nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10/lib
    libxkbfile.so.1 -> found: /nix/store/vaschdvqmhjm82n6aachdhwksxizqbsf-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10/lib:/nix/store/vaschdvqmhjm82n6aachdhwksxizqbsf-libxkbfile-1.1.3/lib:/nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@vscode/deviceid/build/Release/windows.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting interpreter of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/ncjma3lhr1sf6mqaczl9mfhjmp6ix58w-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/s94fwp43xhzkvw8l8nqslskib99yifzi-gcc-13.3.0-lib/lib
setting RPATH to: /nix/store/7bvzsk07az1d9hnpy9d5cpvnizbzmdcd-systemd-256.7/lib:/nix/store/znz0rdiqy03vx45mhayrxfhq2winhd9m-fontconfig-2.15.0-lib/lib:/nix/store/8g6pprl9njx3dd15ky7s5z3sr7qffd51-libdbusmenu-glib-16.04.0/lib:/nix/store/4ww21zy3041wchq1np9bca78r866sw6y-wayland-1.23.1/lib:/nix/store/4fkcizmy5ra9x42vncnnaw9lb5aiiyhv-libsecret-0.21.4/lib:/nix/store/ncjma3lhr1sf6mqaczl9mfhjmp6ix58w-zlib-1.3.1/lib:/nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib:/nix/store/s94fwp43xhzkvw8l8nqslskib99yifzi-gcc-13.3.0-lib/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
searching for dependencies of /nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
setting RPATH to: /nix/store/c91k93z9yr1cpia2pf5dr226imglrkg5-gcc-13.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
running post-build-hook '/home/runner/work/_temp/cachix-daemon-XXXXXX5Q13N7/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
/nix/store/fya3nn0jaxq7y8klzzwpi0wwjmr7yk0y-vscode-1.95.2
```
