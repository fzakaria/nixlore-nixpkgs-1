From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.84.2 -> 1.85.1
Date: Fri, 15 Dec 2023 17:00:57 +0000
Message-ID: <274499.c1858198358@nixpkgs.nixlore.dev>
In-Reply-To: <274499@nixpkgs.nixlore.dev>
References: <274499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274499#issuecomment-1858198358
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/6bdcvh0rlgfm862x6y8d07vgh6j8dvrp-VSCode_1.85.1_linux-x64.tar.gz.drv
  /nix/store/d7qf5q8ss7lhg60wvcgp52chh0iqfcnn-code-url-handler.desktop.drv
  /nix/store/z1d5ww7940avcwqxz5v1ykjygwpwky5p-code.desktop.drv
  /nix/store/ybwljqi2lgdh11yaxws14hgrg0gzhgry-vscode-1.85.1.drv
these 210 paths will be fetched (98.65 MiB download, 556.00 MiB unpacked):
  /nix/store/qy9sgp1ry907x02pvx8an34xlg9kzb7q-alsa-lib-1.2.9
  /nix/store/disvijy70qnk2ai98jkyfrpg9z7lmsn4-alsa-lib-1.2.9-dev
  /nix/store/3b2bdb9rfr07pj1dkikj10xkkn3935df-alsa-topology-conf-1.2.5.1
  /nix/store/3hngppjxjaqqlyxkxq29x56gvyjqqgfn-alsa-ucm-conf-1.2.10
  /nix/store/nvxripmvr79xy3qxy9m88nv0jsgp8m58-at-spi2-core-2.50.0
  /nix/store/8rfmzap2k6iqkfv28i8hywg5qj8v7mb2-at-spi2-core-2.50.0-dev
  /nix/store/2yxxbsgclg2fx2picgnfi3f4x1vglq3v-audit-3.1.2
  /nix/store/n3l0hicbfigkjgvs9wxrkqgm8scxjvgs-auto-patchelf-hook
  /nix/store/by5lx0923k0adww9d6j0mcdrgdd4avjn-avahi-0.8
  /nix/store/q9l8njvzhml5kw8ylgaa3c50iblz2p8w-binutils-wrapper-2.40
  /nix/store/8p1rj4maax15sgvli1vwzjypnraqzwlw-bzip2-1.0.8-dev
  /nix/store/xd1998w2cslqgahgc0v0gga5il3y45w1-cairo-1.18.0
  /nix/store/pxkvldci1sjd4740hk12m8f2dpwbjc13-cairo-1.18.0-dev
  /nix/store/yf0nkhph494py6049fb9031ls332bprc-cryptsetup-2.6.1
  /nix/store/42qny2hrk4ilbdikdy53h8xpai83yyw2-cups-2.4.7
  /nix/store/h7lqjh1fa2qpljvzpzq9ip25yijw8mdp-cups-2.4.7-dev
  /nix/store/f38i52r3sc9w7w3dvhqq8bc3wg96cijx-cups-2.4.7-lib
  /nix/store/nvjcdw3p4aihfv8zq0jcwrfby18qaahv-curl-8.4.0
  /nix/store/a6a21f89zgkgsw7zchw39icwwzsjgrpa-curl-8.4.0-bin
  /nix/store/q0zaba68hzdbxvv3c0w2bn9fwjx56hjr-curl-8.4.0-dev
  /nix/store/fp82nxwl3lpmp7rq8qdl8p0akqxhl1f1-curl-8.4.0-man
  /nix/store/69jh5m8vlfifkrvzk3gwphfhbglv2a5z-db-4.8.30
  /nix/store/yj1vp6pcb4izg73p4007ckyhak5icxbp-dbus-1.14.10
  /nix/store/x5nc0yl99gwj2ss8jhssc43sjld0gpbw-dbus-1.14.10-dev
  /nix/store/jnlxl2ry9y03vq4skhm26igfd84xwa93-dbus-1.14.10-lib
  /nix/store/w08svjsqrj7zncvzkd7fwa82nazwmsk1-dconf-0.40.0-lib
  /nix/store/m4cdpbyvf1klmay0sg1669ahkpg9yjzz-dejavu-fonts-minimal-2.37
  /nix/store/mqjqydhpimcxcf7vz3bjnx54fz7ypma0-desktop-file-utils-0.27
  /nix/store/8swlmn8q515qr1qclvgamzm1mxcylwpd-die-hook
  /nix/store/xdrsf841kdlf95rxd3qy6yhi57s25krr-dns-root-data-2023-11-27
  /nix/store/62czqbnw0pla9xxd9949gds7pf8ryhbm-electron-asar-3.2.4
  /nix/store/5pzhzzncm5w39hrsd4g024y3lf85m3ww-elfutils-0.190
  /nix/store/xj4kwjd85jrp866djqkjxjkd857fzwjf-expand-response-params
  /nix/store/jrmyd9s9y6bxwz3ll4paam4gjrkj2ln5-expat-2.5.0-dev
  /nix/store/xk6iwfmllaz7fk00wyyiiqqgrwk73psa-fontconfig-2.14.2
  /nix/store/nw4mp3xn5j6frcjk1am839lji4qmvs4h-fontconfig-2.14.2-bin
  /nix/store/90fahxhk3y9g86hzj2gb0lzl7bxc74qk-fontconfig-2.14.2-dev
  /nix/store/ik6ask03qm37llxfwl8xiaj75m6gms6v-fontconfig-2.14.2-lib
  /nix/store/w01pvgwpriwhryiljim8gf7c1s1das6g-freetype-2.13.2
  /nix/store/q5f6c3kcj49v67492q7ivm5nscnsr258-freetype-2.13.2-dev
  /nix/store/47qr57i8dx0hbf68d079nqkmjannflsp-fribidi-1.0.13
  /nix/store/daglfin0fi9val3cr7hyvr5qwjvlyxrv-fribidi-1.0.13-dev
  /nix/store/r1jah6fzcscqpwlvv6rj5zr2dzf961iy-gdk-pixbuf-2.42.10
  /nix/store/9qilwk6hzd5pinchk9iyv0q5flx0s0ix-gdk-pixbuf-2.42.10-dev
  /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1
  /nix/store/7m55djnyz4x0lcffn6c38j57bzpj1a6g-glib-2.78.1-bin
  /nix/store/xc5casr35bpf24dj0sp3jjwh76mkslg4-glib-2.78.1-dev
  /nix/store/a7sic6w2x7qkw5aqchys1m8ms482pgbf-glibc-iconv-2.38
  /nix/store/lbydzhxxywg3kk4y34yl0f09nwwxiik5-gmp-with-cxx-6.3.0
  /nix/store/kiw2pplx7iadra2zy0c204bhngrjw8xg-gmp-with-cxx-6.3.0-dev
  /nix/store/16mv7ipba73qn6aads1r2x3vm11bq12x-gnupg-2.4.1
  /nix/store/iwsavni1qjnrx4gx52l1d7zc67l4wjci-gnutls-3.8.2
  /nix/store/k624agha4kqgfmzba47aad7i3j48k1vl-gobject-introspection-1.78.1
  /nix/store/j0f5gaydm3rwym6kpaaqns5wkdjb8k4h-graphite2-1.3.14
  /nix/store/8b95wrxsn76dlj6hq5sjmxxb7b41csjh-graphite2-1.3.14-dev
  /nix/store/nkkdfnrkwrfgs3rpm1ln0pc96ff4n4gk-gsettings-desktop-schemas-45.0
  /nix/store/b58rkvfpkhw66jj6njc5d5xw6hyywfly-gtk+3-3.24.38
  /nix/store/0x3d3rr9yq2ss18kip8piigml46ddiy1-gtk+3-3.24.38-dev
  /nix/store/xsyfa26fpspw4jr2h5l0fsxl811djbdc-harfbuzz-7.3.0
  /nix/store/ccyqhrjb57h6ld2qpkp29raf6b175cqa-harfbuzz-7.3.0-dev
  /nix/store/lpfny3f9ng3k9alrvc2iv9gah0jcxhd4-hwdata-0.376
  /nix/store/l77dphhwcw7j5k5kqxw1rqxbvhszgaw7-icu4c-73.2
  /nix/store/9dhsn7y43f0s1vvxwby671n9qb8ab4vm-icu4c-73.2-dev
  /nix/store/w0rr0h1v1lfbjhm4blaqnkzi18wqcqvm-iptables-1.8.10
  /nix/store/yn0x5vk8rahzr2yma01z932l3jfynvqa-iso-codes-4.15.0
  /nix/store/3yd7qdyl9ix3layh3dlg99qmr9y1pqsq-json-c-0.16
  /nix/store/4z62j430bf29x98pp4r81bld988w1y4q-json-glib-1.8.0
  /nix/store/3qy7jysnh2ml8v4mrabqs8hqcz3l2ifx-libGL-1.7.0
  /nix/store/51781vy0yy8r17x6x2f1r6hcx3lp3a2c-libGL-1.7.0-dev
  /nix/store/17q8wwz5i8bcrxlp2558kv1zsnpki1sa-libICE-1.1.1
  /nix/store/3pc08yaci9d16r98f1i0aaii3a782v8m-libICE-1.1.1-dev
  /nix/store/glhkd82yzv6a03m6dl61w0fxy43j1f6r-libSM-1.2.4
  /nix/store/a1d6rndm511wm9g6m2hxhxj5kjfnh6qz-libSM-1.2.4-dev
  /nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7
  /nix/store/qyqghh5k3dxlnwhhvrxvjx0yqd1zvicy-libX11-1.8.7-dev
  /nix/store/sq5vn11c75wmqqa0x2sw8gyb4q725mdb-libXScrnSaver-1.2.4
  /nix/store/h9yn7x8jybf1bb4bpgy3pchpzrwbgyvg-libXau-1.0.11
  /nix/store/7hfsr06fyrw31ycf666pd3xhfaj6qvpw-libXau-1.0.11-dev
  /nix/store/rx7jsd68wxa9fzy5091cln3b8k2qfcvq-libXcomposite-0.4.6
  /nix/store/v778ixqvvbvf83anm1d4vmk276nn7vab-libXcomposite-0.4.6-dev
  /nix/store/4h8fdzphi2wz2nny12ab380a5yvbnlhz-libXcursor-1.2.1
  /nix/store/63qld0p8d1xyy3vqbbc3rkycifrhf5m2-libXcursor-1.2.1-dev
  /nix/store/k0rjf18kb0aklcw7l0w3j0i6czlmxhq7-libXdamage-1.1.6
  /nix/store/84yma97m2dpzi92na46zfmm7646hdq39-libXdamage-1.1.6-dev
  /nix/store/g7w5w190anysaldzb28fv5dwh0wdcz5k-libXdmcp-1.1.4
  /nix/store/2sr0r9cw0vz9q7yddqpj5f83ixgn82jc-libXext-1.3.5
  /nix/store/2bd0v6p8v4wdjz1ikqlxnpivamlxy6w8-libXext-1.3.5-dev
  /nix/store/kbnnghk05y7vh5p1xdk0sm1a3krmq1q6-libXfixes-6.0.1
  /nix/store/sik7csdzidarvhydka8rbc87z9naxqxc-libXfixes-6.0.1-dev
  /nix/store/59cqsq6g6vhiyyqkwc8i0zzyjmg7ayyc-libXft-2.3.8
  /nix/store/yp8wxzpl7nb439c4cmdrbgmg28wlgljd-libXft-2.3.8-dev
  /nix/store/0715psj2g6rwmpnhfgvin5fr33041a53-libXi-1.8.1
  /nix/store/v027sk0c2xz8jh9ywpmly5zbbi99vq0q-libXi-1.8.1-dev
  /nix/store/48vnzaijzp2ri4gflpvnxfanpdp2xr80-libXinerama-1.1.5
  /nix/store/2h4f36gi0i5z0739dkpai1k2zwhkcc4p-libXinerama-1.1.5-dev
  /nix/store/ib02lvbb503k6zg5md475ri67yymmvyg-libXrandr-1.5.4
  /nix/store/ffd7w4hc5s8l8wc3miln6l3kjlqm52h1-libXrandr-1.5.4-dev
  /nix/store/2sk6r0jdn46kcl99ka47yi4m9wsdqwyp-libXrender-0.9.11
  /nix/store/bipx9fcs9fvijrw27glgdffgvxp7q518-libXrender-0.9.11-dev
  /nix/store/19xdgkfhbkfj8kvl731pwmjv1lal9yg6-libXtst-1.2.4
  /nix/store/39xabrhq7mjd816h18vlakac1inj91rd-libXxf86vm-1.1.5
  /nix/store/n65ri18rf2h3w7jd2nmw09g2r1395c4h-libXxf86vm-1.1.5-dev
  /nix/store/wp5c5sjlvm6nxavvs1prdnw5n41mgciq-libapparmor-3.1.6
  /nix/store/x2p2v26yc23vn6xc9j1i8yvnqniwcp01-libargon2-20190702
  /nix/store/8nv450f5vysch3pv2fvmmfb241aziik3-libassuan-2.5.6
  /nix/store/90pxz1wkwlxd4abnjzbxz6ch25hxrcf6-libbpf-1.2.2
  /nix/store/p7ic21469hc43byj4lzjlp7ksa5ni1jp-libcbor-unstable-2023-01-29
  /nix/store/yfizbhncib4n7b62w4xhsqrn974gy5jy-libdaemon-0.14
  /nix/store/2by7m3msph147w8shgm5acjvd47m73r1-libdatrie-2019-12-20-lib
  /nix/store/0pj0hp5b2frknnxbzpspdp3da68h2pbi-libdbusmenu-glib-16.04.0
  /nix/store/yh4h8bbrjms0s94875f0iy933ffcpfg6-libdeflate-1.19
  /nix/store/d535igjbwf87110rrvrcd2pqaqwvpsfv-libdrm-2.4.118
  /nix/store/4xais97r44913sfqdaazggpzgadys13a-libdrm-2.4.118-bin
  /nix/store/ivxrn15xxrqqxycg2gxj4f0k4jjgd0x8-libdrm-2.4.118-dev
  /nix/store/isgwv45nk80kmilywrhgrjq7qhsaq92g-libelf-0.8.13
  /nix/store/bmddxh34q8kvf3gqy3scdbsrk11igc2y-libepoxy-1.5.10
  /nix/store/9mr0pvccggsgdidpi80nyl8594mkkbza-libevent-2.1.12
  /nix/store/nflijzxfd78vmqhxxm8nk7lrw245nk2y-libffi-3.4.4-dev
  /nix/store/pk2mck2nv2gmp0w7ra3nifvvj87w15s0-libfido2-1.14.0
  /nix/store/qir6rqd5jl9gl6h64n3729g76xkvf65d-libgcrypt-1.10.3
  /nix/store/cnqf3bxcb77wc2vapx3dy9s36a7d6mz7-libglvnd-1.7.0
  /nix/store/g284bl6g61mbdr1zrmyp1bl4nzhqaly7-libglvnd-1.7.0-dev
  /nix/store/h882slh5qapvd13cmdn27r3pgk3j7iyw-libgpg-error-1.47
  /nix/store/v7h10spzzxx6z5y5vrx8nwwv1lyrrp1l-libjpeg-turbo-2.1.5.1
  /nix/store/m5rbxn8qlc5229n8qm3z7jii7qr9ra18-libjpeg-turbo-2.1.5.1-bin
  /nix/store/gz10cfil6fhm2skxlsb1crlij39m8wkx-libjpeg-turbo-2.1.5.1-dev
  /nix/store/3k0m9gir0bgbxmd71g24npjgmba9nh2j-libkrb5-1.21.2
  /nix/store/b6fpcnx0mfjdaxw87qrpgalcd1djpiw7-libkrb5-1.21.2-dev
  /nix/store/y2j4jzz73h9z5w295jjhd8z3agy4aizq-libmicrohttpd-0.9.71
  /nix/store/762lfw3pylbyqpvfx61ldivb0n68a7q3-libmnl-1.0.5
  /nix/store/h9v5cvh23sbhxhsdksgp0vz96pd7q25i-libnetfilter_conntrack-1.0.9
  /nix/store/207d2mg23g6c28f8cpb471a9mc4h44iw-libnfnetlink-1.0.2
  /nix/store/mv03xraqqqpgckj70cfjrv0ps6cg7a0f-libnftnl-1.2.6
  /nix/store/ys0bfhm36c2f3bzzgj82gn85cl52kggz-libnl-3.7.0
  /nix/store/dvbyaqlj2p22rvakmklacljcgca1qlbb-libpaper-1.1.28
  /nix/store/4qlgccn3g3mfw3i0bjibkqhq59cs0rdm-libpcap-1.10.4
  /nix/store/69bzf70sr2d8rp1kidqa7m6fi9gx1nr0-libpciaccess-0.17
  /nix/store/mk97b70y1j3llblmgcd0j3cn2zhgdcfk-libpng-apng-1.6.40
  /nix/store/m653k4419m8qdjjd5m5ml7bqmhikq4zg-libpng-apng-1.6.40-dev
  /nix/store/c77s9s1cmrv6ymz136vwr5i42vkdvw86-libpsl-0.21.2
  /nix/store/z2bfc9frkn6izdps38v0kmsyfxvkmm25-librsvg-2.57.0
  /nix/store/fjk7qz4qhmk4mk2g26vdvilyh71b3ab0-librsvg-2.57.0-dev
  /nix/store/idwr06wnbrp10qy7pz7wad4df13hfpma-libsecret-0.21.1
  /nix/store/69pmmp86hh5bm3hvdsbpbihj0ga5mzzs-libsecret-0.21.1-dev
  /nix/store/5mfk83ikgk62gv0xj95xylnkf0f52chv-libselinux-3.3
  /nix/store/js71npincd6j6yd8q2hma05k99yhdfi1-libsoup-2.74.3
  /nix/store/g4pqgla9r9m25naimxvmw9kvgl9y8jhz-libsoup-3.4.4
  /nix/store/lchhpnkfb63bk7asq2bp3jmrd0qn34fr-libssh2-1.11.0
  /nix/store/bg01aflp92w5665mqp1da1hhx0qr8421-libssh2-1.11.0-dev
  /nix/store/mjsfijxvrynlznpdyqwvgg6mzg4w4wh7-libtasn1-4.19.0
  /nix/store/lw4cfp87n5n0nf0mj0zkxfx4x1iiyxp1-libthai-0.1.29
  /nix/store/47dmwfmk1b4csjiwbrpbnhh7yvarz5l1-libtiff-4.6.0
  /nix/store/hr8riqgxamldgx0svmp4jfvqgr4prg1a-libtiff-4.6.0-bin
  /nix/store/dxcmfywam99kw9gg8i66ry3kvaxzjik7-libtiff-4.6.0-dev
  /nix/store/fz96kk9ljvaynpsgbn633bfv017w7rd6-libusb-1.0.26
  /nix/store/p4x3hr44ah240zascb7ygk4m5b6sbrnx-libuv-1.47.0
  /nix/store/v0r02wg7qbxchccl81k1x1srxg9nb9ib-libuv-1.47.0-dev
  /nix/store/np0vlmiynq5mqlgydippjs7ymrqlxamx-libxcb-1.16
  /nix/store/swlk5ksgjrfp9i5mx2gcqxl9rr3ifyn4-libxcb-1.16-dev
  /nix/store/6az669c4m6mv87br2716hcr7vvxw8w2d-libxkbcommon-1.5.0
  /nix/store/ch82ap4ix9dbbmw45ab0kspiwkqbcsjv-libxkbfile-1.1.2
  /nix/store/1gnv1wm5fsp895ka9cap7mizm4fk7bjz-libxkbfile-1.1.2-dev
  /nix/store/6jvhpn12driad8lpqcy8qd3ycq6ywzya-libxshmfence-1.3.2
  /nix/store/3v1mmy7q52pj561asv17jhspgv2djhwi-libxshmfence-1.3.2-dev
  /nix/store/5pwqfff4cmk3f0w6qni8p6g3ja5diw1k-linux-pam-1.5.2
  /nix/store/k0dkcbfnaq3jb07qamafazsw862xb475-lvm2-2.03.22-lib
  /nix/store/78x39jfp604x12lprnjl5mrwd9q183p1-make-shell-wrapper-hook
  /nix/store/xbyzy7gcxq1z5p0iqd1l9bjmjhy61wvl-mesa-23.1.9
  /nix/store/n0d2gbxcslrgdkiba49y3swvsj78jwfh-mesa-23.1.9-dev
  /nix/store/ig6farhb9nq3bypgg9n7yr7bdg4r0xwh-mirrors-list
  /nix/store/lzd1lanwicgs3k4wnl7pms0w7dbi10mk-nettle-3.9.1
  /nix/store/4lxrc3mj7n3qjm3mwxzjrhn5mn8c4l7r-nghttp2-1.57.0
  /nix/store/2jy1678lav5nvdh4ysd1xfjil05vb5hb-nghttp2-1.57.0-dev
  /nix/store/nmgnlg0sb5v3jghxll7217x88i2xvvyh-nghttp2-1.57.0-lib
  /nix/store/yc5bicc5zs5czjp5q5aygz79km84rmd4-nodejs-20.10.0
  /nix/store/15wap48wv4rdm1jasvlncs7ivg8f3922-npth-1.6
  /nix/store/sw25bfh10g0b72022f2sd9xnxmn4h2vk-nspr-4.35
  /nix/store/wdq8vijm5sl0l5209y14n9j5x9aj94ni-nspr-4.35-dev
  /nix/store/zz9kvdr7szgbpj7n44v7dp07iqs6fqw7-nss-3.90
  /nix/store/jrnngwp9ncr027xpgc3z6ynmg9f80kgj-nss-3.90-dev
  /nix/store/0gx3kk6is38v01v90zjnamm10n4rzk9j-openssl-3.0.12
  /nix/store/413j9w70p140rlmw6vd08ip4cd1cq8q0-openssl-3.0.12-bin
  /nix/store/cbisqy0p2qvgnvn01in8rh4m6pvlx9n1-openssl-3.0.12-dev
  /nix/store/b8rdg9m7rwka4nwn3rw2xb60hqcbnzra-p11-kit-0.25.3
  /nix/store/xrr20s0ivpdwybs9532b3hckn2j9ls7k-pango-1.51.0
  /nix/store/9kxi5ij0ph2zzfn0fmlaalgdpyczjj9l-pango-1.51.0-bin
  /nix/store/i2jyzz903wzqv52k31cz3sinr6vfy724-pango-1.51.0-dev
  /nix/store/yj3imav984ffgr3gcpkpb2vixcysjf0h-pcre-8.45
  /nix/store/ps2ml653c5bxm5q18whsg3rdvhvxray8-pcsclite-1.9.5
  /nix/store/lplczgbk487vs53jgxr6zd84k8jk4p6z-pixman-0.42.2
  /nix/store/byq6znivzl98w280wx6fmchzfh30gvgz-publicsuffix-list-unstable-2023-02-16
  /nix/store/bsi52n4xxjh669ylmpqb4lr3pkghdbd5-python3-3.11.6-env
  /nix/store/z4wqdz9jiw5mn0r6y2qa2c708kp6n9xy-python3.11-pyelftools-0.29
  /nix/store/8b5nim3x05h9i8qcdry10y7lsc2mxi74-ripgrep-14.0.3
  /nix/store/dxf8ql56amjb9hlc7xdandaxrl4h4frd-shared-mime-info-2.4
  /nix/store/iidxwcyp8pqhrq3iji17shs4m6gin0kv-systemd-254.6
  /nix/store/yfk4azdlzimfgcy1gmr7031kvzp5n1yd-systemd-254.6-dev
  /nix/store/6ivcrp3mzhav2sxn0c8ki5iipwp63cva-systemd-minimal-libs-254.6
  /nix/store/znnb7n9m1pr4j3nb1mv9x2bpmb8lzsx9-tpm2-tss-4.0.1
  /nix/store/qvqp9bm8n4vx3alms3mpfz3gvapalgl3-tracker-3.6.0
  /nix/store/43pl823dyb6g2i58rf5v71yszk6abfrc-unbound-1.19.0-lib
  /nix/store/jqqhncz6kca515cwammz56w7l34z7wyb-unzip-6.0
  /nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0
  /nix/store/75ylhj5nscjc3z6xzd7iyh1rwb1dkdpr-wayland-1.22.0-bin
  /nix/store/zzpm2hqf6k0ldbw0gihyg0p3d6xc3a2r-wayland-1.22.0-dev
  /nix/store/5n1i2i9bxzl86c3c3z0q3ldb4mwf4kb4-wayland-protocols-1.32
  /nix/store/y7bs340r2lfch5qnfpyl2q9wd32xvnaz-wrap-gapps-hook
  /nix/store/vrybs7z641yn0qkk4g9h8q5waxa9ljlp-xkeyboard-config-2.40
  /nix/store/bp4a3z0drfr8s0dxw69wrsnxhk78psa8-xorgproto-2023.2
  /nix/store/v4kc00z3p33vicg586ig697lqlqq04r6-xz-5.4.5-dev
