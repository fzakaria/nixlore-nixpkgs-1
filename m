From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.86.0 -> 1.86.1
Date: Fri, 09 Feb 2024 00:22:08 +0000
Message-ID: <287336.c1935136892@nixpkgs.nixlore.dev>
In-Reply-To: <287336@nixpkgs.nixlore.dev>
References: <287336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287336#issuecomment-1935136892
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/djn9zkq208amayb6zdgabalb30fx76w0-code-url-handler.desktop.drv
  /nix/store/mxa15s0j0sy1rk3p3ib04b6l1hb3b6rd-code.desktop.drv
  /nix/store/pinny24amzf1yybsy3q27r95n2p5v48b-VSCode_1.86.1_linux-x64.tar.gz.drv
  /nix/store/876m4zfc4fcx8jss1g1dcbmqmi97fncv-vscode-1.86.1.drv
these 213 paths will be fetched (102.60 MiB download, 567.84 MiB unpacked):
  /nix/store/0yv9vcyd32dbq8n7iawq0axf3d8w2afv-alsa-lib-1.2.9
  /nix/store/m3klsbmvpxnwjs1ibkqav9xvadibw1qr-alsa-lib-1.2.9-dev
  /nix/store/lzbpngif5v4vlr60kl1xnsfqmcr3h19b-alsa-topology-conf-1.2.5.1
  /nix/store/rfv7x49gdwcslfjx38dzn94rq5f29j7d-alsa-ucm-conf-1.2.10
  /nix/store/xx6yxvcrn7vfcb1w24f6ih44jg1j47d7-at-spi2-core-2.50.0
  /nix/store/nix58b61fdglpnmv6d6532v1rw21nccc-at-spi2-core-2.50.0-dev
  /nix/store/hrw00qvv644mff4rkkz0dk9vqfrw7529-audit-3.1.2
  /nix/store/znwn5ia2mc8cs3ilg8sy4p57vc4csc81-auto-patchelf-hook
  /nix/store/8f1slx3kmia840i7zn9m0v6kbnlb771a-avahi-0.8
  /nix/store/s7ngsaqykqaz422afsm89srg5sl7rbig-binutils-wrapper-2.40
  /nix/store/ihx7qgcs6vlnnpqrgimxaqx502nd9sc1-bzip2-1.0.8-dev
  /nix/store/06ddc8n7q9s8q4wwv7b4zdz6h7rdvc7m-cairo-1.18.0
  /nix/store/8f5lrfr07h88dqd45jlm4mjc2wh73mqy-cairo-1.18.0-dev
  /nix/store/zy1a52wy7id787bmlnkvfiifnr0dfl21-cracklib-2.9.11
  /nix/store/cx2j68xhy26is878nm1b64kypfp3vzx9-cryptsetup-2.6.1
  /nix/store/04m3pry82yz5jwrnpfkr62n99g30pz6v-cups-2.4.7
  /nix/store/vnfl6zv3axgy6dw6z9id8szi5nsjg8gj-cups-2.4.7-dev
  /nix/store/cbb42lxmq0la2kd4xksq03l20qyz6n1l-cups-2.4.7-lib
  /nix/store/1m59156114lvq360hmrxyyqyvglkr6q7-curl-8.5.0
  /nix/store/9q9202mncdhgjrgwb9rmymfmiblykcmf-curl-8.5.0-bin
  /nix/store/md6bngj19kgyvwxdmacsdyhaww63949m-curl-8.5.0-dev
  /nix/store/w0afxj8siias3r4ifj3gq08abpjmndni-curl-8.5.0-man
  /nix/store/ivaixhy2m3ff9f60xjj1w4fr3adv18yy-db-4.8.30
  /nix/store/vl5zykxl49zan3dkq8yhqfinyxg30lhh-dbus-1.14.10
  /nix/store/c69j333svfnf70jawx94v17zd9sw20ln-dbus-1.14.10-dev
  /nix/store/vw8rfrcf4rqc72a5z6lzy4sgn7p6c11z-dbus-1.14.10-lib
  /nix/store/mvn4dn334081g7vqx7514k86p2ppdb2w-dconf-0.40.0-lib
  /nix/store/73p9v3qr7l1h8vs8fi5ji36krrychkkj-dejavu-fonts-minimal-2.37
  /nix/store/3i80v397y1nsymbxgf66skv62mi1snbw-desktop-file-utils-0.27
  /nix/store/v0i3pgvjwrk3q5qbmpqpa2czr4rscg8g-die-hook
  /nix/store/dlsa0wx9qgbmk9qi67b7diplh3qyayzz-dns-root-data-2023-11-27
  /nix/store/j2pz7a52nydw5m7k08y0g3fpr693m2ax-electron-asar-3.2.4
  /nix/store/qnlgnpvh94xw2j3pm5f02iw102lx6llc-elfutils-0.190
  /nix/store/2fnkkw6xb08ks17xmb7r2k0y9m49186x-expand-response-params
  /nix/store/gmq2vvrj0a2h7jq9kjjdx33hz7v4z95w-expat-2.5.0-dev
  /nix/store/ik4ycwmxjjf5cil4mfvccb6ir1kmfih0-fontconfig-2.15.0
  /nix/store/bpsvz58sh1hbrvrjcyjnx6xvx0bd74a6-fontconfig-2.15.0-bin
  /nix/store/jd5508ddxb88pkx10wqml605j2qx9qi3-fontconfig-2.15.0-dev
  /nix/store/2l7n2j174m0r2w6g3fa3yhw959d8nsx1-fontconfig-2.15.0-lib
  /nix/store/a08037rgj7gam8qp1ma134n1pqbdfisa-freetype-2.13.2
  /nix/store/r8r0w1v8qrhgvj04mds3fsskx6li418i-freetype-2.13.2-dev
  /nix/store/wk0xs7ffq6wgnhnw324hpj9rw3wlc86x-fribidi-1.0.13
  /nix/store/7yhfdrpxw7p0hiab3vbd8qzkvf7wc0h6-fribidi-1.0.13-dev
  /nix/store/m2pf8icapdqgxwf57srb8yibjcfax0z7-gdk-pixbuf-2.42.10
  /nix/store/rvjfc1v7l7iy5crymw4ph6vnkz62dw7k-gdk-pixbuf-2.42.10-dev
  /nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3
  /nix/store/1qjvqh6yl4cdrw48xwj5yb16v22ps39d-glib-2.78.3-bin
  /nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev
  /nix/store/cbzzpbnwl9hw5v7jrglq60y1wjjngd8s-glibc-iconv-2.38
  /nix/store/b5r5rikbdpr6qs4wfm6dxz9dbrmyvps6-gmp-with-cxx-6.3.0
  /nix/store/gphz7xv0mfhfclkagns6zfwlvybplclv-gmp-with-cxx-6.3.0-dev
  /nix/store/nyp8zp0j7caac585qfmzsblhi16n0zpj-gnupg-2.4.3
  /nix/store/hy0l91gbmcmcrbrz49m7iip5w7pkwndi-gnutls-3.8.3
  /nix/store/pa7ij2x390jj5dihdfymqn2p8p588wl7-gobject-introspection-1.78.1
  /nix/store/2p1azsamsaksql5pgdpmlsr4b7pz50kx-graphite2-1.3.14
  /nix/store/k0znpxvjpivyr1m4r655g8xwsxr3pd9x-graphite2-1.3.14-dev
  /nix/store/bhmlwcgj8hm1d8mpninlf18hrd9xlyjv-gsettings-desktop-schemas-45.0
  /nix/store/vig95ag6w2aryc8j9ifcjyqrr7gshjwb-gtk+3-3.24.39
  /nix/store/rc1c7p95rshpm4cdr55wjjvimnbgx687-gtk+3-3.24.39-dev
  /nix/store/yigjjj9bfm0bdq3pcjqir1jvkg2wy5ai-harfbuzz-7.3.0
  /nix/store/wknhqjkkdyqr26kxg2bwxa8pys3i7fgi-harfbuzz-7.3.0-dev
  /nix/store/q95hpp4bi867ly6ri517jhm9d4pq6zfx-hwdata-0.378
  /nix/store/v3bkb7jmz1d4q2wf3zzd3r8d4y5bndp7-icu4c-73.2
  /nix/store/wm09bqgi15lqaraldx2jhb5k200381w8-icu4c-73.2-dev
  /nix/store/rlzj9kibq5shcl39b7iswrw45fnfsk4s-iptables-1.8.10
  /nix/store/z0x3imh0ggp7ql1n859907qqv9nv6h4l-iso-codes-4.15.0
  /nix/store/l57pkgjrp5lrcg3alf51bk0xha6c3iac-json-c-0.17
  /nix/store/z17ci1g62fm273f9w5xr80j98krnn378-json-glib-1.8.0
  /nix/store/g2k6pslg3dy4jn2hnz3aahsjvdbfyfgv-libGL-1.7.0
  /nix/store/3bqj2qk67b2b5wcrng8yavz3aqfhan99-libGL-1.7.0-dev
  /nix/store/ml5088zmkxzn4p6rf4fr9d8nyn28x5wl-libICE-1.1.1
  /nix/store/a0z4yqw98bcqrc23pcyw3xvmmwhqydii-libICE-1.1.1-dev
  /nix/store/mvazmbl7hsyha8g4pdd6f5dy6glx63ks-libSM-1.2.4
  /nix/store/26xhdfffrwq73s4fb134vg1f9x4l38bf-libSM-1.2.4-dev
  /nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7
  /nix/store/77gsvp9449ydvnz2j91dyvh8d58gdwg7-libX11-1.8.7-dev
  /nix/store/103xr0jh481fld77h4scanq9b7aszcc1-libXScrnSaver-1.2.4
  /nix/store/y83n31linby6r3j74qmrx07p4j3cvn3n-libXau-1.0.11
  /nix/store/mcgbrihx6mxv6ppgf5qnfcxk6j2179v0-libXau-1.0.11-dev
  /nix/store/swgqynjda7lnl8iivd821nymz9rwvwxz-libXcomposite-0.4.6
  /nix/store/5l8zhxmqkn94fl839chx287wwwypyqyn-libXcomposite-0.4.6-dev
  /nix/store/nk9kvh3f3krddzl6wr5szbg3ydpx8l90-libXcursor-1.2.1
  /nix/store/jyxfkrvcf9b5rlb0x2qp22sjw1yjnzjb-libXcursor-1.2.1-dev
  /nix/store/4prrpsx9brygmr7q7rcddb02ichk8454-libXdamage-1.1.6
  /nix/store/7vsr1idrmqzzfhcv4cr4km2qis2llfgh-libXdamage-1.1.6-dev
  /nix/store/2dk15lndgdakw0psnhlqcc20ar05iqj3-libXdmcp-1.1.4
  /nix/store/8a30syk0pipph0m1baz281as60q2d33m-libXext-1.3.5
  /nix/store/shkyhxd90rs8l9c7c7fvzxqhr6h353qs-libXext-1.3.5-dev
  /nix/store/91i5azhpqrbhggpkrh7z23plh47gg8qi-libXfixes-6.0.1
  /nix/store/2g5x8plq5gk8khg7l7hjyk58ljayh14r-libXfixes-6.0.1-dev
  /nix/store/cp95ds7d0aqx4acrffjmqhdb8dz4ns24-libXft-2.3.8
  /nix/store/5hgy54g27xh6j9ji1677qyyr205x82z5-libXft-2.3.8-dev
  /nix/store/0r4jvkv443slsbw4qw0nhfk7hmkprv51-libXi-1.8.1
  /nix/store/ikjksvw2fis8jgc6ry0mwi8fc36ahnh7-libXi-1.8.1-dev
  /nix/store/zdymy7h47laly6icl8scfg7nwjv7n3f6-libXinerama-1.1.5
  /nix/store/pgbk5amafy9csr8a3mmff3cnpc016dxm-libXinerama-1.1.5-dev
  /nix/store/kk23svq1dfg4hd2jrb8dxhbdqla66acr-libXrandr-1.5.4
  /nix/store/8hbjc95q7d6d4yacrc84zs00wqljz3nk-libXrandr-1.5.4-dev
  /nix/store/f3gn7hqahmqgk9pxhl85irmbn1jjhswv-libXrender-0.9.11
  /nix/store/5jf4wjcyk7gzx6241q02cw6f8h7vpp93-libXrender-0.9.11-dev
  /nix/store/zrai8avlvlisinjss2ibmvhl7ll7l184-libXtst-1.2.4
  /nix/store/s01si8fqd3knml3k596xjv14zx1gygqc-libXxf86vm-1.1.5
  /nix/store/ss0c991xqndym90iybkwlhqdvkpp423x-libXxf86vm-1.1.5-dev
  /nix/store/lcjvjz9lcfmz6gxhwqm17pcjy6wwrdr2-libapparmor-3.1.6
  /nix/store/1bq1980s03fgfdvax7rbpbhm3qv0qwpf-libargon2-20190702
  /nix/store/j70xr5cpfdaal9102wl4zypcvcq1xdlk-libassuan-2.5.6
  /nix/store/1winfpg67j7r062a6jrrpvq413zlm597-libbpf-1.3.0
  /nix/store/gkq8q5dmddxwhi6qd9w995rxjpa2i19k-libcbor-unstable-2023-01-29
  /nix/store/6q4s6iry0i27g6gl88j4i46hlg9q6zf1-libdaemon-0.14
  /nix/store/dxaajmqph23iq7f759xj6s53zs5z8cy5-libdatrie-2019-12-20-lib
  /nix/store/jl5f2wnqjbdqcga98m9fw0vgna1xp3n2-libdbusmenu-glib-16.04.0
  /nix/store/9sdwxirrxn4i0wngqbgpq7k8qd0mhrbk-libdeflate-1.19
  /nix/store/lmqz8wx07avf4c5d0qqf0h5hwjni9yrj-libdrm-2.4.120
  /nix/store/2gag9kkhcl6105r0kfzacna1ws64fz66-libdrm-2.4.120-bin
  /nix/store/gc06bbnjqh4a7gn8p9b7vk4yxzy1l9mj-libdrm-2.4.120-dev
  /nix/store/6hd4pgplkwwz7kn95b4zcga5r06bnfx9-libelf-0.8.13
  /nix/store/pljx5wrb0mp2qgrzk4zsiy5wfshvsg0v-libepoxy-1.5.10
  /nix/store/p5l2qsbdkyf1mxs05jwm6qrbw764iv0w-libevent-2.1.12
  /nix/store/fbzikmvl4bd4gxpvsrvillkgl731mxnk-libffi-3.4.4-dev
  /nix/store/0m9nlxyhfv4q81n0d8q3vpgxk8m7n7lr-libfido2-1.14.0
  /nix/store/419yk337bja2haqhi2qcd2918l9gjrap-libgcrypt-1.10.3
  /nix/store/k203rr7im6rhbqpdravvzp92y2fn9mkn-libglvnd-1.7.0
  /nix/store/wbpvny50nv0b5m8bhfyvi36vmrl092ly-libglvnd-1.7.0-dev
  /nix/store/wqigl7a7nv4v0494s6qx7mlnngmpb6v0-libgpg-error-1.47
  /nix/store/n42jy8q586rkcvr80850mm4zd75vzdg6-libjpeg-turbo-2.1.5.1
  /nix/store/q5bqk3925j64kzhc9apniw4s0nf4lv3l-libjpeg-turbo-2.1.5.1-bin
  /nix/store/ry6rkhbkih7q9kly7crvfvxdjy9iikbb-libjpeg-turbo-2.1.5.1-dev
  /nix/store/sgshapwff66qrhj53jm47jalfy9rsid8-libkrb5-1.21.2
  /nix/store/xvx063afgdx2084lv6daw3znhc788sp2-libkrb5-1.21.2-dev
  /nix/store/v1z0nzahl9aql8hbxljfkjb7nw02i3hi-libmicrohttpd-0.9.71
  /nix/store/qrc1nwhb7f4cpqy0vk9q9djlwxbm2aav-libmnl-1.0.5
  /nix/store/81z9wp18fqr7z6fvhn0cc1aij07qy966-libnetfilter_conntrack-1.0.9
  /nix/store/sn0ncmgfq4x5yk0hgrfxpkz54fdif189-libnfnetlink-1.0.2
  /nix/store/snbn3bz6jrh9xgi9mxwryhq9skx304qm-libnftnl-1.2.6
  /nix/store/1gfq3agrf3lcd5rlfx2fkgbxs88zvrhr-libnl-3.8.0
  /nix/store/vbykb92vw7achm8lanlk663ymyv93k30-libpaper-1.1.28
  /nix/store/h8z1nvscxnp95r15ml5xm0jcyfh1b8i8-libpcap-1.10.4
  /nix/store/ab60a026h150asw3p384cl2hamkngjys-libpciaccess-0.17
  /nix/store/954azsd5c9fzkbywi67dcfx7d9zs6zn8-libpng-apng-1.6.40
  /nix/store/pz788np7xff6cyg1cmhch0j0cqi6w62z-libpng-apng-1.6.40-dev
  /nix/store/0za8fqaw63zy5jaa6z8qfa8nf6r0x497-libpsl-0.21.2
  /nix/store/lyc32h40kidnk86bar71gx16ym9y0yln-libpwquality-1.4.5-lib
  /nix/store/y2cy098f84s4h6xiqclvf2ikqafg247p-librsvg-2.57.1
  /nix/store/d9g1flildq93nay8nq4g9y2vw5ap4il7-librsvg-2.57.1-dev
  /nix/store/3k0rlifw3p7wr1jdag2s1hdsk8f7l78x-libsecret-0.21.2
  /nix/store/p5i73zs303y2gmbkbbp42rv31wp6m8ij-libsecret-0.21.2-dev
  /nix/store/6d58n94mxvbnz3i94kg532kkakv5kclk-libselinux-3.3
  /nix/store/h5sfjwidxslwr8jy5kjls5swvfbnibpw-libsoup-2.74.3
  /nix/store/4655lphhsv9mq5dl7q31nf3qvmihwf2b-libsoup-3.4.4
  /nix/store/cnz2bb2m44lva2f3jrg6dyk75x0q9r9r-libssh2-1.11.0
  /nix/store/cdxw5fwws7i1jhqy2ahm5cgaxd0jza7d-libssh2-1.11.0-dev
  /nix/store/pks2h342baxdcdc09p1scrhkpdh1xhng-libtasn1-4.19.0
  /nix/store/5l13894xnynsfil3x6llhd57dcb3z26z-libthai-0.1.29
  /nix/store/8r85d3wmrj3ybhg4vxf63l8802m6l86a-libtiff-4.6.0
  /nix/store/xq5vrx0fs425i4yms8gavylmx4vf5j3h-libtiff-4.6.0-bin
  /nix/store/839yinja79shxffnvfwbc0f8fxmhcgi9-libtiff-4.6.0-dev
  /nix/store/w2mwdr466wz0x8g3scncbmqqj4gddxq9-libusb-1.0.26
  /nix/store/xxyz1rbm7x30xrpcm6c3q9in6z8p7w70-libuv-1.47.0
  /nix/store/6pdc88avc75swh81n2s503n4kdrl90p5-libuv-1.47.0-dev
  /nix/store/d34xzgg5adx5l4ps79ppyb98lvyhkgm5-libxcb-1.16
  /nix/store/a03irllzpb61zwcrm7hp5v2n0mxlxpg3-libxcb-1.16-dev
  /nix/store/pav3ikskqx8nzynjr09pnd4js0v0hanp-libxkbcommon-1.5.0
  /nix/store/wih69hb04c9y096s2v0bc4kiqvc694qp-libxkbfile-1.1.2
  /nix/store/89vrjms5rvmnwzy6yxxbsj18hwhjwpv6-libxkbfile-1.1.2-dev
  /nix/store/jy9l8rks3dlaqd405x283dy37qj6inkg-libxshmfence-1.3.2
  /nix/store/dv8w6zc4k5p0azx5ailk2hm911k8fgnv-libxshmfence-1.3.2-dev
  /nix/store/ihjv8v7ni5cs072yicsxcn0v5zcmmxn1-linux-pam-1.5.3
  /nix/store/3c1cx4z6b70ls7c6ijf109vx2lpaf79j-lvm2-2.03.23-lib
  /nix/store/29hriahhv4sx5aagdh9k188p5kg5r4x0-make-shell-wrapper-hook
  /nix/store/70r2vsi0ndgr72y6d20rlna50qf0hmff-mesa-23.3.3
  /nix/store/pzfv5vknfkr43qdcqaih6bd8b94md25d-mesa-23.3.3-dev
  /nix/store/l00an7x7j9kq5aar5fm6ibrgjzzjwy4x-mirrors-list
  /nix/store/1n6i5hdyqzqpxvcpp5b8ff940cl86fc7-nettle-3.9.1
  /nix/store/qd8yn1vkggpdqhmz2iz7g5qb2xc8im3i-nghttp2-1.57.0
  /nix/store/x7wjk80x9zksgn6yb9c4dgcyrj3zija0-nghttp2-1.57.0-dev
  /nix/store/hn66pkpbfvwvbj5bs52kqck6xw0gp3fa-nghttp2-1.57.0-lib
  /nix/store/d6lkbndr98lcn8spbqxfq52f2ldvqhks-nodejs-20.11.0
  /nix/store/c6b2kzxkiif0s4bwlc01hshkai23k6m2-npth-1.6
  /nix/store/k1g5iyf2lywnncki9l2kbcnrli6w88d4-nspr-4.35
  /nix/store/bw7f0v79c6kadfr7yd01r0qcxaa02qfl-nspr-4.35-dev
  /nix/store/1pmw6vfaf0lq68cwv1nfgrc0gblkvmyx-nss-3.90.1
  /nix/store/xlc1fx3j3fqxgb9wgls4d377k5jqwyyy-nss-3.90.1-dev
  /nix/store/b9ppmsm937aap8iqnfnmg4d7r2nbz7vb-openssl-3.0.12
  /nix/store/gf0w6nxhjc19iby5h7jrgbv2zq9yk72y-openssl-3.0.12-bin
  /nix/store/fpcbv2sk5nnh2b0vi8qqdnidha3jhp3y-openssl-3.0.12-dev
  /nix/store/l2vhavsxmi2l5fin98liz1pls97azmy9-p11-kit-0.25.3
  /nix/store/6p9qz968l104i8s7mxfby67hrv7cjmr9-pango-1.51.0
  /nix/store/dv7crkvsfwcn5nx4nkfy6cl977zsvrcq-pango-1.51.0-bin
  /nix/store/rpc1y002b6rirxvgcdyy4bd62gd7qs1c-pango-1.51.0-dev
  /nix/store/6yy1qjh33sjvdybxqd5qasa33scz3m7g-pcre-8.45
  /nix/store/26qw2rmlji45lqqk5dgmv7dvp1ndfm4h-pcsclite-2.0.1
  /nix/store/1nnd5zmbw2ya62pii1450cnnva0ggwc9-pixman-0.43.0
  /nix/store/w6rq809a10z0qr2rm6s0rxrjs5l3nr7z-publicsuffix-list-unstable-2023-02-16
  /nix/store/3vmbjspp2bwl9vkcfsp60dbzm5vcryhi-python3-3.11.7-env
  /nix/store/r8fzjikvg2hs1pyzaaaw28pj3kpiv57y-python3.11-pyelftools-0.30
  /nix/store/zlhxhw1dlmbmsh5z3inn13vgkbilfsqg-qrencode-4.1.1
  /nix/store/ndync7q5ck3848giyhpj56w2pr5ly951-ripgrep-14.1.0
  /nix/store/zakxbk74i889f5b80bfc5sryz7qznp1h-shared-mime-info-2.4
  /nix/store/3zwz5ywmrrh8m6nqzgw3glq6pilxcphq-systemd-255.2
  /nix/store/b7za5wlbk0fzs26l154q98vs4kp17q1r-systemd-255.2-dev
  /nix/store/p29wd6v1nr9c11w58x45pcykrllc88rn-systemd-minimal-libs-255.2
  /nix/store/px954g9wgyh1mlms7shbxjgb6qbdyi7j-tpm2-tss-4.0.1
  /nix/store/zx3xn6zg4a609kcibjmakgxqawwaw5c8-tracker-3.6.0
  /nix/store/m4vjwsvd23g73ymww1wv79vd799iv88p-unbound-1.19.0-lib
  /nix/store/9v3yf5950jrlfgamg1753wypbhi9rha2-unzip-6.0
  /nix/store/5jkv5a5v8iivbjb0b3948wf3hqsacs1f-wayland-1.22.0
  /nix/store/55l3y5mdcs2vpfiynqiw4lfnj51klm16-wayland-1.22.0-bin
  /nix/store/vxykhyxbc8pbc85yc4k3jqfv2j5k4ccp-wayland-1.22.0-dev
  /nix/store/n6as6il6k94w1jlkjpkzmylpn5yxqf80-wayland-protocols-1.32
  /nix/store/1ajc1wwinl3zmjjj4n9f17mb8lciyalg-wrap-gapps-hook
  /nix/store/588ay6rq3mgpac8zw0j8n3ar5f2vd9gv-xkeyboard-config-2.40
  /nix/store/nymgy9hw32mavimh1ghnw0s8nkwsg71k-xorgproto-2023.2
  /nix/store/6iqqzw0m7shpzanvb1iiljcdkgzg2399-xz-5.4.5-dev
