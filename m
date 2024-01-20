From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.85.1 -> 1.85.2
Date: Sat, 20 Jan 2024 00:29:54 +0000
Message-ID: <282178.c1901426699@nixpkgs.nixlore.dev>
In-Reply-To: <282178@nixpkgs.nixlore.dev>
References: <282178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282178#issuecomment-1901426699
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/1bnfi8kknd07isvqxlakgxj556ggi5fx-VSCode_1.85.2_linux-x64.tar.gz.drv
  /nix/store/xsc6fr4i8w5h3dwwf7dijilwmj9gs0d9-code-url-handler.desktop.drv
  /nix/store/ysf1qhsd69m60400cas8rc6r4pvk7d1a-code.desktop.drv
  /nix/store/1mq8ikg3nq5mw8mjzmqn4gr2cjyfrgln-vscode-1.85.2.drv
these 210 paths will be fetched (98.64 MiB download, 556.24 MiB unpacked):
  /nix/store/bzjr9mcffxbvhi4h2r43canrr83mi876-alsa-lib-1.2.9
  /nix/store/sdac59dp04wy3ag33imj7ivzzqpc2dq1-alsa-lib-1.2.9-dev
  /nix/store/5574fnwfbl7jdqzrbyrmwinsl679cyj2-alsa-topology-conf-1.2.5.1
  /nix/store/ygs1pq7qqpd4gkab4iph4w1r98hgka0v-alsa-ucm-conf-1.2.10
  /nix/store/36kdyg6hm3gw9w6wvdfw6fb7kw1zv7n5-at-spi2-core-2.50.0
  /nix/store/5nwkv13y94jg7g6zq3j7nzqc2r4gm13y-at-spi2-core-2.50.0-dev
  /nix/store/aa56v02806vvyajdxbg96lsk3jdq0w7w-audit-3.1.2
  /nix/store/swrn4pgs7csbxyr4aprk9sks87w9chp3-auto-patchelf-hook
  /nix/store/7d5009baak8jcfcynj3y202pfq521id0-avahi-0.8
  /nix/store/8gj98clw4drbzamd8iivk4nnb2017x2a-binutils-wrapper-2.40
  /nix/store/3vkcrwqal8sbvdc1gdi3pcwbqiszv38x-bzip2-1.0.8-dev
  /nix/store/3qsjj2hr6vcp0w73n7khkyc0zr2kldgb-cairo-1.18.0
  /nix/store/f0rw8ww8brfaq7s0jv66vzlwglpi4372-cairo-1.18.0-dev
  /nix/store/8iga6pbaspd1dnr9ksfbkb179q72hfqh-cryptsetup-2.6.1
  /nix/store/ghll7l90b4q1y9g9qiahxfkx840iwvdf-cups-2.4.7
  /nix/store/mnfzxyxdz3h0aj7ipyvggckkysapv3dm-cups-2.4.7-dev
  /nix/store/89y5sgg2mkpbnqi3a0icvn1kpn3n40qr-cups-2.4.7-lib
  /nix/store/i5q9h26clmk4izcn2nb7nr3l0vnr9m9q-curl-8.4.0
  /nix/store/3mp74hw0c1cvqdymph9m4kh218ax147d-curl-8.4.0-bin
  /nix/store/ypwhx9x3k8is4qmq1sgbzaggm5lcylhk-curl-8.4.0-dev
  /nix/store/7mg30rrygdc9i893wz47msfcj5x4169w-curl-8.4.0-man
  /nix/store/7560sbzn1jkmbkwsdww8jpyz9kp3ghb6-db-4.8.30
  /nix/store/497j5kqfxb6kacpqsbpwgha004p9x6pj-dbus-1.14.10
  /nix/store/3f3514vz9qvrzpxsx9bzf8slf529djzf-dbus-1.14.10-dev
  /nix/store/1n4yiax2bfz17j0gcm3c0xfxigd4rb2s-dbus-1.14.10-lib
  /nix/store/3msckyn2dwybldqa0k5pxi78l8prbgsd-dconf-0.40.0-lib
  /nix/store/kic1pisx36xgnhviznjy9i8d19w6qgm5-dejavu-fonts-minimal-2.37
  /nix/store/8hhd6v65vaw41297psz26kiqvhnw33s6-desktop-file-utils-0.27
  /nix/store/26v33fxjpdn5wd06jqqjc8qbl3sc3sqp-die-hook
  /nix/store/2mgqc429qd0wx9z5vrl4ydc77hncxbsm-dns-root-data-2023-11-27
  /nix/store/l5a5h9fyz92gk3ss7djr21idn9ii7xik-electron-asar-3.2.4
  /nix/store/p7jy1lhi7amj5lyk1nv380llw19l00w4-elfutils-0.190
  /nix/store/jyl12i3lsbr7anc9bvq0gh30ynha6qas-expand-response-params
  /nix/store/divhk5agyv2hg2rhfhhizsa6fnn6n00i-expat-2.5.0-dev
  /nix/store/idna40n8s9sfxif1ppm7kr4yx736q6bd-fontconfig-2.14.2
  /nix/store/ddxp9k1rjcnf5pnhk17jjgrd3av32gxl-fontconfig-2.14.2-bin
  /nix/store/ww1884bfr0s0anicjfs0dcrjv6hizm88-fontconfig-2.14.2-dev
  /nix/store/yqy79r40vsp53g9gri15ib0ljiqvhfaf-fontconfig-2.14.2-lib
  /nix/store/9d2760s3khsi0hq1n6907jsmqyl73h31-freetype-2.13.2
  /nix/store/9mlzdh6vfi2b2vby3q5id8z7149vhcbz-freetype-2.13.2-dev
  /nix/store/ahx7zdakafq6vp1gpivlzs94fqvnrrqj-fribidi-1.0.13
  /nix/store/80ix0693q5pw6zkr6g4rw5a8cqv4zh6y-fribidi-1.0.13-dev
  /nix/store/2i1rmhmcil2dzb3nymw7cl1djfzvfsrx-gdk-pixbuf-2.42.10
  /nix/store/id4zy39v2si3srmarlknbjlx2bz40g14-gdk-pixbuf-2.42.10-dev
  /nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3
  /nix/store/gdlhm63nw4q0i5rgycgjs7pl7wzvlx7w-glib-2.78.3-bin
  /nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev
  /nix/store/jdvmd37x601hiw8npjipwds9rpmsfjmx-glibc-iconv-2.38
  /nix/store/0w3i66gdz57dsmzb59zqjdnb5v8c9hzz-gmp-with-cxx-6.3.0
  /nix/store/gdp9827l58a6lgfaz2yscx00php2agj6-gmp-with-cxx-6.3.0-dev
  /nix/store/3wy5x814fxbgv9qylgcfnj4vl5b3wbbl-gnupg-2.4.1
  /nix/store/15icmi9ma524plgxn4ddfcz8rpn9c2s5-gnutls-3.8.2
  /nix/store/qwlwwp1iwjlcgvwrb74bmv648pisp8im-gobject-introspection-1.78.1
  /nix/store/9p51k9xkm13myf1kccbp7z4ndx6qiil4-graphite2-1.3.14
  /nix/store/1hxc6iw5lb74vik3qrym4q56p07pj1m3-graphite2-1.3.14-dev
  /nix/store/gfp30ph6l28vz62ggcl7j2b5sp22j1hy-gsettings-desktop-schemas-45.0
  /nix/store/8yicinmsnqmlkgvmzh468bi0bsap0fix-gtk+3-3.24.39
  /nix/store/p06sqfwlzdrc423ywix2kxaszjvrpxvz-gtk+3-3.24.39-dev
  /nix/store/mg472bbww49f49xkcflb2b22jqjghg9h-harfbuzz-7.3.0
  /nix/store/cyzsbclxgdkpra0gvx5d7rf5kr091gy3-harfbuzz-7.3.0-dev
  /nix/store/q9xgr9xxswvhf447c7ji41j961fh0zgs-hwdata-0.377-2
  /nix/store/dkmcrqhpyfpwabzzzn69jbavl7cjy8mm-icu4c-73.2
  /nix/store/wd31s5h3gl66l27dzv4719q783a8nagl-icu4c-73.2-dev
  /nix/store/d5qq3qlriirzq2f365lqfi0w4gs9dbvb-iptables-1.8.10
  /nix/store/yq3m8axyp30d2jgilzxyyyl6yjp60xqm-iso-codes-4.15.0
  /nix/store/76a8szg8rs65q67zkdkclpvyjbrrxdvv-json-c-0.17
  /nix/store/r34mwfplihhvzm02d7jnl9qfjp9ksqdc-json-glib-1.8.0
  /nix/store/cj064qzmnk2pqc3rsw3rj3g27anlvd85-libGL-1.7.0
  /nix/store/8hr6966byjknrak2f5aklwxpyzk6ad91-libGL-1.7.0-dev
  /nix/store/njw0ya62z8f6rkp0hk46mapwfrx10xny-libICE-1.1.1
  /nix/store/njm74wmj8r64vmw6lzxfs0rqjpf2bn8v-libICE-1.1.1-dev
  /nix/store/fray6z5vycqjy86945axxy89ki7848gy-libSM-1.2.4
  /nix/store/fqahkqids361yvx8c20cfdzxq4a23k22-libSM-1.2.4-dev
  /nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7
  /nix/store/8nvwn5c5mmb9gdi73i7dv54r4c03h0pr-libX11-1.8.7-dev
  /nix/store/m1k1sg52av45zy7mcsmhlfvfdsw21109-libXScrnSaver-1.2.4
  /nix/store/zwnfxc6mnhiigdm9npyw3wb4nsqb9l2y-libXau-1.0.11
  /nix/store/00p5c50d1i0b0hbsjnd2j0harrqqngvm-libXau-1.0.11-dev
  /nix/store/kc5vgp55kvlmwfc9qkipk8jrq10k3rsv-libXcomposite-0.4.6
  /nix/store/1qmpxg4brg713cpmg3n6z7zylmvkakcn-libXcomposite-0.4.6-dev
  /nix/store/i43ix7srp9r2c92s79qj4vkx0av3m1b9-libXcursor-1.2.1
  /nix/store/dpjkzvjwq36qd7ar0bbsqymggj3l8s2k-libXcursor-1.2.1-dev
  /nix/store/11ir2yz6xhgs6gk79g6mhdh2c1ihp9vs-libXdamage-1.1.6
  /nix/store/d0cij56dh8n2a5kav1j1dyy6zalcli0l-libXdamage-1.1.6-dev
  /nix/store/nbz9fjsrmrjkmda5r3spn43h49jcc4pi-libXdmcp-1.1.4
  /nix/store/2xaviyb2mqfv3hcrxpf5919sa41xjsm0-libXext-1.3.5
  /nix/store/bc6asn6xyw7zg7azmq4n57d9palx22g4-libXext-1.3.5-dev
  /nix/store/7hij9gahccyi1793dgi80qqqnbj4f4bv-libXfixes-6.0.1
  /nix/store/vidkl1gdvcv8gsj1xz1pwcln11lry4h6-libXfixes-6.0.1-dev
  /nix/store/cipryq3blsrrr1zjmxja9qgdjz6vqc7v-libXft-2.3.8
  /nix/store/0pxkv1wyfc09a9fc6pc3kgg2wbwhkja0-libXft-2.3.8-dev
  /nix/store/qs1llsl5x27d9fhgzrhdfypn146z52xd-libXi-1.8.1
  /nix/store/sqhc5h5nmvbfsyasawhcl8qlrv0sxjfg-libXi-1.8.1-dev
  /nix/store/vhrra84fi70p4yd4j8fgy8xk7pwwcw58-libXinerama-1.1.5
  /nix/store/s961vsfi903n286s77sypf9mjqh2wdav-libXinerama-1.1.5-dev
  /nix/store/8h3k7nmgyhah7s0m3ykzg1kainjswcyj-libXrandr-1.5.4
  /nix/store/qar193j7ai5gjig6wzfcva13f68kpdbm-libXrandr-1.5.4-dev
  /nix/store/adcl5lwf0pm9lsirfn5sjzy6vhv2mwsm-libXrender-0.9.11
  /nix/store/cgsmjlxlj8jq8agnbr9dkmw5ppry7h9z-libXrender-0.9.11-dev
  /nix/store/382ghq192b7y2gb7yx2mx3a6j5qpbkm2-libXtst-1.2.4
  /nix/store/a11q8fj8b77ljlxdcidw2cgapzci7p0z-libXxf86vm-1.1.5
  /nix/store/jknxjwxvpa8frl44ynzvxsaqnd9dwg1l-libXxf86vm-1.1.5-dev
  /nix/store/851l7v6cxiz7mcyax2kyymrgqlr73ml3-libapparmor-3.1.6
  /nix/store/gqcy9vgnh3qxqh0kh792z2ccbr11ja1a-libargon2-20190702
  /nix/store/jxg4lvmjmnd8h04ja13gxwgwgsx0f4kg-libassuan-2.5.6
  /nix/store/c4c1xh5wb6fmrhz5rc0r50lajayd0n13-libbpf-1.3.0
  /nix/store/ff3np40dd98i9qywvv4dvr43d7faqamn-libcbor-unstable-2023-01-29
  /nix/store/p5mz610vpff1xiz56iczrzzxk8ybpvf8-libdaemon-0.14
  /nix/store/k14qpiz80dyk6si9yc194pk81idw109i-libdatrie-2019-12-20-lib
  /nix/store/yvsz949c0f5fcpnhajwyfmk1sncs2141-libdbusmenu-glib-16.04.0
  /nix/store/ahbzl9f36bl2aw0lk79hcfmnjdwx8b85-libdeflate-1.19
  /nix/store/589gf7jf57pcmzlq5fwq4jzn3a9m9zc0-libdrm-2.4.119
  /nix/store/gjsrcx7l4hjk4q58ipfv4lxl3vfidw2i-libdrm-2.4.119-bin
  /nix/store/3f674246lnplgrbb3njqp7k8ajafsr2k-libdrm-2.4.119-dev
  /nix/store/pba7pjdwzf77cnkplsxk94b5smby4ddj-libelf-0.8.13
  /nix/store/i0dbik9n0k5zy014v5k5g129bcp0i5z5-libepoxy-1.5.10
  /nix/store/nhmm66rrapx028rf7c258d834harh6mc-libevent-2.1.12
  /nix/store/i2cw12dkf7ipq990p4ihk0zw546awa8h-libffi-3.4.4-dev
  /nix/store/al83kfxpy04drapm1glhr3665hxpj5n7-libfido2-1.14.0
  /nix/store/vnpmp5q9rka7y9bffsx8r7m92c988d64-libgcrypt-1.10.3
  /nix/store/dwqpi8lys6lqblfqfdhkg5vj6sw12w42-libglvnd-1.7.0
  /nix/store/4nlf9d9ynb3l1wbnzvaxf0225xk7qr14-libglvnd-1.7.0-dev
  /nix/store/l0gfk1xwrl26mvrpm63mi9n7wwh8brzl-libgpg-error-1.47
  /nix/store/zixl8kpniv10nsijdvb4dlw7s2csvyb8-libjpeg-turbo-2.1.5.1
  /nix/store/mndhsmgk5v9v7l4av8zbjr87hhfj75k9-libjpeg-turbo-2.1.5.1-bin
  /nix/store/pvqnl8ipgjswq35f9xjdfhkq3bph27l4-libjpeg-turbo-2.1.5.1-dev
  /nix/store/wd2af3rrxvrxz0djrrwgyyw4sl030gf8-libkrb5-1.21.2
  /nix/store/ml1nkm5dvlmyp19vlbi4b2cxzky78qfb-libkrb5-1.21.2-dev
  /nix/store/f9qnxswphf35hzy40bd15r0qd2lv6lp2-libmicrohttpd-0.9.71
  /nix/store/b28zwqc98lzqd0jbg1kf8lz98hvrp66d-libmnl-1.0.5
  /nix/store/4zqb9jfa1gm0sznx4vzsirmm42lmhhip-libnetfilter_conntrack-1.0.9
  /nix/store/nhlmvp9xf6azfchsjlylmkfyia7y2v4f-libnfnetlink-1.0.2
  /nix/store/hb4bpk6wwsczzv99jbac6dsnzdhxw1ky-libnftnl-1.2.6
  /nix/store/l0r8b2g130q0lnc90hr1wby3c8ygmgx0-libnl-3.8.0
  /nix/store/dv6wh37rlc4naa1dpk7s0nr9vc10v45b-libpaper-1.1.28
  /nix/store/hjag51lfsn9f559hllvkk6x3pmab4hhk-libpcap-1.10.4
  /nix/store/80mm9j4pgswsv3lpzyldlba23gzid7wv-libpciaccess-0.17
  /nix/store/fsih8dis3r6j53pggqpwf72f4i5l9zh8-libpng-apng-1.6.40
  /nix/store/njip7ssp90i2y6906ca39kwjk65625d2-libpng-apng-1.6.40-dev
  /nix/store/ksjlgl628czmiwg6i7pj2pvk9w2bksl0-libpsl-0.21.2
  /nix/store/h99z7cnk9n7ra4bkw1my2pc4lczfrc24-librsvg-2.57.1
  /nix/store/ci8gr3vyqbaqc655bnd90a4jqd6hz881-librsvg-2.57.1-dev
  /nix/store/w52r68299jja64wm6h1z0dcs01yh8gj7-libsecret-0.21.2
  /nix/store/yl6ig3b6rfc1agm4bq10fpvc4ydzchcz-libsecret-0.21.2-dev
  /nix/store/9czlrrjsi6krnspp9a9q1r6bwbdg6j8h-libselinux-3.3
  /nix/store/84klz89bknpxiajzgsnp7sl9s7igzs2b-libsoup-2.74.3
  /nix/store/3ms1hs8iaw5kx94yy08h6h2l7iy65jn3-libsoup-3.4.4
  /nix/store/35dg3ychf4xijdbz4krivf89dsyzi3c4-libssh2-1.11.0
  /nix/store/4jk7xwmpdb02cnv0w8jknprhxkbr8dyw-libssh2-1.11.0-dev
  /nix/store/w451yi4h7mayf3i2fhr7m62br6q60png-libtasn1-4.19.0
  /nix/store/b5cwxmam9qvrwjnw4b7v8cy0xrx7k6ma-libthai-0.1.29
  /nix/store/y234ypy0rnxcb2y4xzrdnabl1assgfai-libtiff-4.6.0
  /nix/store/fwpml69q3fwinf89qarr1sk1p9ranvfd-libtiff-4.6.0-bin
  /nix/store/h7dil9i71fsmwavl6wqf1miqv236d9m6-libtiff-4.6.0-dev
  /nix/store/gpqc5fjm8imqfjgv0g56677lbjf0ps5n-libusb-1.0.26
  /nix/store/aq3v3mfrhc7ksa4g3km4c95ha2pqgxmi-libuv-1.47.0
  /nix/store/56cl607pbpyly60w604nlqqkcams20c7-libuv-1.47.0-dev
  /nix/store/hbksywp6j5zabm9j5yp8in1l7h524w7b-libxcb-1.16
  /nix/store/8g5vxisqizagpk0xlqsisl5vchd063b7-libxcb-1.16-dev
  /nix/store/igzs8379xmj5nr2bikf99ig8v9msya1k-libxkbcommon-1.5.0
  /nix/store/di46lm4l0lqrxrynsprl5xrz2b0n7hac-libxkbfile-1.1.2
  /nix/store/fnfb0zgammg0ir1yzsy676mprx6cqimf-libxkbfile-1.1.2-dev
  /nix/store/28cjblf8zjm69xyhk693q8dr5s2nq4vr-libxshmfence-1.3.2
  /nix/store/fz2z0filjgy43fqciiv6sz8irgk2rpxw-libxshmfence-1.3.2-dev
  /nix/store/zhi0aw5svn0rzxwjdzd1krpi90f2jf2q-linux-pam-1.5.2
  /nix/store/nw8snz75qm8pdk3kdicbnxj8rb17mh3q-lvm2-2.03.22-lib
  /nix/store/2kq5jql90fn5y2pd6c9vnjqffmf9ndjm-make-shell-wrapper-hook
  /nix/store/pwm1f7g7r57b4a226drs9241aa7i55zh-mesa-23.3.3
  /nix/store/qpqyg1sq87fkjk0fz652v5zls6k04qa1-mesa-23.3.3-dev
  /nix/store/qfnvl7i0d49vlyy72ndannq3ikc1xxva-mirrors-list
  /nix/store/giam6w9zd85jn0vpigc50sfllpbamjpx-nettle-3.9.1
  /nix/store/hjf2311mfp5fwrphxacb87y7p3p01i6n-nghttp2-1.57.0
  /nix/store/fpm6dfr2f288vgq3fmvfz9lmm7k6xlhq-nghttp2-1.57.0-dev
  /nix/store/mzn2n7ndqi1r7wjjchy83jp71pvk6z7r-nghttp2-1.57.0-lib
  /nix/store/hdq16s6vq9smhmcyl4ipmwfp9f2558rc-nodejs-20.10.0
  /nix/store/zrbcl5sd0fs4nkhkwbil6390815n9mrl-npth-1.6
  /nix/store/gd6qfmxa2cms0nqymzjc62k70pmzvm27-nspr-4.35
  /nix/store/1kckg18n2n4f51sy3sjlss10z7grms76-nspr-4.35-dev
  /nix/store/kgw3386qxmwj1hw1j1wckh92wbnzm21k-nss-3.90.1
  /nix/store/9nb90zxf9m5m0978n4cngjipmr091i1x-nss-3.90.1-dev
  /nix/store/6b74vr1n6562g3v3g26cxgjjjq5jwq2k-openssl-3.0.12
  /nix/store/sif819v9xdk3kwhsm3r1391f9px2hf9w-openssl-3.0.12-bin
  /nix/store/m8w6di2fqgblimidllyfc3fypgysrpgn-openssl-3.0.12-dev
  /nix/store/mdfdczcngqxrhy47jls07da5v58k2gns-p11-kit-0.25.3
  /nix/store/drdng6627hm7f3n4ldp54n56cif2pmc6-pango-1.51.0
  /nix/store/z1rkn0i954g1f4bhixy0slm6lmahrzim-pango-1.51.0-bin
  /nix/store/ql854qay0zra3crj6kv8pdg5q72bbs8r-pango-1.51.0-dev
  /nix/store/lqs4xvsg53p21ds5494sh2f43wfj0hcx-pcre-8.45
  /nix/store/xhlpfg0w6japnh36yar95mpifbbrr4bq-pcsclite-2.0.1
  /nix/store/cbadm6a46g314c3ayqrs6h1gi4lmaqcd-pixman-0.42.2
  /nix/store/hxl2zhm1721da77civz30z2ygam4vjv6-publicsuffix-list-unstable-2023-02-16
  /nix/store/pdls6gaaghlf412ksnvkzmj2lkl9by0h-python3-3.11.7-env
  /nix/store/61k40w360vj8ipaw2d07m163qsi7594m-python3.11-pyelftools-0.30
  /nix/store/88my2f6jxkvxmbscdfvs0833nyfb1zd1-ripgrep-14.1.0
  /nix/store/3ysrdgh11f5w174g28vkk09p8zsmz41b-shared-mime-info-2.4
  /nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6
  /nix/store/nqfmsggjljvmx08bw9g97f3h087zvsxi-systemd-254.6-dev
  /nix/store/1wbhy3dc1kssjpjdk961qafr9dchddjc-systemd-minimal-libs-254.6
  /nix/store/igkdq9azjd1fvjs7fbc6nysfafd0sdza-tpm2-tss-4.0.1
  /nix/store/2s6xv0r8ln2cv32gvmmf6fl5jgjdd6h7-tracker-3.6.0
  /nix/store/c1hqqglw5zins0qwyc2j54gx2vdv99wr-unbound-1.19.0-lib
  /nix/store/j59akqfsi88w6ah4r7rfxcr786md6w12-unzip-6.0
  /nix/store/8ggx8dnicpljzjcfijk8swy4l0fa2j01-wayland-1.22.0
  /nix/store/r5lrdiszs5606ws45sgy8hazgfl2l6if-wayland-1.22.0-bin
  /nix/store/nyhlng29kif2nrp67cx1azch9p5wiqc3-wayland-1.22.0-dev
  /nix/store/wqddbybv04dbhlv7dw2lkjzyvac6ncny-wayland-protocols-1.32
  /nix/store/1fl65bsq5g6163av8vjhg5dljwc955d6-wrap-gapps-hook
  /nix/store/a35370ccdvy7rlcg2q6v6sjzqf1fpy3j-xkeyboard-config-2.40
  /nix/store/616rrdsxqvk048blkqdcs9f0f4k5qyns-xorgproto-2023.2
  /nix/store/73l28p4a9iy51wwg5wg6xgd81mds5a9n-xz-5.4.5-dev