copying path '/nix/store/m4cdpbyvf1klmay0sg1669ahkpg9yjzz-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/bp4a3z0drfr8s0dxw69wrsnxhk78psa8-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3b2bdb9rfr07pj1dkikj10xkkn3935df-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3hngppjxjaqqlyxkxq29x56gvyjqqgfn-alsa-ucm-conf-1.2.10' from 'https://cache.nixos.org'...
copying path '/nix/store/2yxxbsgclg2fx2picgnfi3f4x1vglq3v-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/8swlmn8q515qr1qclvgamzm1mxcylwpd-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/nkkdfnrkwrfgs3rpm1ln0pc96ff4n4gk-gsettings-desktop-schemas-45.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8b5nim3x05h9i8qcdry10y7lsc2mxi74-ripgrep-14.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/jqqhncz6kca515cwammz56w7l34z7wyb-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5n1i2i9bxzl86c3c3z0q3ldb4mwf4kb4-wayland-protocols-1.32' from 'https://cache.nixos.org'...
copying path '/nix/store/69jh5m8vlfifkrvzk3gwphfhbglv2a5z-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/xdrsf841kdlf95rxd3qy6yhi57s25krr-dns-root-data-2023-11-27' from 'https://cache.nixos.org'...
copying path '/nix/store/5pzhzzncm5w39hrsd4g024y3lf85m3ww-elfutils-0.190' from 'https://cache.nixos.org'...
copying path '/nix/store/xj4kwjd85jrp866djqkjxjkd857fzwjf-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/yn0x5vk8rahzr2yma01z932l3jfynvqa-iso-codes-4.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fp82nxwl3lpmp7rq8qdl8p0akqxhl1f1-curl-8.4.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/jrmyd9s9y6bxwz3ll4paam4gjrkj2ln5-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8p1rj4maax15sgvli1vwzjypnraqzwlw-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xk6iwfmllaz7fk00wyyiiqqgrwk73psa-fontconfig-2.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/47qr57i8dx0hbf68d079nqkmjannflsp-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/q9l8njvzhml5kw8ylgaa3c50iblz2p8w-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/a7sic6w2x7qkw5aqchys1m8ms482pgbf-glibc-iconv-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/lbydzhxxywg3kk4y34yl0f09nwwxiik5-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/j0f5gaydm3rwym6kpaaqns5wkdjb8k4h-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/lpfny3f9ng3k9alrvc2iv9gah0jcxhd4-hwdata-0.376' from 'https://cache.nixos.org'...
copying path '/nix/store/l77dphhwcw7j5k5kqxw1rqxbvhszgaw7-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3yd7qdyl9ix3layh3dlg99qmr9y1pqsq-json-c-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/17q8wwz5i8bcrxlp2558kv1zsnpki1sa-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/h9yn7x8jybf1bb4bpgy3pchpzrwbgyvg-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/g7w5w190anysaldzb28fv5dwh0wdcz5k-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/qy9sgp1ry907x02pvx8an34xlg9kzb7q-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/wp5c5sjlvm6nxavvs1prdnw5n41mgciq-libapparmor-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/x2p2v26yc23vn6xc9j1i8yvnqniwcp01-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/90pxz1wkwlxd4abnjzbxz6ch25hxrcf6-libbpf-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/7hfsr06fyrw31ycf666pd3xhfaj6qvpw-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p7ic21469hc43byj4lzjlp7ksa5ni1jp-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/yfizbhncib4n7b62w4xhsqrn974gy5jy-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/daglfin0fi9val3cr7hyvr5qwjvlyxrv-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2by7m3msph147w8shgm5acjvd47m73r1-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/yh4h8bbrjms0s94875f0iy933ffcpfg6-libdeflate-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/isgwv45nk80kmilywrhgrjq7qhsaq92g-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/kiw2pplx7iadra2zy0c204bhngrjw8xg-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3pc08yaci9d16r98f1i0aaii3a782v8m-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/glhkd82yzv6a03m6dl61w0fxy43j1f6r-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/8b95wrxsn76dlj6hq5sjmxxb7b41csjh-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9mr0pvccggsgdidpi80nyl8594mkkbza-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/disvijy70qnk2ai98jkyfrpg9z7lmsn4-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nflijzxfd78vmqhxxm8nk7lrw245nk2y-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h882slh5qapvd13cmdn27r3pgk3j7iyw-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/v7h10spzzxx6z5y5vrx8nwwv1lyrrp1l-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3k0m9gir0bgbxmd71g24npjgmba9nh2j-libkrb5-1.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/762lfw3pylbyqpvfx61ldivb0n68a7q3-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/207d2mg23g6c28f8cpb471a9mc4h44iw-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/dvbyaqlj2p22rvakmklacljcgca1qlbb-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/a1d6rndm511wm9g6m2hxhxj5kjfnh6qz-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mk97b70y1j3llblmgcd0j3cn2zhgdcfk-libpng-apng-1.6.40' from 'https://cache.nixos.org'...
copying path '/nix/store/mjsfijxvrynlznpdyqwvgg6mzg4w4wh7-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/69bzf70sr2d8rp1kidqa7m6fi9gx1nr0-libpciaccess-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/ys0bfhm36c2f3bzzgj82gn85cl52kggz-libnl-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lw4cfp87n5n0nf0mj0zkxfx4x1iiyxp1-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/78x39jfp604x12lprnjl5mrwd9q183p1-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/6jvhpn12driad8lpqcy8qd3ycq6ywzya-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/np0vlmiynq5mqlgydippjs7ymrqlxamx-libxcb-1.16' from 'https://cache.nixos.org'...
copying path '/nix/store/lzd1lanwicgs3k4wnl7pms0w7dbi10mk-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/p4x3hr44ah240zascb7ygk4m5b6sbrnx-libuv-1.47.0' from 'https://cache.nixos.org'...
copying path '/nix/store/d535igjbwf87110rrvrcd2pqaqwvpsfv-libdrm-2.4.118' from 'https://cache.nixos.org'...
copying path '/nix/store/5pwqfff4cmk3f0w6qni8p6g3ja5diw1k-linux-pam-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/h9v5cvh23sbhxhsdksgp0vz96pd7q25i-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/ig6farhb9nq3bypgg9n7yr7bdg4r0xwh-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/w01pvgwpriwhryiljim8gf7c1s1das6g-freetype-2.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mv03xraqqqpgckj70cfjrv0ps6cg7a0f-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/m653k4419m8qdjjd5m5ml7bqmhikq4zg-libpng-apng-1.6.40-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sw25bfh10g0b72022f2sd9xnxmn4h2vk-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/nmgnlg0sb5v3jghxll7217x88i2xvvyh-nghttp2-1.57.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/v0r02wg7qbxchccl81k1x1srxg9nb9ib-libuv-1.47.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/15wap48wv4rdm1jasvlncs7ivg8f3922-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/m5rbxn8qlc5229n8qm3z7jii7qr9ra18-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4lxrc3mj7n3qjm3mwxzjrhn5mn8c4l7r-nghttp2-1.57.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8nv450f5vysch3pv2fvmmfb241aziik3-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/47dmwfmk1b4csjiwbrpbnhh7yvarz5l1-libtiff-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4xais97r44913sfqdaazggpzgadys13a-libdrm-2.4.118-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qir6rqd5jl9gl6h64n3729g76xkvf65d-libgcrypt-1.10.3' from 'https://cache.nixos.org'...
copying path '/nix/store/3v1mmy7q52pj561asv17jhspgv2djhwi-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wdq8vijm5sl0l5209y14n9j5x9aj94ni-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0gx3kk6is38v01v90zjnamm10n4rzk9j-openssl-3.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/2jy1678lav5nvdh4ysd1xfjil05vb5hb-nghttp2-1.57.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b8rdg9m7rwka4nwn3rw2xb60hqcbnzra-p11-kit-0.25.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ps2ml653c5bxm5q18whsg3rdvhvxray8-pcsclite-1.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/lplczgbk487vs53jgxr6zd84k8jk4p6z-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/yj3imav984ffgr3gcpkpb2vixcysjf0h-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/gz10cfil6fhm2skxlsb1crlij39m8wkx-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4qlgccn3g3mfw3i0bjibkqhq59cs0rdm-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/byq6znivzl98w280wx6fmchzfh30gvgz-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/z4wqdz9jiw5mn0r6y2qa2c708kp6n9xy-python3.11-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/6ivcrp3mzhav2sxn0c8ki5iipwp63cva-systemd-minimal-libs-254.6' from 'https://cache.nixos.org'...
copying path '/nix/store/q5f6c3kcj49v67492q7ivm5nscnsr258-freetype-2.13.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ik6ask03qm37llxfwl8xiaj75m6gms6v-fontconfig-2.14.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/ivxrn15xxrqqxycg2gxj4f0k4jjgd0x8-libdrm-2.4.118-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c77s9s1cmrv6ymz136vwr5i42vkdvw86-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/swlk5ksgjrfp9i5mx2gcqxl9rr3ifyn4-libxcb-1.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hr8riqgxamldgx0svmp4jfvqgr4prg1a-libtiff-4.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/znnb7n9m1pr4j3nb1mv9x2bpmb8lzsx9-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nw4mp3xn5j6frcjk1am839lji4qmvs4h-fontconfig-2.14.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/b6fpcnx0mfjdaxw87qrpgalcd1djpiw7-libkrb5-1.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xbyzy7gcxq1z5p0iqd1l9bjmjhy61wvl-mesa-23.1.9' from 'https://cache.nixos.org'...
copying path '/nix/store/43pl823dyb6g2i58rf5v71yszk6abfrc-unbound-1.19.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/75ylhj5nscjc3z6xzd7iyh1rwb1dkdpr-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5mfk83ikgk62gv0xj95xylnkf0f52chv-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/90fahxhk3y9g86hzj2gb0lzl7bxc74qk-fontconfig-2.14.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pk2mck2nv2gmp0w7ra3nifvvj87w15s0-libfido2-1.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fz96kk9ljvaynpsgbn633bfv017w7rd6-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/zzpm2hqf6k0ldbw0gihyg0p3d6xc3a2r-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k0dkcbfnaq3jb07qamafazsw862xb475-lvm2-2.03.22-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/vrybs7z641yn0qkk4g9h8q5waxa9ljlp-xkeyboard-config-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/w0rr0h1v1lfbjhm4blaqnkzi18wqcqvm-iptables-1.8.10' from 'https://cache.nixos.org'...
copying path '/nix/store/v4kc00z3p33vicg586ig697lqlqq04r6-xz-5.4.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/16mv7ipba73qn6aads1r2x3vm11bq12x-gnupg-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dxcmfywam99kw9gg8i66ry3kvaxzjik7-libtiff-4.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1' from 'https://cache.nixos.org'...
copying path '/nix/store/yf0nkhph494py6049fb9031ls332bprc-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bsi52n4xxjh669ylmpqb4lr3pkghdbd5-python3-3.11.6-env' from 'https://cache.nixos.org'...
copying path '/nix/store/9dhsn7y43f0s1vvxwby671n9qb8ab4vm-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ch82ap4ix9dbbmw45ab0kspiwkqbcsjv-libxkbfile-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2sk6r0jdn46kcl99ka47yi4m9wsdqwyp-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/jnlxl2ry9y03vq4skhm26igfd84xwa93-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/kbnnghk05y7vh5p1xdk0sm1a3krmq1q6-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rx7jsd68wxa9fzy5091cln3b8k2qfcvq-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/2sr0r9cw0vz9q7yddqpj5f83ixgn82jc-libXext-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/qyqghh5k3dxlnwhhvrxvjx0yqd1zvicy-libX11-1.8.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lchhpnkfb63bk7asq2bp3jmrd0qn34fr-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/413j9w70p140rlmw6vd08ip4cd1cq8q0-openssl-3.0.12-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/iwsavni1qjnrx4gx52l1d7zc67l4wjci-gnutls-3.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/zz9kvdr7szgbpj7n44v7dp07iqs6fqw7-nss-3.90' from 'https://cache.nixos.org'...
copying path '/nix/store/59cqsq6g6vhiyyqkwc8i0zzyjmg7ayyc-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/k0rjf18kb0aklcw7l0w3j0i6czlmxhq7-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/sik7csdzidarvhydka8rbc87z9naxqxc-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2bd0v6p8v4wdjz1ikqlxnpivamlxy6w8-libXext-1.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4h8fdzphi2wz2nny12ab380a5yvbnlhz-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n3l0hicbfigkjgvs9wxrkqgm8scxjvgs-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/sq5vn11c75wmqqa0x2sw8gyb4q725mdb-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/0715psj2g6rwmpnhfgvin5fr33041a53-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nvjcdw3p4aihfv8zq0jcwrfby18qaahv-curl-8.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yj1vp6pcb4izg73p4007ckyhak5icxbp-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/48vnzaijzp2ri4gflpvnxfanpdp2xr80-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/v778ixqvvbvf83anm1d4vmk276nn7vab-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/84yma97m2dpzi92na46zfmm7646hdq39-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ib02lvbb503k6zg5md475ri67yymmvyg-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/bipx9fcs9fvijrw27glgdffgvxp7q518-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/39xabrhq7mjd816h18vlakac1inj91rd-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/n65ri18rf2h3w7jd2nmw09g2r1395c4h-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1gnv1wm5fsp895ka9cap7mizm4fk7bjz-libxkbfile-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cnqf3bxcb77wc2vapx3dy9s36a7d6mz7-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2h4f36gi0i5z0739dkpai1k2zwhkcc4p-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v027sk0c2xz8jh9ywpmly5zbbi99vq0q-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cbisqy0p2qvgnvn01in8rh4m6pvlx9n1-openssl-3.0.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/19xdgkfhbkfj8kvl731pwmjv1lal9yg6-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/yp8wxzpl7nb439c4cmdrbgmg28wlgljd-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ffd7w4hc5s8l8wc3miln6l3kjlqm52h1-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/63qld0p8d1xyy3vqbbc3rkycifrhf5m2-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n0d2gbxcslrgdkiba49y3swvsj78jwfh-mesa-23.1.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x5nc0yl99gwj2ss8jhssc43sjld0gpbw-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a6a21f89zgkgsw7zchw39icwwzsjgrpa-curl-8.4.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/6az669c4m6mv87br2716hcr7vvxw8w2d-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y2j4jzz73h9z5w295jjhd8z3agy4aizq-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/iidxwcyp8pqhrq3iji17shs4m6gin0kv-systemd-254.6' from 'https://cache.nixos.org'...
copying path '/nix/store/3qy7jysnh2ml8v4mrabqs8hqcz3l2ifx-libGL-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g284bl6g61mbdr1zrmyp1bl4nzhqaly7-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jrnngwp9ncr027xpgc3z6ynmg9f80kgj-nss-3.90-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bmddxh34q8kvf3gqy3scdbsrk11igc2y-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/bg01aflp92w5665mqp1da1hhx0qr8421-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yc5bicc5zs5czjp5q5aygz79km84rmd4-nodejs-20.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/51781vy0yy8r17x6x2f1r6hcx3lp3a2c-libGL-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/by5lx0923k0adww9d6j0mcdrgdd4avjn-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/xd1998w2cslqgahgc0v0gga5il3y45w1-cairo-1.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/r1jah6fzcscqpwlvv6rj5zr2dzf961iy-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/7m55djnyz4x0lcffn6c38j57bzpj1a6g-glib-2.78.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mqjqydhpimcxcf7vz3bjnx54fz7ypma0-desktop-file-utils-0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/idwr06wnbrp10qy7pz7wad4df13hfpma-libsecret-0.21.1' from 'https://cache.nixos.org'...
copying path '/nix/store/w08svjsqrj7zncvzkd7fwa82nazwmsk1-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/js71npincd6j6yd8q2hma05k99yhdfi1-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/4z62j430bf29x98pp4r81bld988w1y4q-json-glib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xsyfa26fpspw4jr2h5l0fsxl811djbdc-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g4pqgla9r9m25naimxvmw9kvgl9y8jhz-libsoup-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/dxf8ql56amjb9hlc7xdandaxrl4h4frd-shared-mime-info-2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/q0zaba68hzdbxvv3c0w2bn9fwjx56hjr-curl-8.4.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xc5casr35bpf24dj0sp3jjwh76mkslg4-glib-2.78.1-dev' from 'https://cache.nixos.org'...
building '/nix/store/d7qf5q8ss7lhg60wvcgp52chh0iqfcnn-code-url-handler.desktop.drv'...
building '/nix/store/z1d5ww7940avcwqxz5v1ykjygwpwky5p-code.desktop.drv'...
copying path '/nix/store/0pj0hp5b2frknnxbzpspdp3da68h2pbi-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
/nix/store/i9b4xpaxcjamfvw3pnypib8ygj7ia6y2-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/k624agha4kqgfmzba47aad7i3j48k1vl-gobject-introspection-1.78.1' from 'https://cache.nixos.org'...
/nix/store/l42730snslgjyw2j6qkmwfixp4zss373-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/f38i52r3sc9w7w3dvhqq8bc3wg96cijx-cups-2.4.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ccyqhrjb57h6ld2qpkp29raf6b175cqa-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xrr20s0ivpdwybs9532b3hckn2j9ls7k-pango-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nvxripmvr79xy3qxy9m88nv0jsgp8m58-at-spi2-core-2.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yfk4azdlzimfgcy1gmr7031kvzp5n1yd-systemd-254.6-dev' from 'https://cache.nixos.org'...
building '/nix/store/6bdcvh0rlgfm862x6y8d07vgh6j8dvrp-VSCode_1.85.1_linux-x64.tar.gz.drv'...
copying path '/nix/store/pxkvldci1sjd4740hk12m8f2dpwbjc13-cairo-1.18.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/69pmmp86hh5bm3hvdsbpbihj0ga5mzzs-libsecret-0.21.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9qilwk6hzd5pinchk9iyv0q5flx0s0ix-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.85.1/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/z2bfc9frkn6izdps38v0kmsyfxvkmm25-librsvg-2.57.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9kxi5ij0ph2zzfn0fmlaalgdpyczjj9l-pango-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/i2jyzz903wzqv52k31cz3sinr6vfy724-pango-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qvqp9bm8n4vx3alms3mpfz3gvapalgl3-tracker-3.6.0' from 'https://cache.nixos.org'...
100   163  100   163    0     0   1909      0 --:--:-- --:--:-- --:--:--  1917
copying path '/nix/store/42qny2hrk4ilbdikdy53h8xpai83yyw2-cups-2.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/8rfmzap2k6iqkfv28i8hywg5qj8v7mb2-at-spi2-core-2.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b58rkvfpkhw66jj6njc5d5xw6hyywfly-gtk+3-3.24.38' from 'https://cache.nixos.org'...
copying path '/nix/store/fjk7qz4qhmk4mk2g26vdvilyh71b3ab0-librsvg-2.57.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h7lqjh1fa2qpljvzpzq9ip25yijw8mdp-cups-2.4.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/62czqbnw0pla9xxd9949gds7pf8ryhbm-electron-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/0x3d3rr9yq2ss18kip8piigml46ddiy1-gtk+3-3.24.38-dev' from 'https://cache.nixos.org'...
100  128M  100  128M    0     0   111M      0  0:00:01  0:00:01 --:--:-- 74.9M
copying path '/nix/store/y7bs340r2lfch5qnfpyl2q9wd32xvnaz-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/ybwljqi2lgdh11yaxws14hgrg0gzhgry-vscode-1.85.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/h5rkirqxv0vfzwamgjzyblyzqmjkpic1-VSCode_1.85.1_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1702460840 of file VSCode-linux-x64/resources/app/node_modules.asar
Running phase: patchPhase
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
Wrapping program '/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/chrome-sandbox
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/libEGL.so
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/libffmpeg.so
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/libvulkan.so.1
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/bin/code-tunnel
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/code
shrinking /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/libGLESv2.so
checking for references to /build/ in /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1...
patching script interpreter paths in /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/jqqhncz6kca515cwammz56w7l34z7wyb-unzip-6.0/lib'),
          PosixPath('/nix/store/n3l0hicbfigkjgvs9wxrkqgm8scxjvgs-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/q9l8njvzhml5kw8ylgaa3c50iblz2p8w-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/62czqbnw0pla9xxd9949gds7pf8ryhbm-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/y7bs340r2lfch5qnfpyl2q9wd32xvnaz-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/78x39jfp604x12lprnjl5mrwd9q183p1-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/8swlmn8q515qr1qclvgamzm1mxcylwpd-die-hook/lib'),
          PosixPath('/nix/store/0x3d3rr9yq2ss18kip8piigml46ddiy1-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/8rfmzap2k6iqkfv28i8hywg5qj8v7mb2-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/x5nc0yl99gwj2ss8jhssc43sjld0gpbw-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/jrmyd9s9y6bxwz3ll4paam4gjrkj2ln5-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/dj4dd4b59f1rxx10p1yx73pnbb2m1j6n-expat-2.5.0/lib'),
          PosixPath('/nix/store/jnlxl2ry9y03vq4skhm26igfd84xwa93-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/yj1vp6pcb4izg73p4007ckyhak5icxbp-dbus-1.14.10/lib'),
          PosixPath('/nix/store/xc5casr35bpf24dj0sp3jjwh76mkslg4-glib-2.78.1-dev/lib'),
          PosixPath('/nix/store/fak09pxs42fqcgngf2yznw83f88kmw7s-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/lprrvg44cyn9ajpq77lh7rlnp4kzdqzs-zlib-1.3/lib'),
          PosixPath('/nix/store/nflijzxfd78vmqhxxm8nk7lrw245nk2y-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/dcy81zr59pk3nl6pg6170fwn9i0qp3d5-libffi-3.4.4/lib'),
          PosixPath('/nix/store/f0m95a8gfkwgijbiscbkn7f3ra6ha70x-gettext-0.21.1/lib'),
          PosixPath('/nix/store/a7sic6w2x7qkw5aqchys1m8ms482pgbf-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/7m55djnyz4x0lcffn6c38j57bzpj1a6g-glib-2.78.1-bin/lib'),
          PosixPath('/nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib'),
          PosixPath('/nix/store/nvxripmvr79xy3qxy9m88nv0jsgp8m58-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/pxkvldci1sjd4740hk12m8f2dpwbjc13-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/90fahxhk3y9g86hzj2gb0lzl7bxc74qk-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/q5f6c3kcj49v67492q7ivm5nscnsr258-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/8p1rj4maax15sgvli1vwzjypnraqzwlw-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/9gdg43h7zrn651lb1ihv2b2qf59im94b-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/971390xv13vzrhcrqp7ds3rr0hh92jn4-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/1gxyhvn5cvncrxwd956p7p0z0g3lkrhk-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/ri6kfdcrrzb40k1dsphwjfbzk2kdsb4a-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/bw9dj066cp2rp67pgr54gssr7kqcnanm-brotli-1.1.0/lib'),
          PosixPath('/nix/store/m653k4419m8qdjjd5m5ml7bqmhikq4zg-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/mk97b70y1j3llblmgcd0j3cn2zhgdcfk-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/w01pvgwpriwhryiljim8gf7c1s1das6g-freetype-2.13.2/lib'),
          PosixPath('/nix/store/nw4mp3xn5j6frcjk1am839lji4qmvs4h-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/ik6ask03qm37llxfwl8xiaj75m6gms6v-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/lplczgbk487vs53jgxr6zd84k8jk4p6z-pixman-0.42.2/lib'),
          PosixPath('/nix/store/2bd0v6p8v4wdjz1ikqlxnpivamlxy6w8-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/bp4a3z0drfr8s0dxw69wrsnxhk78psa8-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/7hfsr06fyrw31ycf666pd3xhfaj6qvpw-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/h9yn7x8jybf1bb4bpgy3pchpzrwbgyvg-libXau-1.0.11/lib'),
          PosixPath('/nix/store/2sr0r9cw0vz9q7yddqpj5f83ixgn82jc-libXext-1.3.5/lib'),
          PosixPath('/nix/store/bipx9fcs9fvijrw27glgdffgvxp7q518-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/qyqghh5k3dxlnwhhvrxvjx0yqd1zvicy-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/swlk5ksgjrfp9i5mx2gcqxl9rr3ifyn4-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/np0vlmiynq5mqlgydippjs7ymrqlxamx-libxcb-1.16/lib'),
          PosixPath('/nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7/lib'),
          PosixPath('/nix/store/2sk6r0jdn46kcl99ka47yi4m9wsdqwyp-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/xd1998w2cslqgahgc0v0gga5il3y45w1-cairo-1.18.0/lib'),
          PosixPath('/nix/store/daglfin0fi9val3cr7hyvr5qwjvlyxrv-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/47qr57i8dx0hbf68d079nqkmjannflsp-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/9qilwk6hzd5pinchk9iyv0q5flx0s0ix-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/dxcmfywam99kw9gg8i66ry3kvaxzjik7-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/yh4h8bbrjms0s94875f0iy933ffcpfg6-libdeflate-1.19/lib'),
          PosixPath('/nix/store/gz10cfil6fhm2skxlsb1crlij39m8wkx-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/m5rbxn8qlc5229n8qm3z7jii7qr9ra18-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/v7h10spzzxx6z5y5vrx8nwwv1lyrrp1l-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/v4kc00z3p33vicg586ig697lqlqq04r6-xz-5.4.5-dev/lib'),
          PosixPath('/nix/store/pp7yamsghaprdxq94vr2iqx1hd5xn2qf-xz-5.4.5-bin/lib'),
          PosixPath('/nix/store/zd47il8k6kz3b9jzlafax0il9w0mrmm3-xz-5.4.5/lib'),
          PosixPath('/nix/store/hr8riqgxamldgx0svmp4jfvqgr4prg1a-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/47dmwfmk1b4csjiwbrpbnhh7yvarz5l1-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/r1jah6fzcscqpwlvv6rj5zr2dzf961iy-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/nkkdfnrkwrfgs3rpm1ln0pc96ff4n4gk-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/3pc08yaci9d16r98f1i0aaii3a782v8m-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/17q8wwz5i8bcrxlp2558kv1zsnpki1sa-libICE-1.1.1/lib'),
          PosixPath('/nix/store/a1d6rndm511wm9g6m2hxhxj5kjfnh6qz-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/glhkd82yzv6a03m6dl61w0fxy43j1f6r-libSM-1.2.4/lib'),
          PosixPath('/nix/store/v778ixqvvbvf83anm1d4vmk276nn7vab-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/sik7csdzidarvhydka8rbc87z9naxqxc-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/kbnnghk05y7vh5p1xdk0sm1a3krmq1q6-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/rx7jsd68wxa9fzy5091cln3b8k2qfcvq-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/63qld0p8d1xyy3vqbbc3rkycifrhf5m2-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/4h8fdzphi2wz2nny12ab380a5yvbnlhz-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/84yma97m2dpzi92na46zfmm7646hdq39-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/k0rjf18kb0aklcw7l0w3j0i6czlmxhq7-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/v027sk0c2xz8jh9ywpmly5zbbi99vq0q-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/0715psj2g6rwmpnhfgvin5fr33041a53-libXi-1.8.1/lib'),
          PosixPath('/nix/store/ffd7w4hc5s8l8wc3miln6l3kjlqm52h1-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/ib02lvbb503k6zg5md475ri67yymmvyg-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/i2jyzz903wzqv52k31cz3sinr6vfy724-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/ccyqhrjb57h6ld2qpkp29raf6b175cqa-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/8b95wrxsn76dlj6hq5sjmxxb7b41csjh-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/j0f5gaydm3rwym6kpaaqns5wkdjb8k4h-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/xsyfa26fpspw4jr2h5l0fsxl811djbdc-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/yp8wxzpl7nb439c4cmdrbgmg28wlgljd-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/59cqsq6g6vhiyyqkwc8i0zzyjmg7ayyc-libXft-2.3.8/lib'),
          PosixPath('/nix/store/9kxi5ij0ph2zzfn0fmlaalgdpyczjj9l-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/xrr20s0ivpdwybs9532b3hckn2j9ls7k-pango-1.51.0/lib'),
          PosixPath('/nix/store/51781vy0yy8r17x6x2f1r6hcx3lp3a2c-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/3qy7jysnh2ml8v4mrabqs8hqcz3l2ifx-libGL-1.7.0/lib'),
          PosixPath('/nix/store/cnqf3bxcb77wc2vapx3dy9s36a7d6mz7-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/g284bl6g61mbdr1zrmyp1bl4nzhqaly7-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/zzpm2hqf6k0ldbw0gihyg0p3d6xc3a2r-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/75ylhj5nscjc3z6xzd7iyh1rwb1dkdpr-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib'),
          PosixPath('/nix/store/5n1i2i9bxzl86c3c3z0q3ldb4mwf4kb4-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/2h4f36gi0i5z0739dkpai1k2zwhkcc4p-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/48vnzaijzp2ri4gflpvnxfanpdp2xr80-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/h7lqjh1fa2qpljvzpzq9ip25yijw8mdp-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/kiw2pplx7iadra2zy0c204bhngrjw8xg-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/lbydzhxxywg3kk4y34yl0f09nwwxiik5-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/f38i52r3sc9w7w3dvhqq8bc3wg96cijx-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/42qny2hrk4ilbdikdy53h8xpai83yyw2-cups-2.4.7/lib'),
          PosixPath('/nix/store/b58rkvfpkhw66jj6njc5d5xw6hyywfly-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/fjk7qz4qhmk4mk2g26vdvilyh71b3ab0-librsvg-2.57.0-dev/lib'),
          PosixPath('/nix/store/z2bfc9frkn6izdps38v0kmsyfxvkmm25-librsvg-2.57.0/lib'),
          PosixPath('/nix/store/pyq6gyhgck1nkfyjs6842ysxkxzjxkaj-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/j0blrlhddcnqgq1v1cd4pfggjr2wah8n-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/lwqnazddv8037sin49482dnzc9iwgg8l-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/w08svjsqrj7zncvzkd7fwa82nazwmsk1-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/69pmmp86hh5bm3hvdsbpbihj0ga5mzzs-libsecret-0.21.1-dev/lib'),
          PosixPath('/nix/store/idwr06wnbrp10qy7pz7wad4df13hfpma-libsecret-0.21.1/lib'),
          PosixPath('/nix/store/sq5vn11c75wmqqa0x2sw8gyb4q725mdb-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/3v1mmy7q52pj561asv17jhspgv2djhwi-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/6jvhpn12driad8lpqcy8qd3ycq6ywzya-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/disvijy70qnk2ai98jkyfrpg9z7lmsn4-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/qy9sgp1ry907x02pvx8an34xlg9kzb7q-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/dkl7r2ajgk1y3ajr1ra6hl0km8z6fknf-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/n0d2gbxcslrgdkiba49y3swvsj78jwfh-mesa-23.1.9-dev/lib'),
          PosixPath('/nix/store/n65ri18rf2h3w7jd2nmw09g2r1395c4h-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/39xabrhq7mjd816h18vlakac1inj91rd-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/ivxrn15xxrqqxycg2gxj4f0k4jjgd0x8-libdrm-2.4.118-dev/lib'),
          PosixPath('/nix/store/4xais97r44913sfqdaazggpzgadys13a-libdrm-2.4.118-bin/lib'),
          PosixPath('/nix/store/d535igjbwf87110rrvrcd2pqaqwvpsfv-libdrm-2.4.118/lib'),
          PosixPath('/nix/store/xbyzy7gcxq1z5p0iqd1l9bjmjhy61wvl-mesa-23.1.9/lib'),
          PosixPath('/nix/store/jrnngwp9ncr027xpgc3z6ynmg9f80kgj-nss-3.90-dev/lib'),
          PosixPath('/nix/store/wdq8vijm5sl0l5209y14n9j5x9aj94ni-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/sw25bfh10g0b72022f2sd9xnxmn4h2vk-nspr-4.35/lib'),
          PosixPath('/nix/store/zz9kvdr7szgbpj7n44v7dp07iqs6fqw7-nss-3.90/lib'),
          PosixPath('/nix/store/yfk4azdlzimfgcy1gmr7031kvzp5n1yd-systemd-254.6-dev/lib'),
          PosixPath('/nix/store/iidxwcyp8pqhrq3iji17shs4m6gin0kv-systemd-254.6/lib'),
          PosixPath('/nix/store/1gnv1wm5fsp895ka9cap7mizm4fk7bjz-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/ch82ap4ix9dbbmw45ab0kspiwkqbcsjv-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/jqqhncz6kca515cwammz56w7l34z7wyb-unzip-6.0/lib'),
          PosixPath('/nix/store/n3l0hicbfigkjgvs9wxrkqgm8scxjvgs-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/q9l8njvzhml5kw8ylgaa3c50iblz2p8w-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/62czqbnw0pla9xxd9949gds7pf8ryhbm-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/y7bs340r2lfch5qnfpyl2q9wd32xvnaz-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/78x39jfp604x12lprnjl5mrwd9q183p1-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/8swlmn8q515qr1qclvgamzm1mxcylwpd-die-hook/lib'),
          PosixPath('/nix/store/0x3d3rr9yq2ss18kip8piigml46ddiy1-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/8rfmzap2k6iqkfv28i8hywg5qj8v7mb2-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/x5nc0yl99gwj2ss8jhssc43sjld0gpbw-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/jrmyd9s9y6bxwz3ll4paam4gjrkj2ln5-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/dj4dd4b59f1rxx10p1yx73pnbb2m1j6n-expat-2.5.0/lib'),
          PosixPath('/nix/store/jnlxl2ry9y03vq4skhm26igfd84xwa93-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/yj1vp6pcb4izg73p4007ckyhak5icxbp-dbus-1.14.10/lib'),
          PosixPath('/nix/store/xc5casr35bpf24dj0sp3jjwh76mkslg4-glib-2.78.1-dev/lib'),
          PosixPath('/nix/store/fak09pxs42fqcgngf2yznw83f88kmw7s-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/lprrvg44cyn9ajpq77lh7rlnp4kzdqzs-zlib-1.3/lib'),
          PosixPath('/nix/store/nflijzxfd78vmqhxxm8nk7lrw245nk2y-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/dcy81zr59pk3nl6pg6170fwn9i0qp3d5-libffi-3.4.4/lib'),
          PosixPath('/nix/store/f0m95a8gfkwgijbiscbkn7f3ra6ha70x-gettext-0.21.1/lib'),
          PosixPath('/nix/store/a7sic6w2x7qkw5aqchys1m8ms482pgbf-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/7m55djnyz4x0lcffn6c38j57bzpj1a6g-glib-2.78.1-bin/lib'),
          PosixPath('/nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib'),
          PosixPath('/nix/store/nvxripmvr79xy3qxy9m88nv0jsgp8m58-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/pxkvldci1sjd4740hk12m8f2dpwbjc13-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/90fahxhk3y9g86hzj2gb0lzl7bxc74qk-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/q5f6c3kcj49v67492q7ivm5nscnsr258-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/8p1rj4maax15sgvli1vwzjypnraqzwlw-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/9gdg43h7zrn651lb1ihv2b2qf59im94b-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/971390xv13vzrhcrqp7ds3rr0hh92jn4-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/1gxyhvn5cvncrxwd956p7p0z0g3lkrhk-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/ri6kfdcrrzb40k1dsphwjfbzk2kdsb4a-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/bw9dj066cp2rp67pgr54gssr7kqcnanm-brotli-1.1.0/lib'),
          PosixPath('/nix/store/m653k4419m8qdjjd5m5ml7bqmhikq4zg-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/mk97b70y1j3llblmgcd0j3cn2zhgdcfk-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/w01pvgwpriwhryiljim8gf7c1s1das6g-freetype-2.13.2/lib'),
          PosixPath('/nix/store/nw4mp3xn5j6frcjk1am839lji4qmvs4h-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/ik6ask03qm37llxfwl8xiaj75m6gms6v-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/lplczgbk487vs53jgxr6zd84k8jk4p6z-pixman-0.42.2/lib'),
          PosixPath('/nix/store/2bd0v6p8v4wdjz1ikqlxnpivamlxy6w8-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/bp4a3z0drfr8s0dxw69wrsnxhk78psa8-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/7hfsr06fyrw31ycf666pd3xhfaj6qvpw-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/h9yn7x8jybf1bb4bpgy3pchpzrwbgyvg-libXau-1.0.11/lib'),
          PosixPath('/nix/store/2sr0r9cw0vz9q7yddqpj5f83ixgn82jc-libXext-1.3.5/lib'),
          PosixPath('/nix/store/bipx9fcs9fvijrw27glgdffgvxp7q518-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/qyqghh5k3dxlnwhhvrxvjx0yqd1zvicy-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/swlk5ksgjrfp9i5mx2gcqxl9rr3ifyn4-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/np0vlmiynq5mqlgydippjs7ymrqlxamx-libxcb-1.16/lib'),
          PosixPath('/nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7/lib'),
          PosixPath('/nix/store/2sk6r0jdn46kcl99ka47yi4m9wsdqwyp-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/xd1998w2cslqgahgc0v0gga5il3y45w1-cairo-1.18.0/lib'),
          PosixPath('/nix/store/daglfin0fi9val3cr7hyvr5qwjvlyxrv-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/47qr57i8dx0hbf68d079nqkmjannflsp-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/9qilwk6hzd5pinchk9iyv0q5flx0s0ix-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/dxcmfywam99kw9gg8i66ry3kvaxzjik7-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/yh4h8bbrjms0s94875f0iy933ffcpfg6-libdeflate-1.19/lib'),
          PosixPath('/nix/store/gz10cfil6fhm2skxlsb1crlij39m8wkx-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/m5rbxn8qlc5229n8qm3z7jii7qr9ra18-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/v7h10spzzxx6z5y5vrx8nwwv1lyrrp1l-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/v4kc00z3p33vicg586ig697lqlqq04r6-xz-5.4.5-dev/lib'),
          PosixPath('/nix/store/pp7yamsghaprdxq94vr2iqx1hd5xn2qf-xz-5.4.5-bin/lib'),
          PosixPath('/nix/store/zd47il8k6kz3b9jzlafax0il9w0mrmm3-xz-5.4.5/lib'),
          PosixPath('/nix/store/hr8riqgxamldgx0svmp4jfvqgr4prg1a-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/47dmwfmk1b4csjiwbrpbnhh7yvarz5l1-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/r1jah6fzcscqpwlvv6rj5zr2dzf961iy-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/nkkdfnrkwrfgs3rpm1ln0pc96ff4n4gk-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/3pc08yaci9d16r98f1i0aaii3a782v8m-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/17q8wwz5i8bcrxlp2558kv1zsnpki1sa-libICE-1.1.1/lib'),
          PosixPath('/nix/store/a1d6rndm511wm9g6m2hxhxj5kjfnh6qz-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/glhkd82yzv6a03m6dl61w0fxy43j1f6r-libSM-1.2.4/lib'),
          PosixPath('/nix/store/v778ixqvvbvf83anm1d4vmk276nn7vab-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/sik7csdzidarvhydka8rbc87z9naxqxc-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/kbnnghk05y7vh5p1xdk0sm1a3krmq1q6-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/rx7jsd68wxa9fzy5091cln3b8k2qfcvq-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/63qld0p8d1xyy3vqbbc3rkycifrhf5m2-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/4h8fdzphi2wz2nny12ab380a5yvbnlhz-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/84yma97m2dpzi92na46zfmm7646hdq39-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/k0rjf18kb0aklcw7l0w3j0i6czlmxhq7-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/v027sk0c2xz8jh9ywpmly5zbbi99vq0q-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/0715psj2g6rwmpnhfgvin5fr33041a53-libXi-1.8.1/lib'),
          PosixPath('/nix/store/ffd7w4hc5s8l8wc3miln6l3kjlqm52h1-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/ib02lvbb503k6zg5md475ri67yymmvyg-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/i2jyzz903wzqv52k31cz3sinr6vfy724-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/ccyqhrjb57h6ld2qpkp29raf6b175cqa-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/8b95wrxsn76dlj6hq5sjmxxb7b41csjh-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/j0f5gaydm3rwym6kpaaqns5wkdjb8k4h-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/xsyfa26fpspw4jr2h5l0fsxl811djbdc-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/yp8wxzpl7nb439c4cmdrbgmg28wlgljd-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/59cqsq6g6vhiyyqkwc8i0zzyjmg7ayyc-libXft-2.3.8/lib'),
          PosixPath('/nix/store/9kxi5ij0ph2zzfn0fmlaalgdpyczjj9l-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/xrr20s0ivpdwybs9532b3hckn2j9ls7k-pango-1.51.0/lib'),
          PosixPath('/nix/store/51781vy0yy8r17x6x2f1r6hcx3lp3a2c-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/3qy7jysnh2ml8v4mrabqs8hqcz3l2ifx-libGL-1.7.0/lib'),
          PosixPath('/nix/store/cnqf3bxcb77wc2vapx3dy9s36a7d6mz7-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/g284bl6g61mbdr1zrmyp1bl4nzhqaly7-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/zzpm2hqf6k0ldbw0gihyg0p3d6xc3a2r-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/75ylhj5nscjc3z6xzd7iyh1rwb1dkdpr-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib'),
          PosixPath('/nix/store/5n1i2i9bxzl86c3c3z0q3ldb4mwf4kb4-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/2h4f36gi0i5z0739dkpai1k2zwhkcc4p-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/48vnzaijzp2ri4gflpvnxfanpdp2xr80-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/h7lqjh1fa2qpljvzpzq9ip25yijw8mdp-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/kiw2pplx7iadra2zy0c204bhngrjw8xg-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/lbydzhxxywg3kk4y34yl0f09nwwxiik5-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/f38i52r3sc9w7w3dvhqq8bc3wg96cijx-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/42qny2hrk4ilbdikdy53h8xpai83yyw2-cups-2.4.7/lib'),
          PosixPath('/nix/store/b58rkvfpkhw66jj6njc5d5xw6hyywfly-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/fjk7qz4qhmk4mk2g26vdvilyh71b3ab0-librsvg-2.57.0-dev/lib'),
          PosixPath('/nix/store/z2bfc9frkn6izdps38v0kmsyfxvkmm25-librsvg-2.57.0/lib'),
          PosixPath('/nix/store/pyq6gyhgck1nkfyjs6842ysxkxzjxkaj-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/j0blrlhddcnqgq1v1cd4pfggjr2wah8n-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/lwqnazddv8037sin49482dnzc9iwgg8l-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/w08svjsqrj7zncvzkd7fwa82nazwmsk1-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/69pmmp86hh5bm3hvdsbpbihj0ga5mzzs-libsecret-0.21.1-dev/lib'),
          PosixPath('/nix/store/idwr06wnbrp10qy7pz7wad4df13hfpma-libsecret-0.21.1/lib'),
          PosixPath('/nix/store/sq5vn11c75wmqqa0x2sw8gyb4q725mdb-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/3v1mmy7q52pj561asv17jhspgv2djhwi-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/6jvhpn12driad8lpqcy8qd3ycq6ywzya-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/disvijy70qnk2ai98jkyfrpg9z7lmsn4-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/qy9sgp1ry907x02pvx8an34xlg9kzb7q-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/dkl7r2ajgk1y3ajr1ra6hl0km8z6fknf-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/n0d2gbxcslrgdkiba49y3swvsj78jwfh-mesa-23.1.9-dev/lib'),
          PosixPath('/nix/store/n65ri18rf2h3w7jd2nmw09g2r1395c4h-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/39xabrhq7mjd816h18vlakac1inj91rd-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/ivxrn15xxrqqxycg2gxj4f0k4jjgd0x8-libdrm-2.4.118-dev/lib'),
          PosixPath('/nix/store/4xais97r44913sfqdaazggpzgadys13a-libdrm-2.4.118-bin/lib'),
          PosixPath('/nix/store/d535igjbwf87110rrvrcd2pqaqwvpsfv-libdrm-2.4.118/lib'),
          PosixPath('/nix/store/xbyzy7gcxq1z5p0iqd1l9bjmjhy61wvl-mesa-23.1.9/lib'),
          PosixPath('/nix/store/jrnngwp9ncr027xpgc3z6ynmg9f80kgj-nss-3.90-dev/lib'),
          PosixPath('/nix/store/wdq8vijm5sl0l5209y14n9j5x9aj94ni-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/sw25bfh10g0b72022f2sd9xnxmn4h2vk-nspr-4.35/lib'),
          PosixPath('/nix/store/zz9kvdr7szgbpj7n44v7dp07iqs6fqw7-nss-3.90/lib'),
          PosixPath('/nix/store/yfk4azdlzimfgcy1gmr7031kvzp5n1yd-systemd-254.6-dev/lib'),
          PosixPath('/nix/store/iidxwcyp8pqhrq3iji17shs4m6gin0kv-systemd-254.6/lib'),
          PosixPath('/nix/store/1gnv1wm5fsp895ka9cap7mizm4fk7bjz-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/ch82ap4ix9dbbmw45ab0kspiwkqbcsjv-libxkbfile-1.1.2/lib')],
 'paths': [PosixPath('/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/iidxwcyp8pqhrq3iji17shs4m6gin0kv-systemd-254.6/lib'),
                          PosixPath('/nix/store/ik6ask03qm37llxfwl8xiaj75m6gms6v-fontconfig-2.14.2-lib/lib'),
                          PosixPath('/nix/store/0pj0hp5b2frknnxbzpspdp3da68h2pbi-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/idwr06wnbrp10qy7pz7wad4df13hfpma-libsecret-0.21.1/lib')]}