copying path '/nix/store/73p9v3qr7l1h8vs8fi5ji36krrychkkj-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/nymgy9hw32mavimh1ghnw0s8nkwsg71k-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lzbpngif5v4vlr60kl1xnsfqmcr3h19b-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rfv7x49gdwcslfjx38dzn94rq5f29j7d-alsa-ucm-conf-1.2.10' from 'https://cache.nixos.org'...
copying path '/nix/store/hrw00qvv644mff4rkkz0dk9vqfrw7529-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/v0i3pgvjwrk3q5qbmpqpa2czr4rscg8g-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/bhmlwcgj8hm1d8mpninlf18hrd9xlyjv-gsettings-desktop-schemas-45.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ndync7q5ck3848giyhpj56w2pr5ly951-ripgrep-14.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9v3yf5950jrlfgamg1753wypbhi9rha2-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5jkv5a5v8iivbjb0b3948wf3hqsacs1f-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/n6as6il6k94w1jlkjpkzmylpn5yxqf80-wayland-protocols-1.32' from 'https://cache.nixos.org'...
copying path '/nix/store/ivaixhy2m3ff9f60xjj1w4fr3adv18yy-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/dlsa0wx9qgbmk9qi67b7diplh3qyayzz-dns-root-data-2023-11-27' from 'https://cache.nixos.org'...
copying path '/nix/store/qnlgnpvh94xw2j3pm5f02iw102lx6llc-elfutils-0.190' from 'https://cache.nixos.org'...
copying path '/nix/store/2fnkkw6xb08ks17xmb7r2k0y9m49186x-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/z0x3imh0ggp7ql1n859907qqv9nv6h4l-iso-codes-4.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ihx7qgcs6vlnnpqrgimxaqx502nd9sc1-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zy1a52wy7id787bmlnkvfiifnr0dfl21-cracklib-2.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/w0afxj8siias3r4ifj3gq08abpjmndni-curl-8.5.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/gmq2vvrj0a2h7jq9kjjdx33hz7v4z95w-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ik4ycwmxjjf5cil4mfvccb6ir1kmfih0-fontconfig-2.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cbzzpbnwl9hw5v7jrglq60y1wjjngd8s-glibc-iconv-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/b5r5rikbdpr6qs4wfm6dxz9dbrmyvps6-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/s7ngsaqykqaz422afsm89srg5sl7rbig-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/wk0xs7ffq6wgnhnw324hpj9rw3wlc86x-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/2p1azsamsaksql5pgdpmlsr4b7pz50kx-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/q95hpp4bi867ly6ri517jhm9d4pq6zfx-hwdata-0.378' from 'https://cache.nixos.org'...
copying path '/nix/store/v3bkb7jmz1d4q2wf3zzd3r8d4y5bndp7-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ml5088zmkxzn4p6rf4fr9d8nyn28x5wl-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l57pkgjrp5lrcg3alf51bk0xha6c3iac-json-c-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/y83n31linby6r3j74qmrx07p4j3cvn3n-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/0yv9vcyd32dbq8n7iawq0axf3d8w2afv-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/2dk15lndgdakw0psnhlqcc20ar05iqj3-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/lcjvjz9lcfmz6gxhwqm17pcjy6wwrdr2-libapparmor-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/1winfpg67j7r062a6jrrpvq413zlm597-libbpf-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1bq1980s03fgfdvax7rbpbhm3qv0qwpf-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/gkq8q5dmddxwhi6qd9w995rxjpa2i19k-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/7yhfdrpxw7p0hiab3vbd8qzkvf7wc0h6-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6q4s6iry0i27g6gl88j4i46hlg9q6zf1-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/dxaajmqph23iq7f759xj6s53zs5z8cy5-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/k0znpxvjpivyr1m4r655g8xwsxr3pd9x-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gphz7xv0mfhfclkagns6zfwlvybplclv-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9sdwxirrxn4i0wngqbgpq7k8qd0mhrbk-libdeflate-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/6hd4pgplkwwz7kn95b4zcga5r06bnfx9-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/p5l2qsbdkyf1mxs05jwm6qrbw764iv0w-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/mcgbrihx6mxv6ppgf5qnfcxk6j2179v0-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a0z4yqw98bcqrc23pcyw3xvmmwhqydii-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mvazmbl7hsyha8g4pdd6f5dy6glx63ks-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/m3klsbmvpxnwjs1ibkqav9xvadibw1qr-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fbzikmvl4bd4gxpvsrvillkgl731mxnk-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wqigl7a7nv4v0494s6qx7mlnngmpb6v0-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/n42jy8q586rkcvr80850mm4zd75vzdg6-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/sgshapwff66qrhj53jm47jalfy9rsid8-libkrb5-1.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qrc1nwhb7f4cpqy0vk9q9djlwxbm2aav-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/1gfq3agrf3lcd5rlfx2fkgbxs88zvrhr-libnl-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ab60a026h150asw3p384cl2hamkngjys-libpciaccess-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/sn0ncmgfq4x5yk0hgrfxpkz54fdif189-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/26xhdfffrwq73s4fb134vg1f9x4l38bf-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vbykb92vw7achm8lanlk663ymyv93k30-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/lmqz8wx07avf4c5d0qqf0h5hwjni9yrj-libdrm-2.4.120' from 'https://cache.nixos.org'...
copying path '/nix/store/954azsd5c9fzkbywi67dcfx7d9zs6zn8-libpng-apng-1.6.40' from 'https://cache.nixos.org'...
copying path '/nix/store/pks2h342baxdcdc09p1scrhkpdh1xhng-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/snbn3bz6jrh9xgi9mxwryhq9skx304qm-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/q5bqk3925j64kzhc9apniw4s0nf4lv3l-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5l13894xnynsfil3x6llhd57dcb3z26z-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/xxyz1rbm7x30xrpcm6c3q9in6z8p7w70-libuv-1.47.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8r85d3wmrj3ybhg4vxf63l8802m6l86a-libtiff-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/d34xzgg5adx5l4ps79ppyb98lvyhkgm5-libxcb-1.16' from 'https://cache.nixos.org'...
copying path '/nix/store/ihjv8v7ni5cs072yicsxcn0v5zcmmxn1-linux-pam-1.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/81z9wp18fqr7z6fvhn0cc1aij07qy966-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/jy9l8rks3dlaqd405x283dy37qj6inkg-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/29hriahhv4sx5aagdh9k188p5kg5r4x0-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/pz788np7xff6cyg1cmhch0j0cqi6w62z-libpng-apng-1.6.40-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a08037rgj7gam8qp1ma134n1pqbdfisa-freetype-2.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ry6rkhbkih7q9kly7crvfvxdjy9iikbb-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j70xr5cpfdaal9102wl4zypcvcq1xdlk-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/6pdc88avc75swh81n2s503n4kdrl90p5-libuv-1.47.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/419yk337bja2haqhi2qcd2918l9gjrap-libgcrypt-1.10.3' from 'https://cache.nixos.org'...
copying path '/nix/store/dv8w6zc4k5p0azx5ailk2hm911k8fgnv-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2gag9kkhcl6105r0kfzacna1ws64fz66-libdrm-2.4.120-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/l00an7x7j9kq5aar5fm6ibrgjzzjwy4x-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/1n6i5hdyqzqpxvcpp5b8ff940cl86fc7-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qd8yn1vkggpdqhmz2iz7g5qb2xc8im3i-nghttp2-1.57.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xq5vrx0fs425i4yms8gavylmx4vf5j3h-libtiff-4.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hn66pkpbfvwvbj5bs52kqck6xw0gp3fa-nghttp2-1.57.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/c6b2kzxkiif0s4bwlc01hshkai23k6m2-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/l2vhavsxmi2l5fin98liz1pls97azmy9-p11-kit-0.25.3' from 'https://cache.nixos.org'...
copying path '/nix/store/b9ppmsm937aap8iqnfnmg4d7r2nbz7vb-openssl-3.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/6yy1qjh33sjvdybxqd5qasa33scz3m7g-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/k1g5iyf2lywnncki9l2kbcnrli6w88d4-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/1nnd5zmbw2ya62pii1450cnnva0ggwc9-pixman-0.43.0' from 'https://cache.nixos.org'...
copying path '/nix/store/26qw2rmlji45lqqk5dgmv7dvp1ndfm4h-pcsclite-2.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gc06bbnjqh4a7gn8p9b7vk4yxzy1l9mj-libdrm-2.4.120-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x7wjk80x9zksgn6yb9c4dgcyrj3zija0-nghttp2-1.57.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h8z1nvscxnp95r15ml5xm0jcyfh1b8i8-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/a03irllzpb61zwcrm7hp5v2n0mxlxpg3-libxcb-1.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/w6rq809a10z0qr2rm6s0rxrjs5l3nr7z-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/xvx063afgdx2084lv6daw3znhc788sp2-libkrb5-1.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lyc32h40kidnk86bar71gx16ym9y0yln-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/bw7f0v79c6kadfr7yd01r0qcxaa02qfl-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/70r2vsi0ndgr72y6d20rlna50qf0hmff-mesa-23.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/r8r0w1v8qrhgvj04mds3fsskx6li418i-freetype-2.13.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2l7n2j174m0r2w6g3fa3yhw959d8nsx1-fontconfig-2.15.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/r8fzjikvg2hs1pyzaaaw28pj3kpiv57y-python3.11-pyelftools-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/nyp8zp0j7caac585qfmzsblhi16n0zpj-gnupg-2.4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/0za8fqaw63zy5jaa6z8qfa8nf6r0x497-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/6d58n94mxvbnz3i94kg532kkakv5kclk-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/bpsvz58sh1hbrvrjcyjnx6xvx0bd74a6-fontconfig-2.15.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/wm09bqgi15lqaraldx2jhb5k200381w8-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/px954g9wgyh1mlms7shbxjgb6qbdyi7j-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/p29wd6v1nr9c11w58x45pcykrllc88rn-systemd-minimal-libs-255.2' from 'https://cache.nixos.org'...
copying path '/nix/store/zlhxhw1dlmbmsh5z3inn13vgkbilfsqg-qrencode-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/m4vjwsvd23g73ymww1wv79vd799iv88p-unbound-1.19.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3' from 'https://cache.nixos.org'...
copying path '/nix/store/6iqqzw0m7shpzanvb1iiljcdkgzg2399-xz-5.4.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jd5508ddxb88pkx10wqml605j2qx9qi3-fontconfig-2.15.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/588ay6rq3mgpac8zw0j8n3ar5f2vd9gv-xkeyboard-config-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/rlzj9kibq5shcl39b7iswrw45fnfsk4s-iptables-1.8.10' from 'https://cache.nixos.org'...
copying path '/nix/store/55l3y5mdcs2vpfiynqiw4lfnj51klm16-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/0m9nlxyhfv4q81n0d8q3vpgxk8m7n7lr-libfido2-1.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w2mwdr466wz0x8g3scncbmqqj4gddxq9-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/3c1cx4z6b70ls7c6ijf109vx2lpaf79j-lvm2-2.03.23-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/vxykhyxbc8pbc85yc4k3jqfv2j5k4ccp-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/77gsvp9449ydvnz2j91dyvh8d58gdwg7-libX11-1.8.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/swgqynjda7lnl8iivd821nymz9rwvwxz-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/wih69hb04c9y096s2v0bc4kiqvc694qp-libxkbfile-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cnz2bb2m44lva2f3jrg6dyk75x0q9r9r-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/f3gn7hqahmqgk9pxhl85irmbn1jjhswv-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/vw8rfrcf4rqc72a5z6lzy4sgn7p6c11z-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/91i5azhpqrbhggpkrh7z23plh47gg8qi-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8a30syk0pipph0m1baz281as60q2d33m-libXext-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/hy0l91gbmcmcrbrz49m7iip5w7pkwndi-gnutls-3.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/cx2j68xhy26is878nm1b64kypfp3vzx9-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/cp95ds7d0aqx4acrffjmqhdb8dz4ns24-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/1pmw6vfaf0lq68cwv1nfgrc0gblkvmyx-nss-3.90.1' from 'https://cache.nixos.org'...
copying path '/nix/store/839yinja79shxffnvfwbc0f8fxmhcgi9-libtiff-4.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/103xr0jh481fld77h4scanq9b7aszcc1-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/89vrjms5rvmnwzy6yxxbsj18hwhjwpv6-libxkbfile-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nk9kvh3f3krddzl6wr5szbg3ydpx8l90-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4prrpsx9brygmr7q7rcddb02ichk8454-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/shkyhxd90rs8l9c7c7fvzxqhr6h353qs-libXext-1.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2g5x8plq5gk8khg7l7hjyk58ljayh14r-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vl5zykxl49zan3dkq8yhqfinyxg30lhh-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/0r4jvkv443slsbw4qw0nhfk7hmkprv51-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/zdymy7h47laly6icl8scfg7nwjv7n3f6-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/5jf4wjcyk7gzx6241q02cw6f8h7vpp93-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kk23svq1dfg4hd2jrb8dxhbdqla66acr-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/1m59156114lvq360hmrxyyqyvglkr6q7-curl-8.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zrai8avlvlisinjss2ibmvhl7ll7l184-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/s01si8fqd3knml3k596xjv14zx1gygqc-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/gf0w6nxhjc19iby5h7jrgbv2zq9yk72y-openssl-3.0.12-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/k203rr7im6rhbqpdravvzp92y2fn9mkn-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7vsr1idrmqzzfhcv4cr4km2qis2llfgh-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5l8zhxmqkn94fl839chx287wwwypyqyn-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pgbk5amafy9csr8a3mmff3cnpc016dxm-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jyxfkrvcf9b5rlb0x2qp22sjw1yjnzjb-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5hgy54g27xh6j9ji1677qyyr205x82z5-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8hbjc95q7d6d4yacrc84zs00wqljz3nk-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ikjksvw2fis8jgc6ry0mwi8fc36ahnh7-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c69j333svfnf70jawx94v17zd9sw20ln-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3vmbjspp2bwl9vkcfsp60dbzm5vcryhi-python3-3.11.7-env' from 'https://cache.nixos.org'...
copying path '/nix/store/fpcbv2sk5nnh2b0vi8qqdnidha3jhp3y-openssl-3.0.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ss0c991xqndym90iybkwlhqdvkpp423x-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9q9202mncdhgjrgwb9rmymfmiblykcmf-curl-8.5.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/pzfv5vknfkr43qdcqaih6bd8b94md25d-mesa-23.3.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v1z0nzahl9aql8hbxljfkjb7nw02i3hi-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/xlc1fx3j3fqxgb9wgls4d377k5jqwyyy-nss-3.90.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/znwn5ia2mc8cs3ilg8sy4p57vc4csc81-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/3zwz5ywmrrh8m6nqzgw3glq6pilxcphq-systemd-255.2' from 'https://cache.nixos.org'...
copying path '/nix/store/wbpvny50nv0b5m8bhfyvi36vmrl092ly-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g2k6pslg3dy4jn2hnz3aahsjvdbfyfgv-libGL-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cdxw5fwws7i1jhqy2ahm5cgaxd0jza7d-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d6lkbndr98lcn8spbqxfq52f2ldvqhks-nodejs-20.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pav3ikskqx8nzynjr09pnd4js0v0hanp-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8f1slx3kmia840i7zn9m0v6kbnlb771a-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/06ddc8n7q9s8q4wwv7b4zdz6h7rdvc7m-cairo-1.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3i80v397y1nsymbxgf66skv62mi1snbw-desktop-file-utils-0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/m2pf8icapdqgxwf57srb8yibjcfax0z7-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/mvn4dn334081g7vqx7514k86p2ppdb2w-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/1qjvqh6yl4cdrw48xwj5yb16v22ps39d-glib-2.78.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/z17ci1g62fm273f9w5xr80j98krnn378-json-glib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yigjjj9bfm0bdq3pcjqir1jvkg2wy5ai-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h5sfjwidxslwr8jy5kjls5swvfbnibpw-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/3k0rlifw3p7wr1jdag2s1hdsk8f7l78x-libsecret-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4655lphhsv9mq5dl7q31nf3qvmihwf2b-libsoup-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/pljx5wrb0mp2qgrzk4zsiy5wfshvsg0v-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/md6bngj19kgyvwxdmacsdyhaww63949m-curl-8.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zakxbk74i889f5b80bfc5sryz7qznp1h-shared-mime-info-2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/3bqj2qk67b2b5wcrng8yavz3aqfhan99-libGL-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b7za5wlbk0fzs26l154q98vs4kp17q1r-systemd-255.2-dev' from 'https://cache.nixos.org'...
building '/nix/store/djn9zkq208amayb6zdgabalb30fx76w0-code-url-handler.desktop.drv'...
building '/nix/store/mxa15s0j0sy1rk3p3ib04b6l1hb3b6rd-code.desktop.drv'...
copying path '/nix/store/xx6yxvcrn7vfcb1w24f6ih44jg1j47d7-at-spi2-core-2.50.0' from 'https://cache.nixos.org'...
/nix/store/aynr2r6hypq8qqm3qz7cj16rrk3q129h-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jl5f2wnqjbdqcga98m9fw0vgna1xp3n2-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pa7ij2x390jj5dihdfymqn2p8p588wl7-gobject-introspection-1.78.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wknhqjkkdyqr26kxg2bwxa8pys3i7fgi-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6p9qz968l104i8s7mxfby67hrv7cjmr9-pango-1.51.0' from 'https://cache.nixos.org'...
/nix/store/kh3jyxs9jppmkhbr58ra8mnzs5410ks1-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
building '/nix/store/pinny24amzf1yybsy3q27r95n2p5v48b-VSCode_1.86.1_linux-x64.tar.gz.drv'...
copying path '/nix/store/cbb42lxmq0la2kd4xksq03l20qyz6n1l-cups-2.4.7-lib' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.86.1/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/y2cy098f84s4h6xiqclvf2ikqafg247p-librsvg-2.57.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dv7crkvsfwcn5nx4nkfy6cl977zsvrcq-pango-1.51.0-bin' from 'https://cache.nixos.org'...
100   163  100   163    0     0   1781      0 --:--:-- --:--:-- --:--:--  1791
copying path '/nix/store/zx3xn6zg4a609kcibjmakgxqawwaw5c8-tracker-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8f5lrfr07h88dqd45jlm4mjc2wh73mqy-cairo-1.18.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nix58b61fdglpnmv6d6532v1rw21nccc-at-spi2-core-2.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rvjfc1v7l7iy5crymw4ph6vnkz62dw7k-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p5i73zs303y2gmbkbbp42rv31wp6m8ij-libsecret-0.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/04m3pry82yz5jwrnpfkr62n99g30pz6v-cups-2.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/rpc1y002b6rirxvgcdyy4bd62gd7qs1c-pango-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d9g1flildq93nay8nq4g9y2vw5ap4il7-librsvg-2.57.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vig95ag6w2aryc8j9ifcjyqrr7gshjwb-gtk+3-3.24.39' from 'https://cache.nixos.org'...
copying path '/nix/store/vnfl6zv3axgy6dw6z9id8szi5nsjg8gj-cups-2.4.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j2pz7a52nydw5m7k08y0g3fpr693m2ax-electron-asar-3.2.4' from 'https://cache.nixos.org'...
100  133M  100  133M    0     0   162M      0 --:--:-- --:--:-- --:--:--  220M
copying path '/nix/store/rc1c7p95rshpm4cdr55wjjvimnbgx687-gtk+3-3.24.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1ajc1wwinl3zmjjj4n9f17mb8lciyalg-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/876m4zfc4fcx8jss1g1dcbmqmi97fncv-vscode-1.86.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/fzlfy8czwgcxf8nik77pyvww0qmir40k-VSCode_1.86.1_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1707296849 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/chrome-sandbox
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/libEGL.so
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/code
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/libffmpeg.so
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/bin/code-tunnel
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/libvulkan.so.1
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/libGLESv2.so
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
checking for references to /build/ in /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1...
patching script interpreter paths in /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/sh"
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/bash"
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/bash"
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/sh"
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/bash"
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/sh"
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/sh"
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/sh"
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/sh"
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/sh"
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/sh"
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/9v3yf5950jrlfgamg1753wypbhi9rha2-unzip-6.0/lib'),
          PosixPath('/nix/store/znwn5ia2mc8cs3ilg8sy4p57vc4csc81-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/s7ngsaqykqaz422afsm89srg5sl7rbig-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/j2pz7a52nydw5m7k08y0g3fpr693m2ax-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/1ajc1wwinl3zmjjj4n9f17mb8lciyalg-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/29hriahhv4sx5aagdh9k188p5kg5r4x0-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/v0i3pgvjwrk3q5qbmpqpa2czr4rscg8g-die-hook/lib'),
          PosixPath('/nix/store/rc1c7p95rshpm4cdr55wjjvimnbgx687-gtk+3-3.24.39-dev/lib'),
          PosixPath('/nix/store/nix58b61fdglpnmv6d6532v1rw21nccc-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/c69j333svfnf70jawx94v17zd9sw20ln-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/gmq2vvrj0a2h7jq9kjjdx33hz7v4z95w-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/8ah0ykrhnb24rppms5dp8nzg1z9n8r40-expat-2.5.0/lib'),
          PosixPath('/nix/store/vw8rfrcf4rqc72a5z6lzy4sgn7p6c11z-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/vl5zykxl49zan3dkq8yhqfinyxg30lhh-dbus-1.14.10/lib'),
          PosixPath('/nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/lib'),
          PosixPath('/nix/store/0lhpp01fk804wx7y9lxcnbzpnllw37pk-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib'),
          PosixPath('/nix/store/fbzikmvl4bd4gxpvsrvillkgl731mxnk-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/npfpil5nswlaqy7y56dwp0csj91pjiyd-libffi-3.4.4/lib'),
          PosixPath('/nix/store/ikzbzni2gni5581vdkkm4x67d0mlnxi0-gettext-0.21.1/lib'),
          PosixPath('/nix/store/cbzzpbnwl9hw5v7jrglq60y1wjjngd8s-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/1qjvqh6yl4cdrw48xwj5yb16v22ps39d-glib-2.78.3-bin/lib'),
          PosixPath('/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib'),
          PosixPath('/nix/store/xx6yxvcrn7vfcb1w24f6ih44jg1j47d7-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/8f5lrfr07h88dqd45jlm4mjc2wh73mqy-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/jd5508ddxb88pkx10wqml605j2qx9qi3-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/r8r0w1v8qrhgvj04mds3fsskx6li418i-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/ihx7qgcs6vlnnpqrgimxaqx502nd9sc1-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/zd07lalq650lv09xkkp2yc9ahx66lm25-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/rmnl7cvvr3gfx4g821xbcaqy3x0g6v6r-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/b8p3yly5vacr4prsqcm7b63srsba2dvg-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/9nsd8bhgzb7ar3366lvlycj9lr0wldpx-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/qrhsbf13r08bjrgkg11s6jf8a76nv0bn-brotli-1.1.0/lib'),
          PosixPath('/nix/store/pz788np7xff6cyg1cmhch0j0cqi6w62z-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/954azsd5c9fzkbywi67dcfx7d9zs6zn8-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/a08037rgj7gam8qp1ma134n1pqbdfisa-freetype-2.13.2/lib'),
          PosixPath('/nix/store/bpsvz58sh1hbrvrjcyjnx6xvx0bd74a6-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/2l7n2j174m0r2w6g3fa3yhw959d8nsx1-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/1nnd5zmbw2ya62pii1450cnnva0ggwc9-pixman-0.43.0/lib'),
          PosixPath('/nix/store/shkyhxd90rs8l9c7c7fvzxqhr6h353qs-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/nymgy9hw32mavimh1ghnw0s8nkwsg71k-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/mcgbrihx6mxv6ppgf5qnfcxk6j2179v0-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/y83n31linby6r3j74qmrx07p4j3cvn3n-libXau-1.0.11/lib'),
          PosixPath('/nix/store/8a30syk0pipph0m1baz281as60q2d33m-libXext-1.3.5/lib'),
          PosixPath('/nix/store/5jf4wjcyk7gzx6241q02cw6f8h7vpp93-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/77gsvp9449ydvnz2j91dyvh8d58gdwg7-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/a03irllzpb61zwcrm7hp5v2n0mxlxpg3-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/d34xzgg5adx5l4ps79ppyb98lvyhkgm5-libxcb-1.16/lib'),
          PosixPath('/nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7/lib'),
          PosixPath('/nix/store/f3gn7hqahmqgk9pxhl85irmbn1jjhswv-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/06ddc8n7q9s8q4wwv7b4zdz6h7rdvc7m-cairo-1.18.0/lib'),
          PosixPath('/nix/store/7yhfdrpxw7p0hiab3vbd8qzkvf7wc0h6-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/wk0xs7ffq6wgnhnw324hpj9rw3wlc86x-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/rvjfc1v7l7iy5crymw4ph6vnkz62dw7k-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/839yinja79shxffnvfwbc0f8fxmhcgi9-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/9sdwxirrxn4i0wngqbgpq7k8qd0mhrbk-libdeflate-1.19/lib'),
          PosixPath('/nix/store/ry6rkhbkih7q9kly7crvfvxdjy9iikbb-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/q5bqk3925j64kzhc9apniw4s0nf4lv3l-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/n42jy8q586rkcvr80850mm4zd75vzdg6-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/6iqqzw0m7shpzanvb1iiljcdkgzg2399-xz-5.4.5-dev/lib'),
          PosixPath('/nix/store/fp49ki5fbhsq744ljmffcc646yczhw9m-xz-5.4.5-bin/lib'),
          PosixPath('/nix/store/dx65xxpnmcb4a3pjkqp74zibxd7wb16x-xz-5.4.5/lib'),
          PosixPath('/nix/store/xq5vrx0fs425i4yms8gavylmx4vf5j3h-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/8r85d3wmrj3ybhg4vxf63l8802m6l86a-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/m2pf8icapdqgxwf57srb8yibjcfax0z7-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/bhmlwcgj8hm1d8mpninlf18hrd9xlyjv-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/a0z4yqw98bcqrc23pcyw3xvmmwhqydii-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/ml5088zmkxzn4p6rf4fr9d8nyn28x5wl-libICE-1.1.1/lib'),
          PosixPath('/nix/store/26xhdfffrwq73s4fb134vg1f9x4l38bf-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/mvazmbl7hsyha8g4pdd6f5dy6glx63ks-libSM-1.2.4/lib'),
          PosixPath('/nix/store/5l8zhxmqkn94fl839chx287wwwypyqyn-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/2g5x8plq5gk8khg7l7hjyk58ljayh14r-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/91i5azhpqrbhggpkrh7z23plh47gg8qi-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/swgqynjda7lnl8iivd821nymz9rwvwxz-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/jyxfkrvcf9b5rlb0x2qp22sjw1yjnzjb-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/nk9kvh3f3krddzl6wr5szbg3ydpx8l90-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/7vsr1idrmqzzfhcv4cr4km2qis2llfgh-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/4prrpsx9brygmr7q7rcddb02ichk8454-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/ikjksvw2fis8jgc6ry0mwi8fc36ahnh7-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/0r4jvkv443slsbw4qw0nhfk7hmkprv51-libXi-1.8.1/lib'),
          PosixPath('/nix/store/8hbjc95q7d6d4yacrc84zs00wqljz3nk-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/kk23svq1dfg4hd2jrb8dxhbdqla66acr-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/rpc1y002b6rirxvgcdyy4bd62gd7qs1c-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/wknhqjkkdyqr26kxg2bwxa8pys3i7fgi-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/k0znpxvjpivyr1m4r655g8xwsxr3pd9x-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/2p1azsamsaksql5pgdpmlsr4b7pz50kx-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/yigjjj9bfm0bdq3pcjqir1jvkg2wy5ai-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/5hgy54g27xh6j9ji1677qyyr205x82z5-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/cp95ds7d0aqx4acrffjmqhdb8dz4ns24-libXft-2.3.8/lib'),
          PosixPath('/nix/store/dv7crkvsfwcn5nx4nkfy6cl977zsvrcq-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/6p9qz968l104i8s7mxfby67hrv7cjmr9-pango-1.51.0/lib'),
          PosixPath('/nix/store/3bqj2qk67b2b5wcrng8yavz3aqfhan99-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/g2k6pslg3dy4jn2hnz3aahsjvdbfyfgv-libGL-1.7.0/lib'),
          PosixPath('/nix/store/k203rr7im6rhbqpdravvzp92y2fn9mkn-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/wbpvny50nv0b5m8bhfyvi36vmrl092ly-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/vxykhyxbc8pbc85yc4k3jqfv2j5k4ccp-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/55l3y5mdcs2vpfiynqiw4lfnj51klm16-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/5jkv5a5v8iivbjb0b3948wf3hqsacs1f-wayland-1.22.0/lib'),
          PosixPath('/nix/store/n6as6il6k94w1jlkjpkzmylpn5yxqf80-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/pgbk5amafy9csr8a3mmff3cnpc016dxm-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/zdymy7h47laly6icl8scfg7nwjv7n3f6-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/vnfl6zv3axgy6dw6z9id8szi5nsjg8gj-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/gphz7xv0mfhfclkagns6zfwlvybplclv-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/b5r5rikbdpr6qs4wfm6dxz9dbrmyvps6-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/cbb42lxmq0la2kd4xksq03l20qyz6n1l-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/04m3pry82yz5jwrnpfkr62n99g30pz6v-cups-2.4.7/lib'),
          PosixPath('/nix/store/vig95ag6w2aryc8j9ifcjyqrr7gshjwb-gtk+3-3.24.39/lib'),
          PosixPath('/nix/store/d9g1flildq93nay8nq4g9y2vw5ap4il7-librsvg-2.57.1-dev/lib'),
          PosixPath('/nix/store/y2cy098f84s4h6xiqclvf2ikqafg247p-librsvg-2.57.1/lib'),
          PosixPath('/nix/store/44pqwx8bjngjpkbk1y2dd8pzs49s14w9-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/a82kpq668k0iqj8qwcsfg5qfys24zpc1-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/khkhbch4p1wjfl1g89gw1mszvvr7bzv0-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/6zhs433c4cyaih7l65c11zm743sava5a-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/mvn4dn334081g7vqx7514k86p2ppdb2w-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/p5i73zs303y2gmbkbbp42rv31wp6m8ij-libsecret-0.21.2-dev/lib'),
          PosixPath('/nix/store/3k0rlifw3p7wr1jdag2s1hdsk8f7l78x-libsecret-0.21.2/lib'),
          PosixPath('/nix/store/103xr0jh481fld77h4scanq9b7aszcc1-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/dv8w6zc4k5p0azx5ailk2hm911k8fgnv-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/jy9l8rks3dlaqd405x283dy37qj6inkg-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/m3klsbmvpxnwjs1ibkqav9xvadibw1qr-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/0yv9vcyd32dbq8n7iawq0axf3d8w2afv-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/mrhzbg3hz7qgr9wxz54q5ml0haj1r9mc-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/pzfv5vknfkr43qdcqaih6bd8b94md25d-mesa-23.3.3-dev/lib'),
          PosixPath('/nix/store/ss0c991xqndym90iybkwlhqdvkpp423x-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/s01si8fqd3knml3k596xjv14zx1gygqc-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/gc06bbnjqh4a7gn8p9b7vk4yxzy1l9mj-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/2gag9kkhcl6105r0kfzacna1ws64fz66-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/lmqz8wx07avf4c5d0qqf0h5hwjni9yrj-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/70r2vsi0ndgr72y6d20rlna50qf0hmff-mesa-23.3.3/lib'),
          PosixPath('/nix/store/xlc1fx3j3fqxgb9wgls4d377k5jqwyyy-nss-3.90.1-dev/lib'),
          PosixPath('/nix/store/bw7f0v79c6kadfr7yd01r0qcxaa02qfl-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/k1g5iyf2lywnncki9l2kbcnrli6w88d4-nspr-4.35/lib'),
          PosixPath('/nix/store/1pmw6vfaf0lq68cwv1nfgrc0gblkvmyx-nss-3.90.1/lib'),
          PosixPath('/nix/store/b7za5wlbk0fzs26l154q98vs4kp17q1r-systemd-255.2-dev/lib'),
          PosixPath('/nix/store/3zwz5ywmrrh8m6nqzgw3glq6pilxcphq-systemd-255.2/lib'),
          PosixPath('/nix/store/89vrjms5rvmnwzy6yxxbsj18hwhjwpv6-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/wih69hb04c9y096s2v0bc4kiqvc694qp-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/9v3yf5950jrlfgamg1753wypbhi9rha2-unzip-6.0/lib'),
          PosixPath('/nix/store/znwn5ia2mc8cs3ilg8sy4p57vc4csc81-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/s7ngsaqykqaz422afsm89srg5sl7rbig-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/j2pz7a52nydw5m7k08y0g3fpr693m2ax-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/1ajc1wwinl3zmjjj4n9f17mb8lciyalg-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/29hriahhv4sx5aagdh9k188p5kg5r4x0-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/v0i3pgvjwrk3q5qbmpqpa2czr4rscg8g-die-hook/lib'),
          PosixPath('/nix/store/rc1c7p95rshpm4cdr55wjjvimnbgx687-gtk+3-3.24.39-dev/lib'),
          PosixPath('/nix/store/nix58b61fdglpnmv6d6532v1rw21nccc-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/c69j333svfnf70jawx94v17zd9sw20ln-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/gmq2vvrj0a2h7jq9kjjdx33hz7v4z95w-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/8ah0ykrhnb24rppms5dp8nzg1z9n8r40-expat-2.5.0/lib'),
          PosixPath('/nix/store/vw8rfrcf4rqc72a5z6lzy4sgn7p6c11z-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/vl5zykxl49zan3dkq8yhqfinyxg30lhh-dbus-1.14.10/lib'),
          PosixPath('/nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/lib'),
          PosixPath('/nix/store/0lhpp01fk804wx7y9lxcnbzpnllw37pk-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib'),
          PosixPath('/nix/store/fbzikmvl4bd4gxpvsrvillkgl731mxnk-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/npfpil5nswlaqy7y56dwp0csj91pjiyd-libffi-3.4.4/lib'),
          PosixPath('/nix/store/ikzbzni2gni5581vdkkm4x67d0mlnxi0-gettext-0.21.1/lib'),
          PosixPath('/nix/store/cbzzpbnwl9hw5v7jrglq60y1wjjngd8s-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/1qjvqh6yl4cdrw48xwj5yb16v22ps39d-glib-2.78.3-bin/lib'),
          PosixPath('/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib'),
          PosixPath('/nix/store/xx6yxvcrn7vfcb1w24f6ih44jg1j47d7-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/8f5lrfr07h88dqd45jlm4mjc2wh73mqy-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/jd5508ddxb88pkx10wqml605j2qx9qi3-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/r8r0w1v8qrhgvj04mds3fsskx6li418i-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/ihx7qgcs6vlnnpqrgimxaqx502nd9sc1-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/zd07lalq650lv09xkkp2yc9ahx66lm25-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/rmnl7cvvr3gfx4g821xbcaqy3x0g6v6r-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/b8p3yly5vacr4prsqcm7b63srsba2dvg-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/9nsd8bhgzb7ar3366lvlycj9lr0wldpx-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/qrhsbf13r08bjrgkg11s6jf8a76nv0bn-brotli-1.1.0/lib'),
          PosixPath('/nix/store/pz788np7xff6cyg1cmhch0j0cqi6w62z-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/954azsd5c9fzkbywi67dcfx7d9zs6zn8-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/a08037rgj7gam8qp1ma134n1pqbdfisa-freetype-2.13.2/lib'),
          PosixPath('/nix/store/bpsvz58sh1hbrvrjcyjnx6xvx0bd74a6-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/2l7n2j174m0r2w6g3fa3yhw959d8nsx1-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/1nnd5zmbw2ya62pii1450cnnva0ggwc9-pixman-0.43.0/lib'),
          PosixPath('/nix/store/shkyhxd90rs8l9c7c7fvzxqhr6h353qs-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/nymgy9hw32mavimh1ghnw0s8nkwsg71k-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/mcgbrihx6mxv6ppgf5qnfcxk6j2179v0-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/y83n31linby6r3j74qmrx07p4j3cvn3n-libXau-1.0.11/lib'),
          PosixPath('/nix/store/8a30syk0pipph0m1baz281as60q2d33m-libXext-1.3.5/lib'),
          PosixPath('/nix/store/5jf4wjcyk7gzx6241q02cw6f8h7vpp93-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/77gsvp9449ydvnz2j91dyvh8d58gdwg7-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/a03irllzpb61zwcrm7hp5v2n0mxlxpg3-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/d34xzgg5adx5l4ps79ppyb98lvyhkgm5-libxcb-1.16/lib'),
          PosixPath('/nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7/lib'),
          PosixPath('/nix/store/f3gn7hqahmqgk9pxhl85irmbn1jjhswv-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/06ddc8n7q9s8q4wwv7b4zdz6h7rdvc7m-cairo-1.18.0/lib'),
          PosixPath('/nix/store/7yhfdrpxw7p0hiab3vbd8qzkvf7wc0h6-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/wk0xs7ffq6wgnhnw324hpj9rw3wlc86x-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/rvjfc1v7l7iy5crymw4ph6vnkz62dw7k-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/839yinja79shxffnvfwbc0f8fxmhcgi9-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/9sdwxirrxn4i0wngqbgpq7k8qd0mhrbk-libdeflate-1.19/lib'),
          PosixPath('/nix/store/ry6rkhbkih7q9kly7crvfvxdjy9iikbb-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/q5bqk3925j64kzhc9apniw4s0nf4lv3l-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/n42jy8q586rkcvr80850mm4zd75vzdg6-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/6iqqzw0m7shpzanvb1iiljcdkgzg2399-xz-5.4.5-dev/lib'),
          PosixPath('/nix/store/fp49ki5fbhsq744ljmffcc646yczhw9m-xz-5.4.5-bin/lib'),
          PosixPath('/nix/store/dx65xxpnmcb4a3pjkqp74zibxd7wb16x-xz-5.4.5/lib'),
          PosixPath('/nix/store/xq5vrx0fs425i4yms8gavylmx4vf5j3h-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/8r85d3wmrj3ybhg4vxf63l8802m6l86a-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/m2pf8icapdqgxwf57srb8yibjcfax0z7-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/bhmlwcgj8hm1d8mpninlf18hrd9xlyjv-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/a0z4yqw98bcqrc23pcyw3xvmmwhqydii-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/ml5088zmkxzn4p6rf4fr9d8nyn28x5wl-libICE-1.1.1/lib'),
          PosixPath('/nix/store/26xhdfffrwq73s4fb134vg1f9x4l38bf-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/mvazmbl7hsyha8g4pdd6f5dy6glx63ks-libSM-1.2.4/lib'),
          PosixPath('/nix/store/5l8zhxmqkn94fl839chx287wwwypyqyn-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/2g5x8plq5gk8khg7l7hjyk58ljayh14r-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/91i5azhpqrbhggpkrh7z23plh47gg8qi-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/swgqynjda7lnl8iivd821nymz9rwvwxz-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/jyxfkrvcf9b5rlb0x2qp22sjw1yjnzjb-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/nk9kvh3f3krddzl6wr5szbg3ydpx8l90-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/7vsr1idrmqzzfhcv4cr4km2qis2llfgh-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/4prrpsx9brygmr7q7rcddb02ichk8454-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/ikjksvw2fis8jgc6ry0mwi8fc36ahnh7-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/0r4jvkv443slsbw4qw0nhfk7hmkprv51-libXi-1.8.1/lib'),
          PosixPath('/nix/store/8hbjc95q7d6d4yacrc84zs00wqljz3nk-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/kk23svq1dfg4hd2jrb8dxhbdqla66acr-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/rpc1y002b6rirxvgcdyy4bd62gd7qs1c-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/wknhqjkkdyqr26kxg2bwxa8pys3i7fgi-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/k0znpxvjpivyr1m4r655g8xwsxr3pd9x-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/2p1azsamsaksql5pgdpmlsr4b7pz50kx-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/yigjjj9bfm0bdq3pcjqir1jvkg2wy5ai-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/5hgy54g27xh6j9ji1677qyyr205x82z5-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/cp95ds7d0aqx4acrffjmqhdb8dz4ns24-libXft-2.3.8/lib'),
          PosixPath('/nix/store/dv7crkvsfwcn5nx4nkfy6cl977zsvrcq-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/6p9qz968l104i8s7mxfby67hrv7cjmr9-pango-1.51.0/lib'),
          PosixPath('/nix/store/3bqj2qk67b2b5wcrng8yavz3aqfhan99-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/g2k6pslg3dy4jn2hnz3aahsjvdbfyfgv-libGL-1.7.0/lib'),
          PosixPath('/nix/store/k203rr7im6rhbqpdravvzp92y2fn9mkn-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/wbpvny50nv0b5m8bhfyvi36vmrl092ly-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/vxykhyxbc8pbc85yc4k3jqfv2j5k4ccp-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/55l3y5mdcs2vpfiynqiw4lfnj51klm16-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/5jkv5a5v8iivbjb0b3948wf3hqsacs1f-wayland-1.22.0/lib'),
          PosixPath('/nix/store/n6as6il6k94w1jlkjpkzmylpn5yxqf80-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/pgbk5amafy9csr8a3mmff3cnpc016dxm-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/zdymy7h47laly6icl8scfg7nwjv7n3f6-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/vnfl6zv3axgy6dw6z9id8szi5nsjg8gj-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/gphz7xv0mfhfclkagns6zfwlvybplclv-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/b5r5rikbdpr6qs4wfm6dxz9dbrmyvps6-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/cbb42lxmq0la2kd4xksq03l20qyz6n1l-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/04m3pry82yz5jwrnpfkr62n99g30pz6v-cups-2.4.7/lib'),
          PosixPath('/nix/store/vig95ag6w2aryc8j9ifcjyqrr7gshjwb-gtk+3-3.24.39/lib'),
          PosixPath('/nix/store/d9g1flildq93nay8nq4g9y2vw5ap4il7-librsvg-2.57.1-dev/lib'),
          PosixPath('/nix/store/y2cy098f84s4h6xiqclvf2ikqafg247p-librsvg-2.57.1/lib'),
          PosixPath('/nix/store/44pqwx8bjngjpkbk1y2dd8pzs49s14w9-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/a82kpq668k0iqj8qwcsfg5qfys24zpc1-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/khkhbch4p1wjfl1g89gw1mszvvr7bzv0-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/6zhs433c4cyaih7l65c11zm743sava5a-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/mvn4dn334081g7vqx7514k86p2ppdb2w-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/p5i73zs303y2gmbkbbp42rv31wp6m8ij-libsecret-0.21.2-dev/lib'),
          PosixPath('/nix/store/3k0rlifw3p7wr1jdag2s1hdsk8f7l78x-libsecret-0.21.2/lib'),
          PosixPath('/nix/store/103xr0jh481fld77h4scanq9b7aszcc1-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/dv8w6zc4k5p0azx5ailk2hm911k8fgnv-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/jy9l8rks3dlaqd405x283dy37qj6inkg-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/m3klsbmvpxnwjs1ibkqav9xvadibw1qr-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/0yv9vcyd32dbq8n7iawq0axf3d8w2afv-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/mrhzbg3hz7qgr9wxz54q5ml0haj1r9mc-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/pzfv5vknfkr43qdcqaih6bd8b94md25d-mesa-23.3.3-dev/lib'),
          PosixPath('/nix/store/ss0c991xqndym90iybkwlhqdvkpp423x-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/s01si8fqd3knml3k596xjv14zx1gygqc-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/gc06bbnjqh4a7gn8p9b7vk4yxzy1l9mj-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/2gag9kkhcl6105r0kfzacna1ws64fz66-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/lmqz8wx07avf4c5d0qqf0h5hwjni9yrj-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/70r2vsi0ndgr72y6d20rlna50qf0hmff-mesa-23.3.3/lib'),
          PosixPath('/nix/store/xlc1fx3j3fqxgb9wgls4d377k5jqwyyy-nss-3.90.1-dev/lib'),
          PosixPath('/nix/store/bw7f0v79c6kadfr7yd01r0qcxaa02qfl-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/k1g5iyf2lywnncki9l2kbcnrli6w88d4-nspr-4.35/lib'),
          PosixPath('/nix/store/1pmw6vfaf0lq68cwv1nfgrc0gblkvmyx-nss-3.90.1/lib'),
          PosixPath('/nix/store/b7za5wlbk0fzs26l154q98vs4kp17q1r-systemd-255.2-dev/lib'),
          PosixPath('/nix/store/3zwz5ywmrrh8m6nqzgw3glq6pilxcphq-systemd-255.2/lib'),
          PosixPath('/nix/store/89vrjms5rvmnwzy6yxxbsj18hwhjwpv6-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/wih69hb04c9y096s2v0bc4kiqvc694qp-libxkbfile-1.1.2/lib')],
 'paths': [PosixPath('/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/3zwz5ywmrrh8m6nqzgw3glq6pilxcphq-systemd-255.2/lib'),
                          PosixPath('/nix/store/2l7n2j174m0r2w6g3fa3yhw959d8nsx1-fontconfig-2.15.0-lib/lib'),
                          PosixPath('/nix/store/jl5f2wnqjbdqcga98m9fw0vgna1xp3n2-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/5jkv5a5v8iivbjb0b3948wf3hqsacs1f-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/3k0rlifw3p7wr1jdag2s1hdsk8f7l78x-libsecret-0.21.2/lib')]}
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/3zwz5ywmrrh8m6nqzgw3glq6pilxcphq-systemd-255.2/lib:/nix/store/2l7n2j174m0r2w6g3fa3yhw959d8nsx1-fontconfig-2.15.0-lib/lib:/nix/store/jl5f2wnqjbdqcga98m9fw0vgna1xp3n2-libdbusmenu-glib-16.04.0/lib:/nix/store/5jkv5a5v8iivbjb0b3948wf3hqsacs1f-wayland-1.22.0/lib:/nix/store/3k0rlifw3p7wr1jdag2s1hdsk8f7l78x-libsecret-0.21.2/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/code
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/code
    libffmpeg.so -> found: /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib
    libglib-2.0.so.0 -> found: /nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib
    libgio-2.0.so.0 -> found: /nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib
    libnss3.so -> found: /nix/store/1pmw6vfaf0lq68cwv1nfgrc0gblkvmyx-nss-3.90.1/lib
    libnssutil3.so -> found: /nix/store/1pmw6vfaf0lq68cwv1nfgrc0gblkvmyx-nss-3.90.1/lib
    libsmime3.so -> found: /nix/store/1pmw6vfaf0lq68cwv1nfgrc0gblkvmyx-nss-3.90.1/lib
    libnspr4.so -> found: /nix/store/k1g5iyf2lywnncki9l2kbcnrli6w88d4-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/xx6yxvcrn7vfcb1w24f6ih44jg1j47d7-at-spi2-core-2.50.0/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/xx6yxvcrn7vfcb1w24f6ih44jg1j47d7-at-spi2-core-2.50.0/lib
    libdbus-1.so.3 -> found: /nix/store/vw8rfrcf4rqc72a5z6lzy4sgn7p6c11z-dbus-1.14.10-lib/lib
    libdrm.so.2 -> found: /nix/store/lmqz8wx07avf4c5d0qqf0h5hwjni9yrj-libdrm-2.4.120/lib
    libgtk-3.so.0 -> found: /nix/store/vig95ag6w2aryc8j9ifcjyqrr7gshjwb-gtk+3-3.24.39/lib
    libpango-1.0.so.0 -> found: /nix/store/6p9qz968l104i8s7mxfby67hrv7cjmr9-pango-1.51.0/lib
    libcairo.so.2 -> found: /nix/store/06ddc8n7q9s8q4wwv7b4zdz6h7rdvc7m-cairo-1.18.0/lib
    libX11.so.6 -> found: /nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7/lib
    libXcomposite.so.1 -> found: /nix/store/swgqynjda7lnl8iivd821nymz9rwvwxz-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/4prrpsx9brygmr7q7rcddb02ichk8454-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/8a30syk0pipph0m1baz281as60q2d33m-libXext-1.3.5/lib
    libXfixes.so.3 -> found: /nix/store/91i5azhpqrbhggpkrh7z23plh47gg8qi-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/kk23svq1dfg4hd2jrb8dxhbdqla66acr-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/70r2vsi0ndgr72y6d20rlna50qf0hmff-mesa-23.3.3/lib
    libexpat.so.1 -> found: /nix/store/8ah0ykrhnb24rppms5dp8nzg1z9n8r40-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/d34xzgg5adx5l4ps79ppyb98lvyhkgm5-libxcb-1.16/lib
    libxkbcommon.so.0 -> found: /nix/store/pav3ikskqx8nzynjr09pnd4js0v0hanp-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/0yv9vcyd32dbq8n7iawq0axf3d8w2afv-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/xx6yxvcrn7vfcb1w24f6ih44jg1j47d7-at-spi2-core-2.50.0/lib
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3zwz5ywmrrh8m6nqzgw3glq6pilxcphq-systemd-255.2/lib:/nix/store/2l7n2j174m0r2w6g3fa3yhw959d8nsx1-fontconfig-2.15.0-lib/lib:/nix/store/jl5f2wnqjbdqcga98m9fw0vgna1xp3n2-libdbusmenu-glib-16.04.0/lib:/nix/store/5jkv5a5v8iivbjb0b3948wf3hqsacs1f-wayland-1.22.0/lib:/nix/store/3k0rlifw3p7wr1jdag2s1hdsk8f7l78x-libsecret-0.21.2/lib:/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode:/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib:/nix/store/1pmw6vfaf0lq68cwv1nfgrc0gblkvmyx-nss-3.90.1/lib:/nix/store/k1g5iyf2lywnncki9l2kbcnrli6w88d4-nspr-4.35/lib:/nix/store/xx6yxvcrn7vfcb1w24f6ih44jg1j47d7-at-spi2-core-2.50.0/lib:/nix/store/vw8rfrcf4rqc72a5z6lzy4sgn7p6c11z-dbus-1.14.10-lib/lib:/nix/store/lmqz8wx07avf4c5d0qqf0h5hwjni9yrj-libdrm-2.4.120/lib:/nix/store/vig95ag6w2aryc8j9ifcjyqrr7gshjwb-gtk+3-3.24.39/lib:/nix/store/6p9qz968l104i8s7mxfby67hrv7cjmr9-pango-1.51.0/lib:/nix/store/06ddc8n7q9s8q4wwv7b4zdz6h7rdvc7m-cairo-1.18.0/lib:/nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7/lib:/nix/store/swgqynjda7lnl8iivd821nymz9rwvwxz-libXcomposite-0.4.6/lib:/nix/store/4prrpsx9brygmr7q7rcddb02ichk8454-libXdamage-1.1.6/lib:/nix/store/8a30syk0pipph0m1baz281as60q2d33m-libXext-1.3.5/lib:/nix/store/91i5azhpqrbhggpkrh7z23plh47gg8qi-libXfixes-6.0.1/lib:/nix/store/kk23svq1dfg4hd2jrb8dxhbdqla66acr-libXrandr-1.5.4/lib:/nix/store/70r2vsi0ndgr72y6d20rlna50qf0hmff-mesa-23.3.3/lib:/nix/store/8ah0ykrhnb24rppms5dp8nzg1z9n8r40-expat-2.5.0/lib:/nix/store/d34xzgg5adx5l4ps79ppyb98lvyhkgm5-libxcb-1.16/lib:/nix/store/pav3ikskqx8nzynjr09pnd4js0v0hanp-libxkbcommon-1.5.0/lib:/nix/store/0yv9vcyd32dbq8n7iawq0axf3d8w2afv-alsa-lib-1.2.9/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7/lib
    libXext.so.6 -> found: /nix/store/8a30syk0pipph0m1baz281as60q2d33m-libXext-1.3.5/lib
    libxcb.so.1 -> found: /nix/store/d34xzgg5adx5l4ps79ppyb98lvyhkgm5-libxcb-1.16/lib
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7/lib:/nix/store/8a30syk0pipph0m1baz281as60q2d33m-libXext-1.3.5/lib:/nix/store/d34xzgg5adx5l4ps79ppyb98lvyhkgm5-libxcb-1.16/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3zwz5ywmrrh8m6nqzgw3glq6pilxcphq-systemd-255.2/lib:/nix/store/2l7n2j174m0r2w6g3fa3yhw959d8nsx1-fontconfig-2.15.0-lib/lib:/nix/store/jl5f2wnqjbdqcga98m9fw0vgna1xp3n2-libdbusmenu-glib-16.04.0/lib:/nix/store/5jkv5a5v8iivbjb0b3948wf3hqsacs1f-wayland-1.22.0/lib:/nix/store/3k0rlifw3p7wr1jdag2s1hdsk8f7l78x-libsecret-0.21.2/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3zwz5ywmrrh8m6nqzgw3glq6pilxcphq-systemd-255.2/lib:/nix/store/2l7n2j174m0r2w6g3fa3yhw959d8nsx1-fontconfig-2.15.0-lib/lib:/nix/store/jl5f2wnqjbdqcga98m9fw0vgna1xp3n2-libdbusmenu-glib-16.04.0/lib:/nix/store/5jkv5a5v8iivbjb0b3948wf3hqsacs1f-wayland-1.22.0/lib:/nix/store/3k0rlifw3p7wr1jdag2s1hdsk8f7l78x-libsecret-0.21.2/lib:/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/3zwz5ywmrrh8m6nqzgw3glq6pilxcphq-systemd-255.2/lib:/nix/store/2l7n2j174m0r2w6g3fa3yhw959d8nsx1-fontconfig-2.15.0-lib/lib:/nix/store/jl5f2wnqjbdqcga98m9fw0vgna1xp3n2-libdbusmenu-glib-16.04.0/lib:/nix/store/5jkv5a5v8iivbjb0b3948wf3hqsacs1f-wayland-1.22.0/lib:/nix/store/3k0rlifw3p7wr1jdag2s1hdsk8f7l78x-libsecret-0.21.2/lib:/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib:/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/wih69hb04c9y096s2v0bc4kiqvc694qp-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7/lib:/nix/store/wih69hb04c9y096s2v0bc4kiqvc694qp-libxkbfile-1.1.2/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/3zwz5ywmrrh8m6nqzgw3glq6pilxcphq-systemd-255.2/lib:/nix/store/2l7n2j174m0r2w6g3fa3yhw959d8nsx1-fontconfig-2.15.0-lib/lib:/nix/store/jl5f2wnqjbdqcga98m9fw0vgna1xp3n2-libdbusmenu-glib-16.04.0/lib:/nix/store/5jkv5a5v8iivbjb0b3948wf3hqsacs1f-wayland-1.22.0/lib:/nix/store/3k0rlifw3p7wr1jdag2s1hdsk8f7l78x-libsecret-0.21.2/lib:/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib:/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/wih69hb04c9y096s2v0bc4kiqvc694qp-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/x51ly05chwj47xgz5grn48rz5k2mvzlg-libX11-1.8.7/lib:/nix/store/wih69hb04c9y096s2v0bc4kiqvc694qp-libxkbfile-1.1.2/lib:/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/yybsvxnl51ydwdvahfwk3kzvxcp3wan0-vscode-1.86.1
```