copying path '/nix/store/kic1pisx36xgnhviznjy9i8d19w6qgm5-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/616rrdsxqvk048blkqdcs9f0f4k5qyns-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/5574fnwfbl7jdqzrbyrmwinsl679cyj2-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/aa56v02806vvyajdxbg96lsk3jdq0w7w-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ygs1pq7qqpd4gkab4iph4w1r98hgka0v-alsa-ucm-conf-1.2.10' from 'https://cache.nixos.org'...
copying path '/nix/store/26v33fxjpdn5wd06jqqjc8qbl3sc3sqp-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/2mgqc429qd0wx9z5vrl4ydc77hncxbsm-dns-root-data-2023-11-27' from 'https://cache.nixos.org'...
copying path '/nix/store/gfp30ph6l28vz62ggcl7j2b5sp22j1hy-gsettings-desktop-schemas-45.0' from 'https://cache.nixos.org'...
copying path '/nix/store/88my2f6jxkvxmbscdfvs0833nyfb1zd1-ripgrep-14.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/j59akqfsi88w6ah4r7rfxcr786md6w12-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7560sbzn1jkmbkwsdww8jpyz9kp3ghb6-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/yq3m8axyp30d2jgilzxyyyl6yjp60xqm-iso-codes-4.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wqddbybv04dbhlv7dw2lkjzyvac6ncny-wayland-protocols-1.32' from 'https://cache.nixos.org'...
copying path '/nix/store/p7jy1lhi7amj5lyk1nv380llw19l00w4-elfutils-0.190' from 'https://cache.nixos.org'...
copying path '/nix/store/8ggx8dnicpljzjcfijk8swy4l0fa2j01-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jyl12i3lsbr7anc9bvq0gh30ynha6qas-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/3vkcrwqal8sbvdc1gdi3pcwbqiszv38x-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/divhk5agyv2hg2rhfhhizsa6fnn6n00i-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7mg30rrygdc9i893wz47msfcj5x4169w-curl-8.4.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/ahx7zdakafq6vp1gpivlzs94fqvnrrqj-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/0w3i66gdz57dsmzb59zqjdnb5v8c9hzz-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jdvmd37x601hiw8npjipwds9rpmsfjmx-glibc-iconv-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/9p51k9xkm13myf1kccbp7z4ndx6qiil4-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/8gj98clw4drbzamd8iivk4nnb2017x2a-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/bzjr9mcffxbvhi4h2r43canrr83mi876-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/idna40n8s9sfxif1ppm7kr4yx736q6bd-fontconfig-2.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/q9xgr9xxswvhf447c7ji41j961fh0zgs-hwdata-0.377-2' from 'https://cache.nixos.org'...
copying path '/nix/store/dkmcrqhpyfpwabzzzn69jbavl7cjy8mm-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/76a8szg8rs65q67zkdkclpvyjbrrxdvv-json-c-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/njw0ya62z8f6rkp0hk46mapwfrx10xny-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/80ix0693q5pw6zkr6g4rw5a8cqv4zh6y-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1hxc6iw5lb74vik3qrym4q56p07pj1m3-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zwnfxc6mnhiigdm9npyw3wb4nsqb9l2y-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/nbz9fjsrmrjkmda5r3spn43h49jcc4pi-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/851l7v6cxiz7mcyax2kyymrgqlr73ml3-libapparmor-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/gdp9827l58a6lgfaz2yscx00php2agj6-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gqcy9vgnh3qxqh0kh792z2ccbr11ja1a-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/c4c1xh5wb6fmrhz5rc0r50lajayd0n13-libbpf-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ff3np40dd98i9qywvv4dvr43d7faqamn-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/p5mz610vpff1xiz56iczrzzxk8ybpvf8-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/fray6z5vycqjy86945axxy89ki7848gy-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/njm74wmj8r64vmw6lzxfs0rqjpf2bn8v-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k14qpiz80dyk6si9yc194pk81idw109i-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ahbzl9f36bl2aw0lk79hcfmnjdwx8b85-libdeflate-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/00p5c50d1i0b0hbsjnd2j0harrqqngvm-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pba7pjdwzf77cnkplsxk94b5smby4ddj-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/sdac59dp04wy3ag33imj7ivzzqpc2dq1-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nhmm66rrapx028rf7c258d834harh6mc-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/i2cw12dkf7ipq990p4ihk0zw546awa8h-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l0gfk1xwrl26mvrpm63mi9n7wwh8brzl-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/zixl8kpniv10nsijdvb4dlw7s2csvyb8-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wd2af3rrxvrxz0djrrwgyyw4sl030gf8-libkrb5-1.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/b28zwqc98lzqd0jbg1kf8lz98hvrp66d-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/nhlmvp9xf6azfchsjlylmkfyia7y2v4f-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/l0r8b2g130q0lnc90hr1wby3c8ygmgx0-libnl-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dv6wh37rlc4naa1dpk7s0nr9vc10v45b-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/80mm9j4pgswsv3lpzyldlba23gzid7wv-libpciaccess-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/fqahkqids361yvx8c20cfdzxq4a23k22-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fsih8dis3r6j53pggqpwf72f4i5l9zh8-libpng-apng-1.6.40' from 'https://cache.nixos.org'...
copying path '/nix/store/w451yi4h7mayf3i2fhr7m62br6q60png-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/b5cwxmam9qvrwjnw4b7v8cy0xrx7k6ma-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/aq3v3mfrhc7ksa4g3km4c95ha2pqgxmi-libuv-1.47.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qfnvl7i0d49vlyy72ndannq3ikc1xxva-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/hbksywp6j5zabm9j5yp8in1l7h524w7b-libxcb-1.16' from 'https://cache.nixos.org'...
copying path '/nix/store/2kq5jql90fn5y2pd6c9vnjqffmf9ndjm-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/giam6w9zd85jn0vpigc50sfllpbamjpx-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/28cjblf8zjm69xyhk693q8dr5s2nq4vr-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/zhi0aw5svn0rzxwjdzd1krpi90f2jf2q-linux-pam-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4zqb9jfa1gm0sznx4vzsirmm42lmhhip-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/hjf2311mfp5fwrphxacb87y7p3p01i6n-nghttp2-1.57.0' from 'https://cache.nixos.org'...
copying path '/nix/store/589gf7jf57pcmzlq5fwq4jzn3a9m9zc0-libdrm-2.4.119' from 'https://cache.nixos.org'...
copying path '/nix/store/9d2760s3khsi0hq1n6907jsmqyl73h31-freetype-2.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hb4bpk6wwsczzv99jbac6dsnzdhxw1ky-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/njip7ssp90i2y6906ca39kwjk65625d2-libpng-apng-1.6.40-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/56cl607pbpyly60w604nlqqkcams20c7-libuv-1.47.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mzn2n7ndqi1r7wjjchy83jp71pvk6z7r-nghttp2-1.57.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/zrbcl5sd0fs4nkhkwbil6390815n9mrl-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/fz2z0filjgy43fqciiv6sz8irgk2rpxw-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vnpmp5q9rka7y9bffsx8r7m92c988d64-libgcrypt-1.10.3' from 'https://cache.nixos.org'...
copying path '/nix/store/jxg4lvmjmnd8h04ja13gxwgwgsx0f4kg-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/6b74vr1n6562g3v3g26cxgjjjq5jwq2k-openssl-3.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/gd6qfmxa2cms0nqymzjc62k70pmzvm27-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/y234ypy0rnxcb2y4xzrdnabl1assgfai-libtiff-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mndhsmgk5v9v7l4av8zbjr87hhfj75k9-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/lqs4xvsg53p21ds5494sh2f43wfj0hcx-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/mdfdczcngqxrhy47jls07da5v58k2gns-p11-kit-0.25.3' from 'https://cache.nixos.org'...
copying path '/nix/store/fpm6dfr2f288vgq3fmvfz9lmm7k6xlhq-nghttp2-1.57.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gjsrcx7l4hjk4q58ipfv4lxl3vfidw2i-libdrm-2.4.119-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/pvqnl8ipgjswq35f9xjdfhkq3bph27l4-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xhlpfg0w6japnh36yar95mpifbbrr4bq-pcsclite-2.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fwpml69q3fwinf89qarr1sk1p9ranvfd-libtiff-4.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hjag51lfsn9f559hllvkk6x3pmab4hhk-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/cbadm6a46g314c3ayqrs6h1gi4lmaqcd-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1wbhy3dc1kssjpjdk961qafr9dchddjc-systemd-minimal-libs-254.6' from 'https://cache.nixos.org'...
copying path '/nix/store/hxl2zhm1721da77civz30z2ygam4vjv6-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/igkdq9azjd1fvjs7fbc6nysfafd0sdza-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/1kckg18n2n4f51sy3sjlss10z7grms76-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/61k40w360vj8ipaw2d07m163qsi7594m-python3.11-pyelftools-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/pwm1f7g7r57b4a226drs9241aa7i55zh-mesa-23.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/8g5vxisqizagpk0xlqsisl5vchd063b7-libxcb-1.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9czlrrjsi6krnspp9a9q1r6bwbdg6j8h-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/3wy5x814fxbgv9qylgcfnj4vl5b3wbbl-gnupg-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3f674246lnplgrbb3njqp7k8ajafsr2k-libdrm-2.4.119-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yqy79r40vsp53g9gri15ib0ljiqvhfaf-fontconfig-2.14.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/9mlzdh6vfi2b2vby3q5id8z7149vhcbz-freetype-2.13.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ksjlgl628czmiwg6i7pj2pvk9w2bksl0-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ml1nkm5dvlmyp19vlbi4b2cxzky78qfb-libkrb5-1.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/al83kfxpy04drapm1glhr3665hxpj5n7-libfido2-1.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gpqc5fjm8imqfjgv0g56677lbjf0ps5n-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/d5qq3qlriirzq2f365lqfi0w4gs9dbvb-iptables-1.8.10' from 'https://cache.nixos.org'...
copying path '/nix/store/ddxp9k1rjcnf5pnhk17jjgrd3av32gxl-fontconfig-2.14.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/nw8snz75qm8pdk3kdicbnxj8rb17mh3q-lvm2-2.03.22-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/c1hqqglw5zins0qwyc2j54gx2vdv99wr-unbound-1.19.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/a35370ccdvy7rlcg2q6v6sjzqf1fpy3j-xkeyboard-config-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/r5lrdiszs5606ws45sgy8hazgfl2l6if-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/73l28p4a9iy51wwg5wg6xgd81mds5a9n-xz-5.4.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3' from 'https://cache.nixos.org'...
copying path '/nix/store/wd31s5h3gl66l27dzv4719q783a8nagl-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ww1884bfr0s0anicjfs0dcrjv6hizm88-fontconfig-2.14.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pdls6gaaghlf412ksnvkzmj2lkl9by0h-python3-3.11.7-env' from 'https://cache.nixos.org'...
copying path '/nix/store/nyhlng29kif2nrp67cx1azch9p5wiqc3-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h7dil9i71fsmwavl6wqf1miqv236d9m6-libtiff-4.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8iga6pbaspd1dnr9ksfbkb179q72hfqh-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/15icmi9ma524plgxn4ddfcz8rpn9c2s5-gnutls-3.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/kgw3386qxmwj1hw1j1wckh92wbnzm21k-nss-3.90.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2xaviyb2mqfv3hcrxpf5919sa41xjsm0-libXext-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/1n4yiax2bfz17j0gcm3c0xfxigd4rb2s-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/8nvwn5c5mmb9gdi73i7dv54r4c03h0pr-libX11-1.8.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kc5vgp55kvlmwfc9qkipk8jrq10k3rsv-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/7hij9gahccyi1793dgi80qqqnbj4f4bv-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/adcl5lwf0pm9lsirfn5sjzy6vhv2mwsm-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/cipryq3blsrrr1zjmxja9qgdjz6vqc7v-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/35dg3ychf4xijdbz4krivf89dsyzi3c4-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/di46lm4l0lqrxrynsprl5xrz2b0n7hac-libxkbfile-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/11ir2yz6xhgs6gk79g6mhdh2c1ihp9vs-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/i43ix7srp9r2c92s79qj4vkx0av3m1b9-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vidkl1gdvcv8gsj1xz1pwcln11lry4h6-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sif819v9xdk3kwhsm3r1391f9px2hf9w-openssl-3.0.12-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/m1k1sg52av45zy7mcsmhlfvfdsw21109-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/bc6asn6xyw7zg7azmq4n57d9palx22g4-libXext-1.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vhrra84fi70p4yd4j8fgy8xk7pwwcw58-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/8h3k7nmgyhah7s0m3ykzg1kainjswcyj-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/qs1llsl5x27d9fhgzrhdfypn146z52xd-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/cgsmjlxlj8jq8agnbr9dkmw5ppry7h9z-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i5q9h26clmk4izcn2nb7nr3l0vnr9m9q-curl-8.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a11q8fj8b77ljlxdcidw2cgapzci7p0z-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/497j5kqfxb6kacpqsbpwgha004p9x6pj-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/1qmpxg4brg713cpmg3n6z7zylmvkakcn-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d0cij56dh8n2a5kav1j1dyy6zalcli0l-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s961vsfi903n286s77sypf9mjqh2wdav-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0pxkv1wyfc09a9fc6pc3kgg2wbwhkja0-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/swrn4pgs7csbxyr4aprk9sks87w9chp3-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/dwqpi8lys6lqblfqfdhkg5vj6sw12w42-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dpjkzvjwq36qd7ar0bbsqymggj3l8s2k-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jknxjwxvpa8frl44ynzvxsaqnd9dwg1l-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sqhc5h5nmvbfsyasawhcl8qlrv0sxjfg-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/382ghq192b7y2gb7yx2mx3a6j5qpbkm2-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/igzs8379xmj5nr2bikf99ig8v9msya1k-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fnfb0zgammg0ir1yzsy676mprx6cqimf-libxkbfile-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m8w6di2fqgblimidllyfc3fypgysrpgn-openssl-3.0.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qpqyg1sq87fkjk0fz652v5zls6k04qa1-mesa-23.3.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3f3514vz9qvrzpxsx9bzf8slf529djzf-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qar193j7ai5gjig6wzfcva13f68kpdbm-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3mp74hw0c1cvqdymph9m4kh218ax147d-curl-8.4.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4jk7xwmpdb02cnv0w8jknprhxkbr8dyw-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ypwhx9x3k8is4qmq1sgbzaggm5lcylhk-curl-8.4.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cj064qzmnk2pqc3rsw3rj3g27anlvd85-libGL-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4nlf9d9ynb3l1wbnzvaxf0225xk7qr14-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i0dbik9n0k5zy014v5k5g129bcp0i5z5-libepoxy-1.5.10' from 'https://cache.nixos.org'...
building '/nix/store/1bnfi8kknd07isvqxlakgxj556ggi5fx-VSCode_1.85.2_linux-x64.tar.gz.drv'...
copying path '/nix/store/f9qnxswphf35hzy40bd15r0qd2lv6lp2-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/9nb90zxf9m5m0978n4cngjipmr091i1x-nss-3.90.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hdq16s6vq9smhmcyl4ipmwfp9f2558rc-nodejs-20.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8hr6966byjknrak2f5aklwxpyzk6ad91-libGL-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6' from 'https://cache.nixos.org'...
copying path '/nix/store/3qsjj2hr6vcp0w73n7khkyc0zr2kldgb-cairo-1.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8hhd6v65vaw41297psz26kiqvhnw33s6-desktop-file-utils-0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/7d5009baak8jcfcynj3y202pfq521id0-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/r34mwfplihhvzm02d7jnl9qfjp9ksqdc-json-glib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/84klz89bknpxiajzgsnp7sl9s7igzs2b-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/mg472bbww49f49xkcflb2b22jqjghg9h-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w52r68299jja64wm6h1z0dcs01yh8gj7-libsecret-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3msckyn2dwybldqa0k5pxi78l8prbgsd-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/3ms1hs8iaw5kx94yy08h6h2l7iy65jn3-libsoup-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/2i1rmhmcil2dzb3nymw7cl1djfzvfsrx-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/gdlhm63nw4q0i5rgycgjs7pl7wzvlx7w-glib-2.78.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/3ysrdgh11f5w174g28vkk09p8zsmz41b-shared-mime-info-2.4' from 'https://cache.nixos.org'...
building '/nix/store/xsc6fr4i8w5h3dwwf7dijilwmj9gs0d9-code-url-handler.desktop.drv'...
building '/nix/store/ysf1qhsd69m60400cas8rc6r4pvk7d1a-code.desktop.drv'...
copying path '/nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev' from 'https://cache.nixos.org'...
/nix/store/gnkf4yhsxp2ifnmgjskjkkskw9jxwgqf-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/w205zv4iwx885vcim068sjaqfv3hyqg8-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu

