From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.83.1 -> 1.84.0
Date: Sun, 05 Nov 2023 00:33:06 +0000
Message-ID: <265546.c1793592562@nixpkgs.nixlore.dev>
In-Reply-To: <265546@nixpkgs.nixlore.dev>
References: <265546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265546#issuecomment-1793592562
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/f012s4hg1amm0r13kq5hl2z8ww2jvxiq-code.desktop.drv
  /nix/store/mp32w91nxhn7b5vkqn6g066jjbrgpm8q-VSCode_1.84.0_linux-x64.tar.gz.drv
  /nix/store/zwg2ldgrw63jdrsqcsfcmchjgk99z0fj-code-url-handler.desktop.drv
  /nix/store/nmiyvs17399b5gmlznhwhpg6hlj795zn-vscode-1.84.0.drv
these 211 paths will be fetched (96.57 MiB download, 548.75 MiB unpacked):
  /nix/store/4vpj5g0cprbybn6k29rzf1108az9a1ii-alsa-lib-1.2.9
  /nix/store/7ay71ljcrl6b8qib4xpv3929wnrfgppy-alsa-lib-1.2.9-dev
  /nix/store/cy89vbzwfm90v6xvn481qs93pph4zxpk-alsa-topology-conf-1.2.5.1
  /nix/store/d5q2sxp105gf2zl2jrdy3gvjxfdvfmxj-alsa-ucm-conf-1.2.9
  /nix/store/k5j6vpppzrvk810k2w8wlc580prc5vi4-at-spi2-core-2.48.3
  /nix/store/c32pyx7as1g0ib8j54w6pjrag9rbhm3v-at-spi2-core-2.48.3-dev
  /nix/store/jvnzsicy2yqphk4v4cqfd565agzmskk6-audit-3.1.2
  /nix/store/fm4yr0k45plxf2adhbkcm71pm4ml2fx4-auto-patchelf-hook
  /nix/store/7k3wfmf3b6qap73pac7r6sx2chf87fzp-avahi-0.8
  /nix/store/4vblpggdlqg4gkb49az4jyl4lp94m6s4-binutils-wrapper-2.40
  /nix/store/y3nvalp6b8wyr4pw21q15h9w006vrxh9-bzip2-1.0.8-dev
  /nix/store/2dn1nkq2j96673y94ja1n325n1xqzwbh-cairo-1.16.0
  /nix/store/ixjfb86ick641wd3pn74a2qqiqiry9ir-cairo-1.16.0-dev
  /nix/store/36r63mp6pi1mymcqzwb0rnc7z2x249i6-cryptsetup-2.6.1
  /nix/store/6m7yg7v878jwcm1l6y6yb3ifgz97r9m5-cups-2.4.7
  /nix/store/zj01qkfyldf3hlf3nhr10zjgp4x2dyjv-cups-2.4.7-dev
  /nix/store/5zimqily9jwyn0hcsh3qhqjji9czwxxh-cups-2.4.7-lib
  /nix/store/jzl1pnn3jjc84yys1kc98srzrhsgbmqv-curl-8.4.0
  /nix/store/m2c22s8d93ygfi7pml19bmmip1hwgnsl-curl-8.4.0-bin
  /nix/store/d5q1c17ii7mxmk7q2qakg64slj1brl9p-curl-8.4.0-dev
  /nix/store/c7s1n0az9rhvpqnz91l9gcwjjd3i93kq-curl-8.4.0-man
  /nix/store/7wd4zsk0d8jkqhq2dfb1bwygm96g16dl-db-4.8.30
  /nix/store/n742zqfsr1aa4c64h7801w66j3m0rc9f-dbus-1.14.10
  /nix/store/wlnnj1r9vld4bd0v21n9ajwm34y042mc-dbus-1.14.10-dev
  /nix/store/7yq59rdhqbcb9m1mj84dnq2bmhbajvpl-dbus-1.14.10-lib
  /nix/store/807kdsl4mf5h05q3pvz44hwh6j8gg7ly-dconf-0.40.0-lib
  /nix/store/4q8k90jifrjkb5p3myxdgiyracsy8b30-dejavu-fonts-minimal-2.37
  /nix/store/0f115xhikbs29axdfxgxpcjjhc3mqj4j-desktop-file-utils-0.26
  /nix/store/96k42n8q5nqf29cha8v7n9clvfq0synx-die-hook
  /nix/store/r7mv97lwmvvlnrlnv8xy39y7kg84hw9j-dns-root-data-2019-01-11
  /nix/store/dggyhdillm464x1197ki8pd7l7zqs6cw-electron-asar-3.2.4
  /nix/store/7xij0d6249jis83dvcqx1xd10dzbcclg-elfutils-0.189
  /nix/store/myiv35r1p20w0437kdm1hqwvyx8myc6j-expand-response-params
  /nix/store/4rrd2p4db74nf732nm98bhd47zqg5k2d-expat-2.5.0-dev
  /nix/store/bk97a556az7l8m7gqqpaxhwa8sbk1dhv-fontconfig-2.14.2
  /nix/store/ir6g787nab1xb62pw6yp1qs62qjks3h0-fontconfig-2.14.2-bin
  /nix/store/0rxzqwi3a5kp206x2j64yy8n2qnkrc4c-fontconfig-2.14.2-dev
  /nix/store/k9vkswrs5948zspw7aycw8amjap48k2n-fontconfig-2.14.2-lib
  /nix/store/58jzh38bv85qm1p8z27a7dzcnaq29x22-freetype-2.13.2
  /nix/store/kbbyb2xs80qwxdj2mrp3p1vq6a0g5fkn-freetype-2.13.2-dev
  /nix/store/ig1yhrqy59grblzbfw0a5hahrdacg3d2-fribidi-1.0.13
  /nix/store/gynskqkz9vvq9b0wfipcgc3pjz2y8hkn-fribidi-1.0.13-dev
  /nix/store/01826v7q0a5l9ppbacg3lw137c43ancj-gdk-pixbuf-2.42.10
  /nix/store/r317kcdw07xfyalkd5q6nmxkrcn55j1l-gdk-pixbuf-2.42.10-dev
  /nix/store/zrq9b75k3sv0l45n66rz72c4h03i1dbw-glib-2.76.4
  /nix/store/2z3arz5ni43qdkbk95pmkl25kf77ww3i-glib-2.76.4-bin
  /nix/store/9mfjj1p9xkx1dzpbd20jfd5xbj0l5gan-glib-2.76.4-dev
  /nix/store/q5hb3hc2sh0ddnygf5xc6df6qhnvq32g-glibc-iconv-2.38
  /nix/store/bsb4z6yw6v3kz7vmf1m4gh4flf9kj1ck-gmp-with-cxx-6.3.0
  /nix/store/d7jpx7lqlz35q5mag07jgq9vk75sx5nq-gmp-with-cxx-6.3.0-dev
  /nix/store/30j8qh1v3sd303vhzqabk3chbq9v9wp7-gnupg-2.4.1
  /nix/store/yqccahafbj2wx6rh8az12dkn52d0l36p-gnutls-3.8.1
  /nix/store/f5rw6p4m5s99c6y2xfh7wx0lzlkazfx2-gobject-introspection-1.76.1
  /nix/store/5vw95s03y5n94h0gc9985rar580m083h-graphite2-1.3.14
  /nix/store/pj9gw73ldjrygzsxvcrsl6rywbpw5n8j-graphite2-1.3.14-dev
  /nix/store/drdhg1pghyl0dvmngkadv6viv8jrm0zc-gsettings-desktop-schemas-44.0
  /nix/store/6qp789r70ka5ahxfzrr9l3h6szclsgsr-gtk+3-3.24.38
  /nix/store/dvs48jxdj47jp2z62sk8c9jwsbgbblss-gtk+3-3.24.38-dev
  /nix/store/xn97j65ccmd0gk6n05psdbd05x237k2l-harfbuzz-7.3.0
  /nix/store/hxzw1lwd4rqs8x42lwnb1kcc07pw8lf2-harfbuzz-7.3.0-dev
  /nix/store/2vnkjyjgcb0ldcycsg56cc56klsjmmgx-hwdata-0.374
  /nix/store/yfgx55jagykay6dwh0aq4vi29l82fc30-icu4c-73.2
  /nix/store/yfaywdajl7wr612khypmds6rd69pgpdw-icu4c-73.2-dev
  /nix/store/k36hlya6iich1gln3nrpgycmvhmn6f5j-iptables-1.8.9
  /nix/store/bmj2x4aqp198j313mlzmca6dgf1y86k1-iso-codes-4.15.0
  /nix/store/ndc2l8gyajdfpagccpiymacnmpnmn50i-json-c-0.16
  /nix/store/mnv7pgf4p2swklckjlaml9smgyngf8xf-json-glib-1.6.6
  /nix/store/hfdqivgjr86fimxs44khhr7ai2kqk893-libGL-1.6.0
  /nix/store/843sjip7qjsjq412rdhpb035vm93hg6w-libGL-1.6.0-dev
  /nix/store/pprk91mwxxfx36bqz26pr5bhph6q60kg-libICE-1.1.1
  /nix/store/fxv85f1k7wwx8m149xxxzkvqx30w62b6-libICE-1.1.1-dev
  /nix/store/fxqd0mzxjd9a0xi76j1xxa3za2yfcc73-libSM-1.2.4
  /nix/store/kbl382qpiy1nv8i432kbfg1fmv062v43-libSM-1.2.4-dev
  /nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7
  /nix/store/3ggcnykapn5ks74b4f7470n79444fwyr-libX11-1.8.7-dev
  /nix/store/r46vybk5xnhy05ksaidjfjaxhpshf2p0-libXScrnSaver-1.2.4
  /nix/store/br88xv683xdj6naqqg0ss822c8454cnc-libXau-1.0.11
  /nix/store/fswnrqhs4bq4gzbml6n4wd3fljgxr0q9-libXau-1.0.11-dev
  /nix/store/yq6f1jpxqmdy9n0ljcqj7x6zlvx2a599-libXcomposite-0.4.6
  /nix/store/whsx02ym6g30z9rfi85rr8y1jbgqnjyy-libXcomposite-0.4.6-dev
  /nix/store/ncx0rw8c2b8bvbxfqnsvs70vqw35a28k-libXcursor-1.2.1
  /nix/store/iv42p9izf34nf1zd3cixga0nav14iizf-libXcursor-1.2.1-dev
  /nix/store/6m7jp08izz9gkfvzyh91ky9xsw6a7saz-libXdamage-1.1.6
  /nix/store/xjx59ky3a2grfgb63kii7ldx9vhfj0h8-libXdamage-1.1.6-dev
  /nix/store/0639zxn6a7dxlcl7hwi0wcj2gjrlclij-libXdmcp-1.1.4
  /nix/store/f31xbvqyrzj72b0p0id38gxdx6adh5a4-libXext-1.3.5
  /nix/store/0nc0hc6z0wcrr510kp17y4ijks0qkz6m-libXext-1.3.5-dev
  /nix/store/gqcjjjrsz3640dhgz6ph6c26n6kdyp42-libXfixes-6.0.1
  /nix/store/3gyzlsirm41nniq146k6vlaj4whif5zi-libXfixes-6.0.1-dev
  /nix/store/n2yqvf9chla8d1y8yfii6293n1lz091q-libXft-2.3.8
  /nix/store/zkpq1waxyhbp36gkkv1ip9z1v3d79jjp-libXft-2.3.8-dev
  /nix/store/yq5a3632pkxcsvd8zk9d3aggn612mkkm-libXi-1.8.1
  /nix/store/16i6g7jij60aany5zxlpzc5ki6k2icqb-libXi-1.8.1-dev
  /nix/store/4xkx0a9j1dk01l0a3clxc6jync3g1xbr-libXinerama-1.1.5
  /nix/store/ca0a4x62zy8y0rnqbb6ag1ygwn1vp4rd-libXinerama-1.1.5-dev
  /nix/store/yv4h6cbrk55019lmzvb96xrn3cm56vbm-libXrandr-1.5.3
  /nix/store/fzbyy2g8wg6iqr4pif5va8mx7763wa7l-libXrandr-1.5.3-dev
  /nix/store/n63svrzhz7jz1k60bypq4im9cyl262jm-libXrender-0.9.11
  /nix/store/5wdb7rmz02w5f354rsdn8yy1sf4g1cgy-libXrender-0.9.11-dev
  /nix/store/qz5n5lpzk4cxvqlvhq2wkxcaz24nypfg-libXtst-1.2.4
  /nix/store/jgzyvki60s5wlindfrv7a8w4qckc5n1c-libXxf86vm-1.1.5
  /nix/store/hih5xafgmy9lvagwzajdgzj05g5l99hw-libXxf86vm-1.1.5-dev
  /nix/store/i7lqshn6hgpznfp3b9hbpkg8iy65ximf-libapparmor-3.1.6
  /nix/store/x3q760hm3rqi72vpqcv4552wyx7x3z9i-libargon2-20190702
  /nix/store/zl281j8wcryac4pk0akxvmx4655dvdlk-libassuan-2.5.6
  /nix/store/j9w60yw35yhffpxv8jfmfzridrmbzpya-libbpf-1.2.2
  /nix/store/75dpdj6bz8pglnbkw2f3ckd6a9fc26na-libcbor-unstable-2023-01-29
  /nix/store/1ah9cdjvzhpp6mq1rrjslpqbliqk101h-libdaemon-0.14
  /nix/store/h6d58sl20s599zdmx7s060rnq2r69ypy-libdatrie-2019-12-20-lib
  /nix/store/ki392bxs2665xm5w83kfahlkaj1i9g6x-libdbusmenu-glib-16.04.0
  /nix/store/lsx6fhyyyrym3wg9xln2lhaj9lnsii5h-libdeflate-1.18
  /nix/store/qdwkcdm1mb2dnh96cigd2vma2x5gxyfm-libdrm-2.4.116
  /nix/store/vvbwyw9bfs19m6wkfvl4pc4g4yqzl1f9-libdrm-2.4.116-bin
  /nix/store/rf863vb01j35ki1jgvhdhjma0vixdajl-libdrm-2.4.116-dev
  /nix/store/0hl87f5v60gahn3bckh7f0hkwbpvakdz-libelf-0.8.13
  /nix/store/jkfhz54j6l2937ykyhslamlqrnpv3kzy-libepoxy-1.5.10
  /nix/store/wiz5r9q75vb5av237ipihvm895w0p00a-libevent-2.1.12
  /nix/store/hp2gy863515lcv0gv8773yj2364ipfiz-libffi-3.4.4-dev
  /nix/store/m42f8shhclq33lbgli7jh7did785kml5-libfido2-1.13.0
  /nix/store/lz2mrvh4kr055fclynpqhl3kp2pci2ab-libgcrypt-1.10.2
  /nix/store/3nbvki8kpyni8nq8q6dbzhrmrpgcbvyz-libglvnd-1.6.0
  /nix/store/wdcfmwcibfn130xmsgrrs2627zc9fchy-libglvnd-1.6.0-dev
  /nix/store/70ghaz9jq8xsh0f4dry7inx8q9ab3wg1-libgpg-error-1.47
  /nix/store/fx79hsdrhwy61yv2yr370k5zyhzqjay4-libjpeg-turbo-2.1.5.1
  /nix/store/b86awlldbimxji1lp2vh3m6ybb94r0c4-libjpeg-turbo-2.1.5.1-bin
  /nix/store/vaxf262icz3xysvhnfj3csb595ia636y-libjpeg-turbo-2.1.5.1-dev
  /nix/store/yrdmz8swf7csz15qa5mpjjawn90xq2nz-libkrb5-1.20.2
  /nix/store/madzakmmmwifnajk9v0ll3lsn90479qg-libkrb5-1.20.2-dev
  /nix/store/dl08sniblgycgw9nvy03qcgamcrwl3g0-libmicrohttpd-0.9.71
  /nix/store/5317aia712546q8ya5vl908vjbchqd76-libmnl-1.0.5
  /nix/store/zf2kz0av53q64nlmg4vdqvjd87yl73ib-libnetfilter_conntrack-1.0.9
  /nix/store/8bc3dc0h8bv060wr5ry1cpb0dbpcyzvk-libnfnetlink-1.0.2
  /nix/store/b21zfkap7kasirxv8w7jbdx41lpwyp2p-libnftnl-1.2.6
  /nix/store/3c2wdridm30idmj4ivwai7y6cdhbjnii-libnl-3.7.0
  /nix/store/nsg1j4iqbla8jaa70chhxk6bsnfv6frr-libpaper-1.1.28
  /nix/store/snsq51gml46ydli1ys1qa6wnfmz49nac-libpcap-1.10.4
  /nix/store/sf51vza17iqfvggf52398pyryhq9zkay-libpciaccess-0.17
  /nix/store/a46nf6mzygm6nv8dkis6mybm8363inhc-libpng-apng-1.6.40
  /nix/store/5lywvpn9w0914caa3n1ib92xlahb0hvl-libpng-apng-1.6.40-dev
  /nix/store/l2ahya02540y5rr6a1val4q11j3phxdk-libpsl-0.21.2
  /nix/store/090fi55giyisb0glc2lmng7wrz01jr6w-librsvg-2.56.3
  /nix/store/70sh6b1k3xlr5cfj689h4swxg40d8znb-librsvg-2.56.3-dev
  /nix/store/3fvslnfi8r7cy87k94igz7wxs6gqipyk-libsecret-0.20.5
  /nix/store/59arpa7h05psn002czr8dgciajf1p43f-libsecret-0.20.5-dev
  /nix/store/2h72q86lyrpygmfi4rdd1whgcd59nl44-libselinux-3.3
  /nix/store/6rwnb3n54cjv7d5cr5f38s9rv0rpkqi6-libsoup-2.74.3
  /nix/store/3zqq7flzvzby8irl2291n367rggss4y0-libsoup-3.4.2
  /nix/store/52hxyiglyxnkq5dp5nrq8fi503821ka3-libssh2-1.11.0
  /nix/store/bvf4v2iwkmn6bdf98imjah9dpprgbd00-libssh2-1.11.0-dev
  /nix/store/j8dgmz8w8yid4axp6p202fclam8c0z96-libtasn1-4.19.0
  /nix/store/0rmkxsmvji9m3yx9m197c6gkdg82jkvh-libthai-0.1.29
  /nix/store/nak85vijcifqk68p1icd4whydcxb7i16-libtiff-4.5.1
  /nix/store/m5xvg59hgb9hmicw771i93hljwhzb9bz-libtiff-4.5.1-bin
  /nix/store/p902wdb0mjsbc9frdd3yv85qbwc9qjc8-libtiff-4.5.1-dev
  /nix/store/rrarp3qx2rk4asn8vv7bsbrf7vgw3nmn-libusb-1.0.26
  /nix/store/hba5ja1cri7jd7gvw77dqxsvsccijhz8-libuv-1.46.0
  /nix/store/ik1j71pxbz67ggl8kq8viacilnwb3rq7-libuv-1.46.0-dev
  /nix/store/aw8hfaawrydmglj5i1zg39jskn8y1d4p-libxcb-1.16
  /nix/store/qy1mf9h5yr21h2rdw7makccivzlhi5cs-libxcb-1.16-dev
  /nix/store/1ln0k3virilh6f30gy5g26hpxy9dcc5z-libxkbcommon-1.5.0
  /nix/store/xg1rlpc3kmn3abdymn1mfkzmpymlr9da-libxkbfile-1.1.2
  /nix/store/bbhs5ib81a9i1jbl1sk5nwq80v4c961g-libxkbfile-1.1.2-dev
  /nix/store/7xxsfn0i6b1p9pka908zbpb2175vbrj6-libxshmfence-1.3.2
  /nix/store/hvil6kjkc4jpnjs2n72h4s7a25zd35bl-libxshmfence-1.3.2-dev
  /nix/store/xf22x8661k2j8vb8k0gjw8saj3gbnnbg-linux-pam-1.5.2
  /nix/store/4iajj5xvjys2bis1g8kvrj43c2khw9aj-lvm2-2.03.22-lib
  /nix/store/y7kq9vcgrgs5rbngzcfd2y6hawcpzfgw-make-shell-wrapper-hook
  /nix/store/7wxw1dkd6pn6wd5zidd8096m6fknacrg-mesa-23.1.9
  /nix/store/n9hapg4n3sj9gkd795q5r3zr9k6kj3kg-mesa-23.1.9-dev
  /nix/store/smqx9w1bq1ybys62yzmsrxx973ls8rjh-mirrors-list
  /nix/store/f8fxvcf4qq4kwhbz7qw78wgdzdq4gskw-nettle-3.9.1
  /nix/store/d98v4dpqa6agr6a7yrwpsj53v5padgj1-nghttp2-1.57.0
  /nix/store/hy8fzhykr62wxghsyy6nyyvlvbppfc3m-nghttp2-1.57.0-dev
  /nix/store/hkzbig6n9wr15nr6p8w699931vdnfkdk-nghttp2-1.57.0-lib
  /nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2
  /nix/store/yp2kr1l9k7ac7yp6mdhb4w58z2znjxv1-npth-1.6
  /nix/store/is5mp6j3wpzmblbk272xnfd57x5x2n9r-nspr-4.35
  /nix/store/0nb84rxdp2m3w7bamjmph0bb5yb7ql19-nspr-4.35-dev
  /nix/store/qjjf4gyp78kv1zhbygpjxhjy2awwv7m2-nss-3.90
  /nix/store/pwn8hcavc674ma3crx08i7jx16wpkg16-nss-3.90-dev
  /nix/store/0hrm61kz7xs07192zck6czvfz78qlh4w-openssl-3.0.11
  /nix/store/dny4x736q5bxng55jgmf5zl0ys3bj4zw-openssl-3.0.11-bin
  /nix/store/mvl4lw9v8p9f6hlw258j2slrhy7gjggl-openssl-3.0.11-dev
  /nix/store/jjv2y3v825qww6y7k1sxy2hz7ci92w6p-p11-kit-0.25.0
  /nix/store/0xy54x90g2661i3qpjaipsjjjlvpmc85-pango-1.50.14
  /nix/store/rhnlc2mg16429dbav9h9js285l4gd84z-pango-1.50.14-bin
  /nix/store/l2mk5isd2ad2ri3z41lr9y00qa201z08-pango-1.50.14-dev
  /nix/store/s1y5z8yg8d476r2l85kbi0m5nnp5j8zn-pcre-8.45
  /nix/store/rv1basa8rcvm2ac3l6gb3fsqnxvi4l88-pcsclite-1.9.5
  /nix/store/ln5nawph2b93bdmwn6mkm1ssskf83cz2-pixman-0.42.2
  /nix/store/lc2jahzi3cfafgyzf0mjmykmw2jkp81i-publicsuffix-list-unstable-2023-02-16
  /nix/store/g63163zsval1qph5q5pg1bq5szmg71da-python3-3.11.5-env
  /nix/store/4bngkxfpm07d0bj00hcfncjiy6ww8fl8-python3.11-pyelftools-0.29
  /nix/store/x8gff7zw0xn2kzj0xi36kwkwh5irl9mw-ripgrep-13.0.0
  /nix/store/hklmsy2ilprrywn1ppyad7aaglx2zvg4-shared-mime-info-2.2
  /nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3
  /nix/store/dwnkgpxy91j38si1rx95i6qrdhxp5hpd-systemd-254.3-dev
  /nix/store/p1qr87lnyvqzxg815w5gyxgkd5qv5rzc-tpm2-tss-4.0.1
  /nix/store/cwlgf1mhcqfh5h881pfzqdda69ijskzh-tracker-3.5.3
  /nix/store/g3xn64zdz2bys3yn2f42v92i0g45g7zc-unbound-1.18.0-lib
  /nix/store/8ksjsax1pyzpk416g3n112nij5g5zzm8-unzip-6.0
  /nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0
  /nix/store/kmsmd0ss4741svr6a3107980l7sc6ird-wayland-1.22.0-bin
  /nix/store/rmpqrclq36m450kkvdrj4l0fyicgiwy8-wayland-1.22.0-dev
  /nix/store/748k4y5n3m985kxws0jk37vq8ad22jbg-wayland-protocols-1.32
  /nix/store/spqagm342w27b6q7q15mrvhzafr36w7p-wrap-gapps-hook
  /nix/store/y0kgn13zvn5m0qd5rqmaf82ibb7a6mi3-xcb-util-0.4.1
  /nix/store/36zynba2fw463yrfv5yhp5wjcsrhm9cn-xcb-util-0.4.1-dev
  /nix/store/by6ars9d7v4fdd54wbvlss7k71xmkapm-xkeyboard-config-2.39
  /nix/store/a8wxmz6hcvlpb44z3kf19mzcgak5zqlm-xorgproto-2023.2
  /nix/store/vw2lf67sjsw296fky7gf62525s71y8lv-xz-5.4.4-dev
