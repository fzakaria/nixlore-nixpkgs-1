From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.89.0 -> 1.89.1
Date: Fri, 10 May 2024 00:22:30 +0000
Message-ID: <310457.c2103640305@nixpkgs.nixlore.dev>
In-Reply-To: <310457@nixpkgs.nixlore.dev>
References: <310457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310457#issuecomment-2103640305
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/1wlnvg7nar0xwyx4vfgdhzalq3204f56-VSCode_1.89.1_linux-x64.tar.gz.drv
  /nix/store/94cbqfv460znb4bq0j5288rrxpgr265m-code-url-handler.desktop.drv
  /nix/store/vzrfvjk60rbwbwvry91621bkiahnwrgx-code.desktop.drv
  /nix/store/lqim5sm5hg9w78mm6hjbmjyb48s4wdp9-vscode-1.89.1.drv
these 210 paths will be fetched (106.35 MiB download, 588.20 MiB unpacked):
  /nix/store/ry8s556mdvgxb06s32xff3pany9zdb9l-alsa-lib-1.2.11
  /nix/store/5kp4m04gy8z1ljsj74q2bwmvm5slg9xx-alsa-lib-1.2.11-dev
  /nix/store/ihqc0ms1hpd0l9v1gv8cgi316q2pikgz-alsa-topology-conf-1.2.5.1
  /nix/store/x277fi53byjriyfshdyv4b91qx03zw2f-alsa-ucm-conf-1.2.11
  /nix/store/xbjbk4vhnh1kszacnm19pwr9vrncqjay-at-spi2-core-2.52.0
  /nix/store/5r4vzzqj3c2kwhdvcfszly5qzlwsgn7n-at-spi2-core-2.52.0-dev
  /nix/store/61s8cmgwj8kslqkqs80a2whwysqd354k-audit-3.1.2
  /nix/store/jy2rfhyv68hgsapzd49j1kx62m1287rd-auto-patchelf-hook
  /nix/store/cqq0nl2waw2jxm3vidj52rjy3qc7rvjj-avahi-0.8
  /nix/store/sb075s8kpdby3906rwl7l126gz31fgr0-binutils-wrapper-2.41
  /nix/store/cz5vp8p8rzlq46qwsh6bxh3ymxs70skp-bzip2-1.0.8-dev
  /nix/store/jg5hs0003bck4xbfba7w5bli9q4lkhb5-cairo-1.18.0
  /nix/store/xr0awmvc5h69r8ixmys3657fxz77xif1-cairo-1.18.0-dev
  /nix/store/f04qx31pp9r27yzzks4bqmm8ic3f0vqr-cracklib-2.9.11
  /nix/store/v1089yp5xkfmdjd92iy5yzndxa3k6pxh-cryptsetup-2.7.1
  /nix/store/hpjirfjbrqqmjy5c66dvwb1gw9gqbsib-cups-2.4.7
  /nix/store/632rcl13s8fw3ywkynf5hzqz6gqr7999-cups-2.4.7-dev
  /nix/store/65hk814mk3pkhq80dijkrc97kdjp4igg-cups-2.4.7-lib
  /nix/store/fsczgdjaxlll9y6pya5rknzqzppsvkjl-curl-8.7.1
  /nix/store/paml86ssp80396bsbbi3wh7s0jlhrda0-curl-8.7.1-bin
  /nix/store/im3ngh7n2r5ppbv0f8ndf9dvqgfav3xi-curl-8.7.1-dev
  /nix/store/7x1y7nm4nz6l9i6j3ssh61m6id4s411y-curl-8.7.1-man
  /nix/store/whkfih9b9z6hxygc132yfl4rdp7s25dc-db-4.8.30
  /nix/store/a02rny26jq3c52xsxcl63nkpsqfkjr59-dbus-1.14.10
  /nix/store/30bwl36gayzqyzrqr5asnzln4d1hk55r-dbus-1.14.10-dev
  /nix/store/asgpvq2q0fl49w1c65fggpzqkkiw0ch3-dbus-1.14.10-lib
  /nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib
  /nix/store/av0i03kx6yd0kd0mnpqdbk22n7r1lr2z-dejavu-fonts-minimal-2.37
  /nix/store/lcg3z0a0axpx2cwv0qkdr91qc504n6c0-desktop-file-utils-0.27
  /nix/store/pr3w3rhhi773cs6j1xix2a6wplqq14jb-die-hook
  /nix/store/1wfza83aqrd26yr2wbdkknsqw7y176bk-dns-root-data-2023-11-27
  /nix/store/hpxs8aqw82xg489m4ysa0hzbclq0nhjw-electron-asar-3.2.4
  /nix/store/fk2dqykgli2rqxwlzc5vjn829acdzhzm-elfutils-0.191
  /nix/store/8g8qggk2r2aycqnv379zlnjql2gfrmwz-expand-response-params
  /nix/store/xh463a43sh5zynn5d60j4gzqlqrj0rp6-expat-2.6.2-dev
  /nix/store/v8r3wqb4dq2byn7idaf15zrm0wimnap8-fontconfig-2.15.0
  /nix/store/s8vp0nb7936s5vw5ggy3xkhy75p6i84l-fontconfig-2.15.0-bin
  /nix/store/hmwk206d9gck3ydm4hxpakg3ppd334rj-fontconfig-2.15.0-dev
  /nix/store/0h70hgf12hzxpp3in5r2yq0lpwzp0a7a-fontconfig-2.15.0-lib
  /nix/store/mv4im7rcb60aigifz45p3zdagca53dpr-freetype-2.13.2
  /nix/store/mlabvff3l012h80xb9glxygz4zcz80w3-freetype-2.13.2-dev
  /nix/store/h847l3zgvycxxxrbcs0yhkkdirhl08rh-fribidi-1.0.13
  /nix/store/9dxjfpnnd659ysm6d3nn6b8szhb7r871-fribidi-1.0.13-dev
  /nix/store/65xpdnv08igm70cl47svc2wanmqf24pv-gdk-pixbuf-2.42.11
  /nix/store/0z0017c0p0g0kqyxmlzj27j27zd95cbh-gdk-pixbuf-2.42.11-dev
  /nix/store/3xsbahrqqc4fc3gknmjj9j9687n4hiz0-glib-2.80.0
  /nix/store/bgx25zqp369qarwcw53sqp2mxhgnkbq7-glib-2.80.0-bin
  /nix/store/zgnn357b7q3513bzmh17k6rcfp0c8vfz-glib-2.80.0-dev
  /nix/store/gdn1vpdf6xx9hf45i9bv1ny6ia29fb1q-glibc-iconv-2.39
  /nix/store/82rfcrmzk1j9g771b6j686npvy8rfyhp-gmp-with-cxx-6.3.0
  /nix/store/lk5hqhiqq8ld8cy87v8a0sixrv1hp7xd-gmp-with-cxx-6.3.0-dev
  /nix/store/cvb16fqf890lh99nvql3vcg6f2liw4xb-gnupg-2.4.5
  /nix/store/pw8asivc7x1fx1hg6xc9456mpxn8pimq-gnutls-3.8.4
  /nix/store/3hwjcszd3q2qphzpaddjs7z1vwgr9v0n-gobject-introspection-1.80.1
  /nix/store/8d36mfhjrcbx6n6fy8ls1hx7kh9iv592-graphite2-1.3.14
  /nix/store/xbk2n2k1xl2m2dv73pmfhddvxagx5pak-graphite2-1.3.14-dev
  /nix/store/a2xf8sr12rcps2175198hhy5n2z3ifl1-gsettings-desktop-schemas-46.0
  /nix/store/5vsqfbim3kvkhinmw0shv9a4ag2dwkd4-gtk+3-3.24.41
  /nix/store/dyblncis6i02ywyvrxq541hi1k6lqn8h-gtk+3-3.24.41-dev
  /nix/store/5akgrmias3v9armkciyhpc0fvgv0fd45-harfbuzz-8.4.0
  /nix/store/f51jd8nl5kpzxyw069rxskp7qijpw6m9-harfbuzz-8.4.0-dev
  /nix/store/f4ynjphka46304151p0p2cxrsvzzip7r-hwdata-0.381
  /nix/store/nk788bsz0rqm6i0r0c3lgcivv1i74zx5-icu4c-73.2
  /nix/store/ksdmc3w0jqp3wpsvmayrll3lpbivpsqd-icu4c-73.2-dev
  /nix/store/06s2nxj7qdxzclmwjrv0gnr9z9w8rq9s-iptables-1.8.10
  /nix/store/mrw25myijj8h6q90jpdxwb8p99jwh2a2-iso-codes-4.16.0
  /nix/store/h0d2y9qfsj24kck6fwhp1kj12m7r50ry-json-c-0.17
  /nix/store/1266hzkslryvisq5cr20ha8ghkh3cmmy-json-glib-1.8.0
  /nix/store/99nva6lv6vkkc2m4n85rsrfxn111w4iz-lerc-4.0.0
  /nix/store/n5plv6lv08bxshqq9ina34ckzklc7i81-libGL-1.7.0
  /nix/store/jcp3327wjc3cwx1r3dpgm4vgsbdfxjbj-libGL-1.7.0-dev
  /nix/store/4q90g1kxh2aajxkvvhhf9bmfqsc95whd-libICE-1.1.1
  /nix/store/gfbxi4akc6s3j447nf97753r9h8gkgbq-libICE-1.1.1-dev
  /nix/store/cyq70lf7dvi3r5jj46m8hrli0dm932f6-libSM-1.2.4
  /nix/store/ihpa5vb1zyd9mdgc5vdp4djr80nz3zsq-libSM-1.2.4-dev
  /nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9
  /nix/store/vq8ndyjkli1xjmc7sf38kwqrsjmxhin4-libX11-1.8.9-dev
  /nix/store/bdg27lxq1hphfv9kc6l6qmmv76xizf6w-libXScrnSaver-1.2.4
  /nix/store/qdzsf0qr6686s4m76g6v602kbj96q7bn-libXau-1.0.11
  /nix/store/hnld71wvvcpfdlsjiirpfnm3x06w27gp-libXau-1.0.11-dev
  /nix/store/ina960bag1rj6fw4splngxhy2rnymvfs-libXcomposite-0.4.6
  /nix/store/rxz9aga7sx5x31f8pzki9iy953r4v0ir-libXcomposite-0.4.6-dev
  /nix/store/3rg0k4sdlgnh58inxnahyg7c13mnx5pg-libXcursor-1.2.2
  /nix/store/b9j0by1ra2vjzjy59cs3gh31wg5450w1-libXcursor-1.2.2-dev
  /nix/store/l6lxmhsfmw5blxzaxc8jagi5w89hxjfa-libXdamage-1.1.6
  /nix/store/5wqywvqzrlwmd7mpz1j9ycpzx98ry4nw-libXdamage-1.1.6-dev
  /nix/store/qklman82zn30jc5dikx98rncsqq5p2mb-libXdmcp-1.1.5
  /nix/store/4a27gp9n2l14p5wa7w3dwzihyz5dlydb-libXext-1.3.6
  /nix/store/00xn1hqp7vg455scyjd7vxmg20z29hcp-libXext-1.3.6-dev
  /nix/store/509d3r5zldjdcxw1c2lpkxi8r0lpnlwy-libXfixes-6.0.1
  /nix/store/hvklbbvhzzq70wjfqc7ac07wi5vk0k0y-libXfixes-6.0.1-dev
  /nix/store/s66sadsm107d5a8pd4lmd5cnbzas3v79-libXft-2.3.8
  /nix/store/nbmdmqc91jy2hxsmf148xzd5sh3fapm6-libXft-2.3.8-dev
  /nix/store/6ai9w3b2kl2q87gqkh8zzbdrkxfmn7gr-libXi-1.8.1
  /nix/store/3p448jb1qazdysqnz3axk6qxnrcdnrx9-libXi-1.8.1-dev
  /nix/store/j9lxkmkgksddhxz8qhwfkan6jgg4f0dk-libXinerama-1.1.5
  /nix/store/wdpan9bif01z3h9jfy3cj45i6pn4crkv-libXinerama-1.1.5-dev
  /nix/store/4rlwdx9876d4b0irgfim4dag5lk62vy8-libXrandr-1.5.4
  /nix/store/xafmcgfn3agbclw4jrffi84j6f128spy-libXrandr-1.5.4-dev
  /nix/store/prs35snp05hmk1ia26k13hggqnwvvm22-libXrender-0.9.11
  /nix/store/45k1flz2crgiyzwb4wnzwksbs54sfddl-libXrender-0.9.11-dev
  /nix/store/25phj3f23fw0zqb4ca3zvj3r5xlmca28-libXtst-1.2.4
  /nix/store/6v6k2g45hrxazgbbw3zyv6pl89140v1y-libXxf86vm-1.1.5
  /nix/store/75dmscjicxb5idz9a9hzxa8cgj4lq3wc-libXxf86vm-1.1.5-dev
  /nix/store/2pikbp8syzcc3lhasfax73n4m5mpi6g4-libapparmor-3.1.7
  /nix/store/4bsrrn0jh4clzf0yh2ahykgkzmzc7sby-libargon2-20190702
  /nix/store/am21nikxnsdkzm5r3b2g1rcaj2xv2zd0-libassuan-2.5.7
  /nix/store/h5xqs0ykls7yk0wqpnz24wnvmxv29mk1-libbpf-1.4.0
  /nix/store/jxcxdqpdk2047r62lapa5hd75f8sdqh0-libcbor-0.11.0
  /nix/store/i7c6sc87l56rjqcwl4f7v1ksji3dvfdm-libdaemon-0.14
  /nix/store/i24j9wkjd6p2y0s4aq3q1ckz8b5ksgwr-libdatrie-2019-12-20-lib
  /nix/store/79m5vs9b01l2hjaszq5w8gx0xkrzpa7a-libdbusmenu-glib-16.04.0
  /nix/store/c34jbj0qc7as4m7h3ixzwsd6z0swqqsw-libdeflate-1.20
  /nix/store/wp796lxp5xgxjygk1vd0m4xmwckv33h1-libdrm-2.4.120
  /nix/store/agd9vlkzzk9fmf2anw5v4gz1xaz5widc-libdrm-2.4.120-bin
  /nix/store/qrv6z37vprzl8yiwl6m8yg58sk6h7zz5-libdrm-2.4.120-dev
  /nix/store/xrhnc3p7qnsbs99hz5sb330iwpny2878-libepoxy-1.5.10
  /nix/store/bxkwk74hyfaqz1lr326r3qr5091dj45a-libevent-2.1.12
  /nix/store/r6czfbxpp9yl7vhwai3xslh0py5i9k19-libffi-3.4.6-dev
  /nix/store/hrmxzlv4knyhxkza8ijdmf96vb3zjs9d-libfido2-1.14.0
  /nix/store/f836lnjsaads44kxf54bma4rmi7l97jd-libgcrypt-1.10.3
  /nix/store/wmm60qwckax108ffr8x1fm2xkzmm0vmh-libglvnd-1.7.0
  /nix/store/bg053j26hlff91gm6vbas270m6d6d1cc-libglvnd-1.7.0-dev
  /nix/store/1x14bgfzih78bsrbxdbp5isf4910dc1c-libgpg-error-1.48
  /nix/store/7jjynbxiaggd3i7fvx2lc93pcn1kxgz5-libjpeg-turbo-3.0.2
  /nix/store/vmlv5y6ip459nwg0fzskdlxc2rcicd1f-libjpeg-turbo-3.0.2-bin
  /nix/store/whw9va6063xp2cjj389q335570rgf41n-libjpeg-turbo-3.0.2-dev
  /nix/store/65l610n7ykikasadh5svfkp1ag8gjh50-libkrb5-1.21.2
  /nix/store/vdg5vv86525g4bnp3n98h2jgd27ds3fk-libkrb5-1.21.2-dev
  /nix/store/axw73qqqg0avz8rwdqzypr3p70smzd31-libmicrohttpd-0.9.77
  /nix/store/10lgjfkjw4va7pw04shwy3m6fgp8mvps-libmnl-1.0.5
  /nix/store/dmxh0byg2v7sm890ak88d8wpxzy07rnn-libnetfilter_conntrack-1.0.9
  /nix/store/8wkzwn7q5sbnrlprpviclnm5vyh16m7x-libnfnetlink-1.0.2
  /nix/store/hvdkyxqagy018cd5jwfgzb08skda0v4j-libnftnl-1.2.6
  /nix/store/8cskcl0nxf365ak19g4fccrh9n11yfhz-libnl-3.8.0
  /nix/store/lr2i68c1py6iyyni78xjiszvmniszz1r-libpaper-1.1.29
  /nix/store/8p5frfp1pdf79i1ka0lyfdfa755wvfas-libpcap-1.10.4
  /nix/store/s58490f4mkc5py7q53vihqc98w718kyh-libpciaccess-0.18.1
  /nix/store/xp0vr047y63v91yw6yimjkq3f0rxxc74-libpng-apng-1.6.43
  /nix/store/3gpnays5nd9s8kg43j70lfq62n1fk21w-libpng-apng-1.6.43-dev
  /nix/store/5cqgjfln0wsqrsf7inqwk9dg0dh9dk75-libpwquality-1.4.5-lib
  /nix/store/kiw21a3r5dbr60x7f3hw4xxs4926380a-librsvg-2.58.0
  /nix/store/xfvfdwk9f0kdddzkw8kmfwah9k39zmag-librsvg-2.58.0-dev
  /nix/store/wb53ix6vks2vrwcsdaripk6s8dfrr05b-libsecret-0.21.4
  /nix/store/dc2nqv5d3qn9qaqcjmfg2a7hqmzpx4f6-libsecret-0.21.4-dev
  /nix/store/0d8bkkkyxnffxmvczwm4c2rylyibxpqg-libselinux-3.6
  /nix/store/wshjzmpwkxk1bldzaw0j2vrs0ld3s38p-libsoup-2.74.3
  /nix/store/7hl1f8a7cip1yqy00cahxs2nm5aw4jvm-libsoup-3.4.4
  /nix/store/2rb6j77c13h7s1lfa5h58hncf8i012v8-libssh2-1.11.0
  /nix/store/vjp48bj5vkqlqcxz1xk0wk452ysl7f2x-libssh2-1.11.0-dev
  /nix/store/rhhi7ky5kmabz3gw7gf6lrj4yii4k7c5-libtasn1-4.19.0
  /nix/store/1ldnwrgbhfhd7jz6wwv17krfyzn6aryi-libthai-0.1.29
  /nix/store/hkl5vr7bmwvl4n5zvjy4ac1f2w5qp48w-libtiff-4.6.0
  /nix/store/17b8fsdsjmw00kr5q9kzwglqf1phs2mf-libtiff-4.6.0-bin
  /nix/store/102nwsgpm6wrl9s4v29llpnykmdk60p5-libtiff-4.6.0-dev
  /nix/store/xs6fbsf7vx4pbkm9cxwdr8b7azm7ns45-libusb-1.0.27
  /nix/store/092rmyyldypm7lv7anbncsdqamdpsf8b-libuv-1.48.0
  /nix/store/dgk6b33qkqn5gcgdhn32qxfka601rwrg-libuv-1.48.0-dev
  /nix/store/0qypm1by15j6mq7zfszcwqzwry63a45k-libxcb-1.17.0
  /nix/store/6n1h6gf2kpzlnpmv6r5mw32fgk3ggb7m-libxcb-1.17.0-dev
  /nix/store/6wrlfjwx23kd535z192lk4h70k8ws6c5-libxkbcommon-1.5.0
  /nix/store/agnzznph05n5534qlccd4bfs7l7r2ggd-libxkbfile-1.1.3
  /nix/store/4jxhfa3cj8mwy2xlkpi2amaygjs73igr-libxkbfile-1.1.3-dev
  /nix/store/akpsqskpyvj6ws4fl0bqyln31y1fr3ya-libxshmfence-1.3.2
  /nix/store/f4hk1322a8zpcxzxkh6sy3yjqk14cjf4-libxshmfence-1.3.2-dev
  /nix/store/5a0xhcjclygjx14y4nl06sa57in6jx2z-linux-pam-1.6.1
  /nix/store/4gjl6kkb910nqfly4wxq6n7k33mp52h8-lvm2-2.03.23-lib
  /nix/store/2i2gzvdap41w6l1ds0z46ygdxpa6xdcj-make-shell-wrapper-hook
  /nix/store/za1mfl34zimfzfxvlzk9ky51cidjbqh0-mesa-24.0.5
  /nix/store/wxqi6xfskbbvfm1bv6ny84bbkxpsk7y8-mesa-24.0.5-dev
  /nix/store/rn0ayws0ns87zrj0yfcnq4mpw414xdw6-mirrors-list
  /nix/store/a2vhcn41bwq9fglz2fz9vjl89q5m5q79-nettle-3.9.1
  /nix/store/qzlb69rrhifw182sf8iqlacpldj5fz3g-nghttp2-1.61.0
  /nix/store/i3lvxxqq0anb07mvxlcxp93ikdvs2n5m-nghttp2-1.61.0-dev
  /nix/store/75qgwai6kvhxf3hglq7jsq627745lg6f-nghttp2-1.61.0-lib
  /nix/store/71r8n7ckcpvav9qwshlr12hjd5nlchds-nodejs-20.12.2
  /nix/store/spcxz0qy1dlh9ki022z8bb05fbpyg86l-npth-1.7
  /nix/store/jakqyci91409jj8d8ayxz2wfhhal6dvr-nspr-4.35
  /nix/store/wq4jlcx1ybcr4v66n0448z02khjw61yz-nspr-4.35-dev
  /nix/store/v6mnyhpkxcpvwgr2j04hbrknn019d4sy-nss-3.90.2
  /nix/store/xqjy0djq9qxi9nsfvzihw92ijwmd5d5r-nss-3.90.2-dev
  /nix/store/fzzaq7i0dsc01vkahkz2x7jrf7b4wfrp-openssl-3.0.13
  /nix/store/0b45kdh1m9mm594jr22h0znsa09jfkag-openssl-3.0.13-bin
  /nix/store/x5k6mnkwg610sjab9sn5rs92mk4h5ybd-openssl-3.0.13-dev
  /nix/store/bvdpi00bwnhsga3jmw7h8gg5awhs5h75-p11-kit-0.25.3
  /nix/store/w980c3j19aa60ypclmngwfd1ay61a7l8-pango-1.52.2
  /nix/store/w3r6vmmms1v866q6f0m4jpjziki4bxnw-pango-1.52.2-bin
  /nix/store/7pksmb36lizqi1q4bq6gk19bjhvvsd90-pango-1.52.2-dev
  /nix/store/ggw72j3wkx123jgb0sdxl7jk4jyiv9rb-pcsclite-2.1.0-lib
  /nix/store/r25bda2xdbbij175yxpcalbrrxn8nrya-pixman-0.43.4
  /nix/store/74mlmy34id1x432rb5njh35kzci00a38-python3-3.11.9-env
  /nix/store/1qkzmwv6qq1a45xmija2hvi4h18y45hn-python3.11-pyelftools-0.31
  /nix/store/lfahiwrjb754r40jsw2420kqksj19ws5-qrencode-4.1.1
  /nix/store/jv8dkgwdl800ga2c960d9c1n13y2kpw0-ripgrep-14.1.0
  /nix/store/vyrazzr7vx33jb87929byx8yyycx1sd9-shared-mime-info-2.4
  /nix/store/7kq9hvrhcy8g1v0jd07nr54279asg9vc-systemd-255.4
  /nix/store/mjn6804vpfmyki49iw96q3ci8a7l0bns-systemd-255.4-dev
  /nix/store/lsp7hk1ppjv403q8h191p929wycbk0r3-systemd-minimal-libs-255.4
  /nix/store/3a5xyr1m20j0nynra9ixrzir6x32yqfr-tpm2-tss-4.0.1
  /nix/store/bgxm3clcjqf302vv9s657vqckzyc3lsr-tracker-3.7.1
  /nix/store/jg8vvfj0956s6xmdmg2hwvn6jlipyz64-unbound-1.19.3-lib
  /nix/store/hmavw5skjspypa3gaknarhp9ndyks77f-unzip-6.0
  /nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0
  /nix/store/jsdqzw2g14h1wk6x93bl551drcd5i9ha-wayland-1.22.0-bin
  /nix/store/la9ax3jv86b69n6d5ybwqz3yggsl170x-wayland-1.22.0-dev
  /nix/store/7wwq0mj6z913vzlafw9xhz6jjyrin0l7-wayland-protocols-1.34
  /nix/store/hkbqivzz52a6n9rylx737y9xffiv8q0z-wrap-gapps-hook
  /nix/store/ascgd09kar8l8x6k0n92m5pxxnywyj7h-xkeyboard-config-2.41
  /nix/store/kyzn424gpawjyp81w6n0vv1gjpcfnf59-xorgproto-2024.1
  /nix/store/j93y8jkrqjy18njpnszvsk792hn1vd89-xz-5.4.6-dev