trying https://update.code.visualstudio.com/1.85.2/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/yvsz949c0f5fcpnhajwyfmk1sncs2141-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
100   163  100   163    0     0   2040      0 --:--:-- --:--:-- --:--:--  2063
copying path '/nix/store/qwlwwp1iwjlcgvwrb74bmv648pisp8im-gobject-introspection-1.78.1' from 'https://cache.nixos.org'...
copying path '/nix/store/89y5sgg2mkpbnqi3a0icvn1kpn3n40qr-cups-2.4.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/cyzsbclxgdkpra0gvx5d7rf5kr091gy3-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/drdng6627hm7f3n4ldp54n56cif2pmc6-pango-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/f0rw8ww8brfaq7s0jv66vzlwglpi4372-cairo-1.18.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/id4zy39v2si3srmarlknbjlx2bz40g14-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yl6ig3b6rfc1agm4bq10fpvc4ydzchcz-libsecret-0.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/36kdyg6hm3gw9w6wvdfw6fb7kw1zv7n5-at-spi2-core-2.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nqfmsggjljvmx08bw9g97f3h087zvsxi-systemd-254.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h99z7cnk9n7ra4bkw1my2pc4lczfrc24-librsvg-2.57.1' from 'https://cache.nixos.org'...
copying path '/nix/store/z1rkn0i954g1f4bhixy0slm6lmahrzim-pango-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/2s6xv0r8ln2cv32gvmmf6fl5jgjdd6h7-tracker-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ghll7l90b4q1y9g9qiahxfkx840iwvdf-cups-2.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/ql854qay0zra3crj6kv8pdg5q72bbs8r-pango-1.51.0-dev' from 'https://cache.nixos.org'...
100  128M  100  128M    0     0   128M      0  0:00:01  0:00:01 --:--:--  168M
copying path '/nix/store/5nwkv13y94jg7g6zq3j7nzqc2r4gm13y-at-spi2-core-2.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mnfzxyxdz3h0aj7ipyvggckkysapv3dm-cups-2.4.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8yicinmsnqmlkgvmzh468bi0bsap0fix-gtk+3-3.24.39' from 'https://cache.nixos.org'...
copying path '/nix/store/ci8gr3vyqbaqc655bnd90a4jqd6hz881-librsvg-2.57.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l5a5h9fyz92gk3ss7djr21idn9ii7xik-electron-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/p06sqfwlzdrc423ywix2kxaszjvrpxvz-gtk+3-3.24.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1fl65bsq5g6163av8vjhg5dljwc955d6-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/1mq8ikg3nq5mw8mjzmqn4gr2cjyfrgln-vscode-1.85.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/0kbbx001r2zjxkyjh71rb7ps4q770s6i-VSCode_1.85.2_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1705560028 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/chrome-sandbox
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/libEGL.so
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/libffmpeg.so
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/libvulkan.so.1
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/bin/code-tunnel
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/code
shrinking /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/libGLESv2.so
checking for references to /build/ in /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2...
patching script interpreter paths in /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/sh"
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/sh"
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/sh"
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/sh"
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/sh"
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/sh"
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/sh"
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/bash"
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/bash"
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/bash"
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/sh"
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/j59akqfsi88w6ah4r7rfxcr786md6w12-unzip-6.0/lib'),
          PosixPath('/nix/store/swrn4pgs7csbxyr4aprk9sks87w9chp3-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/8gj98clw4drbzamd8iivk4nnb2017x2a-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/l5a5h9fyz92gk3ss7djr21idn9ii7xik-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/1fl65bsq5g6163av8vjhg5dljwc955d6-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/2kq5jql90fn5y2pd6c9vnjqffmf9ndjm-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/26v33fxjpdn5wd06jqqjc8qbl3sc3sqp-die-hook/lib'),
          PosixPath('/nix/store/p06sqfwlzdrc423ywix2kxaszjvrpxvz-gtk+3-3.24.39-dev/lib'),
          PosixPath('/nix/store/5nwkv13y94jg7g6zq3j7nzqc2r4gm13y-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/3f3514vz9qvrzpxsx9bzf8slf529djzf-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/divhk5agyv2hg2rhfhhizsa6fnn6n00i-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/15c38h5lyfqdawxyagv98f9whr0ckc29-expat-2.5.0/lib'),
          PosixPath('/nix/store/1n4yiax2bfz17j0gcm3c0xfxigd4rb2s-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/497j5kqfxb6kacpqsbpwgha004p9x6pj-dbus-1.14.10/lib'),
          PosixPath('/nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev/lib'),
          PosixPath('/nix/store/1hjv10489fm00lckiicwsv3nlcm07njy-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/mrzfvc2gjy2mia0k4vrb95f2iff6xcxm-zlib-1.3/lib'),
          PosixPath('/nix/store/i2cw12dkf7ipq990p4ihk0zw546awa8h-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/4l2pwqqjpxn9bh81xrlrszgl1dm7mdlq-libffi-3.4.4/lib'),
          PosixPath('/nix/store/v6azdmlng3qmnqmw3q2m5165bny1y6b9-gettext-0.21.1/lib'),
          PosixPath('/nix/store/jdvmd37x601hiw8npjipwds9rpmsfjmx-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/gdlhm63nw4q0i5rgycgjs7pl7wzvlx7w-glib-2.78.3-bin/lib'),
          PosixPath('/nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib'),
          PosixPath('/nix/store/36kdyg6hm3gw9w6wvdfw6fb7kw1zv7n5-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/f0rw8ww8brfaq7s0jv66vzlwglpi4372-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/ww1884bfr0s0anicjfs0dcrjv6hizm88-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/9mlzdh6vfi2b2vby3q5id8z7149vhcbz-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/3vkcrwqal8sbvdc1gdi3pcwbqiszv38x-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/3i90ns2cvw81zkp1g76grgn1g4zbnj6n-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/ya47qdk3gvxhb54za3sd0jbcq7dqqqgb-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/5ka10wrarmj2x2ph1p1fcfslgh4rnm73-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/gs82nfl7l9ps9wn91sq1xylk7i0ad1kw-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/4h1w1s2byp0y5v09y4a7q6j2mq4b0yg0-brotli-1.1.0/lib'),
          PosixPath('/nix/store/njip7ssp90i2y6906ca39kwjk65625d2-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/fsih8dis3r6j53pggqpwf72f4i5l9zh8-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/9d2760s3khsi0hq1n6907jsmqyl73h31-freetype-2.13.2/lib'),
          PosixPath('/nix/store/ddxp9k1rjcnf5pnhk17jjgrd3av32gxl-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/yqy79r40vsp53g9gri15ib0ljiqvhfaf-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/cbadm6a46g314c3ayqrs6h1gi4lmaqcd-pixman-0.42.2/lib'),
          PosixPath('/nix/store/bc6asn6xyw7zg7azmq4n57d9palx22g4-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/616rrdsxqvk048blkqdcs9f0f4k5qyns-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/00p5c50d1i0b0hbsjnd2j0harrqqngvm-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/zwnfxc6mnhiigdm9npyw3wb4nsqb9l2y-libXau-1.0.11/lib'),
          PosixPath('/nix/store/2xaviyb2mqfv3hcrxpf5919sa41xjsm0-libXext-1.3.5/lib'),
          PosixPath('/nix/store/cgsmjlxlj8jq8agnbr9dkmw5ppry7h9z-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/8nvwn5c5mmb9gdi73i7dv54r4c03h0pr-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/8g5vxisqizagpk0xlqsisl5vchd063b7-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/hbksywp6j5zabm9j5yp8in1l7h524w7b-libxcb-1.16/lib'),
          PosixPath('/nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7/lib'),
          PosixPath('/nix/store/adcl5lwf0pm9lsirfn5sjzy6vhv2mwsm-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/3qsjj2hr6vcp0w73n7khkyc0zr2kldgb-cairo-1.18.0/lib'),
          PosixPath('/nix/store/80ix0693q5pw6zkr6g4rw5a8cqv4zh6y-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/ahx7zdakafq6vp1gpivlzs94fqvnrrqj-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/id4zy39v2si3srmarlknbjlx2bz40g14-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/h7dil9i71fsmwavl6wqf1miqv236d9m6-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/ahbzl9f36bl2aw0lk79hcfmnjdwx8b85-libdeflate-1.19/lib'),
          PosixPath('/nix/store/pvqnl8ipgjswq35f9xjdfhkq3bph27l4-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/mndhsmgk5v9v7l4av8zbjr87hhfj75k9-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/zixl8kpniv10nsijdvb4dlw7s2csvyb8-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/73l28p4a9iy51wwg5wg6xgd81mds5a9n-xz-5.4.5-dev/lib'),
          PosixPath('/nix/store/jd7nvwsmkry0hbh6rn9jafpz2pm56ilw-xz-5.4.5-bin/lib'),
          PosixPath('/nix/store/r8c9n9n8mpk9d2i0m34djyiilbg5ly1d-xz-5.4.5/lib'),
          PosixPath('/nix/store/fwpml69q3fwinf89qarr1sk1p9ranvfd-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/y234ypy0rnxcb2y4xzrdnabl1assgfai-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/2i1rmhmcil2dzb3nymw7cl1djfzvfsrx-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/gfp30ph6l28vz62ggcl7j2b5sp22j1hy-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/njm74wmj8r64vmw6lzxfs0rqjpf2bn8v-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/njw0ya62z8f6rkp0hk46mapwfrx10xny-libICE-1.1.1/lib'),
          PosixPath('/nix/store/fqahkqids361yvx8c20cfdzxq4a23k22-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/fray6z5vycqjy86945axxy89ki7848gy-libSM-1.2.4/lib'),
          PosixPath('/nix/store/1qmpxg4brg713cpmg3n6z7zylmvkakcn-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/vidkl1gdvcv8gsj1xz1pwcln11lry4h6-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/7hij9gahccyi1793dgi80qqqnbj4f4bv-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/kc5vgp55kvlmwfc9qkipk8jrq10k3rsv-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/dpjkzvjwq36qd7ar0bbsqymggj3l8s2k-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/i43ix7srp9r2c92s79qj4vkx0av3m1b9-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/d0cij56dh8n2a5kav1j1dyy6zalcli0l-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/11ir2yz6xhgs6gk79g6mhdh2c1ihp9vs-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/sqhc5h5nmvbfsyasawhcl8qlrv0sxjfg-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/qs1llsl5x27d9fhgzrhdfypn146z52xd-libXi-1.8.1/lib'),
          PosixPath('/nix/store/qar193j7ai5gjig6wzfcva13f68kpdbm-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/8h3k7nmgyhah7s0m3ykzg1kainjswcyj-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/ql854qay0zra3crj6kv8pdg5q72bbs8r-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/cyzsbclxgdkpra0gvx5d7rf5kr091gy3-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/1hxc6iw5lb74vik3qrym4q56p07pj1m3-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/9p51k9xkm13myf1kccbp7z4ndx6qiil4-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/mg472bbww49f49xkcflb2b22jqjghg9h-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/0pxkv1wyfc09a9fc6pc3kgg2wbwhkja0-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/cipryq3blsrrr1zjmxja9qgdjz6vqc7v-libXft-2.3.8/lib'),
          PosixPath('/nix/store/z1rkn0i954g1f4bhixy0slm6lmahrzim-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/drdng6627hm7f3n4ldp54n56cif2pmc6-pango-1.51.0/lib'),
          PosixPath('/nix/store/8hr6966byjknrak2f5aklwxpyzk6ad91-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/cj064qzmnk2pqc3rsw3rj3g27anlvd85-libGL-1.7.0/lib'),
          PosixPath('/nix/store/dwqpi8lys6lqblfqfdhkg5vj6sw12w42-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/4nlf9d9ynb3l1wbnzvaxf0225xk7qr14-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/nyhlng29kif2nrp67cx1azch9p5wiqc3-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/r5lrdiszs5606ws45sgy8hazgfl2l6if-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/8ggx8dnicpljzjcfijk8swy4l0fa2j01-wayland-1.22.0/lib'),
          PosixPath('/nix/store/wqddbybv04dbhlv7dw2lkjzyvac6ncny-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/s961vsfi903n286s77sypf9mjqh2wdav-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/vhrra84fi70p4yd4j8fgy8xk7pwwcw58-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/mnfzxyxdz3h0aj7ipyvggckkysapv3dm-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/gdp9827l58a6lgfaz2yscx00php2agj6-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/0w3i66gdz57dsmzb59zqjdnb5v8c9hzz-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/89y5sgg2mkpbnqi3a0icvn1kpn3n40qr-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/ghll7l90b4q1y9g9qiahxfkx840iwvdf-cups-2.4.7/lib'),
          PosixPath('/nix/store/8yicinmsnqmlkgvmzh468bi0bsap0fix-gtk+3-3.24.39/lib'),
          PosixPath('/nix/store/ci8gr3vyqbaqc655bnd90a4jqd6hz881-librsvg-2.57.1-dev/lib'),
          PosixPath('/nix/store/h99z7cnk9n7ra4bkw1my2pc4lczfrc24-librsvg-2.57.1/lib'),
          PosixPath('/nix/store/fa3xxlazac50wwlnpwsh6ffwlpnvigar-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/r990yl8mna5rzdbj5af3zzjjg3qfg7wy-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/xq8920m5mbd83vdlydwli7qsh67gfm5v-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/2cvpxhj5gifb9g8hd0w6zbnnqmhl86vk-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/3msckyn2dwybldqa0k5pxi78l8prbgsd-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/yl6ig3b6rfc1agm4bq10fpvc4ydzchcz-libsecret-0.21.2-dev/lib'),
          PosixPath('/nix/store/w52r68299jja64wm6h1z0dcs01yh8gj7-libsecret-0.21.2/lib'),
          PosixPath('/nix/store/m1k1sg52av45zy7mcsmhlfvfdsw21109-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/fz2z0filjgy43fqciiv6sz8irgk2rpxw-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/28cjblf8zjm69xyhk693q8dr5s2nq4vr-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/sdac59dp04wy3ag33imj7ivzzqpc2dq1-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/bzjr9mcffxbvhi4h2r43canrr83mi876-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/ks868qjl5nwdw4yqpbm8s0imw8dllhxh-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/qpqyg1sq87fkjk0fz652v5zls6k04qa1-mesa-23.3.3-dev/lib'),
          PosixPath('/nix/store/jknxjwxvpa8frl44ynzvxsaqnd9dwg1l-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/a11q8fj8b77ljlxdcidw2cgapzci7p0z-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/3f674246lnplgrbb3njqp7k8ajafsr2k-libdrm-2.4.119-dev/lib'),
          PosixPath('/nix/store/gjsrcx7l4hjk4q58ipfv4lxl3vfidw2i-libdrm-2.4.119-bin/lib'),
          PosixPath('/nix/store/589gf7jf57pcmzlq5fwq4jzn3a9m9zc0-libdrm-2.4.119/lib'),
          PosixPath('/nix/store/pwm1f7g7r57b4a226drs9241aa7i55zh-mesa-23.3.3/lib'),
          PosixPath('/nix/store/9nb90zxf9m5m0978n4cngjipmr091i1x-nss-3.90.1-dev/lib'),
          PosixPath('/nix/store/1kckg18n2n4f51sy3sjlss10z7grms76-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/gd6qfmxa2cms0nqymzjc62k70pmzvm27-nspr-4.35/lib'),
          PosixPath('/nix/store/kgw3386qxmwj1hw1j1wckh92wbnzm21k-nss-3.90.1/lib'),
          PosixPath('/nix/store/nqfmsggjljvmx08bw9g97f3h087zvsxi-systemd-254.6-dev/lib'),
          PosixPath('/nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6/lib'),
          PosixPath('/nix/store/fnfb0zgammg0ir1yzsy676mprx6cqimf-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/di46lm4l0lqrxrynsprl5xrz2b0n7hac-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/j59akqfsi88w6ah4r7rfxcr786md6w12-unzip-6.0/lib'),
          PosixPath('/nix/store/swrn4pgs7csbxyr4aprk9sks87w9chp3-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/8gj98clw4drbzamd8iivk4nnb2017x2a-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/l5a5h9fyz92gk3ss7djr21idn9ii7xik-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/1fl65bsq5g6163av8vjhg5dljwc955d6-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/2kq5jql90fn5y2pd6c9vnjqffmf9ndjm-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/26v33fxjpdn5wd06jqqjc8qbl3sc3sqp-die-hook/lib'),
          PosixPath('/nix/store/p06sqfwlzdrc423ywix2kxaszjvrpxvz-gtk+3-3.24.39-dev/lib'),
          PosixPath('/nix/store/5nwkv13y94jg7g6zq3j7nzqc2r4gm13y-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/3f3514vz9qvrzpxsx9bzf8slf529djzf-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/divhk5agyv2hg2rhfhhizsa6fnn6n00i-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/15c38h5lyfqdawxyagv98f9whr0ckc29-expat-2.5.0/lib'),
          PosixPath('/nix/store/1n4yiax2bfz17j0gcm3c0xfxigd4rb2s-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/497j5kqfxb6kacpqsbpwgha004p9x6pj-dbus-1.14.10/lib'),
          PosixPath('/nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev/lib'),
          PosixPath('/nix/store/1hjv10489fm00lckiicwsv3nlcm07njy-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/mrzfvc2gjy2mia0k4vrb95f2iff6xcxm-zlib-1.3/lib'),
          PosixPath('/nix/store/i2cw12dkf7ipq990p4ihk0zw546awa8h-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/4l2pwqqjpxn9bh81xrlrszgl1dm7mdlq-libffi-3.4.4/lib'),
          PosixPath('/nix/store/v6azdmlng3qmnqmw3q2m5165bny1y6b9-gettext-0.21.1/lib'),
          PosixPath('/nix/store/jdvmd37x601hiw8npjipwds9rpmsfjmx-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/gdlhm63nw4q0i5rgycgjs7pl7wzvlx7w-glib-2.78.3-bin/lib'),
          PosixPath('/nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib'),
          PosixPath('/nix/store/36kdyg6hm3gw9w6wvdfw6fb7kw1zv7n5-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/f0rw8ww8brfaq7s0jv66vzlwglpi4372-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/ww1884bfr0s0anicjfs0dcrjv6hizm88-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/9mlzdh6vfi2b2vby3q5id8z7149vhcbz-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/3vkcrwqal8sbvdc1gdi3pcwbqiszv38x-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/3i90ns2cvw81zkp1g76grgn1g4zbnj6n-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/ya47qdk3gvxhb54za3sd0jbcq7dqqqgb-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/5ka10wrarmj2x2ph1p1fcfslgh4rnm73-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/gs82nfl7l9ps9wn91sq1xylk7i0ad1kw-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/4h1w1s2byp0y5v09y4a7q6j2mq4b0yg0-brotli-1.1.0/lib'),
          PosixPath('/nix/store/njip7ssp90i2y6906ca39kwjk65625d2-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/fsih8dis3r6j53pggqpwf72f4i5l9zh8-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/9d2760s3khsi0hq1n6907jsmqyl73h31-freetype-2.13.2/lib'),
          PosixPath('/nix/store/ddxp9k1rjcnf5pnhk17jjgrd3av32gxl-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/yqy79r40vsp53g9gri15ib0ljiqvhfaf-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/cbadm6a46g314c3ayqrs6h1gi4lmaqcd-pixman-0.42.2/lib'),
          PosixPath('/nix/store/bc6asn6xyw7zg7azmq4n57d9palx22g4-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/616rrdsxqvk048blkqdcs9f0f4k5qyns-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/00p5c50d1i0b0hbsjnd2j0harrqqngvm-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/zwnfxc6mnhiigdm9npyw3wb4nsqb9l2y-libXau-1.0.11/lib'),
          PosixPath('/nix/store/2xaviyb2mqfv3hcrxpf5919sa41xjsm0-libXext-1.3.5/lib'),
          PosixPath('/nix/store/cgsmjlxlj8jq8agnbr9dkmw5ppry7h9z-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/8nvwn5c5mmb9gdi73i7dv54r4c03h0pr-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/8g5vxisqizagpk0xlqsisl5vchd063b7-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/hbksywp6j5zabm9j5yp8in1l7h524w7b-libxcb-1.16/lib'),
          PosixPath('/nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7/lib'),
          PosixPath('/nix/store/adcl5lwf0pm9lsirfn5sjzy6vhv2mwsm-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/3qsjj2hr6vcp0w73n7khkyc0zr2kldgb-cairo-1.18.0/lib'),
          PosixPath('/nix/store/80ix0693q5pw6zkr6g4rw5a8cqv4zh6y-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/ahx7zdakafq6vp1gpivlzs94fqvnrrqj-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/id4zy39v2si3srmarlknbjlx2bz40g14-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/h7dil9i71fsmwavl6wqf1miqv236d9m6-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/ahbzl9f36bl2aw0lk79hcfmnjdwx8b85-libdeflate-1.19/lib'),
          PosixPath('/nix/store/pvqnl8ipgjswq35f9xjdfhkq3bph27l4-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/mndhsmgk5v9v7l4av8zbjr87hhfj75k9-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/zixl8kpniv10nsijdvb4dlw7s2csvyb8-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/73l28p4a9iy51wwg5wg6xgd81mds5a9n-xz-5.4.5-dev/lib'),
          PosixPath('/nix/store/jd7nvwsmkry0hbh6rn9jafpz2pm56ilw-xz-5.4.5-bin/lib'),
          PosixPath('/nix/store/r8c9n9n8mpk9d2i0m34djyiilbg5ly1d-xz-5.4.5/lib'),
          PosixPath('/nix/store/fwpml69q3fwinf89qarr1sk1p9ranvfd-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/y234ypy0rnxcb2y4xzrdnabl1assgfai-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/2i1rmhmcil2dzb3nymw7cl1djfzvfsrx-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/gfp30ph6l28vz62ggcl7j2b5sp22j1hy-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/njm74wmj8r64vmw6lzxfs0rqjpf2bn8v-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/njw0ya62z8f6rkp0hk46mapwfrx10xny-libICE-1.1.1/lib'),
          PosixPath('/nix/store/fqahkqids361yvx8c20cfdzxq4a23k22-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/fray6z5vycqjy86945axxy89ki7848gy-libSM-1.2.4/lib'),
          PosixPath('/nix/store/1qmpxg4brg713cpmg3n6z7zylmvkakcn-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/vidkl1gdvcv8gsj1xz1pwcln11lry4h6-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/7hij9gahccyi1793dgi80qqqnbj4f4bv-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/kc5vgp55kvlmwfc9qkipk8jrq10k3rsv-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/dpjkzvjwq36qd7ar0bbsqymggj3l8s2k-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/i43ix7srp9r2c92s79qj4vkx0av3m1b9-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/d0cij56dh8n2a5kav1j1dyy6zalcli0l-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/11ir2yz6xhgs6gk79g6mhdh2c1ihp9vs-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/sqhc5h5nmvbfsyasawhcl8qlrv0sxjfg-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/qs1llsl5x27d9fhgzrhdfypn146z52xd-libXi-1.8.1/lib'),
          PosixPath('/nix/store/qar193j7ai5gjig6wzfcva13f68kpdbm-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/8h3k7nmgyhah7s0m3ykzg1kainjswcyj-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/ql854qay0zra3crj6kv8pdg5q72bbs8r-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/cyzsbclxgdkpra0gvx5d7rf5kr091gy3-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/1hxc6iw5lb74vik3qrym4q56p07pj1m3-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/9p51k9xkm13myf1kccbp7z4ndx6qiil4-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/mg472bbww49f49xkcflb2b22jqjghg9h-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/0pxkv1wyfc09a9fc6pc3kgg2wbwhkja0-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/cipryq3blsrrr1zjmxja9qgdjz6vqc7v-libXft-2.3.8/lib'),
          PosixPath('/nix/store/z1rkn0i954g1f4bhixy0slm6lmahrzim-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/drdng6627hm7f3n4ldp54n56cif2pmc6-pango-1.51.0/lib'),
          PosixPath('/nix/store/8hr6966byjknrak2f5aklwxpyzk6ad91-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/cj064qzmnk2pqc3rsw3rj3g27anlvd85-libGL-1.7.0/lib'),
          PosixPath('/nix/store/dwqpi8lys6lqblfqfdhkg5vj6sw12w42-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/4nlf9d9ynb3l1wbnzvaxf0225xk7qr14-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/nyhlng29kif2nrp67cx1azch9p5wiqc3-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/r5lrdiszs5606ws45sgy8hazgfl2l6if-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/8ggx8dnicpljzjcfijk8swy4l0fa2j01-wayland-1.22.0/lib'),
          PosixPath('/nix/store/wqddbybv04dbhlv7dw2lkjzyvac6ncny-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/s961vsfi903n286s77sypf9mjqh2wdav-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/vhrra84fi70p4yd4j8fgy8xk7pwwcw58-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/mnfzxyxdz3h0aj7ipyvggckkysapv3dm-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/gdp9827l58a6lgfaz2yscx00php2agj6-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/0w3i66gdz57dsmzb59zqjdnb5v8c9hzz-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/89y5sgg2mkpbnqi3a0icvn1kpn3n40qr-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/ghll7l90b4q1y9g9qiahxfkx840iwvdf-cups-2.4.7/lib'),
          PosixPath('/nix/store/8yicinmsnqmlkgvmzh468bi0bsap0fix-gtk+3-3.24.39/lib'),
          PosixPath('/nix/store/ci8gr3vyqbaqc655bnd90a4jqd6hz881-librsvg-2.57.1-dev/lib'),
          PosixPath('/nix/store/h99z7cnk9n7ra4bkw1my2pc4lczfrc24-librsvg-2.57.1/lib'),
          PosixPath('/nix/store/fa3xxlazac50wwlnpwsh6ffwlpnvigar-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/r990yl8mna5rzdbj5af3zzjjg3qfg7wy-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/xq8920m5mbd83vdlydwli7qsh67gfm5v-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/2cvpxhj5gifb9g8hd0w6zbnnqmhl86vk-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/3msckyn2dwybldqa0k5pxi78l8prbgsd-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/yl6ig3b6rfc1agm4bq10fpvc4ydzchcz-libsecret-0.21.2-dev/lib'),
          PosixPath('/nix/store/w52r68299jja64wm6h1z0dcs01yh8gj7-libsecret-0.21.2/lib'),
          PosixPath('/nix/store/m1k1sg52av45zy7mcsmhlfvfdsw21109-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/fz2z0filjgy43fqciiv6sz8irgk2rpxw-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/28cjblf8zjm69xyhk693q8dr5s2nq4vr-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/sdac59dp04wy3ag33imj7ivzzqpc2dq1-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/bzjr9mcffxbvhi4h2r43canrr83mi876-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/ks868qjl5nwdw4yqpbm8s0imw8dllhxh-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/qpqyg1sq87fkjk0fz652v5zls6k04qa1-mesa-23.3.3-dev/lib'),
          PosixPath('/nix/store/jknxjwxvpa8frl44ynzvxsaqnd9dwg1l-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/a11q8fj8b77ljlxdcidw2cgapzci7p0z-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/3f674246lnplgrbb3njqp7k8ajafsr2k-libdrm-2.4.119-dev/lib'),
          PosixPath('/nix/store/gjsrcx7l4hjk4q58ipfv4lxl3vfidw2i-libdrm-2.4.119-bin/lib'),
          PosixPath('/nix/store/589gf7jf57pcmzlq5fwq4jzn3a9m9zc0-libdrm-2.4.119/lib'),
          PosixPath('/nix/store/pwm1f7g7r57b4a226drs9241aa7i55zh-mesa-23.3.3/lib'),
          PosixPath('/nix/store/9nb90zxf9m5m0978n4cngjipmr091i1x-nss-3.90.1-dev/lib'),
          PosixPath('/nix/store/1kckg18n2n4f51sy3sjlss10z7grms76-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/gd6qfmxa2cms0nqymzjc62k70pmzvm27-nspr-4.35/lib'),
          PosixPath('/nix/store/kgw3386qxmwj1hw1j1wckh92wbnzm21k-nss-3.90.1/lib'),
          PosixPath('/nix/store/nqfmsggjljvmx08bw9g97f3h087zvsxi-systemd-254.6-dev/lib'),
          PosixPath('/nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6/lib'),
          PosixPath('/nix/store/fnfb0zgammg0ir1yzsy676mprx6cqimf-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/di46lm4l0lqrxrynsprl5xrz2b0n7hac-libxkbfile-1.1.2/lib')],
 'paths': [PosixPath('/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6/lib'),
                          PosixPath('/nix/store/yqy79r40vsp53g9gri15ib0ljiqvhfaf-fontconfig-2.14.2-lib/lib'),
                          PosixPath('/nix/store/yvsz949c0f5fcpnhajwyfmk1sncs2141-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/8ggx8dnicpljzjcfijk8swy4l0fa2j01-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/w52r68299jja64wm6h1z0dcs01yh8gj7-libsecret-0.21.2/lib')]}