copying path '/nix/store/4q8k90jifrjkb5p3myxdgiyracsy8b30-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/a8wxmz6hcvlpb44z3kf19mzcgak5zqlm-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cy89vbzwfm90v6xvn481qs93pph4zxpk-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/d5q2sxp105gf2zl2jrdy3gvjxfdvfmxj-alsa-ucm-conf-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/96k42n8q5nqf29cha8v7n9clvfq0synx-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/drdhg1pghyl0dvmngkadv6viv8jrm0zc-gsettings-desktop-schemas-44.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7wd4zsk0d8jkqhq2dfb1bwygm96g16dl-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/jvnzsicy2yqphk4v4cqfd565agzmskk6-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/748k4y5n3m985kxws0jk37vq8ad22jbg-wayland-protocols-1.32' from 'https://cache.nixos.org'...
copying path '/nix/store/8ksjsax1pyzpk416g3n112nij5g5zzm8-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/myiv35r1p20w0437kdm1hqwvyx8myc6j-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/x8gff7zw0xn2kzj0xi36kwkwh5irl9mw-ripgrep-13.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bmj2x4aqp198j313mlzmca6dgf1y86k1-iso-codes-4.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7xij0d6249jis83dvcqx1xd10dzbcclg-elfutils-0.189' from 'https://cache.nixos.org'...
copying path '/nix/store/r7mv97lwmvvlnrlnv8xy39y7kg84hw9j-dns-root-data-2019-01-11' from 'https://cache.nixos.org'...
copying path '/nix/store/c7s1n0az9rhvpqnz91l9gcwjjd3i93kq-curl-8.4.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/y3nvalp6b8wyr4pw21q15h9w006vrxh9-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4rrd2p4db74nf732nm98bhd47zqg5k2d-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4vpj5g0cprbybn6k29rzf1108az9a1ii-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/bk97a556az7l8m7gqqpaxhwa8sbk1dhv-fontconfig-2.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4vblpggdlqg4gkb49az4jyl4lp94m6s4-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/q5hb3hc2sh0ddnygf5xc6df6qhnvq32g-glibc-iconv-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/ig1yhrqy59grblzbfw0a5hahrdacg3d2-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/bsb4z6yw6v3kz7vmf1m4gh4flf9kj1ck-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5vw95s03y5n94h0gc9985rar580m083h-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/2vnkjyjgcb0ldcycsg56cc56klsjmmgx-hwdata-0.374' from 'https://cache.nixos.org'...
copying path '/nix/store/yfgx55jagykay6dwh0aq4vi29l82fc30-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ndc2l8gyajdfpagccpiymacnmpnmn50i-json-c-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/pprk91mwxxfx36bqz26pr5bhph6q60kg-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/br88xv683xdj6naqqg0ss822c8454cnc-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/i7lqshn6hgpznfp3b9hbpkg8iy65ximf-libapparmor-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/0639zxn6a7dxlcl7hwi0wcj2gjrlclij-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/gynskqkz9vvq9b0wfipcgc3pjz2y8hkn-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x3q760hm3rqi72vpqcv4552wyx7x3z9i-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/75dpdj6bz8pglnbkw2f3ckd6a9fc26na-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/pj9gw73ldjrygzsxvcrsl6rywbpw5n8j-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fswnrqhs4bq4gzbml6n4wd3fljgxr0q9-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fxv85f1k7wwx8m149xxxzkvqx30w62b6-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7ay71ljcrl6b8qib4xpv3929wnrfgppy-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fxqd0mzxjd9a0xi76j1xxa3za2yfcc73-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/1ah9cdjvzhpp6mq1rrjslpqbliqk101h-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/d7jpx7lqlz35q5mag07jgq9vk75sx5nq-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h6d58sl20s599zdmx7s060rnq2r69ypy-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/j9w60yw35yhffpxv8jfmfzridrmbzpya-libbpf-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lsx6fhyyyrym3wg9xln2lhaj9lnsii5h-libdeflate-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/0hl87f5v60gahn3bckh7f0hkwbpvakdz-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/wiz5r9q75vb5av237ipihvm895w0p00a-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/hp2gy863515lcv0gv8773yj2364ipfiz-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/70ghaz9jq8xsh0f4dry7inx8q9ab3wg1-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/fx79hsdrhwy61yv2yr370k5zyhzqjay4-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/yrdmz8swf7csz15qa5mpjjawn90xq2nz-libkrb5-1.20.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3c2wdridm30idmj4ivwai7y6cdhbjnii-libnl-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8bc3dc0h8bv060wr5ry1cpb0dbpcyzvk-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/nsg1j4iqbla8jaa70chhxk6bsnfv6frr-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/5317aia712546q8ya5vl908vjbchqd76-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/kbl382qpiy1nv8i432kbfg1fmv062v43-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sf51vza17iqfvggf52398pyryhq9zkay-libpciaccess-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/j8dgmz8w8yid4axp6p202fclam8c0z96-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a46nf6mzygm6nv8dkis6mybm8363inhc-libpng-apng-1.6.40' from 'https://cache.nixos.org'...
copying path '/nix/store/aw8hfaawrydmglj5i1zg39jskn8y1d4p-libxcb-1.16' from 'https://cache.nixos.org'...
copying path '/nix/store/hba5ja1cri7jd7gvw77dqxsvsccijhz8-libuv-1.46.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zf2kz0av53q64nlmg4vdqvjd87yl73ib-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/0rmkxsmvji9m3yx9m197c6gkdg82jkvh-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/rrarp3qx2rk4asn8vv7bsbrf7vgw3nmn-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/7xxsfn0i6b1p9pka908zbpb2175vbrj6-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qdwkcdm1mb2dnh96cigd2vma2x5gxyfm-libdrm-2.4.116' from 'https://cache.nixos.org'...
copying path '/nix/store/b21zfkap7kasirxv8w7jbdx41lpwyp2p-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/xf22x8661k2j8vb8k0gjw8saj3gbnnbg-linux-pam-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/b86awlldbimxji1lp2vh3m6ybb94r0c4-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4iajj5xvjys2bis1g8kvrj43c2khw9aj-lvm2-2.03.22-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/nak85vijcifqk68p1icd4whydcxb7i16-libtiff-4.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/y7kq9vcgrgs5rbngzcfd2y6hawcpzfgw-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/hvil6kjkc4jpnjs2n72h4s7a25zd35bl-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/58jzh38bv85qm1p8z27a7dzcnaq29x22-freetype-2.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/5lywvpn9w0914caa3n1ib92xlahb0hvl-libpng-apng-1.6.40-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lz2mrvh4kr055fclynpqhl3kp2pci2ab-libgcrypt-1.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ik1j71pxbz67ggl8kq8viacilnwb3rq7-libuv-1.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zl281j8wcryac4pk0akxvmx4655dvdlk-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/smqx9w1bq1ybys62yzmsrxx973ls8rjh-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/f8fxvcf4qq4kwhbz7qw78wgdzdq4gskw-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/d98v4dpqa6agr6a7yrwpsj53v5padgj1-nghttp2-1.57.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hkzbig6n9wr15nr6p8w699931vdnfkdk-nghttp2-1.57.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/vaxf262icz3xysvhnfj3csb595ia636y-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vvbwyw9bfs19m6wkfvl4pc4g4yqzl1f9-libdrm-2.4.116-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/is5mp6j3wpzmblbk272xnfd57x5x2n9r-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/yp2kr1l9k7ac7yp6mdhb4w58z2znjxv1-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/36r63mp6pi1mymcqzwb0rnc7z2x249i6-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jjv2y3v825qww6y7k1sxy2hz7ci92w6p-p11-kit-0.25.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0hrm61kz7xs07192zck6czvfz78qlh4w-openssl-3.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/7wxw1dkd6pn6wd5zidd8096m6fknacrg-mesa-23.1.9' from 'https://cache.nixos.org'...
copying path '/nix/store/qy1mf9h5yr21h2rdw7makccivzlhi5cs-libxcb-1.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m5xvg59hgb9hmicw771i93hljwhzb9bz-libtiff-4.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/s1y5z8yg8d476r2l85kbi0m5nnp5j8zn-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/rf863vb01j35ki1jgvhdhjma0vixdajl-libdrm-2.4.116-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/snsq51gml46ydli1ys1qa6wnfmz49nac-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/hy8fzhykr62wxghsyy6nyyvlvbppfc3m-nghttp2-1.57.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0nb84rxdp2m3w7bamjmph0bb5yb7ql19-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rv1basa8rcvm2ac3l6gb3fsqnxvi4l88-pcsclite-1.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/k9vkswrs5948zspw7aycw8amjap48k2n-fontconfig-2.14.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/madzakmmmwifnajk9v0ll3lsn90479qg-libkrb5-1.20.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kbbyb2xs80qwxdj2mrp3p1vq6a0g5fkn-freetype-2.13.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ln5nawph2b93bdmwn6mkm1ssskf83cz2-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2h72q86lyrpygmfi4rdd1whgcd59nl44-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/m42f8shhclq33lbgli7jh7did785kml5-libfido2-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lc2jahzi3cfafgyzf0mjmykmw2jkp81i-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/4bngkxfpm07d0bj00hcfncjiy6ww8fl8-python3.11-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/p1qr87lnyvqzxg815w5gyxgkd5qv5rzc-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/30j8qh1v3sd303vhzqabk3chbq9v9wp7-gnupg-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ir6g787nab1xb62pw6yp1qs62qjks3h0-fontconfig-2.14.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/kmsmd0ss4741svr6a3107980l7sc6ird-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/g3xn64zdz2bys3yn2f42v92i0g45g7zc-unbound-1.18.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/y0kgn13zvn5m0qd5rqmaf82ibb7a6mi3-xcb-util-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l2ahya02540y5rr6a1val4q11j3phxdk-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/k36hlya6iich1gln3nrpgycmvhmn6f5j-iptables-1.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/36zynba2fw463yrfv5yhp5wjcsrhm9cn-xcb-util-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rmpqrclq36m450kkvdrj4l0fyicgiwy8-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0rxzqwi3a5kp206x2j64yy8n2qnkrc4c-fontconfig-2.14.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/by6ars9d7v4fdd54wbvlss7k71xmkapm-xkeyboard-config-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/vw2lf67sjsw296fky7gf62525s71y8lv-xz-5.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zrq9b75k3sv0l45n66rz72c4h03i1dbw-glib-2.76.4' from 'https://cache.nixos.org'...
copying path '/nix/store/p902wdb0mjsbc9frdd3yv85qbwc9qjc8-libtiff-4.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f31xbvqyrzj72b0p0id38gxdx6adh5a4-libXext-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/7yq59rdhqbcb9m1mj84dnq2bmhbajvpl-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/yq6f1jpxqmdy9n0ljcqj7x6zlvx2a599-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/n63svrzhz7jz1k60bypq4im9cyl262jm-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/3ggcnykapn5ks74b4f7470n79444fwyr-libX11-1.8.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gqcjjjrsz3640dhgz6ph6c26n6kdyp42-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xg1rlpc3kmn3abdymn1mfkzmpymlr9da-libxkbfile-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/yqccahafbj2wx6rh8az12dkn52d0l36p-gnutls-3.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/g63163zsval1qph5q5pg1bq5szmg71da-python3-3.11.5-env' from 'https://cache.nixos.org'...
copying path '/nix/store/qjjf4gyp78kv1zhbygpjxhjy2awwv7m2-nss-3.90' from 'https://cache.nixos.org'...
copying path '/nix/store/yfaywdajl7wr612khypmds6rd69pgpdw-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r46vybk5xnhy05ksaidjfjaxhpshf2p0-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/3gyzlsirm41nniq146k6vlaj4whif5zi-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6m7jp08izz9gkfvzyh91ky9xsw6a7saz-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/4xkx0a9j1dk01l0a3clxc6jync3g1xbr-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/yq5a3632pkxcsvd8zk9d3aggn612mkkm-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jgzyvki60s5wlindfrv7a8w4qckc5n1c-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/0nc0hc6z0wcrr510kp17y4ijks0qkz6m-libXext-1.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n2yqvf9chla8d1y8yfii6293n1lz091q-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/yv4h6cbrk55019lmzvb96xrn3cm56vbm-libXrandr-1.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/whsx02ym6g30z9rfi85rr8y1jbgqnjyy-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fm4yr0k45plxf2adhbkcm71pm4ml2fx4-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/xjx59ky3a2grfgb63kii7ldx9vhfj0h8-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ca0a4x62zy8y0rnqbb6ag1ygwn1vp4rd-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ncx0rw8c2b8bvbxfqnsvs70vqw35a28k-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5wdb7rmz02w5f354rsdn8yy1sf4g1cgy-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hih5xafgmy9lvagwzajdgzj05g5l99hw-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3nbvki8kpyni8nq8q6dbzhrmrpgcbvyz-libglvnd-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bbhs5ib81a9i1jbl1sk5nwq80v4c961g-libxkbfile-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qz5n5lpzk4cxvqlvhq2wkxcaz24nypfg-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/zkpq1waxyhbp36gkkv1ip9z1v3d79jjp-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/16i6g7jij60aany5zxlpzc5ki6k2icqb-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fzbyy2g8wg6iqr4pif5va8mx7763wa7l-libXrandr-1.5.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n9hapg4n3sj9gkd795q5r3zr9k6kj3kg-mesa-23.1.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n742zqfsr1aa4c64h7801w66j3m0rc9f-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/iv42p9izf34nf1zd3cixga0nav14iizf-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wlnnj1r9vld4bd0v21n9ajwm34y042mc-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dny4x736q5bxng55jgmf5zl0ys3bj4zw-openssl-3.0.11-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/52hxyiglyxnkq5dp5nrq8fi503821ka3-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1ln0k3virilh6f30gy5g26hpxy9dcc5z-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jzl1pnn3jjc84yys1kc98srzrhsgbmqv-curl-8.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hfdqivgjr86fimxs44khhr7ai2kqk893-libGL-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wdcfmwcibfn130xmsgrrs2627zc9fchy-libglvnd-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jkfhz54j6l2937ykyhslamlqrnpv3kzy-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/mvl4lw9v8p9f6hlw258j2slrhy7gjggl-openssl-3.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dl08sniblgycgw9nvy03qcgamcrwl3g0-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/m2c22s8d93ygfi7pml19bmmip1hwgnsl-curl-8.4.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/843sjip7qjsjq412rdhpb035vm93hg6w-libGL-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2' from 'https://cache.nixos.org'...
copying path '/nix/store/pwn8hcavc674ma3crx08i7jx16wpkg16-nss-3.90-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3' from 'https://cache.nixos.org'...
copying path '/nix/store/bvf4v2iwkmn6bdf98imjah9dpprgbd00-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2z3arz5ni43qdkbk95pmkl25kf77ww3i-glib-2.76.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/01826v7q0a5l9ppbacg3lw137c43ancj-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/0f115xhikbs29axdfxgxpcjjhc3mqj4j-desktop-file-utils-0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/807kdsl4mf5h05q3pvz44hwh6j8gg7ly-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/7k3wfmf3b6qap73pac7r6sx2chf87fzp-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/3fvslnfi8r7cy87k94igz7wxs6gqipyk-libsecret-0.20.5' from 'https://cache.nixos.org'...
copying path '/nix/store/mnv7pgf4p2swklckjlaml9smgyngf8xf-json-glib-1.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/3zqq7flzvzby8irl2291n367rggss4y0-libsoup-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xn97j65ccmd0gk6n05psdbd05x237k2l-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hklmsy2ilprrywn1ppyad7aaglx2zvg4-shared-mime-info-2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2dn1nkq2j96673y94ja1n325n1xqzwbh-cairo-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6rwnb3n54cjv7d5cr5f38s9rv0rpkqi6-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/dwnkgpxy91j38si1rx95i6qrdhxp5hpd-systemd-254.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d5q1c17ii7mxmk7q2qakg64slj1brl9p-curl-8.4.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/zwg2ldgrw63jdrsqcsfcmchjgk99z0fj-code-url-handler.desktop.drv'...
building '/nix/store/f012s4hg1amm0r13kq5hl2z8ww2jvxiq-code.desktop.drv'...
copying path '/nix/store/k5j6vpppzrvk810k2w8wlc580prc5vi4-at-spi2-core-2.48.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9mfjj1p9xkx1dzpbd20jfd5xbj0l5gan-glib-2.76.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ki392bxs2665xm5w83kfahlkaj1i9g6x-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5zimqily9jwyn0hcsh3qhqjji9czwxxh-cups-2.4.7-lib' from 'https://cache.nixos.org'...
/nix/store/2c950qgzk6li2b48pjw8pv6z6bqmscrg-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/b4l6r97xccyqis2jn75zii8f83mp5imx-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/f5rw6p4m5s99c6y2xfh7wx0lzlkazfx2-gobject-introspection-1.76.1' from 'https://cache.nixos.org'...
building '/nix/store/mp32w91nxhn7b5vkqn6g066jjbrgpm8q-VSCode_1.84.0_linux-x64.tar.gz.drv'...
copying path '/nix/store/0xy54x90g2661i3qpjaipsjjjlvpmc85-pango-1.50.14' from 'https://cache.nixos.org'...
copying path '/nix/store/hxzw1lwd4rqs8x42lwnb1kcc07pw8lf2-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rhnlc2mg16429dbav9h9js285l4gd84z-pango-1.50.14-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/090fi55giyisb0glc2lmng7wrz01jr6w-librsvg-2.56.3' from 'https://cache.nixos.org'...
copying path '/nix/store/cwlgf1mhcqfh5h881pfzqdda69ijskzh-tracker-3.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/6m7yg7v878jwcm1l6y6yb3ifgz97r9m5-cups-2.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/59arpa7h05psn002czr8dgciajf1p43f-libsecret-0.20.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ixjfb86ick641wd3pn74a2qqiqiry9ir-cairo-1.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c32pyx7as1g0ib8j54w6pjrag9rbhm3v-at-spi2-core-2.48.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r317kcdw07xfyalkd5q6nmxkrcn55j1l-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.84.0/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/l2mk5isd2ad2ri3z41lr9y00qa201z08-pango-1.50.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6qp789r70ka5ahxfzrr9l3h6szclsgsr-gtk+3-3.24.38' from 'https://cache.nixos.org'...
100   134  100   134    0     0   1175      0 --:--:-- --:--:-- --:--:--  1185
copying path '/nix/store/dggyhdillm464x1197ki8pd7l7zqs6cw-electron-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/70sh6b1k3xlr5cfj689h4swxg40d8znb-librsvg-2.56.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zj01qkfyldf3hlf3nhr10zjgp4x2dyjv-cups-2.4.7-dev' from 'https://cache.nixos.org'...
100  129M  100  129M    0     0   172M      0 --:--:-- --:--:-- --:--:--  332M
copying path '/nix/store/dvs48jxdj47jp2z62sk8c9jwsbgbblss-gtk+3-3.24.38-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/spqagm342w27b6q7q15mrvhzafr36w7p-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/nmiyvs17399b5gmlznhwhpg6hlj795zn-vscode-1.84.0.drv'...
unpacking sources
unpacking source archive /nix/store/p69piypyvli04lj674zr5bbqy18npy3q-VSCode_1.84.0_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1698838110 of file VSCode-linux-x64/resources/app/node_modules.asar
patching sources
updateAutotoolsGnuConfigScriptsPhase
glibPreInstallPhase
glibPreInstallPhase
glibPreInstallPhase
installing
glibPreFixupPhase
glibPreFixupPhase
glibPreFixupPhase
gappsWrapperArgsHook
dropIconThemeCache
dropIconThemeCache
post-installation fixup
Wrapping program '/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/bin/code-tunnel
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/code
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/libffmpeg.so
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/libEGL.so
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/chrome-sandbox
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/libvulkan.so.1
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/libGLESv2.so
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
checking for references to /build/ in /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0...
patching script interpreter paths in /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/sh"
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/sh"
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/sh"
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/sh"
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/sh"
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/sh"
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/sh"
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/sh"
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash"
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash"
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/sh"
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash"
stripping (with command strip and flags -S -p) in  /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/8ksjsax1pyzpk416g3n112nij5g5zzm8-unzip-6.0/lib'),
          PosixPath('/nix/store/fm4yr0k45plxf2adhbkcm71pm4ml2fx4-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/4vblpggdlqg4gkb49az4jyl4lp94m6s4-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/dggyhdillm464x1197ki8pd7l7zqs6cw-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/spqagm342w27b6q7q15mrvhzafr36w7p-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/y7kq9vcgrgs5rbngzcfd2y6hawcpzfgw-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/96k42n8q5nqf29cha8v7n9clvfq0synx-die-hook/lib'),
          PosixPath('/nix/store/dvs48jxdj47jp2z62sk8c9jwsbgbblss-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/c32pyx7as1g0ib8j54w6pjrag9rbhm3v-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/wlnnj1r9vld4bd0v21n9ajwm34y042mc-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/4rrd2p4db74nf732nm98bhd47zqg5k2d-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/4zb4ivz3y2sx8xvjbv1wwqzrsbcp3jai-expat-2.5.0/lib'),
          PosixPath('/nix/store/7yq59rdhqbcb9m1mj84dnq2bmhbajvpl-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/n742zqfsr1aa4c64h7801w66j3m0rc9f-dbus-1.14.10/lib'),
          PosixPath('/nix/store/9mfjj1p9xkx1dzpbd20jfd5xbj0l5gan-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/686lhcz4bwg3wk09pi1xxjgzbxv7ys5q-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/s5gzrzha72q79v92wqq61x9ir8xiwbxk-zlib-1.3/lib'),
          PosixPath('/nix/store/hp2gy863515lcv0gv8773yj2364ipfiz-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/y27p4hb1b19adypnygwl01ns4pxrhy5j-libffi-3.4.4/lib'),
          PosixPath('/nix/store/72xph8fn1a1w3ilszxdm0l9npimpa1sm-gettext-0.21.1/lib'),
          PosixPath('/nix/store/q5hb3hc2sh0ddnygf5xc6df6qhnvq32g-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/2z3arz5ni43qdkbk95pmkl25kf77ww3i-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/zrq9b75k3sv0l45n66rz72c4h03i1dbw-glib-2.76.4/lib'),
          PosixPath('/nix/store/k5j6vpppzrvk810k2w8wlc580prc5vi4-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/ixjfb86ick641wd3pn74a2qqiqiry9ir-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/0rxzqwi3a5kp206x2j64yy8n2qnkrc4c-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/kbbyb2xs80qwxdj2mrp3p1vq6a0g5fkn-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/y3nvalp6b8wyr4pw21q15h9w006vrxh9-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/w1mar48lwkavwy64mvj567lwaqnm2l11-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/7vg2sgzv2hidmj8plg4w31x2sqbbkfrg-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/pac274s4q2znz5mha3102gw4zfg1f8s2-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/8py3bfw4k5b6lpxlwi3nmnakihxa63jp-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/92ic764n8wdqmjc16pvxdnw91wq5xiaq-brotli-1.1.0/lib'),
          PosixPath('/nix/store/5lywvpn9w0914caa3n1ib92xlahb0hvl-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/a46nf6mzygm6nv8dkis6mybm8363inhc-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/58jzh38bv85qm1p8z27a7dzcnaq29x22-freetype-2.13.2/lib'),
          PosixPath('/nix/store/ir6g787nab1xb62pw6yp1qs62qjks3h0-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/k9vkswrs5948zspw7aycw8amjap48k2n-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/ln5nawph2b93bdmwn6mkm1ssskf83cz2-pixman-0.42.2/lib'),
          PosixPath('/nix/store/0nc0hc6z0wcrr510kp17y4ijks0qkz6m-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/a8wxmz6hcvlpb44z3kf19mzcgak5zqlm-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/fswnrqhs4bq4gzbml6n4wd3fljgxr0q9-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/br88xv683xdj6naqqg0ss822c8454cnc-libXau-1.0.11/lib'),
          PosixPath('/nix/store/f31xbvqyrzj72b0p0id38gxdx6adh5a4-libXext-1.3.5/lib'),
          PosixPath('/nix/store/5wdb7rmz02w5f354rsdn8yy1sf4g1cgy-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/3ggcnykapn5ks74b4f7470n79444fwyr-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/qy1mf9h5yr21h2rdw7makccivzlhi5cs-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/aw8hfaawrydmglj5i1zg39jskn8y1d4p-libxcb-1.16/lib'),
          PosixPath('/nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib'),
          PosixPath('/nix/store/n63svrzhz7jz1k60bypq4im9cyl262jm-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/36zynba2fw463yrfv5yhp5wjcsrhm9cn-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/y0kgn13zvn5m0qd5rqmaf82ibb7a6mi3-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/843sjip7qjsjq412rdhpb035vm93hg6w-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/hfdqivgjr86fimxs44khhr7ai2kqk893-libGL-1.6.0/lib'),
          PosixPath('/nix/store/3nbvki8kpyni8nq8q6dbzhrmrpgcbvyz-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/wdcfmwcibfn130xmsgrrs2627zc9fchy-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/2dn1nkq2j96673y94ja1n325n1xqzwbh-cairo-1.16.0/lib'),
          PosixPath('/nix/store/gynskqkz9vvq9b0wfipcgc3pjz2y8hkn-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/ig1yhrqy59grblzbfw0a5hahrdacg3d2-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/r317kcdw07xfyalkd5q6nmxkrcn55j1l-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/p902wdb0mjsbc9frdd3yv85qbwc9qjc8-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/lsx6fhyyyrym3wg9xln2lhaj9lnsii5h-libdeflate-1.18/lib'),
          PosixPath('/nix/store/vaxf262icz3xysvhnfj3csb595ia636y-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/b86awlldbimxji1lp2vh3m6ybb94r0c4-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/fx79hsdrhwy61yv2yr370k5zyhzqjay4-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/vw2lf67sjsw296fky7gf62525s71y8lv-xz-5.4.4-dev/lib'),
          PosixPath('/nix/store/skrzk0g88jf9rg28labqsyxv7gg357q1-xz-5.4.4-bin/lib'),
          PosixPath('/nix/store/hx3fyk0d9wn7nir8m1qp0y93ixka09lb-xz-5.4.4/lib'),
          PosixPath('/nix/store/m5xvg59hgb9hmicw771i93hljwhzb9bz-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/nak85vijcifqk68p1icd4whydcxb7i16-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/01826v7q0a5l9ppbacg3lw137c43ancj-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/drdhg1pghyl0dvmngkadv6viv8jrm0zc-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/fxv85f1k7wwx8m149xxxzkvqx30w62b6-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/pprk91mwxxfx36bqz26pr5bhph6q60kg-libICE-1.1.1/lib'),
          PosixPath('/nix/store/kbl382qpiy1nv8i432kbfg1fmv062v43-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/fxqd0mzxjd9a0xi76j1xxa3za2yfcc73-libSM-1.2.4/lib'),
          PosixPath('/nix/store/whsx02ym6g30z9rfi85rr8y1jbgqnjyy-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/3gyzlsirm41nniq146k6vlaj4whif5zi-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/gqcjjjrsz3640dhgz6ph6c26n6kdyp42-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/yq6f1jpxqmdy9n0ljcqj7x6zlvx2a599-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/iv42p9izf34nf1zd3cixga0nav14iizf-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/ncx0rw8c2b8bvbxfqnsvs70vqw35a28k-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/xjx59ky3a2grfgb63kii7ldx9vhfj0h8-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/6m7jp08izz9gkfvzyh91ky9xsw6a7saz-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/16i6g7jij60aany5zxlpzc5ki6k2icqb-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/yq5a3632pkxcsvd8zk9d3aggn612mkkm-libXi-1.8.1/lib'),
          PosixPath('/nix/store/fzbyy2g8wg6iqr4pif5va8mx7763wa7l-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/yv4h6cbrk55019lmzvb96xrn3cm56vbm-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/l2mk5isd2ad2ri3z41lr9y00qa201z08-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/hxzw1lwd4rqs8x42lwnb1kcc07pw8lf2-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/pj9gw73ldjrygzsxvcrsl6rywbpw5n8j-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/5vw95s03y5n94h0gc9985rar580m083h-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/xn97j65ccmd0gk6n05psdbd05x237k2l-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/zkpq1waxyhbp36gkkv1ip9z1v3d79jjp-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/n2yqvf9chla8d1y8yfii6293n1lz091q-libXft-2.3.8/lib'),
          PosixPath('/nix/store/rhnlc2mg16429dbav9h9js285l4gd84z-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/0xy54x90g2661i3qpjaipsjjjlvpmc85-pango-1.50.14/lib'),
          PosixPath('/nix/store/rmpqrclq36m450kkvdrj4l0fyicgiwy8-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/kmsmd0ss4741svr6a3107980l7sc6ird-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0/lib'),
          PosixPath('/nix/store/748k4y5n3m985kxws0jk37vq8ad22jbg-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/ca0a4x62zy8y0rnqbb6ag1ygwn1vp4rd-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/4xkx0a9j1dk01l0a3clxc6jync3g1xbr-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/zj01qkfyldf3hlf3nhr10zjgp4x2dyjv-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/d7jpx7lqlz35q5mag07jgq9vk75sx5nq-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/bsb4z6yw6v3kz7vmf1m4gh4flf9kj1ck-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/5zimqily9jwyn0hcsh3qhqjji9czwxxh-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/6m7yg7v878jwcm1l6y6yb3ifgz97r9m5-cups-2.4.7/lib'),
          PosixPath('/nix/store/6qp789r70ka5ahxfzrr9l3h6szclsgsr-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/70sh6b1k3xlr5cfj689h4swxg40d8znb-librsvg-2.56.3-dev/lib'),
          PosixPath('/nix/store/090fi55giyisb0glc2lmng7wrz01jr6w-librsvg-2.56.3/lib'),
          PosixPath('/nix/store/znqwpxy9jlxcgi2ms2hga0ch87bbbr9g-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/6g3mnziija245czxdqvs4k4sc6lad0sw-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/h8d2j0prdf7pnpgyrgkxrrbfwnmxbq6y-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/807kdsl4mf5h05q3pvz44hwh6j8gg7ly-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/59arpa7h05psn002czr8dgciajf1p43f-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/3fvslnfi8r7cy87k94igz7wxs6gqipyk-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/r46vybk5xnhy05ksaidjfjaxhpshf2p0-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/hvil6kjkc4jpnjs2n72h4s7a25zd35bl-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/7xxsfn0i6b1p9pka908zbpb2175vbrj6-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/7ay71ljcrl6b8qib4xpv3929wnrfgppy-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/4vpj5g0cprbybn6k29rzf1108az9a1ii-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/r2lkr9x822zsmh80z2grfmqbgqg1nc09-libkrb5-1.20.2-dev/lib'),
          PosixPath('/nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib'),
          PosixPath('/nix/store/n9hapg4n3sj9gkd795q5r3zr9k6kj3kg-mesa-23.1.9-dev/lib'),
          PosixPath('/nix/store/hih5xafgmy9lvagwzajdgzj05g5l99hw-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/jgzyvki60s5wlindfrv7a8w4qckc5n1c-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/rf863vb01j35ki1jgvhdhjma0vixdajl-libdrm-2.4.116-dev/lib'),
          PosixPath('/nix/store/vvbwyw9bfs19m6wkfvl4pc4g4yqzl1f9-libdrm-2.4.116-bin/lib'),
          PosixPath('/nix/store/qdwkcdm1mb2dnh96cigd2vma2x5gxyfm-libdrm-2.4.116/lib'),
          PosixPath('/nix/store/7wxw1dkd6pn6wd5zidd8096m6fknacrg-mesa-23.1.9/lib'),
          PosixPath('/nix/store/pwn8hcavc674ma3crx08i7jx16wpkg16-nss-3.90-dev/lib'),
          PosixPath('/nix/store/0nb84rxdp2m3w7bamjmph0bb5yb7ql19-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/is5mp6j3wpzmblbk272xnfd57x5x2n9r-nspr-4.35/lib'),
          PosixPath('/nix/store/qjjf4gyp78kv1zhbygpjxhjy2awwv7m2-nss-3.90/lib'),
          PosixPath('/nix/store/dwnkgpxy91j38si1rx95i6qrdhxp5hpd-systemd-254.3-dev/lib'),
          PosixPath('/nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/lib'),
          PosixPath('/nix/store/bbhs5ib81a9i1jbl1sk5nwq80v4c961g-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/xg1rlpc3kmn3abdymn1mfkzmpymlr9da-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/8ksjsax1pyzpk416g3n112nij5g5zzm8-unzip-6.0/lib'),
          PosixPath('/nix/store/fm4yr0k45plxf2adhbkcm71pm4ml2fx4-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/4vblpggdlqg4gkb49az4jyl4lp94m6s4-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/dggyhdillm464x1197ki8pd7l7zqs6cw-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/spqagm342w27b6q7q15mrvhzafr36w7p-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/y7kq9vcgrgs5rbngzcfd2y6hawcpzfgw-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/96k42n8q5nqf29cha8v7n9clvfq0synx-die-hook/lib'),
          PosixPath('/nix/store/dvs48jxdj47jp2z62sk8c9jwsbgbblss-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/c32pyx7as1g0ib8j54w6pjrag9rbhm3v-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/wlnnj1r9vld4bd0v21n9ajwm34y042mc-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/4rrd2p4db74nf732nm98bhd47zqg5k2d-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/4zb4ivz3y2sx8xvjbv1wwqzrsbcp3jai-expat-2.5.0/lib'),
          PosixPath('/nix/store/7yq59rdhqbcb9m1mj84dnq2bmhbajvpl-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/n742zqfsr1aa4c64h7801w66j3m0rc9f-dbus-1.14.10/lib'),
          PosixPath('/nix/store/9mfjj1p9xkx1dzpbd20jfd5xbj0l5gan-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/686lhcz4bwg3wk09pi1xxjgzbxv7ys5q-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/s5gzrzha72q79v92wqq61x9ir8xiwbxk-zlib-1.3/lib'),
          PosixPath('/nix/store/hp2gy863515lcv0gv8773yj2364ipfiz-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/y27p4hb1b19adypnygwl01ns4pxrhy5j-libffi-3.4.4/lib'),
          PosixPath('/nix/store/72xph8fn1a1w3ilszxdm0l9npimpa1sm-gettext-0.21.1/lib'),
          PosixPath('/nix/store/q5hb3hc2sh0ddnygf5xc6df6qhnvq32g-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/2z3arz5ni43qdkbk95pmkl25kf77ww3i-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/zrq9b75k3sv0l45n66rz72c4h03i1dbw-glib-2.76.4/lib'),
          PosixPath('/nix/store/k5j6vpppzrvk810k2w8wlc580prc5vi4-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/ixjfb86ick641wd3pn74a2qqiqiry9ir-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/0rxzqwi3a5kp206x2j64yy8n2qnkrc4c-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/kbbyb2xs80qwxdj2mrp3p1vq6a0g5fkn-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/y3nvalp6b8wyr4pw21q15h9w006vrxh9-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/w1mar48lwkavwy64mvj567lwaqnm2l11-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/7vg2sgzv2hidmj8plg4w31x2sqbbkfrg-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/pac274s4q2znz5mha3102gw4zfg1f8s2-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/8py3bfw4k5b6lpxlwi3nmnakihxa63jp-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/92ic764n8wdqmjc16pvxdnw91wq5xiaq-brotli-1.1.0/lib'),
          PosixPath('/nix/store/5lywvpn9w0914caa3n1ib92xlahb0hvl-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/a46nf6mzygm6nv8dkis6mybm8363inhc-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/58jzh38bv85qm1p8z27a7dzcnaq29x22-freetype-2.13.2/lib'),
          PosixPath('/nix/store/ir6g787nab1xb62pw6yp1qs62qjks3h0-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/k9vkswrs5948zspw7aycw8amjap48k2n-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/ln5nawph2b93bdmwn6mkm1ssskf83cz2-pixman-0.42.2/lib'),
          PosixPath('/nix/store/0nc0hc6z0wcrr510kp17y4ijks0qkz6m-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/a8wxmz6hcvlpb44z3kf19mzcgak5zqlm-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/fswnrqhs4bq4gzbml6n4wd3fljgxr0q9-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/br88xv683xdj6naqqg0ss822c8454cnc-libXau-1.0.11/lib'),
          PosixPath('/nix/store/f31xbvqyrzj72b0p0id38gxdx6adh5a4-libXext-1.3.5/lib'),
          PosixPath('/nix/store/5wdb7rmz02w5f354rsdn8yy1sf4g1cgy-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/3ggcnykapn5ks74b4f7470n79444fwyr-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/qy1mf9h5yr21h2rdw7makccivzlhi5cs-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/aw8hfaawrydmglj5i1zg39jskn8y1d4p-libxcb-1.16/lib'),
          PosixPath('/nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib'),
          PosixPath('/nix/store/n63svrzhz7jz1k60bypq4im9cyl262jm-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/36zynba2fw463yrfv5yhp5wjcsrhm9cn-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/y0kgn13zvn5m0qd5rqmaf82ibb7a6mi3-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/843sjip7qjsjq412rdhpb035vm93hg6w-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/hfdqivgjr86fimxs44khhr7ai2kqk893-libGL-1.6.0/lib'),
          PosixPath('/nix/store/3nbvki8kpyni8nq8q6dbzhrmrpgcbvyz-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/wdcfmwcibfn130xmsgrrs2627zc9fchy-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/2dn1nkq2j96673y94ja1n325n1xqzwbh-cairo-1.16.0/lib'),
          PosixPath('/nix/store/gynskqkz9vvq9b0wfipcgc3pjz2y8hkn-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/ig1yhrqy59grblzbfw0a5hahrdacg3d2-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/r317kcdw07xfyalkd5q6nmxkrcn55j1l-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/p902wdb0mjsbc9frdd3yv85qbwc9qjc8-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/lsx6fhyyyrym3wg9xln2lhaj9lnsii5h-libdeflate-1.18/lib'),
          PosixPath('/nix/store/vaxf262icz3xysvhnfj3csb595ia636y-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/b86awlldbimxji1lp2vh3m6ybb94r0c4-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/fx79hsdrhwy61yv2yr370k5zyhzqjay4-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/vw2lf67sjsw296fky7gf62525s71y8lv-xz-5.4.4-dev/lib'),
          PosixPath('/nix/store/skrzk0g88jf9rg28labqsyxv7gg357q1-xz-5.4.4-bin/lib'),
          PosixPath('/nix/store/hx3fyk0d9wn7nir8m1qp0y93ixka09lb-xz-5.4.4/lib'),
          PosixPath('/nix/store/m5xvg59hgb9hmicw771i93hljwhzb9bz-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/nak85vijcifqk68p1icd4whydcxb7i16-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/01826v7q0a5l9ppbacg3lw137c43ancj-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/drdhg1pghyl0dvmngkadv6viv8jrm0zc-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/fxv85f1k7wwx8m149xxxzkvqx30w62b6-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/pprk91mwxxfx36bqz26pr5bhph6q60kg-libICE-1.1.1/lib'),
          PosixPath('/nix/store/kbl382qpiy1nv8i432kbfg1fmv062v43-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/fxqd0mzxjd9a0xi76j1xxa3za2yfcc73-libSM-1.2.4/lib'),
          PosixPath('/nix/store/whsx02ym6g30z9rfi85rr8y1jbgqnjyy-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/3gyzlsirm41nniq146k6vlaj4whif5zi-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/gqcjjjrsz3640dhgz6ph6c26n6kdyp42-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/yq6f1jpxqmdy9n0ljcqj7x6zlvx2a599-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/iv42p9izf34nf1zd3cixga0nav14iizf-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/ncx0rw8c2b8bvbxfqnsvs70vqw35a28k-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/xjx59ky3a2grfgb63kii7ldx9vhfj0h8-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/6m7jp08izz9gkfvzyh91ky9xsw6a7saz-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/16i6g7jij60aany5zxlpzc5ki6k2icqb-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/yq5a3632pkxcsvd8zk9d3aggn612mkkm-libXi-1.8.1/lib'),
          PosixPath('/nix/store/fzbyy2g8wg6iqr4pif5va8mx7763wa7l-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/yv4h6cbrk55019lmzvb96xrn3cm56vbm-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/l2mk5isd2ad2ri3z41lr9y00qa201z08-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/hxzw1lwd4rqs8x42lwnb1kcc07pw8lf2-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/pj9gw73ldjrygzsxvcrsl6rywbpw5n8j-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/5vw95s03y5n94h0gc9985rar580m083h-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/xn97j65ccmd0gk6n05psdbd05x237k2l-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/zkpq1waxyhbp36gkkv1ip9z1v3d79jjp-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/n2yqvf9chla8d1y8yfii6293n1lz091q-libXft-2.3.8/lib'),
          PosixPath('/nix/store/rhnlc2mg16429dbav9h9js285l4gd84z-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/0xy54x90g2661i3qpjaipsjjjlvpmc85-pango-1.50.14/lib'),
          PosixPath('/nix/store/rmpqrclq36m450kkvdrj4l0fyicgiwy8-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/kmsmd0ss4741svr6a3107980l7sc6ird-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0/lib'),
          PosixPath('/nix/store/748k4y5n3m985kxws0jk37vq8ad22jbg-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/ca0a4x62zy8y0rnqbb6ag1ygwn1vp4rd-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/4xkx0a9j1dk01l0a3clxc6jync3g1xbr-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/zj01qkfyldf3hlf3nhr10zjgp4x2dyjv-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/d7jpx7lqlz35q5mag07jgq9vk75sx5nq-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/bsb4z6yw6v3kz7vmf1m4gh4flf9kj1ck-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/5zimqily9jwyn0hcsh3qhqjji9czwxxh-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/6m7yg7v878jwcm1l6y6yb3ifgz97r9m5-cups-2.4.7/lib'),
          PosixPath('/nix/store/6qp789r70ka5ahxfzrr9l3h6szclsgsr-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/70sh6b1k3xlr5cfj689h4swxg40d8znb-librsvg-2.56.3-dev/lib'),
          PosixPath('/nix/store/090fi55giyisb0glc2lmng7wrz01jr6w-librsvg-2.56.3/lib'),
          PosixPath('/nix/store/znqwpxy9jlxcgi2ms2hga0ch87bbbr9g-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/6g3mnziija245czxdqvs4k4sc6lad0sw-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/h8d2j0prdf7pnpgyrgkxrrbfwnmxbq6y-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/807kdsl4mf5h05q3pvz44hwh6j8gg7ly-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/59arpa7h05psn002czr8dgciajf1p43f-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/3fvslnfi8r7cy87k94igz7wxs6gqipyk-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/r46vybk5xnhy05ksaidjfjaxhpshf2p0-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/hvil6kjkc4jpnjs2n72h4s7a25zd35bl-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/7xxsfn0i6b1p9pka908zbpb2175vbrj6-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/7ay71ljcrl6b8qib4xpv3929wnrfgppy-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/4vpj5g0cprbybn6k29rzf1108az9a1ii-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/r2lkr9x822zsmh80z2grfmqbgqg1nc09-libkrb5-1.20.2-dev/lib'),
          PosixPath('/nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib'),
          PosixPath('/nix/store/n9hapg4n3sj9gkd795q5r3zr9k6kj3kg-mesa-23.1.9-dev/lib'),
          PosixPath('/nix/store/hih5xafgmy9lvagwzajdgzj05g5l99hw-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/jgzyvki60s5wlindfrv7a8w4qckc5n1c-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/rf863vb01j35ki1jgvhdhjma0vixdajl-libdrm-2.4.116-dev/lib'),
          PosixPath('/nix/store/vvbwyw9bfs19m6wkfvl4pc4g4yqzl1f9-libdrm-2.4.116-bin/lib'),
          PosixPath('/nix/store/qdwkcdm1mb2dnh96cigd2vma2x5gxyfm-libdrm-2.4.116/lib'),
          PosixPath('/nix/store/7wxw1dkd6pn6wd5zidd8096m6fknacrg-mesa-23.1.9/lib'),
          PosixPath('/nix/store/pwn8hcavc674ma3crx08i7jx16wpkg16-nss-3.90-dev/lib'),
          PosixPath('/nix/store/0nb84rxdp2m3w7bamjmph0bb5yb7ql19-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/is5mp6j3wpzmblbk272xnfd57x5x2n9r-nspr-4.35/lib'),
          PosixPath('/nix/store/qjjf4gyp78kv1zhbygpjxhjy2awwv7m2-nss-3.90/lib'),
          PosixPath('/nix/store/dwnkgpxy91j38si1rx95i6qrdhxp5hpd-systemd-254.3-dev/lib'),
          PosixPath('/nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/lib'),
          PosixPath('/nix/store/bbhs5ib81a9i1jbl1sk5nwq80v4c961g-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/xg1rlpc3kmn3abdymn1mfkzmpymlr9da-libxkbfile-1.1.2/lib')],
 'paths': [PosixPath('/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/lib'),
                          PosixPath('/nix/store/k9vkswrs5948zspw7aycw8amjap48k2n-fontconfig-2.14.2-lib/lib'),
                          PosixPath('/nix/store/ki392bxs2665xm5w83kfahlkaj1i9g6x-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/3fvslnfi8r7cy87k94igz7wxs6gqipyk-libsecret-0.20.5/lib')]}
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/lib:/nix/store/k9vkswrs5948zspw7aycw8amjap48k2n-fontconfig-2.14.2-lib/lib:/nix/store/ki392bxs2665xm5w83kfahlkaj1i9g6x-libdbusmenu-glib-16.04.0/lib:/nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0/lib:/nix/store/3fvslnfi8r7cy87k94igz7wxs6gqipyk-libsecret-0.20.5/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/code
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/code
    libffmpeg.so -> found: /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/zrq9b75k3sv0l45n66rz72c4h03i1dbw-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/zrq9b75k3sv0l45n66rz72c4h03i1dbw-glib-2.76.4/lib
    libgio-2.0.so.0 -> found: /nix/store/zrq9b75k3sv0l45n66rz72c4h03i1dbw-glib-2.76.4/lib
    libnss3.so -> found: /nix/store/qjjf4gyp78kv1zhbygpjxhjy2awwv7m2-nss-3.90/lib
    libnssutil3.so -> found: /nix/store/qjjf4gyp78kv1zhbygpjxhjy2awwv7m2-nss-3.90/lib
    libsmime3.so -> found: /nix/store/qjjf4gyp78kv1zhbygpjxhjy2awwv7m2-nss-3.90/lib
    libnspr4.so -> found: /nix/store/is5mp6j3wpzmblbk272xnfd57x5x2n9r-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/k5j6vpppzrvk810k2w8wlc580prc5vi4-at-spi2-core-2.48.3/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/k5j6vpppzrvk810k2w8wlc580prc5vi4-at-spi2-core-2.48.3/lib
    libdbus-1.so.3 -> found: /nix/store/7yq59rdhqbcb9m1mj84dnq2bmhbajvpl-dbus-1.14.10-lib/lib
    libdrm.so.2 -> found: /nix/store/qdwkcdm1mb2dnh96cigd2vma2x5gxyfm-libdrm-2.4.116/lib
    libgtk-3.so.0 -> found: /nix/store/6qp789r70ka5ahxfzrr9l3h6szclsgsr-gtk+3-3.24.38/lib
    libpango-1.0.so.0 -> found: /nix/store/0xy54x90g2661i3qpjaipsjjjlvpmc85-pango-1.50.14/lib
    libcairo.so.2 -> found: /nix/store/2dn1nkq2j96673y94ja1n325n1xqzwbh-cairo-1.16.0/lib
    libX11.so.6 -> found: /nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib
    libXcomposite.so.1 -> found: /nix/store/yq6f1jpxqmdy9n0ljcqj7x6zlvx2a599-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/6m7jp08izz9gkfvzyh91ky9xsw6a7saz-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/f31xbvqyrzj72b0p0id38gxdx6adh5a4-libXext-1.3.5/lib
    libXfixes.so.3 -> found: /nix/store/gqcjjjrsz3640dhgz6ph6c26n6kdyp42-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/yv4h6cbrk55019lmzvb96xrn3cm56vbm-libXrandr-1.5.3/lib
    libgbm.so.1 -> found: /nix/store/7wxw1dkd6pn6wd5zidd8096m6fknacrg-mesa-23.1.9/lib
    libexpat.so.1 -> found: /nix/store/4zb4ivz3y2sx8xvjbv1wwqzrsbcp3jai-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/aw8hfaawrydmglj5i1zg39jskn8y1d4p-libxcb-1.16/lib
    libxkbcommon.so.0 -> found: /nix/store/1ln0k3virilh6f30gy5g26hpxy9dcc5z-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/4vpj5g0cprbybn6k29rzf1108az9a1ii-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/k5j6vpppzrvk810k2w8wlc580prc5vi4-at-spi2-core-2.48.3/lib
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/lib:/nix/store/k9vkswrs5948zspw7aycw8amjap48k2n-fontconfig-2.14.2-lib/lib:/nix/store/ki392bxs2665xm5w83kfahlkaj1i9g6x-libdbusmenu-glib-16.04.0/lib:/nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0/lib:/nix/store/3fvslnfi8r7cy87k94igz7wxs6gqipyk-libsecret-0.20.5/lib:/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode:/nix/store/zrq9b75k3sv0l45n66rz72c4h03i1dbw-glib-2.76.4/lib:/nix/store/qjjf4gyp78kv1zhbygpjxhjy2awwv7m2-nss-3.90/lib:/nix/store/is5mp6j3wpzmblbk272xnfd57x5x2n9r-nspr-4.35/lib:/nix/store/k5j6vpppzrvk810k2w8wlc580prc5vi4-at-spi2-core-2.48.3/lib:/nix/store/7yq59rdhqbcb9m1mj84dnq2bmhbajvpl-dbus-1.14.10-lib/lib:/nix/store/qdwkcdm1mb2dnh96cigd2vma2x5gxyfm-libdrm-2.4.116/lib:/nix/store/6qp789r70ka5ahxfzrr9l3h6szclsgsr-gtk+3-3.24.38/lib:/nix/store/0xy54x90g2661i3qpjaipsjjjlvpmc85-pango-1.50.14/lib:/nix/store/2dn1nkq2j96673y94ja1n325n1xqzwbh-cairo-1.16.0/lib:/nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib:/nix/store/yq6f1jpxqmdy9n0ljcqj7x6zlvx2a599-libXcomposite-0.4.6/lib:/nix/store/6m7jp08izz9gkfvzyh91ky9xsw6a7saz-libXdamage-1.1.6/lib:/nix/store/f31xbvqyrzj72b0p0id38gxdx6adh5a4-libXext-1.3.5/lib:/nix/store/gqcjjjrsz3640dhgz6ph6c26n6kdyp42-libXfixes-6.0.1/lib:/nix/store/yv4h6cbrk55019lmzvb96xrn3cm56vbm-libXrandr-1.5.3/lib:/nix/store/7wxw1dkd6pn6wd5zidd8096m6fknacrg-mesa-23.1.9/lib:/nix/store/4zb4ivz3y2sx8xvjbv1wwqzrsbcp3jai-expat-2.5.0/lib:/nix/store/aw8hfaawrydmglj5i1zg39jskn8y1d4p-libxcb-1.16/lib:/nix/store/1ln0k3virilh6f30gy5g26hpxy9dcc5z-libxkbcommon-1.5.0/lib:/nix/store/4vpj5g0cprbybn6k29rzf1108az9a1ii-alsa-lib-1.2.9/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/lib:/nix/store/k9vkswrs5948zspw7aycw8amjap48k2n-fontconfig-2.14.2-lib/lib:/nix/store/ki392bxs2665xm5w83kfahlkaj1i9g6x-libdbusmenu-glib-16.04.0/lib:/nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0/lib:/nix/store/3fvslnfi8r7cy87k94igz7wxs6gqipyk-libsecret-0.20.5/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib
    libXext.so.6 -> found: /nix/store/f31xbvqyrzj72b0p0id38gxdx6adh5a4-libXext-1.3.5/lib
    libxcb.so.1 -> found: /nix/store/aw8hfaawrydmglj5i1zg39jskn8y1d4p-libxcb-1.16/lib
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib:/nix/store/f31xbvqyrzj72b0p0id38gxdx6adh5a4-libXext-1.3.5/lib:/nix/store/aw8hfaawrydmglj5i1zg39jskn8y1d4p-libxcb-1.16/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/s5gzrzha72q79v92wqq61x9ir8xiwbxk-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/lib:/nix/store/k9vkswrs5948zspw7aycw8amjap48k2n-fontconfig-2.14.2-lib/lib:/nix/store/ki392bxs2665xm5w83kfahlkaj1i9g6x-libdbusmenu-glib-16.04.0/lib:/nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0/lib:/nix/store/3fvslnfi8r7cy87k94igz7wxs6gqipyk-libsecret-0.20.5/lib:/nix/store/s5gzrzha72q79v92wqq61x9ir8xiwbxk-zlib-1.3/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/xg1rlpc3kmn3abdymn1mfkzmpymlr9da-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib:/nix/store/xg1rlpc3kmn3abdymn1mfkzmpymlr9da-libxkbfile-1.1.2/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
setting interpreter of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/s5gzrzha72q79v92wqq61x9ir8xiwbxk-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/9fy9zzhf613xp0c3jsjxbjq6yp8afrsv-gcc-12.3.0-lib/lib/../lib64
setting RPATH to: /nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/lib:/nix/store/k9vkswrs5948zspw7aycw8amjap48k2n-fontconfig-2.14.2-lib/lib:/nix/store/ki392bxs2665xm5w83kfahlkaj1i9g6x-libdbusmenu-glib-16.04.0/lib:/nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0/lib:/nix/store/3fvslnfi8r7cy87k94igz7wxs6gqipyk-libsecret-0.20.5/lib:/nix/store/s5gzrzha72q79v92wqq61x9ir8xiwbxk-zlib-1.3/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib:/nix/store/9fy9zzhf613xp0c3jsjxbjq6yp8afrsv-gcc-12.3.0-lib/lib/../lib64
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/xg1rlpc3kmn3abdymn1mfkzmpymlr9da-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib:/nix/store/xg1rlpc3kmn3abdymn1mfkzmpymlr9da-libxkbfile-1.1.2/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/s5gzrzha72q79v92wqq61x9ir8xiwbxk-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/9fy9zzhf613xp0c3jsjxbjq6yp8afrsv-gcc-12.3.0-lib/lib/../lib64
setting RPATH to: /nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/lib:/nix/store/k9vkswrs5948zspw7aycw8amjap48k2n-fontconfig-2.14.2-lib/lib:/nix/store/ki392bxs2665xm5w83kfahlkaj1i9g6x-libdbusmenu-glib-16.04.0/lib:/nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0/lib:/nix/store/3fvslnfi8r7cy87k94igz7wxs6gqipyk-libsecret-0.20.5/lib:/nix/store/s5gzrzha72q79v92wqq61x9ir8xiwbxk-zlib-1.3/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib:/nix/store/9fy9zzhf613xp0c3jsjxbjq6yp8afrsv-gcc-12.3.0-lib/lib/../lib64
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib
    libgcc_s.so.1 -> found: /nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4a2nvlybmsg95pq8zd6a0wch2gjv53zq-libkrb5-1.20.2/lib:/nix/store/1q6qwq8csbhyy0pv54sab00jxlmb3rw2-gcc-12.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/83z83z28ixzxs5sr7ahcylwh9vajni79-vscode-1.84.0
```