copying path '/nix/store/av0i03kx6yd0kd0mnpqdbk22n7r1lr2z-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/kyzn424gpawjyp81w6n0vv1gjpcfnf59-xorgproto-2024.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ihqc0ms1hpd0l9v1gv8cgi316q2pikgz-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/x277fi53byjriyfshdyv4b91qx03zw2f-alsa-ucm-conf-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/61s8cmgwj8kslqkqs80a2whwysqd354k-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/pr3w3rhhi773cs6j1xix2a6wplqq14jb-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/a2xf8sr12rcps2175198hhy5n2z3ifl1-gsettings-desktop-schemas-46.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jv8dkgwdl800ga2c960d9c1n13y2kpw0-ripgrep-14.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7wwq0mj6z913vzlafw9xhz6jjyrin0l7-wayland-protocols-1.34' from 'https://cache.nixos.org'...
copying path '/nix/store/hmavw5skjspypa3gaknarhp9ndyks77f-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8g8qggk2r2aycqnv379zlnjql2gfrmwz-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/whkfih9b9z6hxygc132yfl4rdp7s25dc-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/1wfza83aqrd26yr2wbdkknsqw7y176bk-dns-root-data-2023-11-27' from 'https://cache.nixos.org'...
copying path '/nix/store/fk2dqykgli2rqxwlzc5vjn829acdzhzm-elfutils-0.191' from 'https://cache.nixos.org'...
copying path '/nix/store/mrw25myijj8h6q90jpdxwb8p99jwh2a2-iso-codes-4.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/f04qx31pp9r27yzzks4bqmm8ic3f0vqr-cracklib-2.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/cz5vp8p8rzlq46qwsh6bxh3ymxs70skp-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7x1y7nm4nz6l9i6j3ssh61m6id4s411y-curl-8.7.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/xh463a43sh5zynn5d60j4gzqlqrj0rp6-expat-2.6.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sb075s8kpdby3906rwl7l126gz31fgr0-binutils-wrapper-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/v8r3wqb4dq2byn7idaf15zrm0wimnap8-fontconfig-2.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h847l3zgvycxxxrbcs0yhkkdirhl08rh-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/gdn1vpdf6xx9hf45i9bv1ny6ia29fb1q-glibc-iconv-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/82rfcrmzk1j9g771b6j686npvy8rfyhp-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8d36mfhjrcbx6n6fy8ls1hx7kh9iv592-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/f4ynjphka46304151p0p2cxrsvzzip7r-hwdata-0.381' from 'https://cache.nixos.org'...
copying path '/nix/store/nk788bsz0rqm6i0r0c3lgcivv1i74zx5-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/h0d2y9qfsj24kck6fwhp1kj12m7r50ry-json-c-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/4q90g1kxh2aajxkvvhhf9bmfqsc95whd-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ry8s556mdvgxb06s32xff3pany9zdb9l-alsa-lib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/qdzsf0qr6686s4m76g6v602kbj96q7bn-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/99nva6lv6vkkc2m4n85rsrfxn111w4iz-lerc-4.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9dxjfpnnd659ysm6d3nn6b8szhb7r871-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qklman82zn30jc5dikx98rncsqq5p2mb-libXdmcp-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/xbk2n2k1xl2m2dv73pmfhddvxagx5pak-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2pikbp8syzcc3lhasfax73n4m5mpi6g4-libapparmor-3.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/lk5hqhiqq8ld8cy87v8a0sixrv1hp7xd-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4bsrrn0jh4clzf0yh2ahykgkzmzc7sby-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/h5xqs0ykls7yk0wqpnz24wnvmxv29mk1-libbpf-1.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jxcxdqpdk2047r62lapa5hd75f8sdqh0-libcbor-0.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i7c6sc87l56rjqcwl4f7v1ksji3dvfdm-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/hnld71wvvcpfdlsjiirpfnm3x06w27gp-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gfbxi4akc6s3j447nf97753r9h8gkgbq-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cyq70lf7dvi3r5jj46m8hrli0dm932f6-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/i24j9wkjd6p2y0s4aq3q1ckz8b5ksgwr-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/c34jbj0qc7as4m7h3ixzwsd6z0swqqsw-libdeflate-1.20' from 'https://cache.nixos.org'...
copying path '/nix/store/r6czfbxpp9yl7vhwai3xslh0py5i9k19-libffi-3.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1x14bgfzih78bsrbxdbp5isf4910dc1c-libgpg-error-1.48' from 'https://cache.nixos.org'...
copying path '/nix/store/bxkwk74hyfaqz1lr326r3qr5091dj45a-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/7jjynbxiaggd3i7fvx2lc93pcn1kxgz5-libjpeg-turbo-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/65l610n7ykikasadh5svfkp1ag8gjh50-libkrb5-1.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/5kp4m04gy8z1ljsj74q2bwmvm5slg9xx-alsa-lib-1.2.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/10lgjfkjw4va7pw04shwy3m6fgp8mvps-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/8wkzwn7q5sbnrlprpviclnm5vyh16m7x-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/8cskcl0nxf365ak19g4fccrh9n11yfhz-libnl-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lr2i68c1py6iyyni78xjiszvmniszz1r-libpaper-1.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/s58490f4mkc5py7q53vihqc98w718kyh-libpciaccess-0.18.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xp0vr047y63v91yw6yimjkq3f0rxxc74-libpng-apng-1.6.43' from 'https://cache.nixos.org'...
copying path '/nix/store/0d8bkkkyxnffxmvczwm4c2rylyibxpqg-libselinux-3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/ihpa5vb1zyd9mdgc5vdp4djr80nz3zsq-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rhhi7ky5kmabz3gw7gf6lrj4yii4k7c5-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1ldnwrgbhfhd7jz6wwv17krfyzn6aryi-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/092rmyyldypm7lv7anbncsdqamdpsf8b-libuv-1.48.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0qypm1by15j6mq7zfszcwqzwry63a45k-libxcb-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/am21nikxnsdkzm5r3b2g1rcaj2xv2zd0-libassuan-2.5.7' from 'https://cache.nixos.org'...
copying path '/nix/store/f836lnjsaads44kxf54bma4rmi7l97jd-libgcrypt-1.10.3' from 'https://cache.nixos.org'...
copying path '/nix/store/akpsqskpyvj6ws4fl0bqyln31y1fr3ya-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mv4im7rcb60aigifz45p3zdagca53dpr-freetype-2.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3gpnays5nd9s8kg43j70lfq62n1fk21w-libpng-apng-1.6.43-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8p5frfp1pdf79i1ka0lyfdfa755wvfas-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/5a0xhcjclygjx14y4nl06sa57in6jx2z-linux-pam-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hvdkyxqagy018cd5jwfgzb08skda0v4j-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/vmlv5y6ip459nwg0fzskdlxc2rcicd1f-libjpeg-turbo-3.0.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/dmxh0byg2v7sm890ak88d8wpxzy07rnn-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/wp796lxp5xgxjygk1vd0m4xmwckv33h1-libdrm-2.4.120' from 'https://cache.nixos.org'...
copying path '/nix/store/dgk6b33qkqn5gcgdhn32qxfka601rwrg-libuv-1.48.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hkl5vr7bmwvl4n5zvjy4ac1f2w5qp48w-libtiff-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2i2gzvdap41w6l1ds0z46ygdxpa6xdcj-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/f4hk1322a8zpcxzxkh6sy3yjqk14cjf4-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/whw9va6063xp2cjj389q335570rgf41n-libjpeg-turbo-3.0.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6n1h6gf2kpzlnpmv6r5mw32fgk3ggb7m-libxcb-1.17.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3xsbahrqqc4fc3gknmjj9j9687n4hiz0-glib-2.80.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qzlb69rrhifw182sf8iqlacpldj5fz3g-nghttp2-1.61.0' from 'https://cache.nixos.org'...
copying path '/nix/store/75qgwai6kvhxf3hglq7jsq627745lg6f-nghttp2-1.61.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/spcxz0qy1dlh9ki022z8bb05fbpyg86l-npth-1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/a2vhcn41bwq9fglz2fz9vjl89q5m5q79-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rn0ayws0ns87zrj0yfcnq4mpw414xdw6-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/jakqyci91409jj8d8ayxz2wfhhal6dvr-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/agd9vlkzzk9fmf2anw5v4gz1xaz5widc-libdrm-2.4.120-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/17b8fsdsjmw00kr5q9kzwglqf1phs2mf-libtiff-4.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/vdg5vv86525g4bnp3n98h2jgd27ds3fk-libkrb5-1.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/06s2nxj7qdxzclmwjrv0gnr9z9w8rq9s-iptables-1.8.10' from 'https://cache.nixos.org'...
copying path '/nix/store/za1mfl34zimfzfxvlzk9ky51cidjbqh0-mesa-24.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/fzzaq7i0dsc01vkahkz2x7jrf7b4wfrp-openssl-3.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/0h70hgf12hzxpp3in5r2yq0lpwzp0a7a-fontconfig-2.15.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/mlabvff3l012h80xb9glxygz4zcz80w3-freetype-2.13.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/asgpvq2q0fl49w1c65fggpzqkkiw0ch3-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/vq8ndyjkli1xjmc7sf38kwqrsjmxhin4-libX11-1.8.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cvb16fqf890lh99nvql3vcg6f2liw4xb-gnupg-2.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ina960bag1rj6fw4splngxhy2rnymvfs-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/4a27gp9n2l14p5wa7w3dwzihyz5dlydb-libXext-1.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/509d3r5zldjdcxw1c2lpkxi8r0lpnlwy-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ksdmc3w0jqp3wpsvmayrll3lpbivpsqd-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/prs35snp05hmk1ia26k13hggqnwvvm22-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/5cqgjfln0wsqrsf7inqwk9dg0dh9dk75-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/agnzznph05n5534qlccd4bfs7l7r2ggd-libxkbfile-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/qrv6z37vprzl8yiwl6m8yg58sk6h7zz5-libdrm-2.4.120-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s8vp0nb7936s5vw5ggy3xkhy75p6i84l-fontconfig-2.15.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/i3lvxxqq0anb07mvxlcxp93ikdvs2n5m-nghttp2-1.61.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bdg27lxq1hphfv9kc6l6qmmv76xizf6w-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/00xn1hqp7vg455scyjd7vxmg20z29hcp-libXext-1.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l6lxmhsfmw5blxzaxc8jagi5w89hxjfa-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/3rg0k4sdlgnh58inxnahyg7c13mnx5pg-libXcursor-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/6ai9w3b2kl2q87gqkh8zzbdrkxfmn7gr-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hvklbbvhzzq70wjfqc7ac07wi5vk0k0y-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s66sadsm107d5a8pd4lmd5cnbzas3v79-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/j9lxkmkgksddhxz8qhwfkan6jgg4f0dk-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/a02rny26jq3c52xsxcl63nkpsqfkjr59-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/rxz9aga7sx5x31f8pzki9iy953r4v0ir-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5wqywvqzrlwmd7mpz1j9ycpzx98ry4nw-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4rlwdx9876d4b0irgfim4dag5lk62vy8-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/45k1flz2crgiyzwb4wnzwksbs54sfddl-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wmm60qwckax108ffr8x1fm2xkzmm0vmh-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wdpan9bif01z3h9jfy3cj45i6pn4crkv-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bvdpi00bwnhsga3jmw7h8gg5awhs5h75-p11-kit-0.25.3' from 'https://cache.nixos.org'...
copying path '/nix/store/25phj3f23fw0zqb4ca3zvj3r5xlmca28-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/hmwk206d9gck3ydm4hxpakg3ppd334rj-fontconfig-2.15.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b9j0by1ra2vjzjy59cs3gh31wg5450w1-libXcursor-1.2.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4jxhfa3cj8mwy2xlkpi2amaygjs73igr-libxkbfile-1.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wq4jlcx1ybcr4v66n0448z02khjw61yz-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6v6k2g45hrxazgbbw3zyv6pl89140v1y-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/3p448jb1qazdysqnz3axk6qxnrcdnrx9-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ggw72j3wkx123jgb0sdxl7jk4jyiv9rb-pcsclite-2.1.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/xafmcgfn3agbclw4jrffi84j6f128spy-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r25bda2xdbbij175yxpcalbrrxn8nrya-pixman-0.43.4' from 'https://cache.nixos.org'...
copying path '/nix/store/lfahiwrjb754r40jsw2420kqksj19ws5-qrencode-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1qkzmwv6qq1a45xmija2hvi4h18y45hn-python3.11-pyelftools-0.31' from 'https://cache.nixos.org'...
copying path '/nix/store/lsp7hk1ppjv403q8h191p929wycbk0r3-systemd-minimal-libs-255.4' from 'https://cache.nixos.org'...
copying path '/nix/store/30bwl36gayzqyzrqr5asnzln4d1hk55r-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jsdqzw2g14h1wk6x93bl551drcd5i9ha-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/nbmdmqc91jy2hxsmf148xzd5sh3fapm6-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3a5xyr1m20j0nynra9ixrzir6x32yqfr-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jg8vvfj0956s6xmdmg2hwvn6jlipyz64-unbound-1.19.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/75dmscjicxb5idz9a9hzxa8cgj4lq3wc-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ascgd09kar8l8x6k0n92m5pxxnywyj7h-xkeyboard-config-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/j93y8jkrqjy18njpnszvsk792hn1vd89-xz-5.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/la9ax3jv86b69n6d5ybwqz3yggsl170x-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wxqi6xfskbbvfm1bv6ny84bbkxpsk7y8-mesa-24.0.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/102nwsgpm6wrl9s4v29llpnykmdk60p5-libtiff-4.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4gjl6kkb910nqfly4wxq6n7k33mp52h8-lvm2-2.03.23-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/xs6fbsf7vx4pbkm9cxwdr8b7azm7ns45-libusb-1.0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/n5plv6lv08bxshqq9ina34ckzklc7i81-libGL-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bg053j26hlff91gm6vbas270m6d6d1cc-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hrmxzlv4knyhxkza8ijdmf96vb3zjs9d-libfido2-1.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xrhnc3p7qnsbs99hz5sb330iwpny2878-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/v1089yp5xkfmdjd92iy5yzndxa3k6pxh-cryptsetup-2.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/74mlmy34id1x432rb5njh35kzci00a38-python3-3.11.9-env' from 'https://cache.nixos.org'...
copying path '/nix/store/2rb6j77c13h7s1lfa5h58hncf8i012v8-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0b45kdh1m9mm594jr22h0znsa09jfkag-openssl-3.0.13-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/jy2rfhyv68hgsapzd49j1kx62m1287rd-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/jcp3327wjc3cwx1r3dpgm4vgsbdfxjbj-libGL-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fsczgdjaxlll9y6pya5rknzqzppsvkjl-curl-8.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/71r8n7ckcpvav9qwshlr12hjd5nlchds-nodejs-20.12.2' from 'https://cache.nixos.org'...
copying path '/nix/store/x5k6mnkwg610sjab9sn5rs92mk4h5ybd-openssl-3.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/paml86ssp80396bsbbi3wh7s0jlhrda0-curl-8.7.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/v6mnyhpkxcpvwgr2j04hbrknn019d4sy-nss-3.90.2' from 'https://cache.nixos.org'...
copying path '/nix/store/pw8asivc7x1fx1hg6xc9456mpxn8pimq-gnutls-3.8.4' from 'https://cache.nixos.org'...
copying path '/nix/store/vjp48bj5vkqlqcxz1xk0wk452ysl7f2x-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6wrlfjwx23kd535z192lk4h70k8ws6c5-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cqq0nl2waw2jxm3vidj52rjy3qc7rvjj-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/jg5hs0003bck4xbfba7w5bli9q4lkhb5-cairo-1.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/lcg3z0a0axpx2cwv0qkdr91qc504n6c0-desktop-file-utils-0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/5akgrmias3v9armkciyhpc0fvgv0fd45-harfbuzz-8.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wb53ix6vks2vrwcsdaripk6s8dfrr05b-libsecret-0.21.4' from 'https://cache.nixos.org'...
copying path '/nix/store/bgx25zqp369qarwcw53sqp2mxhgnkbq7-glib-2.80.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/wshjzmpwkxk1bldzaw0j2vrs0ld3s38p-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/65xpdnv08igm70cl47svc2wanmqf24pv-gdk-pixbuf-2.42.11' from 'https://cache.nixos.org'...
copying path '/nix/store/1266hzkslryvisq5cr20ha8ghkh3cmmy-json-glib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7hl1f8a7cip1yqy00cahxs2nm5aw4jvm-libsoup-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/vyrazzr7vx33jb87929byx8yyycx1sd9-shared-mime-info-2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/im3ngh7n2r5ppbv0f8ndf9dvqgfav3xi-curl-8.7.1-dev' from 'https://cache.nixos.org'...
building '/nix/store/94cbqfv460znb4bq0j5288rrxpgr265m-code-url-handler.desktop.drv'...
building '/nix/store/vzrfvjk60rbwbwvry91621bkiahnwrgx-code.desktop.drv'...
copying path '/nix/store/zgnn357b7q3513bzmh17k6rcfp0c8vfz-glib-2.80.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/79m5vs9b01l2hjaszq5w8gx0xkrzpa7a-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
/nix/store/dhsmvrk1dfhldgca86clsl73d7ds2akq-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/qk0rgnm8ikbq3lnv78b5vs4md4cc7gfy-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/3hwjcszd3q2qphzpaddjs7z1vwgr9v0n-gobject-introspection-1.80.1' from 'https://cache.nixos.org'...
copying path '/nix/store/axw73qqqg0avz8rwdqzypr3p70smzd31-libmicrohttpd-0.9.77' from 'https://cache.nixos.org'...
copying path '/nix/store/65hk814mk3pkhq80dijkrc97kdjp4igg-cups-2.4.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/f51jd8nl5kpzxyw069rxskp7qijpw6m9-harfbuzz-8.4.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w980c3j19aa60ypclmngwfd1ay61a7l8-pango-1.52.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xqjy0djq9qxi9nsfvzihw92ijwmd5d5r-nss-3.90.2-dev' from 'https://cache.nixos.org'...
building '/nix/store/1wlnvg7nar0xwyx4vfgdhzalq3204f56-VSCode_1.89.1_linux-x64.tar.gz.drv'...
copying path '/nix/store/7kq9hvrhcy8g1v0jd07nr54279asg9vc-systemd-255.4' from 'https://cache.nixos.org'...
copying path '/nix/store/w3r6vmmms1v866q6f0m4jpjziki4bxnw-pango-1.52.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/kiw21a3r5dbr60x7f3hw4xxs4926380a-librsvg-2.58.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bgxm3clcjqf302vv9s657vqckzyc3lsr-tracker-3.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hpjirfjbrqqmjy5c66dvwb1gw9gqbsib-cups-2.4.7' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.89.1/linux-x64/stable
copying path '/nix/store/dc2nqv5d3qn9qaqcjmfg2a7hqmzpx4f6-libsecret-0.21.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0z0017c0p0g0kqyxmlzj27j27zd95cbh-gdk-pixbuf-2.42.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xr0awmvc5h69r8ixmys3657fxz77xif1-cairo-1.18.0-dev' from 'https://cache.nixos.org'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   163  100   163    0     0   2256      0 --:--:-- --:--:-- --:--:--  2263
copying path '/nix/store/hpxs8aqw82xg489m4ysa0hzbclq0nhjw-electron-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/7pksmb36lizqi1q4bq6gk19bjhvvsd90-pango-1.52.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xbjbk4vhnh1kszacnm19pwr9vrncqjay-at-spi2-core-2.52.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mjn6804vpfmyki49iw96q3ci8a7l0bns-systemd-255.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/632rcl13s8fw3ywkynf5hzqz6gqr7999-cups-2.4.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xfvfdwk9f0kdddzkw8kmfwah9k39zmag-librsvg-2.58.0-dev' from 'https://cache.nixos.org'...
100  136M  100  136M    0     0  98.6M      0  0:00:01  0:00:01 --:--:--  121M
copying path '/nix/store/5r4vzzqj3c2kwhdvcfszly5qzlwsgn7n-at-spi2-core-2.52.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5vsqfbim3kvkhinmw0shv9a4ag2dwkd4-gtk+3-3.24.41' from 'https://cache.nixos.org'...
copying path '/nix/store/dyblncis6i02ywyvrxq541hi1k6lqn8h-gtk+3-3.24.41-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hkbqivzz52a6n9rylx737y9xffiv8q0z-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/lqim5sm5hg9w78mm6hjbmjyb48s4wdp9-vscode-1.89.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/ph56iax039xr0c5nn5l11s76qjhnj28g-VSCode_1.89.1_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1715058993 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/bin/code-tunnel
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/libEGL.so
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/libvulkan.so.1
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/libffmpeg.so
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/chrome-sandbox
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/code
shrinking /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/libGLESv2.so
checking for references to /build/ in /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1...
patching script interpreter paths in /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/sh"
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash"
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/sh"
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/sh"
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/sh"
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/sh"
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/sh"
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/sh"
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/sh"
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash"
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash"
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/hmavw5skjspypa3gaknarhp9ndyks77f-unzip-6.0/lib'),
          PosixPath('/nix/store/jy2rfhyv68hgsapzd49j1kx62m1287rd-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/sb075s8kpdby3906rwl7l126gz31fgr0-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/hpxs8aqw82xg489m4ysa0hzbclq0nhjw-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/hkbqivzz52a6n9rylx737y9xffiv8q0z-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/2i2gzvdap41w6l1ds0z46ygdxpa6xdcj-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/pr3w3rhhi773cs6j1xix2a6wplqq14jb-die-hook/lib'),
          PosixPath('/nix/store/dyblncis6i02ywyvrxq541hi1k6lqn8h-gtk+3-3.24.41-dev/lib'),
          PosixPath('/nix/store/5r4vzzqj3c2kwhdvcfszly5qzlwsgn7n-at-spi2-core-2.52.0-dev/lib'),
          PosixPath('/nix/store/30bwl36gayzqyzrqr5asnzln4d1hk55r-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/xh463a43sh5zynn5d60j4gzqlqrj0rp6-expat-2.6.2-dev/lib'),
          PosixPath('/nix/store/fnpnm49r786myrw4451waqrp471rz831-expat-2.6.2/lib'),
          PosixPath('/nix/store/asgpvq2q0fl49w1c65fggpzqkkiw0ch3-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/a02rny26jq3c52xsxcl63nkpsqfkjr59-dbus-1.14.10/lib'),
          PosixPath('/nix/store/zgnn357b7q3513bzmh17k6rcfp0c8vfz-glib-2.80.0-dev/lib'),
          PosixPath('/nix/store/wz1lmhhmvjxj2ipp2z5mvkydchhljggm-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/nw1bnjadmzk9hnd4nbvxmqlh074vr16j-zlib-1.3.1/lib'),
          PosixPath('/nix/store/r6czfbxpp9yl7vhwai3xslh0py5i9k19-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/ym7yrwqvzcb3i3js4x322nyd4c5k944l-libffi-3.4.6/lib'),
          PosixPath('/nix/store/15lzdmjwrvkml0xxms4a0q91mpianf8g-gettext-0.21.1/lib'),
          PosixPath('/nix/store/gdn1vpdf6xx9hf45i9bv1ny6ia29fb1q-glibc-iconv-2.39/lib'),
          PosixPath('/nix/store/bgx25zqp369qarwcw53sqp2mxhgnkbq7-glib-2.80.0-bin/lib'),
          PosixPath('/nix/store/3xsbahrqqc4fc3gknmjj9j9687n4hiz0-glib-2.80.0/lib'),
          PosixPath('/nix/store/xbjbk4vhnh1kszacnm19pwr9vrncqjay-at-spi2-core-2.52.0/lib'),
          PosixPath('/nix/store/xr0awmvc5h69r8ixmys3657fxz77xif1-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/hmwk206d9gck3ydm4hxpakg3ppd334rj-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/mlabvff3l012h80xb9glxygz4zcz80w3-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/cz5vp8p8rzlq46qwsh6bxh3ymxs70skp-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/5giwsjx504zrgzl7cjzxm0s1423wndif-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/q4k8gmw2gpncglwdvz9fmqqwnynsb143-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/jhkpr5iyyx35c1sg52vdgjpvky03xi1n-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/9g3hgzyxzn17x8yy6sh642gmdbjjjj3l-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/3mqr4669zsp80nmm8iw17kjpdwzlygvc-brotli-1.1.0/lib'),
          PosixPath('/nix/store/3gpnays5nd9s8kg43j70lfq62n1fk21w-libpng-apng-1.6.43-dev/lib'),
          PosixPath('/nix/store/xp0vr047y63v91yw6yimjkq3f0rxxc74-libpng-apng-1.6.43/lib'),
          PosixPath('/nix/store/mv4im7rcb60aigifz45p3zdagca53dpr-freetype-2.13.2/lib'),
          PosixPath('/nix/store/s8vp0nb7936s5vw5ggy3xkhy75p6i84l-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/0h70hgf12hzxpp3in5r2yq0lpwzp0a7a-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/r25bda2xdbbij175yxpcalbrrxn8nrya-pixman-0.43.4/lib'),
          PosixPath('/nix/store/00xn1hqp7vg455scyjd7vxmg20z29hcp-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/kyzn424gpawjyp81w6n0vv1gjpcfnf59-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/hnld71wvvcpfdlsjiirpfnm3x06w27gp-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/qdzsf0qr6686s4m76g6v602kbj96q7bn-libXau-1.0.11/lib'),
          PosixPath('/nix/store/4a27gp9n2l14p5wa7w3dwzihyz5dlydb-libXext-1.3.6/lib'),
          PosixPath('/nix/store/45k1flz2crgiyzwb4wnzwksbs54sfddl-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/vq8ndyjkli1xjmc7sf38kwqrsjmxhin4-libX11-1.8.9-dev/lib'),
          PosixPath('/nix/store/6n1h6gf2kpzlnpmv6r5mw32fgk3ggb7m-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/0qypm1by15j6mq7zfszcwqzwry63a45k-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9/lib'),
          PosixPath('/nix/store/prs35snp05hmk1ia26k13hggqnwvvm22-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/jg5hs0003bck4xbfba7w5bli9q4lkhb5-cairo-1.18.0/lib'),
          PosixPath('/nix/store/9dxjfpnnd659ysm6d3nn6b8szhb7r871-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/h847l3zgvycxxxrbcs0yhkkdirhl08rh-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/0z0017c0p0g0kqyxmlzj27j27zd95cbh-gdk-pixbuf-2.42.11-dev/lib'),
          PosixPath('/nix/store/102nwsgpm6wrl9s4v29llpnykmdk60p5-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/c34jbj0qc7as4m7h3ixzwsd6z0swqqsw-libdeflate-1.20/lib'),
          PosixPath('/nix/store/whw9va6063xp2cjj389q335570rgf41n-libjpeg-turbo-3.0.2-dev/lib'),
          PosixPath('/nix/store/vmlv5y6ip459nwg0fzskdlxc2rcicd1f-libjpeg-turbo-3.0.2-bin/lib'),
          PosixPath('/nix/store/7jjynbxiaggd3i7fvx2lc93pcn1kxgz5-libjpeg-turbo-3.0.2/lib'),
          PosixPath('/nix/store/j93y8jkrqjy18njpnszvsk792hn1vd89-xz-5.4.6-dev/lib'),
          PosixPath('/nix/store/3iiml9pwff4y6zsis1gp4apbry1h1wfr-xz-5.4.6-bin/lib'),
          PosixPath('/nix/store/n87dnp3cw99gssql0xk9yycrhrg50gir-xz-5.4.6/lib'),
          PosixPath('/nix/store/17b8fsdsjmw00kr5q9kzwglqf1phs2mf-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/hkl5vr7bmwvl4n5zvjy4ac1f2w5qp48w-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/65xpdnv08igm70cl47svc2wanmqf24pv-gdk-pixbuf-2.42.11/lib'),
          PosixPath('/nix/store/a2xf8sr12rcps2175198hhy5n2z3ifl1-gsettings-desktop-schemas-46.0/lib'),
          PosixPath('/nix/store/gfbxi4akc6s3j447nf97753r9h8gkgbq-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/4q90g1kxh2aajxkvvhhf9bmfqsc95whd-libICE-1.1.1/lib'),
          PosixPath('/nix/store/ihpa5vb1zyd9mdgc5vdp4djr80nz3zsq-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/cyq70lf7dvi3r5jj46m8hrli0dm932f6-libSM-1.2.4/lib'),
          PosixPath('/nix/store/rxz9aga7sx5x31f8pzki9iy953r4v0ir-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/hvklbbvhzzq70wjfqc7ac07wi5vk0k0y-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/509d3r5zldjdcxw1c2lpkxi8r0lpnlwy-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/ina960bag1rj6fw4splngxhy2rnymvfs-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/b9j0by1ra2vjzjy59cs3gh31wg5450w1-libXcursor-1.2.2-dev/lib'),
          PosixPath('/nix/store/3rg0k4sdlgnh58inxnahyg7c13mnx5pg-libXcursor-1.2.2/lib'),
          PosixPath('/nix/store/5wqywvqzrlwmd7mpz1j9ycpzx98ry4nw-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/l6lxmhsfmw5blxzaxc8jagi5w89hxjfa-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/3p448jb1qazdysqnz3axk6qxnrcdnrx9-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/6ai9w3b2kl2q87gqkh8zzbdrkxfmn7gr-libXi-1.8.1/lib'),
          PosixPath('/nix/store/xafmcgfn3agbclw4jrffi84j6f128spy-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/4rlwdx9876d4b0irgfim4dag5lk62vy8-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/7pksmb36lizqi1q4bq6gk19bjhvvsd90-pango-1.52.2-dev/lib'),
          PosixPath('/nix/store/f51jd8nl5kpzxyw069rxskp7qijpw6m9-harfbuzz-8.4.0-dev/lib'),
          PosixPath('/nix/store/xbk2n2k1xl2m2dv73pmfhddvxagx5pak-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/8d36mfhjrcbx6n6fy8ls1hx7kh9iv592-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/5akgrmias3v9armkciyhpc0fvgv0fd45-harfbuzz-8.4.0/lib'),
          PosixPath('/nix/store/nbmdmqc91jy2hxsmf148xzd5sh3fapm6-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/s66sadsm107d5a8pd4lmd5cnbzas3v79-libXft-2.3.8/lib'),
          PosixPath('/nix/store/w3r6vmmms1v866q6f0m4jpjziki4bxnw-pango-1.52.2-bin/lib'),
          PosixPath('/nix/store/w980c3j19aa60ypclmngwfd1ay61a7l8-pango-1.52.2/lib'),
          PosixPath('/nix/store/jcp3327wjc3cwx1r3dpgm4vgsbdfxjbj-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/n5plv6lv08bxshqq9ina34ckzklc7i81-libGL-1.7.0/lib'),
          PosixPath('/nix/store/wmm60qwckax108ffr8x1fm2xkzmm0vmh-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/bg053j26hlff91gm6vbas270m6d6d1cc-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/la9ax3jv86b69n6d5ybwqz3yggsl170x-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/jsdqzw2g14h1wk6x93bl551drcd5i9ha-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib'),
          PosixPath('/nix/store/7wwq0mj6z913vzlafw9xhz6jjyrin0l7-wayland-protocols-1.34/lib'),
          PosixPath('/nix/store/wdpan9bif01z3h9jfy3cj45i6pn4crkv-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/j9lxkmkgksddhxz8qhwfkan6jgg4f0dk-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/632rcl13s8fw3ywkynf5hzqz6gqr7999-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/lk5hqhiqq8ld8cy87v8a0sixrv1hp7xd-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/82rfcrmzk1j9g771b6j686npvy8rfyhp-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/65hk814mk3pkhq80dijkrc97kdjp4igg-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/hpjirfjbrqqmjy5c66dvwb1gw9gqbsib-cups-2.4.7/lib'),
          PosixPath('/nix/store/5vsqfbim3kvkhinmw0shv9a4ag2dwkd4-gtk+3-3.24.41/lib'),
          PosixPath('/nix/store/xfvfdwk9f0kdddzkw8kmfwah9k39zmag-librsvg-2.58.0-dev/lib'),
          PosixPath('/nix/store/kiw21a3r5dbr60x7f3hw4xxs4926380a-librsvg-2.58.0/lib'),
          PosixPath('/nix/store/8g7b1jkj5fpq1xcy5jgxfn9fxjwhxzvb-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/b9mcp2as85ckbh8v0821y7z06fixypqx-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wmknncrif06fqxa16hpdldhixk95nds0-strip.sh/lib'),
          PosixPath('/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/2vkh4388dshscjx942dqvgsl24hnkkq9-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/dc2nqv5d3qn9qaqcjmfg2a7hqmzpx4f6-libsecret-0.21.4-dev/lib'),
          PosixPath('/nix/store/wb53ix6vks2vrwcsdaripk6s8dfrr05b-libsecret-0.21.4/lib'),
          PosixPath('/nix/store/bdg27lxq1hphfv9kc6l6qmmv76xizf6w-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/f4hk1322a8zpcxzxkh6sy3yjqk14cjf4-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/akpsqskpyvj6ws4fl0bqyln31y1fr3ya-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/5kp4m04gy8z1ljsj74q2bwmvm5slg9xx-alsa-lib-1.2.11-dev/lib'),
          PosixPath('/nix/store/ry8s556mdvgxb06s32xff3pany9zdb9l-alsa-lib-1.2.11/lib'),
          PosixPath('/nix/store/qd6yil94gyzwdqqqy0lymgpb31ydfwgk-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/wxqi6xfskbbvfm1bv6ny84bbkxpsk7y8-mesa-24.0.5-dev/lib'),
          PosixPath('/nix/store/75dmscjicxb5idz9a9hzxa8cgj4lq3wc-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/6v6k2g45hrxazgbbw3zyv6pl89140v1y-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/qrv6z37vprzl8yiwl6m8yg58sk6h7zz5-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/agd9vlkzzk9fmf2anw5v4gz1xaz5widc-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/wp796lxp5xgxjygk1vd0m4xmwckv33h1-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/za1mfl34zimfzfxvlzk9ky51cidjbqh0-mesa-24.0.5/lib'),
          PosixPath('/nix/store/xqjy0djq9qxi9nsfvzihw92ijwmd5d5r-nss-3.90.2-dev/lib'),
          PosixPath('/nix/store/wq4jlcx1ybcr4v66n0448z02khjw61yz-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/jakqyci91409jj8d8ayxz2wfhhal6dvr-nspr-4.35/lib'),
          PosixPath('/nix/store/v6mnyhpkxcpvwgr2j04hbrknn019d4sy-nss-3.90.2/lib'),
          PosixPath('/nix/store/mjn6804vpfmyki49iw96q3ci8a7l0bns-systemd-255.4-dev/lib'),
          PosixPath('/nix/store/7kq9hvrhcy8g1v0jd07nr54279asg9vc-systemd-255.4/lib'),
          PosixPath('/nix/store/4jxhfa3cj8mwy2xlkpi2amaygjs73igr-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/agnzznph05n5534qlccd4bfs7l7r2ggd-libxkbfile-1.1.3/lib'),
          PosixPath('/nix/store/hmavw5skjspypa3gaknarhp9ndyks77f-unzip-6.0/lib'),
          PosixPath('/nix/store/jy2rfhyv68hgsapzd49j1kx62m1287rd-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/sb075s8kpdby3906rwl7l126gz31fgr0-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/hpxs8aqw82xg489m4ysa0hzbclq0nhjw-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/hkbqivzz52a6n9rylx737y9xffiv8q0z-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/2i2gzvdap41w6l1ds0z46ygdxpa6xdcj-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/pr3w3rhhi773cs6j1xix2a6wplqq14jb-die-hook/lib'),
          PosixPath('/nix/store/dyblncis6i02ywyvrxq541hi1k6lqn8h-gtk+3-3.24.41-dev/lib'),
          PosixPath('/nix/store/5r4vzzqj3c2kwhdvcfszly5qzlwsgn7n-at-spi2-core-2.52.0-dev/lib'),
          PosixPath('/nix/store/30bwl36gayzqyzrqr5asnzln4d1hk55r-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/xh463a43sh5zynn5d60j4gzqlqrj0rp6-expat-2.6.2-dev/lib'),
          PosixPath('/nix/store/fnpnm49r786myrw4451waqrp471rz831-expat-2.6.2/lib'),
          PosixPath('/nix/store/asgpvq2q0fl49w1c65fggpzqkkiw0ch3-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/a02rny26jq3c52xsxcl63nkpsqfkjr59-dbus-1.14.10/lib'),
          PosixPath('/nix/store/zgnn357b7q3513bzmh17k6rcfp0c8vfz-glib-2.80.0-dev/lib'),
          PosixPath('/nix/store/wz1lmhhmvjxj2ipp2z5mvkydchhljggm-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/nw1bnjadmzk9hnd4nbvxmqlh074vr16j-zlib-1.3.1/lib'),
          PosixPath('/nix/store/r6czfbxpp9yl7vhwai3xslh0py5i9k19-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/ym7yrwqvzcb3i3js4x322nyd4c5k944l-libffi-3.4.6/lib'),
          PosixPath('/nix/store/15lzdmjwrvkml0xxms4a0q91mpianf8g-gettext-0.21.1/lib'),
          PosixPath('/nix/store/gdn1vpdf6xx9hf45i9bv1ny6ia29fb1q-glibc-iconv-2.39/lib'),
          PosixPath('/nix/store/bgx25zqp369qarwcw53sqp2mxhgnkbq7-glib-2.80.0-bin/lib'),
          PosixPath('/nix/store/3xsbahrqqc4fc3gknmjj9j9687n4hiz0-glib-2.80.0/lib'),
          PosixPath('/nix/store/xbjbk4vhnh1kszacnm19pwr9vrncqjay-at-spi2-core-2.52.0/lib'),
          PosixPath('/nix/store/xr0awmvc5h69r8ixmys3657fxz77xif1-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/hmwk206d9gck3ydm4hxpakg3ppd334rj-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/mlabvff3l012h80xb9glxygz4zcz80w3-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/cz5vp8p8rzlq46qwsh6bxh3ymxs70skp-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/5giwsjx504zrgzl7cjzxm0s1423wndif-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/q4k8gmw2gpncglwdvz9fmqqwnynsb143-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/jhkpr5iyyx35c1sg52vdgjpvky03xi1n-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/9g3hgzyxzn17x8yy6sh642gmdbjjjj3l-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/3mqr4669zsp80nmm8iw17kjpdwzlygvc-brotli-1.1.0/lib'),
          PosixPath('/nix/store/3gpnays5nd9s8kg43j70lfq62n1fk21w-libpng-apng-1.6.43-dev/lib'),
          PosixPath('/nix/store/xp0vr047y63v91yw6yimjkq3f0rxxc74-libpng-apng-1.6.43/lib'),
          PosixPath('/nix/store/mv4im7rcb60aigifz45p3zdagca53dpr-freetype-2.13.2/lib'),
          PosixPath('/nix/store/s8vp0nb7936s5vw5ggy3xkhy75p6i84l-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/0h70hgf12hzxpp3in5r2yq0lpwzp0a7a-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/r25bda2xdbbij175yxpcalbrrxn8nrya-pixman-0.43.4/lib'),
          PosixPath('/nix/store/00xn1hqp7vg455scyjd7vxmg20z29hcp-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/kyzn424gpawjyp81w6n0vv1gjpcfnf59-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/hnld71wvvcpfdlsjiirpfnm3x06w27gp-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/qdzsf0qr6686s4m76g6v602kbj96q7bn-libXau-1.0.11/lib'),
          PosixPath('/nix/store/4a27gp9n2l14p5wa7w3dwzihyz5dlydb-libXext-1.3.6/lib'),
          PosixPath('/nix/store/45k1flz2crgiyzwb4wnzwksbs54sfddl-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/vq8ndyjkli1xjmc7sf38kwqrsjmxhin4-libX11-1.8.9-dev/lib'),
          PosixPath('/nix/store/6n1h6gf2kpzlnpmv6r5mw32fgk3ggb7m-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/0qypm1by15j6mq7zfszcwqzwry63a45k-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9/lib'),
          PosixPath('/nix/store/prs35snp05hmk1ia26k13hggqnwvvm22-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/jg5hs0003bck4xbfba7w5bli9q4lkhb5-cairo-1.18.0/lib'),
          PosixPath('/nix/store/9dxjfpnnd659ysm6d3nn6b8szhb7r871-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/h847l3zgvycxxxrbcs0yhkkdirhl08rh-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/0z0017c0p0g0kqyxmlzj27j27zd95cbh-gdk-pixbuf-2.42.11-dev/lib'),
          PosixPath('/nix/store/102nwsgpm6wrl9s4v29llpnykmdk60p5-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/c34jbj0qc7as4m7h3ixzwsd6z0swqqsw-libdeflate-1.20/lib'),
          PosixPath('/nix/store/whw9va6063xp2cjj389q335570rgf41n-libjpeg-turbo-3.0.2-dev/lib'),
          PosixPath('/nix/store/vmlv5y6ip459nwg0fzskdlxc2rcicd1f-libjpeg-turbo-3.0.2-bin/lib'),
          PosixPath('/nix/store/7jjynbxiaggd3i7fvx2lc93pcn1kxgz5-libjpeg-turbo-3.0.2/lib'),
          PosixPath('/nix/store/j93y8jkrqjy18njpnszvsk792hn1vd89-xz-5.4.6-dev/lib'),
          PosixPath('/nix/store/3iiml9pwff4y6zsis1gp4apbry1h1wfr-xz-5.4.6-bin/lib'),
          PosixPath('/nix/store/n87dnp3cw99gssql0xk9yycrhrg50gir-xz-5.4.6/lib'),
          PosixPath('/nix/store/17b8fsdsjmw00kr5q9kzwglqf1phs2mf-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/hkl5vr7bmwvl4n5zvjy4ac1f2w5qp48w-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/65xpdnv08igm70cl47svc2wanmqf24pv-gdk-pixbuf-2.42.11/lib'),
          PosixPath('/nix/store/a2xf8sr12rcps2175198hhy5n2z3ifl1-gsettings-desktop-schemas-46.0/lib'),
          PosixPath('/nix/store/gfbxi4akc6s3j447nf97753r9h8gkgbq-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/4q90g1kxh2aajxkvvhhf9bmfqsc95whd-libICE-1.1.1/lib'),
          PosixPath('/nix/store/ihpa5vb1zyd9mdgc5vdp4djr80nz3zsq-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/cyq70lf7dvi3r5jj46m8hrli0dm932f6-libSM-1.2.4/lib'),
          PosixPath('/nix/store/rxz9aga7sx5x31f8pzki9iy953r4v0ir-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/hvklbbvhzzq70wjfqc7ac07wi5vk0k0y-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/509d3r5zldjdcxw1c2lpkxi8r0lpnlwy-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/ina960bag1rj6fw4splngxhy2rnymvfs-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/b9j0by1ra2vjzjy59cs3gh31wg5450w1-libXcursor-1.2.2-dev/lib'),
          PosixPath('/nix/store/3rg0k4sdlgnh58inxnahyg7c13mnx5pg-libXcursor-1.2.2/lib'),
          PosixPath('/nix/store/5wqywvqzrlwmd7mpz1j9ycpzx98ry4nw-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/l6lxmhsfmw5blxzaxc8jagi5w89hxjfa-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/3p448jb1qazdysqnz3axk6qxnrcdnrx9-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/6ai9w3b2kl2q87gqkh8zzbdrkxfmn7gr-libXi-1.8.1/lib'),
          PosixPath('/nix/store/xafmcgfn3agbclw4jrffi84j6f128spy-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/4rlwdx9876d4b0irgfim4dag5lk62vy8-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/7pksmb36lizqi1q4bq6gk19bjhvvsd90-pango-1.52.2-dev/lib'),
          PosixPath('/nix/store/f51jd8nl5kpzxyw069rxskp7qijpw6m9-harfbuzz-8.4.0-dev/lib'),
          PosixPath('/nix/store/xbk2n2k1xl2m2dv73pmfhddvxagx5pak-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/8d36mfhjrcbx6n6fy8ls1hx7kh9iv592-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/5akgrmias3v9armkciyhpc0fvgv0fd45-harfbuzz-8.4.0/lib'),
          PosixPath('/nix/store/nbmdmqc91jy2hxsmf148xzd5sh3fapm6-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/s66sadsm107d5a8pd4lmd5cnbzas3v79-libXft-2.3.8/lib'),
          PosixPath('/nix/store/w3r6vmmms1v866q6f0m4jpjziki4bxnw-pango-1.52.2-bin/lib'),
          PosixPath('/nix/store/w980c3j19aa60ypclmngwfd1ay61a7l8-pango-1.52.2/lib'),
          PosixPath('/nix/store/jcp3327wjc3cwx1r3dpgm4vgsbdfxjbj-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/n5plv6lv08bxshqq9ina34ckzklc7i81-libGL-1.7.0/lib'),
          PosixPath('/nix/store/wmm60qwckax108ffr8x1fm2xkzmm0vmh-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/bg053j26hlff91gm6vbas270m6d6d1cc-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/la9ax3jv86b69n6d5ybwqz3yggsl170x-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/jsdqzw2g14h1wk6x93bl551drcd5i9ha-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib'),
          PosixPath('/nix/store/7wwq0mj6z913vzlafw9xhz6jjyrin0l7-wayland-protocols-1.34/lib'),
          PosixPath('/nix/store/wdpan9bif01z3h9jfy3cj45i6pn4crkv-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/j9lxkmkgksddhxz8qhwfkan6jgg4f0dk-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/632rcl13s8fw3ywkynf5hzqz6gqr7999-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/lk5hqhiqq8ld8cy87v8a0sixrv1hp7xd-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/82rfcrmzk1j9g771b6j686npvy8rfyhp-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/65hk814mk3pkhq80dijkrc97kdjp4igg-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/hpjirfjbrqqmjy5c66dvwb1gw9gqbsib-cups-2.4.7/lib'),
          PosixPath('/nix/store/5vsqfbim3kvkhinmw0shv9a4ag2dwkd4-gtk+3-3.24.41/lib'),
          PosixPath('/nix/store/xfvfdwk9f0kdddzkw8kmfwah9k39zmag-librsvg-2.58.0-dev/lib'),
          PosixPath('/nix/store/kiw21a3r5dbr60x7f3hw4xxs4926380a-librsvg-2.58.0/lib'),
          PosixPath('/nix/store/8g7b1jkj5fpq1xcy5jgxfn9fxjwhxzvb-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/b9mcp2as85ckbh8v0821y7z06fixypqx-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wmknncrif06fqxa16hpdldhixk95nds0-strip.sh/lib'),
          PosixPath('/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/2vkh4388dshscjx942dqvgsl24hnkkq9-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/dc2nqv5d3qn9qaqcjmfg2a7hqmzpx4f6-libsecret-0.21.4-dev/lib'),
          PosixPath('/nix/store/wb53ix6vks2vrwcsdaripk6s8dfrr05b-libsecret-0.21.4/lib'),
          PosixPath('/nix/store/bdg27lxq1hphfv9kc6l6qmmv76xizf6w-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/f4hk1322a8zpcxzxkh6sy3yjqk14cjf4-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/akpsqskpyvj6ws4fl0bqyln31y1fr3ya-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/5kp4m04gy8z1ljsj74q2bwmvm5slg9xx-alsa-lib-1.2.11-dev/lib'),
          PosixPath('/nix/store/ry8s556mdvgxb06s32xff3pany9zdb9l-alsa-lib-1.2.11/lib'),
          PosixPath('/nix/store/qd6yil94gyzwdqqqy0lymgpb31ydfwgk-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/wxqi6xfskbbvfm1bv6ny84bbkxpsk7y8-mesa-24.0.5-dev/lib'),
          PosixPath('/nix/store/75dmscjicxb5idz9a9hzxa8cgj4lq3wc-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/6v6k2g45hrxazgbbw3zyv6pl89140v1y-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/qrv6z37vprzl8yiwl6m8yg58sk6h7zz5-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/agd9vlkzzk9fmf2anw5v4gz1xaz5widc-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/wp796lxp5xgxjygk1vd0m4xmwckv33h1-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/za1mfl34zimfzfxvlzk9ky51cidjbqh0-mesa-24.0.5/lib'),
          PosixPath('/nix/store/xqjy0djq9qxi9nsfvzihw92ijwmd5d5r-nss-3.90.2-dev/lib'),
          PosixPath('/nix/store/wq4jlcx1ybcr4v66n0448z02khjw61yz-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/jakqyci91409jj8d8ayxz2wfhhal6dvr-nspr-4.35/lib'),
          PosixPath('/nix/store/v6mnyhpkxcpvwgr2j04hbrknn019d4sy-nss-3.90.2/lib'),
          PosixPath('/nix/store/mjn6804vpfmyki49iw96q3ci8a7l0bns-systemd-255.4-dev/lib'),
          PosixPath('/nix/store/7kq9hvrhcy8g1v0jd07nr54279asg9vc-systemd-255.4/lib'),
          PosixPath('/nix/store/4jxhfa3cj8mwy2xlkpi2amaygjs73igr-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/agnzznph05n5534qlccd4bfs7l7r2ggd-libxkbfile-1.1.3/lib')],
 'paths': [PosixPath('/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/7kq9hvrhcy8g1v0jd07nr54279asg9vc-systemd-255.4/lib'),
                          PosixPath('/nix/store/0h70hgf12hzxpp3in5r2yq0lpwzp0a7a-fontconfig-2.15.0-lib/lib'),
                          PosixPath('/nix/store/79m5vs9b01l2hjaszq5w8gx0xkrzpa7a-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/wb53ix6vks2vrwcsdaripk6s8dfrr05b-libsecret-0.21.4/lib')]}
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/7kq9hvrhcy8g1v0jd07nr54279asg9vc-systemd-255.4/lib:/nix/store/0h70hgf12hzxpp3in5r2yq0lpwzp0a7a-fontconfig-2.15.0-lib/lib:/nix/store/79m5vs9b01l2hjaszq5w8gx0xkrzpa7a-libdbusmenu-glib-16.04.0/lib:/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib:/nix/store/wb53ix6vks2vrwcsdaripk6s8dfrr05b-libsecret-0.21.4/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/7kq9hvrhcy8g1v0jd07nr54279asg9vc-systemd-255.4/lib:/nix/store/0h70hgf12hzxpp3in5r2yq0lpwzp0a7a-fontconfig-2.15.0-lib/lib:/nix/store/79m5vs9b01l2hjaszq5w8gx0xkrzpa7a-libdbusmenu-glib-16.04.0/lib:/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib:/nix/store/wb53ix6vks2vrwcsdaripk6s8dfrr05b-libsecret-0.21.4/lib
setting interpreter of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/code
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/code
    libffmpeg.so -> found: /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/3xsbahrqqc4fc3gknmjj9j9687n4hiz0-glib-2.80.0/lib
    libglib-2.0.so.0 -> found: /nix/store/3xsbahrqqc4fc3gknmjj9j9687n4hiz0-glib-2.80.0/lib
    libgio-2.0.so.0 -> found: /nix/store/3xsbahrqqc4fc3gknmjj9j9687n4hiz0-glib-2.80.0/lib
    libnss3.so -> found: /nix/store/v6mnyhpkxcpvwgr2j04hbrknn019d4sy-nss-3.90.2/lib
    libnssutil3.so -> found: /nix/store/v6mnyhpkxcpvwgr2j04hbrknn019d4sy-nss-3.90.2/lib
    libsmime3.so -> found: /nix/store/v6mnyhpkxcpvwgr2j04hbrknn019d4sy-nss-3.90.2/lib
    libnspr4.so -> found: /nix/store/jakqyci91409jj8d8ayxz2wfhhal6dvr-nspr-4.35/lib
    libdbus-1.so.3 -> found: /nix/store/asgpvq2q0fl49w1c65fggpzqkkiw0ch3-dbus-1.14.10-lib/lib
    libatk-1.0.so.0 -> found: /nix/store/xbjbk4vhnh1kszacnm19pwr9vrncqjay-at-spi2-core-2.52.0/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/xbjbk4vhnh1kszacnm19pwr9vrncqjay-at-spi2-core-2.52.0/lib
    libdrm.so.2 -> found: /nix/store/wp796lxp5xgxjygk1vd0m4xmwckv33h1-libdrm-2.4.120/lib
    libgtk-3.so.0 -> found: /nix/store/5vsqfbim3kvkhinmw0shv9a4ag2dwkd4-gtk+3-3.24.41/lib
    libpango-1.0.so.0 -> found: /nix/store/w980c3j19aa60ypclmngwfd1ay61a7l8-pango-1.52.2/lib
    libcairo.so.2 -> found: /nix/store/jg5hs0003bck4xbfba7w5bli9q4lkhb5-cairo-1.18.0/lib
    libX11.so.6 -> found: /nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9/lib
    libXcomposite.so.1 -> found: /nix/store/ina960bag1rj6fw4splngxhy2rnymvfs-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/l6lxmhsfmw5blxzaxc8jagi5w89hxjfa-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/4a27gp9n2l14p5wa7w3dwzihyz5dlydb-libXext-1.3.6/lib
    libXfixes.so.3 -> found: /nix/store/509d3r5zldjdcxw1c2lpkxi8r0lpnlwy-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/4rlwdx9876d4b0irgfim4dag5lk62vy8-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/za1mfl34zimfzfxvlzk9ky51cidjbqh0-mesa-24.0.5/lib
    libexpat.so.1 -> found: /nix/store/fnpnm49r786myrw4451waqrp471rz831-expat-2.6.2/lib
    libxcb.so.1 -> found: /nix/store/0qypm1by15j6mq7zfszcwqzwry63a45k-libxcb-1.17.0/lib
    libxkbcommon.so.0 -> found: /nix/store/6wrlfjwx23kd535z192lk4h70k8ws6c5-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/ry8s556mdvgxb06s32xff3pany9zdb9l-alsa-lib-1.2.11/lib
    libatspi.so.0 -> found: /nix/store/xbjbk4vhnh1kszacnm19pwr9vrncqjay-at-spi2-core-2.52.0/lib
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/7kq9hvrhcy8g1v0jd07nr54279asg9vc-systemd-255.4/lib:/nix/store/0h70hgf12hzxpp3in5r2yq0lpwzp0a7a-fontconfig-2.15.0-lib/lib:/nix/store/79m5vs9b01l2hjaszq5w8gx0xkrzpa7a-libdbusmenu-glib-16.04.0/lib:/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib:/nix/store/wb53ix6vks2vrwcsdaripk6s8dfrr05b-libsecret-0.21.4/lib:/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode:/nix/store/3xsbahrqqc4fc3gknmjj9j9687n4hiz0-glib-2.80.0/lib:/nix/store/v6mnyhpkxcpvwgr2j04hbrknn019d4sy-nss-3.90.2/lib:/nix/store/jakqyci91409jj8d8ayxz2wfhhal6dvr-nspr-4.35/lib:/nix/store/asgpvq2q0fl49w1c65fggpzqkkiw0ch3-dbus-1.14.10-lib/lib:/nix/store/xbjbk4vhnh1kszacnm19pwr9vrncqjay-at-spi2-core-2.52.0/lib:/nix/store/wp796lxp5xgxjygk1vd0m4xmwckv33h1-libdrm-2.4.120/lib:/nix/store/5vsqfbim3kvkhinmw0shv9a4ag2dwkd4-gtk+3-3.24.41/lib:/nix/store/w980c3j19aa60ypclmngwfd1ay61a7l8-pango-1.52.2/lib:/nix/store/jg5hs0003bck4xbfba7w5bli9q4lkhb5-cairo-1.18.0/lib:/nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9/lib:/nix/store/ina960bag1rj6fw4splngxhy2rnymvfs-libXcomposite-0.4.6/lib:/nix/store/l6lxmhsfmw5blxzaxc8jagi5w89hxjfa-libXdamage-1.1.6/lib:/nix/store/4a27gp9n2l14p5wa7w3dwzihyz5dlydb-libXext-1.3.6/lib:/nix/store/509d3r5zldjdcxw1c2lpkxi8r0lpnlwy-libXfixes-6.0.1/lib:/nix/store/4rlwdx9876d4b0irgfim4dag5lk62vy8-libXrandr-1.5.4/lib:/nix/store/za1mfl34zimfzfxvlzk9ky51cidjbqh0-mesa-24.0.5/lib:/nix/store/fnpnm49r786myrw4451waqrp471rz831-expat-2.6.2/lib:/nix/store/0qypm1by15j6mq7zfszcwqzwry63a45k-libxcb-1.17.0/lib:/nix/store/6wrlfjwx23kd535z192lk4h70k8ws6c5-libxkbcommon-1.5.0/lib:/nix/store/ry8s556mdvgxb06s32xff3pany9zdb9l-alsa-lib-1.2.11/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9/lib
    libXext.so.6 -> found: /nix/store/4a27gp9n2l14p5wa7w3dwzihyz5dlydb-libXext-1.3.6/lib
    libxcb.so.1 -> found: /nix/store/0qypm1by15j6mq7zfszcwqzwry63a45k-libxcb-1.17.0/lib
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9/lib:/nix/store/4a27gp9n2l14p5wa7w3dwzihyz5dlydb-libXext-1.3.6/lib:/nix/store/0qypm1by15j6mq7zfszcwqzwry63a45k-libxcb-1.17.0/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/nw1bnjadmzk9hnd4nbvxmqlh074vr16j-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/7kq9hvrhcy8g1v0jd07nr54279asg9vc-systemd-255.4/lib:/nix/store/0h70hgf12hzxpp3in5r2yq0lpwzp0a7a-fontconfig-2.15.0-lib/lib:/nix/store/79m5vs9b01l2hjaszq5w8gx0xkrzpa7a-libdbusmenu-glib-16.04.0/lib:/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib:/nix/store/wb53ix6vks2vrwcsdaripk6s8dfrr05b-libsecret-0.21.4/lib:/nix/store/nw1bnjadmzk9hnd4nbvxmqlh074vr16j-zlib-1.3.1/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/nw1bnjadmzk9hnd4nbvxmqlh074vr16j-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/p3ffjixpnfgkqh20nsrc13vrj3yfi0nj-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/7kq9hvrhcy8g1v0jd07nr54279asg9vc-systemd-255.4/lib:/nix/store/0h70hgf12hzxpp3in5r2yq0lpwzp0a7a-fontconfig-2.15.0-lib/lib:/nix/store/79m5vs9b01l2hjaszq5w8gx0xkrzpa7a-libdbusmenu-glib-16.04.0/lib:/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib:/nix/store/wb53ix6vks2vrwcsdaripk6s8dfrr05b-libsecret-0.21.4/lib:/nix/store/nw1bnjadmzk9hnd4nbvxmqlh074vr16j-zlib-1.3.1/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib:/nix/store/p3ffjixpnfgkqh20nsrc13vrj3yfi0nj-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9/lib
    libxkbfile.so.1 -> found: /nix/store/agnzznph05n5534qlccd4bfs7l7r2ggd-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9/lib:/nix/store/agnzznph05n5534qlccd4bfs7l7r2ggd-libxkbfile-1.1.3/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/5gckmydg2v3dlgcz81l98d62zlbvzr67-libkrb5-1.21.2/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/nw1bnjadmzk9hnd4nbvxmqlh074vr16j-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/p3ffjixpnfgkqh20nsrc13vrj3yfi0nj-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/7kq9hvrhcy8g1v0jd07nr54279asg9vc-systemd-255.4/lib:/nix/store/0h70hgf12hzxpp3in5r2yq0lpwzp0a7a-fontconfig-2.15.0-lib/lib:/nix/store/79m5vs9b01l2hjaszq5w8gx0xkrzpa7a-libdbusmenu-glib-16.04.0/lib:/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib:/nix/store/wb53ix6vks2vrwcsdaripk6s8dfrr05b-libsecret-0.21.4/lib:/nix/store/nw1bnjadmzk9hnd4nbvxmqlh074vr16j-zlib-1.3.1/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib:/nix/store/p3ffjixpnfgkqh20nsrc13vrj3yfi0nj-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9/lib
    libxkbfile.so.1 -> found: /nix/store/agnzznph05n5534qlccd4bfs7l7r2ggd-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/lj440816z554v8d5l6ih1p2cnzlyihww-libX11-1.8.9/lib:/nix/store/agnzznph05n5534qlccd4bfs7l7r2ggd-libxkbfile-1.1.3/lib:/nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/k927dryij6k8ga8slxs39pjdsmsny8c8-gcc-13.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/b72gm0zzsg38w8d7hv3vvahkrrqa21y0-vscode-1.89.1
```