setting interpreter of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6/lib:/nix/store/yqy79r40vsp53g9gri15ib0ljiqvhfaf-fontconfig-2.14.2-lib/lib:/nix/store/yvsz949c0f5fcpnhajwyfmk1sncs2141-libdbusmenu-glib-16.04.0/lib:/nix/store/8ggx8dnicpljzjcfijk8swy4l0fa2j01-wayland-1.22.0/lib:/nix/store/w52r68299jja64wm6h1z0dcs01yh8gj7-libsecret-0.21.2/lib
setting interpreter of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6/lib:/nix/store/yqy79r40vsp53g9gri15ib0ljiqvhfaf-fontconfig-2.14.2-lib/lib:/nix/store/yvsz949c0f5fcpnhajwyfmk1sncs2141-libdbusmenu-glib-16.04.0/lib:/nix/store/8ggx8dnicpljzjcfijk8swy4l0fa2j01-wayland-1.22.0/lib:/nix/store/w52r68299jja64wm6h1z0dcs01yh8gj7-libsecret-0.21.2/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/code
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/code
    libffmpeg.so -> found: /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib
    libglib-2.0.so.0 -> found: /nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib
    libgio-2.0.so.0 -> found: /nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib
    libnss3.so -> found: /nix/store/kgw3386qxmwj1hw1j1wckh92wbnzm21k-nss-3.90.1/lib
    libnssutil3.so -> found: /nix/store/kgw3386qxmwj1hw1j1wckh92wbnzm21k-nss-3.90.1/lib
    libsmime3.so -> found: /nix/store/kgw3386qxmwj1hw1j1wckh92wbnzm21k-nss-3.90.1/lib
    libnspr4.so -> found: /nix/store/gd6qfmxa2cms0nqymzjc62k70pmzvm27-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/36kdyg6hm3gw9w6wvdfw6fb7kw1zv7n5-at-spi2-core-2.50.0/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/36kdyg6hm3gw9w6wvdfw6fb7kw1zv7n5-at-spi2-core-2.50.0/lib
    libdbus-1.so.3 -> found: /nix/store/1n4yiax2bfz17j0gcm3c0xfxigd4rb2s-dbus-1.14.10-lib/lib
    libdrm.so.2 -> found: /nix/store/589gf7jf57pcmzlq5fwq4jzn3a9m9zc0-libdrm-2.4.119/lib
    libgtk-3.so.0 -> found: /nix/store/8yicinmsnqmlkgvmzh468bi0bsap0fix-gtk+3-3.24.39/lib
    libpango-1.0.so.0 -> found: /nix/store/drdng6627hm7f3n4ldp54n56cif2pmc6-pango-1.51.0/lib
    libcairo.so.2 -> found: /nix/store/3qsjj2hr6vcp0w73n7khkyc0zr2kldgb-cairo-1.18.0/lib
    libX11.so.6 -> found: /nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7/lib
    libXcomposite.so.1 -> found: /nix/store/kc5vgp55kvlmwfc9qkipk8jrq10k3rsv-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/11ir2yz6xhgs6gk79g6mhdh2c1ihp9vs-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/2xaviyb2mqfv3hcrxpf5919sa41xjsm0-libXext-1.3.5/lib
    libXfixes.so.3 -> found: /nix/store/7hij9gahccyi1793dgi80qqqnbj4f4bv-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/8h3k7nmgyhah7s0m3ykzg1kainjswcyj-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/pwm1f7g7r57b4a226drs9241aa7i55zh-mesa-23.3.3/lib
    libexpat.so.1 -> found: /nix/store/15c38h5lyfqdawxyagv98f9whr0ckc29-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/hbksywp6j5zabm9j5yp8in1l7h524w7b-libxcb-1.16/lib
    libxkbcommon.so.0 -> found: /nix/store/igzs8379xmj5nr2bikf99ig8v9msya1k-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/bzjr9mcffxbvhi4h2r43canrr83mi876-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/36kdyg6hm3gw9w6wvdfw6fb7kw1zv7n5-at-spi2-core-2.50.0/lib
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6/lib:/nix/store/yqy79r40vsp53g9gri15ib0ljiqvhfaf-fontconfig-2.14.2-lib/lib:/nix/store/yvsz949c0f5fcpnhajwyfmk1sncs2141-libdbusmenu-glib-16.04.0/lib:/nix/store/8ggx8dnicpljzjcfijk8swy4l0fa2j01-wayland-1.22.0/lib:/nix/store/w52r68299jja64wm6h1z0dcs01yh8gj7-libsecret-0.21.2/lib:/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode:/nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib:/nix/store/kgw3386qxmwj1hw1j1wckh92wbnzm21k-nss-3.90.1/lib:/nix/store/gd6qfmxa2cms0nqymzjc62k70pmzvm27-nspr-4.35/lib:/nix/store/36kdyg6hm3gw9w6wvdfw6fb7kw1zv7n5-at-spi2-core-2.50.0/lib:/nix/store/1n4yiax2bfz17j0gcm3c0xfxigd4rb2s-dbus-1.14.10-lib/lib:/nix/store/589gf7jf57pcmzlq5fwq4jzn3a9m9zc0-libdrm-2.4.119/lib:/nix/store/8yicinmsnqmlkgvmzh468bi0bsap0fix-gtk+3-3.24.39/lib:/nix/store/drdng6627hm7f3n4ldp54n56cif2pmc6-pango-1.51.0/lib:/nix/store/3qsjj2hr6vcp0w73n7khkyc0zr2kldgb-cairo-1.18.0/lib:/nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7/lib:/nix/store/kc5vgp55kvlmwfc9qkipk8jrq10k3rsv-libXcomposite-0.4.6/lib:/nix/store/11ir2yz6xhgs6gk79g6mhdh2c1ihp9vs-libXdamage-1.1.6/lib:/nix/store/2xaviyb2mqfv3hcrxpf5919sa41xjsm0-libXext-1.3.5/lib:/nix/store/7hij9gahccyi1793dgi80qqqnbj4f4bv-libXfixes-6.0.1/lib:/nix/store/8h3k7nmgyhah7s0m3ykzg1kainjswcyj-libXrandr-1.5.4/lib:/nix/store/pwm1f7g7r57b4a226drs9241aa7i55zh-mesa-23.3.3/lib:/nix/store/15c38h5lyfqdawxyagv98f9whr0ckc29-expat-2.5.0/lib:/nix/store/hbksywp6j5zabm9j5yp8in1l7h524w7b-libxcb-1.16/lib:/nix/store/igzs8379xmj5nr2bikf99ig8v9msya1k-libxkbcommon-1.5.0/lib:/nix/store/bzjr9mcffxbvhi4h2r43canrr83mi876-alsa-lib-1.2.9/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7/lib
    libXext.so.6 -> found: /nix/store/2xaviyb2mqfv3hcrxpf5919sa41xjsm0-libXext-1.3.5/lib
    libxcb.so.1 -> found: /nix/store/hbksywp6j5zabm9j5yp8in1l7h524w7b-libxcb-1.16/lib
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7/lib:/nix/store/2xaviyb2mqfv3hcrxpf5919sa41xjsm0-libXext-1.3.5/lib:/nix/store/hbksywp6j5zabm9j5yp8in1l7h524w7b-libxcb-1.16/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/mrzfvc2gjy2mia0k4vrb95f2iff6xcxm-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/4zp05qkzh9s3c3k7pp9d36vhiz3x8h9l-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6/lib:/nix/store/yqy79r40vsp53g9gri15ib0ljiqvhfaf-fontconfig-2.14.2-lib/lib:/nix/store/yvsz949c0f5fcpnhajwyfmk1sncs2141-libdbusmenu-glib-16.04.0/lib:/nix/store/8ggx8dnicpljzjcfijk8swy4l0fa2j01-wayland-1.22.0/lib:/nix/store/w52r68299jja64wm6h1z0dcs01yh8gj7-libsecret-0.21.2/lib:/nix/store/mrzfvc2gjy2mia0k4vrb95f2iff6xcxm-zlib-1.3/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib:/nix/store/4zp05qkzh9s3c3k7pp9d36vhiz3x8h9l-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/di46lm4l0lqrxrynsprl5xrz2b0n7hac-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7/lib:/nix/store/di46lm4l0lqrxrynsprl5xrz2b0n7hac-libxkbfile-1.1.2/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/mrzfvc2gjy2mia0k4vrb95f2iff6xcxm-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/4zp05qkzh9s3c3k7pp9d36vhiz3x8h9l-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6/lib:/nix/store/yqy79r40vsp53g9gri15ib0ljiqvhfaf-fontconfig-2.14.2-lib/lib:/nix/store/yvsz949c0f5fcpnhajwyfmk1sncs2141-libdbusmenu-glib-16.04.0/lib:/nix/store/8ggx8dnicpljzjcfijk8swy4l0fa2j01-wayland-1.22.0/lib:/nix/store/w52r68299jja64wm6h1z0dcs01yh8gj7-libsecret-0.21.2/lib:/nix/store/mrzfvc2gjy2mia0k4vrb95f2iff6xcxm-zlib-1.3/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib:/nix/store/4zp05qkzh9s3c3k7pp9d36vhiz3x8h9l-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/di46lm4l0lqrxrynsprl5xrz2b0n7hac-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/i0jkvikpn3rp3n80hw06fsw06n1v8w81-libX11-1.8.7/lib:/nix/store/di46lm4l0lqrxrynsprl5xrz2b0n7hac-libxkbfile-1.1.2/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/ynac0qi3qnpb35p72may7vb3697bapad-libkrb5-1.21.2/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/mrzfvc2gjy2mia0k4vrb95f2iff6xcxm-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6/lib:/nix/store/yqy79r40vsp53g9gri15ib0ljiqvhfaf-fontconfig-2.14.2-lib/lib:/nix/store/yvsz949c0f5fcpnhajwyfmk1sncs2141-libdbusmenu-glib-16.04.0/lib:/nix/store/8ggx8dnicpljzjcfijk8swy4l0fa2j01-wayland-1.22.0/lib:/nix/store/w52r68299jja64wm6h1z0dcs01yh8gj7-libsecret-0.21.2/lib:/nix/store/mrzfvc2gjy2mia0k4vrb95f2iff6xcxm-zlib-1.3/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/wa3bkvdxrg1zrfzn1l2k3x3az0zv83ym-vscode-1.85.2
```