setting interpreter of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/iidxwcyp8pqhrq3iji17shs4m6gin0kv-systemd-254.6/lib:/nix/store/ik6ask03qm37llxfwl8xiaj75m6gms6v-fontconfig-2.14.2-lib/lib:/nix/store/0pj0hp5b2frknnxbzpspdp3da68h2pbi-libdbusmenu-glib-16.04.0/lib:/nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib:/nix/store/idwr06wnbrp10qy7pz7wad4df13hfpma-libsecret-0.21.1/lib
setting interpreter of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/iidxwcyp8pqhrq3iji17shs4m6gin0kv-systemd-254.6/lib:/nix/store/ik6ask03qm37llxfwl8xiaj75m6gms6v-fontconfig-2.14.2-lib/lib:/nix/store/0pj0hp5b2frknnxbzpspdp3da68h2pbi-libdbusmenu-glib-16.04.0/lib:/nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib:/nix/store/idwr06wnbrp10qy7pz7wad4df13hfpma-libsecret-0.21.1/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/code
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/code
    libffmpeg.so -> found: /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib
    libglib-2.0.so.0 -> found: /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib
    libgio-2.0.so.0 -> found: /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib
    libnss3.so -> found: /nix/store/zz9kvdr7szgbpj7n44v7dp07iqs6fqw7-nss-3.90/lib
    libnssutil3.so -> found: /nix/store/zz9kvdr7szgbpj7n44v7dp07iqs6fqw7-nss-3.90/lib
    libsmime3.so -> found: /nix/store/zz9kvdr7szgbpj7n44v7dp07iqs6fqw7-nss-3.90/lib
    libnspr4.so -> found: /nix/store/sw25bfh10g0b72022f2sd9xnxmn4h2vk-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/nvxripmvr79xy3qxy9m88nv0jsgp8m58-at-spi2-core-2.50.0/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/nvxripmvr79xy3qxy9m88nv0jsgp8m58-at-spi2-core-2.50.0/lib
    libdbus-1.so.3 -> found: /nix/store/jnlxl2ry9y03vq4skhm26igfd84xwa93-dbus-1.14.10-lib/lib
    libdrm.so.2 -> found: /nix/store/d535igjbwf87110rrvrcd2pqaqwvpsfv-libdrm-2.4.118/lib
    libgtk-3.so.0 -> found: /nix/store/b58rkvfpkhw66jj6njc5d5xw6hyywfly-gtk+3-3.24.38/lib
    libpango-1.0.so.0 -> found: /nix/store/xrr20s0ivpdwybs9532b3hckn2j9ls7k-pango-1.51.0/lib
    libcairo.so.2 -> found: /nix/store/xd1998w2cslqgahgc0v0gga5il3y45w1-cairo-1.18.0/lib
    libX11.so.6 -> found: /nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7/lib
    libXcomposite.so.1 -> found: /nix/store/rx7jsd68wxa9fzy5091cln3b8k2qfcvq-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/k0rjf18kb0aklcw7l0w3j0i6czlmxhq7-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/2sr0r9cw0vz9q7yddqpj5f83ixgn82jc-libXext-1.3.5/lib
    libXfixes.so.3 -> found: /nix/store/kbnnghk05y7vh5p1xdk0sm1a3krmq1q6-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/ib02lvbb503k6zg5md475ri67yymmvyg-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/xbyzy7gcxq1z5p0iqd1l9bjmjhy61wvl-mesa-23.1.9/lib
    libexpat.so.1 -> found: /nix/store/dj4dd4b59f1rxx10p1yx73pnbb2m1j6n-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/np0vlmiynq5mqlgydippjs7ymrqlxamx-libxcb-1.16/lib
    libxkbcommon.so.0 -> found: /nix/store/6az669c4m6mv87br2716hcr7vvxw8w2d-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/qy9sgp1ry907x02pvx8an34xlg9kzb7q-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/nvxripmvr79xy3qxy9m88nv0jsgp8m58-at-spi2-core-2.50.0/lib
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/iidxwcyp8pqhrq3iji17shs4m6gin0kv-systemd-254.6/lib:/nix/store/ik6ask03qm37llxfwl8xiaj75m6gms6v-fontconfig-2.14.2-lib/lib:/nix/store/0pj0hp5b2frknnxbzpspdp3da68h2pbi-libdbusmenu-glib-16.04.0/lib:/nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib:/nix/store/idwr06wnbrp10qy7pz7wad4df13hfpma-libsecret-0.21.1/lib:/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode:/nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib:/nix/store/zz9kvdr7szgbpj7n44v7dp07iqs6fqw7-nss-3.90/lib:/nix/store/sw25bfh10g0b72022f2sd9xnxmn4h2vk-nspr-4.35/lib:/nix/store/nvxripmvr79xy3qxy9m88nv0jsgp8m58-at-spi2-core-2.50.0/lib:/nix/store/jnlxl2ry9y03vq4skhm26igfd84xwa93-dbus-1.14.10-lib/lib:/nix/store/d535igjbwf87110rrvrcd2pqaqwvpsfv-libdrm-2.4.118/lib:/nix/store/b58rkvfpkhw66jj6njc5d5xw6hyywfly-gtk+3-3.24.38/lib:/nix/store/xrr20s0ivpdwybs9532b3hckn2j9ls7k-pango-1.51.0/lib:/nix/store/xd1998w2cslqgahgc0v0gga5il3y45w1-cairo-1.18.0/lib:/nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7/lib:/nix/store/rx7jsd68wxa9fzy5091cln3b8k2qfcvq-libXcomposite-0.4.6/lib:/nix/store/k0rjf18kb0aklcw7l0w3j0i6czlmxhq7-libXdamage-1.1.6/lib:/nix/store/2sr0r9cw0vz9q7yddqpj5f83ixgn82jc-libXext-1.3.5/lib:/nix/store/kbnnghk05y7vh5p1xdk0sm1a3krmq1q6-libXfixes-6.0.1/lib:/nix/store/ib02lvbb503k6zg5md475ri67yymmvyg-libXrandr-1.5.4/lib:/nix/store/xbyzy7gcxq1z5p0iqd1l9bjmjhy61wvl-mesa-23.1.9/lib:/nix/store/dj4dd4b59f1rxx10p1yx73pnbb2m1j6n-expat-2.5.0/lib:/nix/store/np0vlmiynq5mqlgydippjs7ymrqlxamx-libxcb-1.16/lib:/nix/store/6az669c4m6mv87br2716hcr7vvxw8w2d-libxkbcommon-1.5.0/lib:/nix/store/qy9sgp1ry907x02pvx8an34xlg9kzb7q-alsa-lib-1.2.9/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7/lib
    libXext.so.6 -> found: /nix/store/2sr0r9cw0vz9q7yddqpj5f83ixgn82jc-libXext-1.3.5/lib
    libxcb.so.1 -> found: /nix/store/np0vlmiynq5mqlgydippjs7ymrqlxamx-libxcb-1.16/lib
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7/lib:/nix/store/2sr0r9cw0vz9q7yddqpj5f83ixgn82jc-libXext-1.3.5/lib:/nix/store/np0vlmiynq5mqlgydippjs7ymrqlxamx-libxcb-1.16/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/lprrvg44cyn9ajpq77lh7rlnp4kzdqzs-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/../lib64
setting RPATH to: /nix/store/iidxwcyp8pqhrq3iji17shs4m6gin0kv-systemd-254.6/lib:/nix/store/ik6ask03qm37llxfwl8xiaj75m6gms6v-fontconfig-2.14.2-lib/lib:/nix/store/0pj0hp5b2frknnxbzpspdp3da68h2pbi-libdbusmenu-glib-16.04.0/lib:/nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib:/nix/store/idwr06wnbrp10qy7pz7wad4df13hfpma-libsecret-0.21.1/lib:/nix/store/lprrvg44cyn9ajpq77lh7rlnp4kzdqzs-zlib-1.3/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib:/nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/../lib64
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/ch82ap4ix9dbbmw45ab0kspiwkqbcsjv-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7/lib:/nix/store/ch82ap4ix9dbbmw45ab0kspiwkqbcsjv-libxkbfile-1.1.2/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/lprrvg44cyn9ajpq77lh7rlnp4kzdqzs-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/../lib64
setting RPATH to: /nix/store/iidxwcyp8pqhrq3iji17shs4m6gin0kv-systemd-254.6/lib:/nix/store/ik6ask03qm37llxfwl8xiaj75m6gms6v-fontconfig-2.14.2-lib/lib:/nix/store/0pj0hp5b2frknnxbzpspdp3da68h2pbi-libdbusmenu-glib-16.04.0/lib:/nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib:/nix/store/idwr06wnbrp10qy7pz7wad4df13hfpma-libsecret-0.21.1/lib:/nix/store/lprrvg44cyn9ajpq77lh7rlnp4kzdqzs-zlib-1.3/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib:/nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/../lib64
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/ch82ap4ix9dbbmw45ab0kspiwkqbcsjv-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/y8f8j7nb52l30cg8x0clk9k91fpi224v-libX11-1.8.7/lib:/nix/store/ch82ap4ix9dbbmw45ab0kspiwkqbcsjv-libxkbfile-1.1.2/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/r5d9p9rhs1q1sm256jb3x08zy09122hv-libkrb5-1.21.2/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/lprrvg44cyn9ajpq77lh7rlnp4kzdqzs-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/iidxwcyp8pqhrq3iji17shs4m6gin0kv-systemd-254.6/lib:/nix/store/ik6ask03qm37llxfwl8xiaj75m6gms6v-fontconfig-2.14.2-lib/lib:/nix/store/0pj0hp5b2frknnxbzpspdp3da68h2pbi-libdbusmenu-glib-16.04.0/lib:/nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib:/nix/store/idwr06wnbrp10qy7pz7wad4df13hfpma-libsecret-0.21.1/lib:/nix/store/lprrvg44cyn9ajpq77lh7rlnp4kzdqzs-zlib-1.3/lib:/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/p25bs4m4j0v9ff5vchp6za94f4dg5hg9-vscode-1.85.1
```
