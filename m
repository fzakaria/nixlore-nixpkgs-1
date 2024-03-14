From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.87.1 -> 1.87.2
Date: Thu, 14 Mar 2024 00:19:55 +0000
Message-ID: <295738.c1996174285@nixpkgs.nixlore.dev>
In-Reply-To: <295738@nixpkgs.nixlore.dev>
References: <295738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295738#issuecomment-1996174285
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/bxv6dma9nidp5vg12jzp29i1ypja1fab-code.desktop.drv
  /nix/store/hapbzi5ayhzamb2ck6wxa8d2rdk30a3q-VSCode_1.87.2_linux-x64.tar.gz.drv
  /nix/store/lz1dnj4bg5r9nq1d14rzh4vqbcr6kgl8-code-url-handler.desktop.drv
  /nix/store/7x73k0mnhcr8ccb7kqp7q4kwi10qighs-vscode-1.87.2.drv
these 210 paths will be fetched (103.28 MiB download, 571.36 MiB unpacked):
  /nix/store/1mgf7ypkji82ap9cm65h17mfqslrjr19-alsa-lib-1.2.11
  /nix/store/w48w6wvbiw5f6xyrk0w8ipwznck5c168-alsa-lib-1.2.11-dev
  /nix/store/w8fzf3278k5pj713ngiqhpvr9fwy5dg2-alsa-topology-conf-1.2.5.1
  /nix/store/fpmzxb350al3wqmi4yi03xp473cmjknf-alsa-ucm-conf-1.2.11
  /nix/store/kqdqk2qlg50wvq84z7ijrwg6s49qyddd-at-spi2-core-2.50.0
  /nix/store/rhzfjivm61d5ki91kbfy4gsz8dgmizqs-at-spi2-core-2.50.0-dev
  /nix/store/3605c2dsj7ig1mr6h003z3284vyy4cjg-audit-3.1.2
  /nix/store/9gn6g5js4lbdahl8yvm677q1z4r96igc-auto-patchelf-hook
  /nix/store/10lhfw8w1h3gp870ld66jfk4kdf9wa54-avahi-0.8
  /nix/store/33lkg8ms0knda3brddb88lp3ps1gkn60-binutils-wrapper-2.41
  /nix/store/9z0n58nhljrqy82j96lkhl591bn7p6gz-bzip2-1.0.8-dev
  /nix/store/jshybw9vhr5hj4mxm4cwpj202cv77nir-cairo-1.18.0
  /nix/store/f5c1vn84b2sp05bxxnglqly6604dzlxv-cairo-1.18.0-dev
  /nix/store/m6qzi6w9m8gd824klpy27rbif085v9ym-cracklib-2.9.11
  /nix/store/xg60k053c0smfgbgrp82va6y758h99fb-cryptsetup-2.7.0
  /nix/store/d9cs0hr7cj30ig05z5ab8471mbans0ij-cups-2.4.7
  /nix/store/cr9dm3j8l53v7mixbrp5q8dcdla4jcic-cups-2.4.7-dev
  /nix/store/f57hcd16pfg7mpri5dhqb7jymp20k4l9-cups-2.4.7-lib
  /nix/store/p3gdv2c4ln5zbwm9za0mkars63kswnw0-curl-8.6.0
  /nix/store/g3zzfj6vfwp5l88hgpwbyf18v96dm992-curl-8.6.0-bin
  /nix/store/l133pjp4vv9nfhrjmw6rd4zjamlmwcj0-curl-8.6.0-dev
  /nix/store/0jjjfmgki2wrjscjzz24yyg7kp354gsl-curl-8.6.0-man
  /nix/store/549cl5qnf3k86db17g46f0jvn7s8anki-db-4.8.30
  /nix/store/8xanhmwi20ikas8mf0map1kjza0g78i0-dbus-1.14.10
  /nix/store/i5yfzfynjcgb13f9gsjlyxdhrp1zsyry-dbus-1.14.10-dev
  /nix/store/zib0hyjk6fvkrf00mizj809qdpldbvch-dbus-1.14.10-lib
  /nix/store/jhgjwzsjhf17x28m7q8kl0q3mg8m3a1m-dconf-0.40.0-lib
  /nix/store/8f3z1q9hcqg07771iwhvr9s0nd3d8kgg-dejavu-fonts-minimal-2.37
  /nix/store/s5a1zgli1inw2jzhm52d5k8lhfqr7ajm-desktop-file-utils-0.27
  /nix/store/4zdzik0m1wgq9yxad32k68lggdxlxwyg-die-hook
  /nix/store/b60b7v2g3514ykxnq81n95cc413x62m4-dns-root-data-2023-11-27
  /nix/store/q5psdmbpbijxl0x5hwsmv4xj9dkmzb7y-electron-asar-3.2.4
  /nix/store/3frbd0spychry5hg7jfajaiga271nwk1-elfutils-0.190
  /nix/store/wf3gziam9jd8y6iy9a38a6pqkp440zyp-expand-response-params
  /nix/store/q5m5y8r66wjdqr6fyjw35lmb9xaxkyiz-expat-2.6.0-dev
  /nix/store/5hy58304pq1yks5q1795rxi1qlm1njy0-fontconfig-2.15.0
  /nix/store/ygd46gl1aq9myp1mjj0dxa509lfswqvg-fontconfig-2.15.0-bin
  /nix/store/6k6ky7n32b3rs7iv5l7pdya2zqj75sm6-fontconfig-2.15.0-dev
  /nix/store/8a58z28s3vih5ahq3m8bkwmapblkqsq2-fontconfig-2.15.0-lib
  /nix/store/m9d7vyar3sq1gvf24v10bddl05zy9hlr-freetype-2.13.2
  /nix/store/f7aic8nbqyqfyy99hybycb8rd9b6ri0l-freetype-2.13.2-dev
  /nix/store/6alnnw3y006ap7c85jnfz8qjd4m4cc41-fribidi-1.0.13
  /nix/store/59v66wmydvlzqrz4np3jiifj14zbmmzy-fribidi-1.0.13-dev
  /nix/store/zqyf3h0c2kxkncw77nckgcs94k0jl6z1-gdk-pixbuf-2.42.10
  /nix/store/a45ri2jgzpv6q36va2y6wq471y88hpnl-gdk-pixbuf-2.42.10-dev
  /nix/store/k1qjs35nw1lbssg1l1xpmh0082hy7wl4-glib-2.78.4
  /nix/store/25k31gp9q0479awkb5z8qjl88j96pk75-glib-2.78.4-bin
  /nix/store/s0nl17v1827bl7qyjgkkar90c2a40ykb-glib-2.78.4-dev
  /nix/store/bijjhvx3wgz22cz0c6fx5g138d1zn89v-glibc-iconv-2.38
  /nix/store/wx2ngazi4zyx1gi55kz3p9q8y6497fsk-gmp-with-cxx-6.3.0
  /nix/store/wdc7b5hqflh0rs4qcjz13sg9k70mk5fy-gmp-with-cxx-6.3.0-dev
  /nix/store/93wrpkrj0kvq5fiighn0v04lrw86axs3-gnupg-2.4.4
  /nix/store/wzml00zhd1l7l681496n82chjwzizzsd-gnutls-3.8.3
  /nix/store/c96ac5fa0dc0l426npqb79cizblak0wc-gobject-introspection-1.78.1
  /nix/store/nawxa7zkkcxyf974aaqisixs23hqpcwc-graphite2-1.3.14
  /nix/store/xg93byc403rz5x8lv026qfb6qz98z1pz-graphite2-1.3.14-dev
  /nix/store/mjv2kamwh48kalvb8vxfz08msmz2lr1g-gsettings-desktop-schemas-45.0
  /nix/store/szlpn627gzzb6hsasl6dgg1fbp8nj0q0-gtk+3-3.24.41
  /nix/store/irw5pza27z2hz0q5l0kr3r6a2a42hvhy-gtk+3-3.24.41-dev
  /nix/store/nbywcw6qlsdandsg6gq9409fgqi9f4i9-harfbuzz-8.3.0
  /nix/store/in98whpckwjklxnkr2ymg6c13nskxnz5-harfbuzz-8.3.0-dev
  /nix/store/plvsdh2b7v2axccscfmvybyhg9pxc51l-hwdata-0.379
  /nix/store/10s1h9yhrlhafq620s6j3zr0jgsayykk-icu4c-73.2
  /nix/store/d2d0cma89lhh1cms3vqvkjvzhqgyfqns-icu4c-73.2-dev
  /nix/store/vfwafsgxx4w67yf6whfcap9qp6fwnm08-iptables-1.8.10
  /nix/store/gll3m2mh580yhqmhjsxxkzw5d7gs6671-iso-codes-4.16.0
  /nix/store/ss8df81n24p1fxknjq82hg1z2hmz68q9-json-c-0.17
  /nix/store/lkqb2bbyakgm18v9cpn1m8ny46qbzkxc-json-glib-1.8.0
  /nix/store/9smgrpq2rmc5rzd49x07p182c8259ccb-libGL-1.7.0
  /nix/store/lrzk70w2f2m9zkdbyzz5rnr503pl3gkq-libGL-1.7.0-dev
  /nix/store/v9mai9p8imw32pyg7c7h03nami6zpix9-libICE-1.1.1
  /nix/store/sjw0wf7bg6581ghchpcppgr718mx3m97-libICE-1.1.1-dev
  /nix/store/214y6y1q1zsgqzm5p5hx3dvq1qsk2v8f-libSM-1.2.4
  /nix/store/ad1acg3yra9z6w7sx8dp4b3dzafl4pqy-libSM-1.2.4-dev
  /nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7
  /nix/store/853h1w10rfpvhky02l8a2z07z21sqbhx-libX11-1.8.7-dev
  /nix/store/v3kwq55jsvh8r4zj6jj7c5n7cds0djgb-libXScrnSaver-1.2.4
  /nix/store/krr43c2nzjqm2ghd2ann22288qq9j3kn-libXau-1.0.11
  /nix/store/7wf2acwnf0i67rpj60acfvw63n2xf3m7-libXau-1.0.11-dev
  /nix/store/r5lxqx8rhayphb9bmdyga1n1cpapmcv0-libXcomposite-0.4.6
  /nix/store/z16ka3i15rasf5lkbg1zj1bf80033qp8-libXcomposite-0.4.6-dev
  /nix/store/8v89lvkybzdgiwya8vznc26lwd40b50a-libXcursor-1.2.1
  /nix/store/v5r9ljlpd0ylp47kpa7vjwp8i50g5d0k-libXcursor-1.2.1-dev
  /nix/store/g53400400ya4jj4fmldqkkml9s7p74ld-libXdamage-1.1.6
  /nix/store/fdzybbvq6wisb9ncxdidjks9f7xrx9r0-libXdamage-1.1.6-dev
  /nix/store/4fic3gvyy0xpj18kx5nracq8lx072q1f-libXdmcp-1.1.4
  /nix/store/ndrbwvfh7mqi7q84mmxblxjikb3v731x-libXext-1.3.6
  /nix/store/wkp6k5xn8nqwpaqz8yv80s444wmsn87m-libXext-1.3.6-dev
  /nix/store/69z583aq6drx9wrs4l26j07n431d0s52-libXfixes-6.0.1
  /nix/store/i1cignzhmgvixyivkqjggcmpffkcpiy9-libXfixes-6.0.1-dev
  /nix/store/6ycxkxi63hc7nhq5glyssi1mnaj9mbs9-libXft-2.3.8
  /nix/store/nbhivmwx9hr1n6dqqmkzs8bhs7h9ca8f-libXft-2.3.8-dev
  /nix/store/w3dpqajbk6y7q42j27gdnb1vp8szbp98-libXi-1.8.1
  /nix/store/gpm8ijwpwf62y3w3az7hzqhd26r9x1s9-libXi-1.8.1-dev
  /nix/store/x9f4vzh4aw43bhhjd180s8qhsyyh8ix1-libXinerama-1.1.5
  /nix/store/lhsjshn7s7liv47kccrz0v3shslj4xsa-libXinerama-1.1.5-dev
  /nix/store/gay3l80n8v764d52dk3zc4lrlsj8xdbw-libXrandr-1.5.4
  /nix/store/cxlaswfld0h1ghd7fmvw5amqihy5r5nm-libXrandr-1.5.4-dev
  /nix/store/za18w76wc4rzrxzdd3qmv8n10n5pvfrx-libXrender-0.9.11
  /nix/store/favi000jgd7qwcb050diz1hbxm4qnksk-libXrender-0.9.11-dev
  /nix/store/12hkmh6bvymbxrj6zd3mm1znjzgsz7jx-libXtst-1.2.4
  /nix/store/yjrvjrqnx5dn0agimf6g98rw7pvwxyic-libXxf86vm-1.1.5
  /nix/store/p842y8113w9x4126cj697h3iav8lfsbb-libXxf86vm-1.1.5-dev
  /nix/store/kwyyq4wz90h6ayj5m15z4gs0myybvnay-libapparmor-3.1.7
  /nix/store/42a295lkj4s9d6i45h87ha37jbd3jxds-libargon2-20190702
  /nix/store/vm21zm72ll356ib2kfc1qd21cj7pwd39-libassuan-2.5.6
  /nix/store/s2wddfwy3bdlh3znra60g27c5ky0zf4q-libbpf-1.3.0
  /nix/store/a5vx6z9ik0h0kjsba15fcni3ch8qxlnr-libcbor-0.11.0
  /nix/store/12r4yka7q96h9kjk5slkpv4ps3rl5kkz-libdaemon-0.14
  /nix/store/xf6zwh0gxk4m035bmsl8jglsim6isdcw-libdatrie-2019-12-20-lib
  /nix/store/q30cprlfhac23hwjb91a0zgjbqanlj16-libdbusmenu-glib-16.04.0
  /nix/store/png72x9x50fdsmh6171g2yvyw7gx6aah-libdeflate-1.19
  /nix/store/pda887ll2x0fv5hsshq993lz35qibyjm-libdrm-2.4.120
  /nix/store/76k0vmc163q1101g5nk34y868pv38sk0-libdrm-2.4.120-bin
  /nix/store/gqs8w1zm07z1nzwsikc31qkc854556bg-libdrm-2.4.120-dev
  /nix/store/vnq7bpz6xda57ma04n6fvp2rlcss3mw8-libelf-0.8.13
  /nix/store/p9yw8s68668jn5sn7djbbaj8nj63hpcn-libepoxy-1.5.10
  /nix/store/0bvk5s2rd9xd0h9a1pamq1vg9bmyxz1i-libevent-2.1.12
  /nix/store/ima29g4x0k4c2h9s77cxp69dppnaphys-libffi-3.4.6-dev
  /nix/store/pvbw1d7rygfawsblm5i5awrpap0sl8ci-libfido2-1.14.0
  /nix/store/bd04pp5pxh14l0cws21pxszvaaqn4w61-libgcrypt-1.10.3
  /nix/store/lhini9076xf583b975fdd4wdy9kd8zdi-libglvnd-1.7.0
  /nix/store/4699rjqnr08dccf3mr15yqzb9zana7gz-libglvnd-1.7.0-dev
  /nix/store/l96j9k3rw4zaryah455kfy3s6qn81h30-libgpg-error-1.47
  /nix/store/x82408glkvn1wi6c4r1vnbbg7hdpda9f-libjpeg-turbo-3.0.2
  /nix/store/452kclnm3kx8291rhx47bmmgz83pmaa2-libjpeg-turbo-3.0.2-bin
  /nix/store/knaa3vbkq5h10mngki8wz6b6ynjqhrf8-libjpeg-turbo-3.0.2-dev
  /nix/store/vi62v5gwam6vlkrc8dncfp91byad6vc3-libkrb5-1.21.2
  /nix/store/mwxncvqhyjhf5b840q05hrkyyv2k820h-libkrb5-1.21.2-dev
  /nix/store/by1hyyah04pn8v80gfsq7bizfds8p10n-libmicrohttpd-0.9.77
  /nix/store/4a782x9jbnkf1gq4m234fsr7nx69x43b-libmnl-1.0.5
  /nix/store/3ydjscy1hkkpb05qn8bq90mfq56dlh0q-libnetfilter_conntrack-1.0.9
  /nix/store/v79y2faf57dl8haqbsay7wv11kr9wnrf-libnfnetlink-1.0.2
  /nix/store/v49ff2024swvzdb4smjl55gsxqmzw3sp-libnftnl-1.2.6
  /nix/store/r2yzh75dzdfq3gfgywnhmajw7cgn5m09-libnl-3.8.0
  /nix/store/haccj5fghgzlpwk1zyfnn63px1lpir7l-libpaper-1.1.29
  /nix/store/jmy8wk1ibcmilzk7kf7hsb8a0r0rwbp1-libpcap-1.10.4
  /nix/store/hfgm7kzdc300lr407clfi04kv9nihvwg-libpciaccess-0.18
  /nix/store/35csnji8g9b1b2py3p5vyhz47xcpwajw-libpng-apng-1.6.40
  /nix/store/c06hwf0rvqd8kj6rsqm9mbnd2gr9hchi-libpng-apng-1.6.40-dev
  /nix/store/9gxggng6qfbnkifb5pzfjhy2r34ll0ji-libpwquality-1.4.5-lib
  /nix/store/404i096044cxkas8digqfxcqk8mwm0my-librsvg-2.57.1
  /nix/store/cd05zr88qdqsyjac936pnh7ykkb2vg0h-librsvg-2.57.1-dev
  /nix/store/x8lgc5zis4smwv6j2fpcaryh3mpmb7ki-libsecret-0.21.4
  /nix/store/js7fpz2z8fdissy2v7mn7121vyyfvjn4-libsecret-0.21.4-dev
  /nix/store/ji16i33i49xn07g9mgpzpkb04xjfxgx5-libselinux-3.6
  /nix/store/8xqryala8mdyy23pd131693fi7qjvv7a-libsoup-2.74.3
  /nix/store/ql12xms9a8mrv9x75i3dia8mhp4m9bja-libsoup-3.4.4
  /nix/store/n1frnb6idvpmvjgmym3rny50crqpl45v-libssh2-1.11.0
  /nix/store/67s60ajw9wcplcmkbdvx1nn1xpcjqs56-libssh2-1.11.0-dev
  /nix/store/c3rnjmaiyvgalvdsql0la68kdps6li6b-libtasn1-4.19.0
  /nix/store/n0lf7l7mc6ck88qj3rdl1g2grzadqg3n-libthai-0.1.29
  /nix/store/8c5ii162isihpnai85b3ymln2kld8m2w-libtiff-4.6.0
  /nix/store/3chj43ny8i6n7ca228zgjva2xli346rz-libtiff-4.6.0-bin
  /nix/store/kc2syl07lns1575d58nkza7ydc7x3iss-libtiff-4.6.0-dev
  /nix/store/ix31l1v9xdxhgg6afv6nb3hq2y4k31nv-libusb-1.0.27
  /nix/store/vbdw07002zjkkzhw9rnbl140wli8z2kf-libuv-1.48.0
  /nix/store/1jx878q4rzgnjzyiakvaa708np9h8w21-libuv-1.48.0-dev
  /nix/store/8lcswha0vn2hcqzl2cr6gpjww59sspy3-libxcb-1.16
  /nix/store/bf5qvlymffw4h2sdrsma9v5wjn5xfj21-libxcb-1.16-dev
  /nix/store/nvjylhp4ihsw1njffcmfna7gqmkrs6si-libxkbcommon-1.5.0
  /nix/store/6nsvqyvmprzsk361fmhfijx1cq2l0lqc-libxkbfile-1.1.3
  /nix/store/mrigw9p0yf26pgqa4idmmi12pnixq48n-libxkbfile-1.1.3-dev
  /nix/store/kdmzz4fwd0qmy1m46s9692a8z45zqbwb-libxshmfence-1.3.2
  /nix/store/v3c44m2p0rqjmn2xjkv3p6wc17fwgs6n-libxshmfence-1.3.2-dev
  /nix/store/fz45xyr4rs8w6n0v6v2qiwvlh4p5j451-linux-pam-1.6.0
  /nix/store/ngkh867nh4k33idi6pj3l56g3fc4fq4s-lvm2-2.03.23-lib
  /nix/store/0g7fmf187mbjdjrwlyqhhd2gj4kxa2c1-make-shell-wrapper-hook
  /nix/store/6p3mq3fwzhm1z3ppzyc2p31dlq1gmcx5-mesa-24.0.2
  /nix/store/9g646f45v42lwz256pv07awb5qzpv8ic-mesa-24.0.2-dev
  /nix/store/9wjbba6dai96vhnngmb603qavmwgvh40-mirrors-list
  /nix/store/1gfr3azw5r0i89nxpn5qfg93fqlzmicj-nettle-3.9.1
  /nix/store/0f86ydp3hck1n3m9jfn255d1zgxjmf3j-nghttp2-1.59.0
  /nix/store/kvwj1k81mx26spj14sljb0il77hxx3ih-nghttp2-1.59.0-dev
  /nix/store/q3vpaingbykdb7dfkil7x2sr1zmv2ffs-nghttp2-1.59.0-lib
  /nix/store/rxpjn1vzbpv0a2i5lx887wka8054gpwj-nodejs-20.11.1
  /nix/store/nqix710npg5xn18wvgq63vll2nk8bw5c-npth-1.6
  /nix/store/80vb5dj2qz357km9vdqq86w5s8ym4b70-nspr-4.35
  /nix/store/m1rnlj5mmlivn26z7ry0kpvbm94af9rg-nspr-4.35-dev
  /nix/store/8m42dsq64049bg0siah9l3d0yck8wjga-nss-3.90.2
  /nix/store/ix7fnhidc7dz8laphxbgvi4i3prnsdhn-nss-3.90.2-dev
  /nix/store/xgxyhinpf2r4lcpgl9x9z8cd9a3py3v7-openssl-3.0.13
  /nix/store/7mp858lhwb8rdxh2l3b4k8wqrsfjwvw7-openssl-3.0.13-bin
  /nix/store/hyf55qjw07ni62wy8lwfh9adkl86lynp-openssl-3.0.13-dev
  /nix/store/82wig0gffsvlkjzf00skaww1d6njcaba-p11-kit-0.25.3
  /nix/store/j5hcs8n9syqdir2nfqddgmm3c4wqmw8k-pango-1.51.0
  /nix/store/xazvdhbr5vsr26bq1324r49wsldgllac-pango-1.51.0-bin
  /nix/store/vwj6xmaiqi5mg4mj354xl2s46cj50mpg-pango-1.51.0-dev
  /nix/store/vppfwzsqpg475b0g3q8349p8cpibi7ah-pcsclite-2.0.1-lib
  /nix/store/w03ab2dds66rq9avc6hy573xy4b9kify-pixman-0.43.2
  /nix/store/9zgx867sy62bb7w10h21wf2588ndf0my-python3-3.11.8-env
  /nix/store/dzjhqkf0fx8fh0ix05m3839rm4a4p1cv-python3.11-pyelftools-0.30
  /nix/store/1g4vx89fja8r42ar44gd8ckjdlgs2pdh-qrencode-4.1.1
  /nix/store/qr39lvx89kggflr3x8dgbd18mnyfzyfn-ripgrep-14.1.0
  /nix/store/xkfydcadh2g4grm4jqrkag8wwzz50jp3-shared-mime-info-2.4
  /nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2
  /nix/store/l4qxhnsajycm1487vj1w77vrkfzmhwhm-systemd-255.2-dev
  /nix/store/aqic0pnqxjsnx6nalrj58244ia50qzgc-systemd-minimal-libs-255.2
  /nix/store/7zk397bibwy2m1y8vdq6xx6zq7mis4m2-tpm2-tss-4.0.1
  /nix/store/zvalm8zi3cwy2rwzhffpssdxdlqkzsg2-tracker-3.6.0
  /nix/store/ny9slccs59l65m6khs4qr2ia6rj77jr0-unbound-1.19.1-lib
  /nix/store/zd0lbbpbh0yapf4ilc7hzdvx87gl746r-unzip-6.0
  /nix/store/aw46mj49gr2x97hljgsg9wfizgf9l8is-wayland-1.22.0
  /nix/store/nw37g1h8glhh67320hdy8i5bb5v0k4fn-wayland-1.22.0-bin
  /nix/store/qljvpa4lhj2qsnfsdwbai99lqjs81bqs-wayland-1.22.0-dev
  /nix/store/92ivwc68bw187zd4kxk5zrzgg0hmr9cz-wayland-protocols-1.33
  /nix/store/f2hxxkb92lgggkyrg8yyc803g7hc19z2-wrap-gapps-hook
  /nix/store/qli5wqnl6p5kzisxya1qqqsh1y134wsq-xkeyboard-config-2.41
  /nix/store/5zv2bbd3y7s08qcnj6j7w39i26gqjg9b-xorgproto-2023.2
  /nix/store/mrzy62sslyjsw92g2lm4zk7jym0mdv97-xz-5.6.0-dev
copying path '/nix/store/8f3z1q9hcqg07771iwhvr9s0nd3d8kgg-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/5zv2bbd3y7s08qcnj6j7w39i26gqjg9b-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/w8fzf3278k5pj713ngiqhpvr9fwy5dg2-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fpmzxb350al3wqmi4yi03xp473cmjknf-alsa-ucm-conf-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/3605c2dsj7ig1mr6h003z3284vyy4cjg-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4zdzik0m1wgq9yxad32k68lggdxlxwyg-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/mjv2kamwh48kalvb8vxfz08msmz2lr1g-gsettings-desktop-schemas-45.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qr39lvx89kggflr3x8dgbd18mnyfzyfn-ripgrep-14.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/92ivwc68bw187zd4kxk5zrzgg0hmr9cz-wayland-protocols-1.33' from 'https://cache.nixos.org'...
copying path '/nix/store/zd0lbbpbh0yapf4ilc7hzdvx87gl746r-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/aw46mj49gr2x97hljgsg9wfizgf9l8is-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/549cl5qnf3k86db17g46f0jvn7s8anki-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/b60b7v2g3514ykxnq81n95cc413x62m4-dns-root-data-2023-11-27' from 'https://cache.nixos.org'...
copying path '/nix/store/3frbd0spychry5hg7jfajaiga271nwk1-elfutils-0.190' from 'https://cache.nixos.org'...
copying path '/nix/store/wf3gziam9jd8y6iy9a38a6pqkp440zyp-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/gll3m2mh580yhqmhjsxxkzw5d7gs6671-iso-codes-4.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9z0n58nhljrqy82j96lkhl591bn7p6gz-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m6qzi6w9m8gd824klpy27rbif085v9ym-cracklib-2.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/0jjjfmgki2wrjscjzz24yyg7kp354gsl-curl-8.6.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/33lkg8ms0knda3brddb88lp3ps1gkn60-binutils-wrapper-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/q5m5y8r66wjdqr6fyjw35lmb9xaxkyiz-expat-2.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5hy58304pq1yks5q1795rxi1qlm1njy0-fontconfig-2.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6alnnw3y006ap7c85jnfz8qjd4m4cc41-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/wx2ngazi4zyx1gi55kz3p9q8y6497fsk-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bijjhvx3wgz22cz0c6fx5g138d1zn89v-glibc-iconv-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/nawxa7zkkcxyf974aaqisixs23hqpcwc-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/plvsdh2b7v2axccscfmvybyhg9pxc51l-hwdata-0.379' from 'https://cache.nixos.org'...
copying path '/nix/store/1mgf7ypkji82ap9cm65h17mfqslrjr19-alsa-lib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/10s1h9yhrlhafq620s6j3zr0jgsayykk-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ss8df81n24p1fxknjq82hg1z2hmz68q9-json-c-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/v9mai9p8imw32pyg7c7h03nami6zpix9-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/krr43c2nzjqm2ghd2ann22288qq9j3kn-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/4fic3gvyy0xpj18kx5nracq8lx072q1f-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/kwyyq4wz90h6ayj5m15z4gs0myybvnay-libapparmor-3.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/s2wddfwy3bdlh3znra60g27c5ky0zf4q-libbpf-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a5vx6z9ik0h0kjsba15fcni3ch8qxlnr-libcbor-0.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/42a295lkj4s9d6i45h87ha37jbd3jxds-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/sjw0wf7bg6581ghchpcppgr718mx3m97-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/59v66wmydvlzqrz4np3jiifj14zbmmzy-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/214y6y1q1zsgqzm5p5hx3dvq1qsk2v8f-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/xg93byc403rz5x8lv026qfb6qz98z1pz-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wdc7b5hqflh0rs4qcjz13sg9k70mk5fy-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/12r4yka7q96h9kjk5slkpv4ps3rl5kkz-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/w48w6wvbiw5f6xyrk0w8ipwznck5c168-alsa-lib-1.2.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xf6zwh0gxk4m035bmsl8jglsim6isdcw-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/png72x9x50fdsmh6171g2yvyw7gx6aah-libdeflate-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/7wf2acwnf0i67rpj60acfvw63n2xf3m7-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vnq7bpz6xda57ma04n6fvp2rlcss3mw8-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/0bvk5s2rd9xd0h9a1pamq1vg9bmyxz1i-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/ima29g4x0k4c2h9s77cxp69dppnaphys-libffi-3.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x82408glkvn1wi6c4r1vnbbg7hdpda9f-libjpeg-turbo-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/l96j9k3rw4zaryah455kfy3s6qn81h30-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/vi62v5gwam6vlkrc8dncfp91byad6vc3-libkrb5-1.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4a782x9jbnkf1gq4m234fsr7nx69x43b-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/v79y2faf57dl8haqbsay7wv11kr9wnrf-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/r2yzh75dzdfq3gfgywnhmajw7cgn5m09-libnl-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ad1acg3yra9z6w7sx8dp4b3dzafl4pqy-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hfgm7kzdc300lr407clfi04kv9nihvwg-libpciaccess-0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/haccj5fghgzlpwk1zyfnn63px1lpir7l-libpaper-1.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/ji16i33i49xn07g9mgpzpkb04xjfxgx5-libselinux-3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/35csnji8g9b1b2py3p5vyhz47xcpwajw-libpng-apng-1.6.40' from 'https://cache.nixos.org'...
copying path '/nix/store/c3rnjmaiyvgalvdsql0la68kdps6li6b-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v49ff2024swvzdb4smjl55gsxqmzw3sp-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/n0lf7l7mc6ck88qj3rdl1g2grzadqg3n-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/vbdw07002zjkkzhw9rnbl140wli8z2kf-libuv-1.48.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3ydjscy1hkkpb05qn8bq90mfq56dlh0q-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/8lcswha0vn2hcqzl2cr6gpjww59sspy3-libxcb-1.16' from 'https://cache.nixos.org'...
copying path '/nix/store/pda887ll2x0fv5hsshq993lz35qibyjm-libdrm-2.4.120' from 'https://cache.nixos.org'...
copying path '/nix/store/kdmzz4fwd0qmy1m46s9692a8z45zqbwb-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/m9d7vyar3sq1gvf24v10bddl05zy9hlr-freetype-2.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fz45xyr4rs8w6n0v6v2qiwvlh4p5j451-linux-pam-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0g7fmf187mbjdjrwlyqhhd2gj4kxa2c1-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/v3c44m2p0rqjmn2xjkv3p6wc17fwgs6n-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c06hwf0rvqd8kj6rsqm9mbnd2gr9hchi-libpng-apng-1.6.40-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9wjbba6dai96vhnngmb603qavmwgvh40-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/bd04pp5pxh14l0cws21pxszvaaqn4w61-libgcrypt-1.10.3' from 'https://cache.nixos.org'...
copying path '/nix/store/vm21zm72ll356ib2kfc1qd21cj7pwd39-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/1gfr3azw5r0i89nxpn5qfg93fqlzmicj-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1jx878q4rzgnjzyiakvaa708np9h8w21-libuv-1.48.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/q3vpaingbykdb7dfkil7x2sr1zmv2ffs-nghttp2-1.59.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/0f86ydp3hck1n3m9jfn255d1zgxjmf3j-nghttp2-1.59.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nqix710npg5xn18wvgq63vll2nk8bw5c-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/80vb5dj2qz357km9vdqq86w5s8ym4b70-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/xgxyhinpf2r4lcpgl9x9z8cd9a3py3v7-openssl-3.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/k1qjs35nw1lbssg1l1xpmh0082hy7wl4-glib-2.78.4' from 'https://cache.nixos.org'...
copying path '/nix/store/82wig0gffsvlkjzf00skaww1d6njcaba-p11-kit-0.25.3' from 'https://cache.nixos.org'...
copying path '/nix/store/76k0vmc163q1101g5nk34y868pv38sk0-libdrm-2.4.120-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/kvwj1k81mx26spj14sljb0il77hxx3ih-nghttp2-1.59.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w03ab2dds66rq9avc6hy573xy4b9kify-pixman-0.43.2' from 'https://cache.nixos.org'...
copying path '/nix/store/vppfwzsqpg475b0g3q8349p8cpibi7ah-pcsclite-2.0.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/m1rnlj5mmlivn26z7ry0kpvbm94af9rg-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jmy8wk1ibcmilzk7kf7hsb8a0r0rwbp1-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/452kclnm3kx8291rhx47bmmgz83pmaa2-libjpeg-turbo-3.0.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/8c5ii162isihpnai85b3ymln2kld8m2w-libtiff-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/gqs8w1zm07z1nzwsikc31qkc854556bg-libdrm-2.4.120-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bf5qvlymffw4h2sdrsma9v5wjn5xfj21-libxcb-1.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8a58z28s3vih5ahq3m8bkwmapblkqsq2-fontconfig-2.15.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/f7aic8nbqyqfyy99hybycb8rd9b6ri0l-freetype-2.13.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mwxncvqhyjhf5b840q05hrkyyv2k820h-libkrb5-1.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/93wrpkrj0kvq5fiighn0v04lrw86axs3-gnupg-2.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/knaa3vbkq5h10mngki8wz6b6ynjqhrf8-libjpeg-turbo-3.0.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9gxggng6qfbnkifb5pzfjhy2r34ll0ji-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ygd46gl1aq9myp1mjj0dxa509lfswqvg-fontconfig-2.15.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/6p3mq3fwzhm1z3ppzyc2p31dlq1gmcx5-mesa-24.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/dzjhqkf0fx8fh0ix05m3839rm4a4p1cv-python3.11-pyelftools-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/1g4vx89fja8r42ar44gd8ckjdlgs2pdh-qrencode-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7zk397bibwy2m1y8vdq6xx6zq7mis4m2-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/aqic0pnqxjsnx6nalrj58244ia50qzgc-systemd-minimal-libs-255.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qli5wqnl6p5kzisxya1qqqsh1y134wsq-xkeyboard-config-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/3chj43ny8i6n7ca228zgjva2xli346rz-libtiff-4.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/d2d0cma89lhh1cms3vqvkjvzhqgyfqns-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nw37g1h8glhh67320hdy8i5bb5v0k4fn-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ny9slccs59l65m6khs4qr2ia6rj77jr0-unbound-1.19.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/mrzy62sslyjsw92g2lm4zk7jym0mdv97-xz-5.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6k6ky7n32b3rs7iv5l7pdya2zqj75sm6-fontconfig-2.15.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qljvpa4lhj2qsnfsdwbai99lqjs81bqs-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kc2syl07lns1575d58nkza7ydc7x3iss-libtiff-4.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vfwafsgxx4w67yf6whfcap9qp6fwnm08-iptables-1.8.10' from 'https://cache.nixos.org'...
copying path '/nix/store/ix31l1v9xdxhgg6afv6nb3hq2y4k31nv-libusb-1.0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/pvbw1d7rygfawsblm5i5awrpap0sl8ci-libfido2-1.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ngkh867nh4k33idi6pj3l56g3fc4fq4s-lvm2-2.03.23-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/zib0hyjk6fvkrf00mizj809qdpldbvch-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/853h1w10rfpvhky02l8a2z07z21sqbhx-libX11-1.8.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ndrbwvfh7mqi7q84mmxblxjikb3v731x-libXext-1.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/69z583aq6drx9wrs4l26j07n431d0s52-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r5lxqx8rhayphb9bmdyga1n1cpapmcv0-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/za18w76wc4rzrxzdd3qmv8n10n5pvfrx-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/6nsvqyvmprzsk361fmhfijx1cq2l0lqc-libxkbfile-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9zgx867sy62bb7w10h21wf2588ndf0my-python3-3.11.8-env' from 'https://cache.nixos.org'...
copying path '/nix/store/g53400400ya4jj4fmldqkkml9s7p74ld-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/v3kwq55jsvh8r4zj6jj7c5n7cds0djgb-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/wzml00zhd1l7l681496n82chjwzizzsd-gnutls-3.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/i1cignzhmgvixyivkqjggcmpffkcpiy9-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wkp6k5xn8nqwpaqz8yv80s444wmsn87m-libXext-1.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w3dpqajbk6y7q42j27gdnb1vp8szbp98-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8v89lvkybzdgiwya8vznc26lwd40b50a-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6ycxkxi63hc7nhq5glyssi1mnaj9mbs9-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/8xanhmwi20ikas8mf0map1kjza0g78i0-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/xg60k053c0smfgbgrp82va6y758h99fb-cryptsetup-2.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/x9f4vzh4aw43bhhjd180s8qhsyyh8ix1-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/z16ka3i15rasf5lkbg1zj1bf80033qp8-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gay3l80n8v764d52dk3zc4lrlsj8xdbw-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/fdzybbvq6wisb9ncxdidjks9f7xrx9r0-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/favi000jgd7qwcb050diz1hbxm4qnksk-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yjrvjrqnx5dn0agimf6g98rw7pvwxyic-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/9gn6g5js4lbdahl8yvm677q1z4r96igc-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/v5r9ljlpd0ylp47kpa7vjwp8i50g5d0k-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/12hkmh6bvymbxrj6zd3mm1znjzgsz7jx-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/gpm8ijwpwf62y3w3az7hzqhd26r9x1s9-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lhini9076xf583b975fdd4wdy9kd8zdi-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/n1frnb6idvpmvjgmym3rny50crqpl45v-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mrigw9p0yf26pgqa4idmmi12pnixq48n-libxkbfile-1.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lhsjshn7s7liv47kccrz0v3shslj4xsa-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i5yfzfynjcgb13f9gsjlyxdhrp1zsyry-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8m42dsq64049bg0siah9l3d0yck8wjga-nss-3.90.2' from 'https://cache.nixos.org'...
copying path '/nix/store/p842y8113w9x4126cj697h3iav8lfsbb-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nbhivmwx9hr1n6dqqmkzs8bhs7h9ca8f-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cxlaswfld0h1ghd7fmvw5amqihy5r5nm-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7mp858lhwb8rdxh2l3b4k8wqrsfjwvw7-openssl-3.0.13-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/9g646f45v42lwz256pv07awb5qzpv8ic-mesa-24.0.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p3gdv2c4ln5zbwm9za0mkars63kswnw0-curl-8.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hyf55qjw07ni62wy8lwfh9adkl86lynp-openssl-3.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g3zzfj6vfwp5l88hgpwbyf18v96dm992-curl-8.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rxpjn1vzbpv0a2i5lx887wka8054gpwj-nodejs-20.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9smgrpq2rmc5rzd49x07p182c8259ccb-libGL-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4699rjqnr08dccf3mr15yqzb9zana7gz-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/by1hyyah04pn8v80gfsq7bizfds8p10n-libmicrohttpd-0.9.77' from 'https://cache.nixos.org'...
copying path '/nix/store/p9yw8s68668jn5sn7djbbaj8nj63hpcn-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/nvjylhp4ihsw1njffcmfna7gqmkrs6si-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2' from 'https://cache.nixos.org'...
copying path '/nix/store/67s60ajw9wcplcmkbdvx1nn1xpcjqs56-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lrzk70w2f2m9zkdbyzz5rnr503pl3gkq-libGL-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ix7fnhidc7dz8laphxbgvi4i3prnsdhn-nss-3.90.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/10lhfw8w1h3gp870ld66jfk4kdf9wa54-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/jshybw9vhr5hj4mxm4cwpj202cv77nir-cairo-1.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jhgjwzsjhf17x28m7q8kl0q3mg8m3a1m-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/s5a1zgli1inw2jzhm52d5k8lhfqr7ajm-desktop-file-utils-0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/zqyf3h0c2kxkncw77nckgcs94k0jl6z1-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/25k31gp9q0479awkb5z8qjl88j96pk75-glib-2.78.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/nbywcw6qlsdandsg6gq9409fgqi9f4i9-harfbuzz-8.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lkqb2bbyakgm18v9cpn1m8ny46qbzkxc-json-glib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/x8lgc5zis4smwv6j2fpcaryh3mpmb7ki-libsecret-0.21.4' from 'https://cache.nixos.org'...
copying path '/nix/store/8xqryala8mdyy23pd131693fi7qjvv7a-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ql12xms9a8mrv9x75i3dia8mhp4m9bja-libsoup-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/xkfydcadh2g4grm4jqrkag8wwzz50jp3-shared-mime-info-2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/l133pjp4vv9nfhrjmw6rd4zjamlmwcj0-curl-8.6.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/lz1dnj4bg5r9nq1d14rzh4vqbcr6kgl8-code-url-handler.desktop.drv'...
building '/nix/store/bxv6dma9nidp5vg12jzp29i1ypja1fab-code.desktop.drv'...
copying path '/nix/store/s0nl17v1827bl7qyjgkkar90c2a40ykb-glib-2.78.4-dev' from 'https://cache.nixos.org'...
/nix/store/j2hlya2018f9lpf99p4cxrji6mfqn081-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/bxv9mlwly7idxrgvyypdidmpd1ddspja-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/q30cprlfhac23hwjb91a0zgjbqanlj16-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/f57hcd16pfg7mpri5dhqb7jymp20k4l9-cups-2.4.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/c96ac5fa0dc0l426npqb79cizblak0wc-gobject-introspection-1.78.1' from 'https://cache.nixos.org'...
copying path '/nix/store/j5hcs8n9syqdir2nfqddgmm3c4wqmw8k-pango-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/in98whpckwjklxnkr2ymg6c13nskxnz5-harfbuzz-8.3.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/hapbzi5ayhzamb2ck6wxa8d2rdk30a3q-VSCode_1.87.2_linux-x64.tar.gz.drv'...
copying path '/nix/store/q5psdmbpbijxl0x5hwsmv4xj9dkmzb7y-electron-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/a45ri2jgzpv6q36va2y6wq471y88hpnl-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f5c1vn84b2sp05bxxnglqly6604dzlxv-cairo-1.18.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/js7fpz2z8fdissy2v7mn7121vyyfvjn4-libsecret-0.21.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/404i096044cxkas8digqfxcqk8mwm0my-librsvg-2.57.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xazvdhbr5vsr26bq1324r49wsldgllac-pango-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/zvalm8zi3cwy2rwzhffpssdxdlqkzsg2-tracker-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/d9cs0hr7cj30ig05z5ab8471mbans0ij-cups-2.4.7' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.87.2/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/kqdqk2qlg50wvq84z7ijrwg6s49qyddd-at-spi2-core-2.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l4qxhnsajycm1487vj1w77vrkfzmhwhm-systemd-255.2-dev' from 'https://cache.nixos.org'...
100   163  100   163    0     0   1729      0 --:--:-- --:--:-- --:--:--  1734
copying path '/nix/store/vwj6xmaiqi5mg4mj354xl2s46cj50mpg-pango-1.51.0-dev' from 'https://cache.nixos.org'...
100  134M  100  134M    0     0   108M      0  0:00:01  0:00:01 --:--:--  120M
copying path '/nix/store/szlpn627gzzb6hsasl6dgg1fbp8nj0q0-gtk+3-3.24.41' from 'https://cache.nixos.org'...
copying path '/nix/store/rhzfjivm61d5ki91kbfy4gsz8dgmizqs-at-spi2-core-2.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cd05zr88qdqsyjac936pnh7ykkb2vg0h-librsvg-2.57.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cr9dm3j8l53v7mixbrp5q8dcdla4jcic-cups-2.4.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/irw5pza27z2hz0q5l0kr3r6a2a42hvhy-gtk+3-3.24.41-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f2hxxkb92lgggkyrg8yyc803g7hc19z2-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/7x73k0mnhcr8ccb7kqp7q4kwi10qighs-vscode-1.87.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/hrsc4fcsqlqsgb783aaiilsg1plcpx63-VSCode_1.87.2_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1709910909 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/bin/code-tunnel
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/code
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/libEGL.so
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/libvulkan.so.1
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/chrome-sandbox
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/libGLESv2.so
shrinking /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/libffmpeg.so
checking for references to /build/ in /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2...
patching script interpreter paths in /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/sh"
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/bash"
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/sh"
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/bash"
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/sh"
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/sh"
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/sh"
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/sh"
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/sh"
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/sh"
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/bash"
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/zd0lbbpbh0yapf4ilc7hzdvx87gl746r-unzip-6.0/lib'),
          PosixPath('/nix/store/9gn6g5js4lbdahl8yvm677q1z4r96igc-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/33lkg8ms0knda3brddb88lp3ps1gkn60-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/q5psdmbpbijxl0x5hwsmv4xj9dkmzb7y-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/f2hxxkb92lgggkyrg8yyc803g7hc19z2-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/0g7fmf187mbjdjrwlyqhhd2gj4kxa2c1-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/4zdzik0m1wgq9yxad32k68lggdxlxwyg-die-hook/lib'),
          PosixPath('/nix/store/irw5pza27z2hz0q5l0kr3r6a2a42hvhy-gtk+3-3.24.41-dev/lib'),
          PosixPath('/nix/store/rhzfjivm61d5ki91kbfy4gsz8dgmizqs-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/i5yfzfynjcgb13f9gsjlyxdhrp1zsyry-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/q5m5y8r66wjdqr6fyjw35lmb9xaxkyiz-expat-2.6.0-dev/lib'),
          PosixPath('/nix/store/b885rdifi33nzvny93jds55zkwvsbspr-expat-2.6.0/lib'),
          PosixPath('/nix/store/zib0hyjk6fvkrf00mizj809qdpldbvch-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/8xanhmwi20ikas8mf0map1kjza0g78i0-dbus-1.14.10/lib'),
          PosixPath('/nix/store/s0nl17v1827bl7qyjgkkar90c2a40ykb-glib-2.78.4-dev/lib'),
          PosixPath('/nix/store/hlirwi0zfhna90xp2j2mnyplyjz437h5-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/bqwpsy99nbgp918w3mwn73jygm1i5ck4-zlib-1.3.1/lib'),
          PosixPath('/nix/store/ima29g4x0k4c2h9s77cxp69dppnaphys-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/jx5kkzn0dhxa5y5k1fs9ymbvha15r911-libffi-3.4.6/lib'),
          PosixPath('/nix/store/c34vc40ksciy7y2w1d410gwragbx8sch-gettext-0.21.1/lib'),
          PosixPath('/nix/store/bijjhvx3wgz22cz0c6fx5g138d1zn89v-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/25k31gp9q0479awkb5z8qjl88j96pk75-glib-2.78.4-bin/lib'),
          PosixPath('/nix/store/k1qjs35nw1lbssg1l1xpmh0082hy7wl4-glib-2.78.4/lib'),
          PosixPath('/nix/store/kqdqk2qlg50wvq84z7ijrwg6s49qyddd-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/f5c1vn84b2sp05bxxnglqly6604dzlxv-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/6k6ky7n32b3rs7iv5l7pdya2zqj75sm6-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/f7aic8nbqyqfyy99hybycb8rd9b6ri0l-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/9z0n58nhljrqy82j96lkhl591bn7p6gz-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/f7i053lqqbppa3nx3nbmk6y46wy06shj-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/0i92nnpjyn90bqhms380yhmgwzrrz0h7-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/4rqpxiibigq9mw7f24gzgrss1b69qz17-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/a7scr3ghdq6fh27a2azs417nsny6m50s-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/xw3vg9qifl9msx8nm2ran91b9vdl1ac2-brotli-1.1.0/lib'),
          PosixPath('/nix/store/c06hwf0rvqd8kj6rsqm9mbnd2gr9hchi-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/35csnji8g9b1b2py3p5vyhz47xcpwajw-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/m9d7vyar3sq1gvf24v10bddl05zy9hlr-freetype-2.13.2/lib'),
          PosixPath('/nix/store/ygd46gl1aq9myp1mjj0dxa509lfswqvg-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/8a58z28s3vih5ahq3m8bkwmapblkqsq2-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/w03ab2dds66rq9avc6hy573xy4b9kify-pixman-0.43.2/lib'),
          PosixPath('/nix/store/wkp6k5xn8nqwpaqz8yv80s444wmsn87m-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/5zv2bbd3y7s08qcnj6j7w39i26gqjg9b-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/7wf2acwnf0i67rpj60acfvw63n2xf3m7-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/krr43c2nzjqm2ghd2ann22288qq9j3kn-libXau-1.0.11/lib'),
          PosixPath('/nix/store/ndrbwvfh7mqi7q84mmxblxjikb3v731x-libXext-1.3.6/lib'),
          PosixPath('/nix/store/favi000jgd7qwcb050diz1hbxm4qnksk-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/853h1w10rfpvhky02l8a2z07z21sqbhx-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/bf5qvlymffw4h2sdrsma9v5wjn5xfj21-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/8lcswha0vn2hcqzl2cr6gpjww59sspy3-libxcb-1.16/lib'),
          PosixPath('/nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7/lib'),
          PosixPath('/nix/store/za18w76wc4rzrxzdd3qmv8n10n5pvfrx-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/jshybw9vhr5hj4mxm4cwpj202cv77nir-cairo-1.18.0/lib'),
          PosixPath('/nix/store/59v66wmydvlzqrz4np3jiifj14zbmmzy-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/6alnnw3y006ap7c85jnfz8qjd4m4cc41-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/a45ri2jgzpv6q36va2y6wq471y88hpnl-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/kc2syl07lns1575d58nkza7ydc7x3iss-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/png72x9x50fdsmh6171g2yvyw7gx6aah-libdeflate-1.19/lib'),
          PosixPath('/nix/store/knaa3vbkq5h10mngki8wz6b6ynjqhrf8-libjpeg-turbo-3.0.2-dev/lib'),
          PosixPath('/nix/store/452kclnm3kx8291rhx47bmmgz83pmaa2-libjpeg-turbo-3.0.2-bin/lib'),
          PosixPath('/nix/store/x82408glkvn1wi6c4r1vnbbg7hdpda9f-libjpeg-turbo-3.0.2/lib'),
          PosixPath('/nix/store/mrzy62sslyjsw92g2lm4zk7jym0mdv97-xz-5.6.0-dev/lib'),
          PosixPath('/nix/store/p6iz6wa3lqwzf5nbihpv52zpp1ji9243-xz-5.6.0-bin/lib'),
          PosixPath('/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0/lib'),
          PosixPath('/nix/store/3chj43ny8i6n7ca228zgjva2xli346rz-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/8c5ii162isihpnai85b3ymln2kld8m2w-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/zqyf3h0c2kxkncw77nckgcs94k0jl6z1-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/mjv2kamwh48kalvb8vxfz08msmz2lr1g-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/sjw0wf7bg6581ghchpcppgr718mx3m97-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/v9mai9p8imw32pyg7c7h03nami6zpix9-libICE-1.1.1/lib'),
          PosixPath('/nix/store/ad1acg3yra9z6w7sx8dp4b3dzafl4pqy-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/214y6y1q1zsgqzm5p5hx3dvq1qsk2v8f-libSM-1.2.4/lib'),
          PosixPath('/nix/store/z16ka3i15rasf5lkbg1zj1bf80033qp8-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/i1cignzhmgvixyivkqjggcmpffkcpiy9-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/69z583aq6drx9wrs4l26j07n431d0s52-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/r5lxqx8rhayphb9bmdyga1n1cpapmcv0-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/v5r9ljlpd0ylp47kpa7vjwp8i50g5d0k-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/8v89lvkybzdgiwya8vznc26lwd40b50a-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/fdzybbvq6wisb9ncxdidjks9f7xrx9r0-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/g53400400ya4jj4fmldqkkml9s7p74ld-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/gpm8ijwpwf62y3w3az7hzqhd26r9x1s9-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/w3dpqajbk6y7q42j27gdnb1vp8szbp98-libXi-1.8.1/lib'),
          PosixPath('/nix/store/cxlaswfld0h1ghd7fmvw5amqihy5r5nm-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/gay3l80n8v764d52dk3zc4lrlsj8xdbw-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/vwj6xmaiqi5mg4mj354xl2s46cj50mpg-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/in98whpckwjklxnkr2ymg6c13nskxnz5-harfbuzz-8.3.0-dev/lib'),
          PosixPath('/nix/store/xg93byc403rz5x8lv026qfb6qz98z1pz-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/nawxa7zkkcxyf974aaqisixs23hqpcwc-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/nbywcw6qlsdandsg6gq9409fgqi9f4i9-harfbuzz-8.3.0/lib'),
          PosixPath('/nix/store/nbhivmwx9hr1n6dqqmkzs8bhs7h9ca8f-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/6ycxkxi63hc7nhq5glyssi1mnaj9mbs9-libXft-2.3.8/lib'),
          PosixPath('/nix/store/xazvdhbr5vsr26bq1324r49wsldgllac-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/j5hcs8n9syqdir2nfqddgmm3c4wqmw8k-pango-1.51.0/lib'),
          PosixPath('/nix/store/lrzk70w2f2m9zkdbyzz5rnr503pl3gkq-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/9smgrpq2rmc5rzd49x07p182c8259ccb-libGL-1.7.0/lib'),
          PosixPath('/nix/store/lhini9076xf583b975fdd4wdy9kd8zdi-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/4699rjqnr08dccf3mr15yqzb9zana7gz-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/qljvpa4lhj2qsnfsdwbai99lqjs81bqs-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/nw37g1h8glhh67320hdy8i5bb5v0k4fn-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/aw46mj49gr2x97hljgsg9wfizgf9l8is-wayland-1.22.0/lib'),
          PosixPath('/nix/store/92ivwc68bw187zd4kxk5zrzgg0hmr9cz-wayland-protocols-1.33/lib'),
          PosixPath('/nix/store/lhsjshn7s7liv47kccrz0v3shslj4xsa-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/x9f4vzh4aw43bhhjd180s8qhsyyh8ix1-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/cr9dm3j8l53v7mixbrp5q8dcdla4jcic-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/wdc7b5hqflh0rs4qcjz13sg9k70mk5fy-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/wx2ngazi4zyx1gi55kz3p9q8y6497fsk-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/f57hcd16pfg7mpri5dhqb7jymp20k4l9-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/d9cs0hr7cj30ig05z5ab8471mbans0ij-cups-2.4.7/lib'),
          PosixPath('/nix/store/szlpn627gzzb6hsasl6dgg1fbp8nj0q0-gtk+3-3.24.41/lib'),
          PosixPath('/nix/store/cd05zr88qdqsyjac936pnh7ykkb2vg0h-librsvg-2.57.1-dev/lib'),
          PosixPath('/nix/store/404i096044cxkas8digqfxcqk8mwm0my-librsvg-2.57.1/lib'),
          PosixPath('/nix/store/3125ahv429pk8sxnfhj5l3f2ph7jllrk-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/zfgzsn57hhv547x3qmxgpf9y8a320mjr-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/7hhd9smnjspppk4k6n47bkw64fdbgbrz-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/jhgjwzsjhf17x28m7q8kl0q3mg8m3a1m-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/js7fpz2z8fdissy2v7mn7121vyyfvjn4-libsecret-0.21.4-dev/lib'),
          PosixPath('/nix/store/x8lgc5zis4smwv6j2fpcaryh3mpmb7ki-libsecret-0.21.4/lib'),
          PosixPath('/nix/store/v3kwq55jsvh8r4zj6jj7c5n7cds0djgb-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/v3c44m2p0rqjmn2xjkv3p6wc17fwgs6n-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/kdmzz4fwd0qmy1m46s9692a8z45zqbwb-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/w48w6wvbiw5f6xyrk0w8ipwznck5c168-alsa-lib-1.2.11-dev/lib'),
          PosixPath('/nix/store/1mgf7ypkji82ap9cm65h17mfqslrjr19-alsa-lib-1.2.11/lib'),
          PosixPath('/nix/store/0gxyhzzaijzz45swhx6sabsaax5v8d4f-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/9g646f45v42lwz256pv07awb5qzpv8ic-mesa-24.0.2-dev/lib'),
          PosixPath('/nix/store/p842y8113w9x4126cj697h3iav8lfsbb-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/yjrvjrqnx5dn0agimf6g98rw7pvwxyic-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/gqs8w1zm07z1nzwsikc31qkc854556bg-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/76k0vmc163q1101g5nk34y868pv38sk0-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/pda887ll2x0fv5hsshq993lz35qibyjm-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/6p3mq3fwzhm1z3ppzyc2p31dlq1gmcx5-mesa-24.0.2/lib'),
          PosixPath('/nix/store/ix7fnhidc7dz8laphxbgvi4i3prnsdhn-nss-3.90.2-dev/lib'),
          PosixPath('/nix/store/m1rnlj5mmlivn26z7ry0kpvbm94af9rg-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/80vb5dj2qz357km9vdqq86w5s8ym4b70-nspr-4.35/lib'),
          PosixPath('/nix/store/8m42dsq64049bg0siah9l3d0yck8wjga-nss-3.90.2/lib'),
          PosixPath('/nix/store/l4qxhnsajycm1487vj1w77vrkfzmhwhm-systemd-255.2-dev/lib'),
          PosixPath('/nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2/lib'),
          PosixPath('/nix/store/mrigw9p0yf26pgqa4idmmi12pnixq48n-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/6nsvqyvmprzsk361fmhfijx1cq2l0lqc-libxkbfile-1.1.3/lib'),
          PosixPath('/nix/store/zd0lbbpbh0yapf4ilc7hzdvx87gl746r-unzip-6.0/lib'),
          PosixPath('/nix/store/9gn6g5js4lbdahl8yvm677q1z4r96igc-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/33lkg8ms0knda3brddb88lp3ps1gkn60-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/q5psdmbpbijxl0x5hwsmv4xj9dkmzb7y-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/f2hxxkb92lgggkyrg8yyc803g7hc19z2-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/0g7fmf187mbjdjrwlyqhhd2gj4kxa2c1-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/4zdzik0m1wgq9yxad32k68lggdxlxwyg-die-hook/lib'),
          PosixPath('/nix/store/irw5pza27z2hz0q5l0kr3r6a2a42hvhy-gtk+3-3.24.41-dev/lib'),
          PosixPath('/nix/store/rhzfjivm61d5ki91kbfy4gsz8dgmizqs-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/i5yfzfynjcgb13f9gsjlyxdhrp1zsyry-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/q5m5y8r66wjdqr6fyjw35lmb9xaxkyiz-expat-2.6.0-dev/lib'),
          PosixPath('/nix/store/b885rdifi33nzvny93jds55zkwvsbspr-expat-2.6.0/lib'),
          PosixPath('/nix/store/zib0hyjk6fvkrf00mizj809qdpldbvch-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/8xanhmwi20ikas8mf0map1kjza0g78i0-dbus-1.14.10/lib'),
          PosixPath('/nix/store/s0nl17v1827bl7qyjgkkar90c2a40ykb-glib-2.78.4-dev/lib'),
          PosixPath('/nix/store/hlirwi0zfhna90xp2j2mnyplyjz437h5-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/bqwpsy99nbgp918w3mwn73jygm1i5ck4-zlib-1.3.1/lib'),
          PosixPath('/nix/store/ima29g4x0k4c2h9s77cxp69dppnaphys-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/jx5kkzn0dhxa5y5k1fs9ymbvha15r911-libffi-3.4.6/lib'),
          PosixPath('/nix/store/c34vc40ksciy7y2w1d410gwragbx8sch-gettext-0.21.1/lib'),
          PosixPath('/nix/store/bijjhvx3wgz22cz0c6fx5g138d1zn89v-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/25k31gp9q0479awkb5z8qjl88j96pk75-glib-2.78.4-bin/lib'),
          PosixPath('/nix/store/k1qjs35nw1lbssg1l1xpmh0082hy7wl4-glib-2.78.4/lib'),
          PosixPath('/nix/store/kqdqk2qlg50wvq84z7ijrwg6s49qyddd-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/f5c1vn84b2sp05bxxnglqly6604dzlxv-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/6k6ky7n32b3rs7iv5l7pdya2zqj75sm6-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/f7aic8nbqyqfyy99hybycb8rd9b6ri0l-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/9z0n58nhljrqy82j96lkhl591bn7p6gz-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/f7i053lqqbppa3nx3nbmk6y46wy06shj-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/0i92nnpjyn90bqhms380yhmgwzrrz0h7-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/4rqpxiibigq9mw7f24gzgrss1b69qz17-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/a7scr3ghdq6fh27a2azs417nsny6m50s-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/xw3vg9qifl9msx8nm2ran91b9vdl1ac2-brotli-1.1.0/lib'),
          PosixPath('/nix/store/c06hwf0rvqd8kj6rsqm9mbnd2gr9hchi-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/35csnji8g9b1b2py3p5vyhz47xcpwajw-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/m9d7vyar3sq1gvf24v10bddl05zy9hlr-freetype-2.13.2/lib'),
          PosixPath('/nix/store/ygd46gl1aq9myp1mjj0dxa509lfswqvg-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/8a58z28s3vih5ahq3m8bkwmapblkqsq2-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/w03ab2dds66rq9avc6hy573xy4b9kify-pixman-0.43.2/lib'),
          PosixPath('/nix/store/wkp6k5xn8nqwpaqz8yv80s444wmsn87m-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/5zv2bbd3y7s08qcnj6j7w39i26gqjg9b-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/7wf2acwnf0i67rpj60acfvw63n2xf3m7-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/krr43c2nzjqm2ghd2ann22288qq9j3kn-libXau-1.0.11/lib'),
          PosixPath('/nix/store/ndrbwvfh7mqi7q84mmxblxjikb3v731x-libXext-1.3.6/lib'),
          PosixPath('/nix/store/favi000jgd7qwcb050diz1hbxm4qnksk-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/853h1w10rfpvhky02l8a2z07z21sqbhx-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/bf5qvlymffw4h2sdrsma9v5wjn5xfj21-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/8lcswha0vn2hcqzl2cr6gpjww59sspy3-libxcb-1.16/lib'),
          PosixPath('/nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7/lib'),
          PosixPath('/nix/store/za18w76wc4rzrxzdd3qmv8n10n5pvfrx-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/jshybw9vhr5hj4mxm4cwpj202cv77nir-cairo-1.18.0/lib'),
          PosixPath('/nix/store/59v66wmydvlzqrz4np3jiifj14zbmmzy-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/6alnnw3y006ap7c85jnfz8qjd4m4cc41-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/a45ri2jgzpv6q36va2y6wq471y88hpnl-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/kc2syl07lns1575d58nkza7ydc7x3iss-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/png72x9x50fdsmh6171g2yvyw7gx6aah-libdeflate-1.19/lib'),
          PosixPath('/nix/store/knaa3vbkq5h10mngki8wz6b6ynjqhrf8-libjpeg-turbo-3.0.2-dev/lib'),
          PosixPath('/nix/store/452kclnm3kx8291rhx47bmmgz83pmaa2-libjpeg-turbo-3.0.2-bin/lib'),
          PosixPath('/nix/store/x82408glkvn1wi6c4r1vnbbg7hdpda9f-libjpeg-turbo-3.0.2/lib'),
          PosixPath('/nix/store/mrzy62sslyjsw92g2lm4zk7jym0mdv97-xz-5.6.0-dev/lib'),
          PosixPath('/nix/store/p6iz6wa3lqwzf5nbihpv52zpp1ji9243-xz-5.6.0-bin/lib'),
          PosixPath('/nix/store/y2w59ka6i69rka3s5wc66awqh1bgaxjg-xz-5.6.0/lib'),
          PosixPath('/nix/store/3chj43ny8i6n7ca228zgjva2xli346rz-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/8c5ii162isihpnai85b3ymln2kld8m2w-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/zqyf3h0c2kxkncw77nckgcs94k0jl6z1-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/mjv2kamwh48kalvb8vxfz08msmz2lr1g-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/sjw0wf7bg6581ghchpcppgr718mx3m97-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/v9mai9p8imw32pyg7c7h03nami6zpix9-libICE-1.1.1/lib'),
          PosixPath('/nix/store/ad1acg3yra9z6w7sx8dp4b3dzafl4pqy-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/214y6y1q1zsgqzm5p5hx3dvq1qsk2v8f-libSM-1.2.4/lib'),
          PosixPath('/nix/store/z16ka3i15rasf5lkbg1zj1bf80033qp8-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/i1cignzhmgvixyivkqjggcmpffkcpiy9-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/69z583aq6drx9wrs4l26j07n431d0s52-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/r5lxqx8rhayphb9bmdyga1n1cpapmcv0-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/v5r9ljlpd0ylp47kpa7vjwp8i50g5d0k-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/8v89lvkybzdgiwya8vznc26lwd40b50a-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/fdzybbvq6wisb9ncxdidjks9f7xrx9r0-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/g53400400ya4jj4fmldqkkml9s7p74ld-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/gpm8ijwpwf62y3w3az7hzqhd26r9x1s9-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/w3dpqajbk6y7q42j27gdnb1vp8szbp98-libXi-1.8.1/lib'),
          PosixPath('/nix/store/cxlaswfld0h1ghd7fmvw5amqihy5r5nm-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/gay3l80n8v764d52dk3zc4lrlsj8xdbw-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/vwj6xmaiqi5mg4mj354xl2s46cj50mpg-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/in98whpckwjklxnkr2ymg6c13nskxnz5-harfbuzz-8.3.0-dev/lib'),
          PosixPath('/nix/store/xg93byc403rz5x8lv026qfb6qz98z1pz-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/nawxa7zkkcxyf974aaqisixs23hqpcwc-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/nbywcw6qlsdandsg6gq9409fgqi9f4i9-harfbuzz-8.3.0/lib'),
          PosixPath('/nix/store/nbhivmwx9hr1n6dqqmkzs8bhs7h9ca8f-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/6ycxkxi63hc7nhq5glyssi1mnaj9mbs9-libXft-2.3.8/lib'),
          PosixPath('/nix/store/xazvdhbr5vsr26bq1324r49wsldgllac-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/j5hcs8n9syqdir2nfqddgmm3c4wqmw8k-pango-1.51.0/lib'),
          PosixPath('/nix/store/lrzk70w2f2m9zkdbyzz5rnr503pl3gkq-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/9smgrpq2rmc5rzd49x07p182c8259ccb-libGL-1.7.0/lib'),
          PosixPath('/nix/store/lhini9076xf583b975fdd4wdy9kd8zdi-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/4699rjqnr08dccf3mr15yqzb9zana7gz-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/qljvpa4lhj2qsnfsdwbai99lqjs81bqs-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/nw37g1h8glhh67320hdy8i5bb5v0k4fn-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/aw46mj49gr2x97hljgsg9wfizgf9l8is-wayland-1.22.0/lib'),
          PosixPath('/nix/store/92ivwc68bw187zd4kxk5zrzgg0hmr9cz-wayland-protocols-1.33/lib'),
          PosixPath('/nix/store/lhsjshn7s7liv47kccrz0v3shslj4xsa-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/x9f4vzh4aw43bhhjd180s8qhsyyh8ix1-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/cr9dm3j8l53v7mixbrp5q8dcdla4jcic-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/wdc7b5hqflh0rs4qcjz13sg9k70mk5fy-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/wx2ngazi4zyx1gi55kz3p9q8y6497fsk-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/f57hcd16pfg7mpri5dhqb7jymp20k4l9-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/d9cs0hr7cj30ig05z5ab8471mbans0ij-cups-2.4.7/lib'),
          PosixPath('/nix/store/szlpn627gzzb6hsasl6dgg1fbp8nj0q0-gtk+3-3.24.41/lib'),
          PosixPath('/nix/store/cd05zr88qdqsyjac936pnh7ykkb2vg0h-librsvg-2.57.1-dev/lib'),
          PosixPath('/nix/store/404i096044cxkas8digqfxcqk8mwm0my-librsvg-2.57.1/lib'),
          PosixPath('/nix/store/3125ahv429pk8sxnfhj5l3f2ph7jllrk-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/zfgzsn57hhv547x3qmxgpf9y8a320mjr-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/7hhd9smnjspppk4k6n47bkw64fdbgbrz-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/jhgjwzsjhf17x28m7q8kl0q3mg8m3a1m-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/js7fpz2z8fdissy2v7mn7121vyyfvjn4-libsecret-0.21.4-dev/lib'),
          PosixPath('/nix/store/x8lgc5zis4smwv6j2fpcaryh3mpmb7ki-libsecret-0.21.4/lib'),
          PosixPath('/nix/store/v3kwq55jsvh8r4zj6jj7c5n7cds0djgb-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/v3c44m2p0rqjmn2xjkv3p6wc17fwgs6n-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/kdmzz4fwd0qmy1m46s9692a8z45zqbwb-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/w48w6wvbiw5f6xyrk0w8ipwznck5c168-alsa-lib-1.2.11-dev/lib'),
          PosixPath('/nix/store/1mgf7ypkji82ap9cm65h17mfqslrjr19-alsa-lib-1.2.11/lib'),
          PosixPath('/nix/store/0gxyhzzaijzz45swhx6sabsaax5v8d4f-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/9g646f45v42lwz256pv07awb5qzpv8ic-mesa-24.0.2-dev/lib'),
          PosixPath('/nix/store/p842y8113w9x4126cj697h3iav8lfsbb-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/yjrvjrqnx5dn0agimf6g98rw7pvwxyic-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/gqs8w1zm07z1nzwsikc31qkc854556bg-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/76k0vmc163q1101g5nk34y868pv38sk0-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/pda887ll2x0fv5hsshq993lz35qibyjm-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/6p3mq3fwzhm1z3ppzyc2p31dlq1gmcx5-mesa-24.0.2/lib'),
          PosixPath('/nix/store/ix7fnhidc7dz8laphxbgvi4i3prnsdhn-nss-3.90.2-dev/lib'),
          PosixPath('/nix/store/m1rnlj5mmlivn26z7ry0kpvbm94af9rg-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/80vb5dj2qz357km9vdqq86w5s8ym4b70-nspr-4.35/lib'),
          PosixPath('/nix/store/8m42dsq64049bg0siah9l3d0yck8wjga-nss-3.90.2/lib'),
          PosixPath('/nix/store/l4qxhnsajycm1487vj1w77vrkfzmhwhm-systemd-255.2-dev/lib'),
          PosixPath('/nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2/lib'),
          PosixPath('/nix/store/mrigw9p0yf26pgqa4idmmi12pnixq48n-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/6nsvqyvmprzsk361fmhfijx1cq2l0lqc-libxkbfile-1.1.3/lib')],
 'paths': [PosixPath('/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2/lib'),
                          PosixPath('/nix/store/8a58z28s3vih5ahq3m8bkwmapblkqsq2-fontconfig-2.15.0-lib/lib'),
                          PosixPath('/nix/store/q30cprlfhac23hwjb91a0zgjbqanlj16-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/aw46mj49gr2x97hljgsg9wfizgf9l8is-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/x8lgc5zis4smwv6j2fpcaryh3mpmb7ki-libsecret-0.21.4/lib')]}
setting interpreter of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/code
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/code
    libffmpeg.so -> found: /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/k1qjs35nw1lbssg1l1xpmh0082hy7wl4-glib-2.78.4/lib
    libglib-2.0.so.0 -> found: /nix/store/k1qjs35nw1lbssg1l1xpmh0082hy7wl4-glib-2.78.4/lib
    libgio-2.0.so.0 -> found: /nix/store/k1qjs35nw1lbssg1l1xpmh0082hy7wl4-glib-2.78.4/lib
    libnss3.so -> found: /nix/store/8m42dsq64049bg0siah9l3d0yck8wjga-nss-3.90.2/lib
    libnssutil3.so -> found: /nix/store/8m42dsq64049bg0siah9l3d0yck8wjga-nss-3.90.2/lib
    libsmime3.so -> found: /nix/store/8m42dsq64049bg0siah9l3d0yck8wjga-nss-3.90.2/lib
    libnspr4.so -> found: /nix/store/80vb5dj2qz357km9vdqq86w5s8ym4b70-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/kqdqk2qlg50wvq84z7ijrwg6s49qyddd-at-spi2-core-2.50.0/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/kqdqk2qlg50wvq84z7ijrwg6s49qyddd-at-spi2-core-2.50.0/lib
    libdbus-1.so.3 -> found: /nix/store/zib0hyjk6fvkrf00mizj809qdpldbvch-dbus-1.14.10-lib/lib
    libdrm.so.2 -> found: /nix/store/pda887ll2x0fv5hsshq993lz35qibyjm-libdrm-2.4.120/lib
    libgtk-3.so.0 -> found: /nix/store/szlpn627gzzb6hsasl6dgg1fbp8nj0q0-gtk+3-3.24.41/lib
    libpango-1.0.so.0 -> found: /nix/store/j5hcs8n9syqdir2nfqddgmm3c4wqmw8k-pango-1.51.0/lib
    libcairo.so.2 -> found: /nix/store/jshybw9vhr5hj4mxm4cwpj202cv77nir-cairo-1.18.0/lib
    libX11.so.6 -> found: /nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7/lib
    libXcomposite.so.1 -> found: /nix/store/r5lxqx8rhayphb9bmdyga1n1cpapmcv0-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/g53400400ya4jj4fmldqkkml9s7p74ld-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/ndrbwvfh7mqi7q84mmxblxjikb3v731x-libXext-1.3.6/lib
    libXfixes.so.3 -> found: /nix/store/69z583aq6drx9wrs4l26j07n431d0s52-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/gay3l80n8v764d52dk3zc4lrlsj8xdbw-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/6p3mq3fwzhm1z3ppzyc2p31dlq1gmcx5-mesa-24.0.2/lib
    libexpat.so.1 -> found: /nix/store/b885rdifi33nzvny93jds55zkwvsbspr-expat-2.6.0/lib
    libxcb.so.1 -> found: /nix/store/8lcswha0vn2hcqzl2cr6gpjww59sspy3-libxcb-1.16/lib
    libxkbcommon.so.0 -> found: /nix/store/nvjylhp4ihsw1njffcmfna7gqmkrs6si-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/1mgf7ypkji82ap9cm65h17mfqslrjr19-alsa-lib-1.2.11/lib
    libatspi.so.0 -> found: /nix/store/kqdqk2qlg50wvq84z7ijrwg6s49qyddd-at-spi2-core-2.50.0/lib
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2/lib:/nix/store/8a58z28s3vih5ahq3m8bkwmapblkqsq2-fontconfig-2.15.0-lib/lib:/nix/store/q30cprlfhac23hwjb91a0zgjbqanlj16-libdbusmenu-glib-16.04.0/lib:/nix/store/aw46mj49gr2x97hljgsg9wfizgf9l8is-wayland-1.22.0/lib:/nix/store/x8lgc5zis4smwv6j2fpcaryh3mpmb7ki-libsecret-0.21.4/lib:/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode:/nix/store/k1qjs35nw1lbssg1l1xpmh0082hy7wl4-glib-2.78.4/lib:/nix/store/8m42dsq64049bg0siah9l3d0yck8wjga-nss-3.90.2/lib:/nix/store/80vb5dj2qz357km9vdqq86w5s8ym4b70-nspr-4.35/lib:/nix/store/kqdqk2qlg50wvq84z7ijrwg6s49qyddd-at-spi2-core-2.50.0/lib:/nix/store/zib0hyjk6fvkrf00mizj809qdpldbvch-dbus-1.14.10-lib/lib:/nix/store/pda887ll2x0fv5hsshq993lz35qibyjm-libdrm-2.4.120/lib:/nix/store/szlpn627gzzb6hsasl6dgg1fbp8nj0q0-gtk+3-3.24.41/lib:/nix/store/j5hcs8n9syqdir2nfqddgmm3c4wqmw8k-pango-1.51.0/lib:/nix/store/jshybw9vhr5hj4mxm4cwpj202cv77nir-cairo-1.18.0/lib:/nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7/lib:/nix/store/r5lxqx8rhayphb9bmdyga1n1cpapmcv0-libXcomposite-0.4.6/lib:/nix/store/g53400400ya4jj4fmldqkkml9s7p74ld-libXdamage-1.1.6/lib:/nix/store/ndrbwvfh7mqi7q84mmxblxjikb3v731x-libXext-1.3.6/lib:/nix/store/69z583aq6drx9wrs4l26j07n431d0s52-libXfixes-6.0.1/lib:/nix/store/gay3l80n8v764d52dk3zc4lrlsj8xdbw-libXrandr-1.5.4/lib:/nix/store/6p3mq3fwzhm1z3ppzyc2p31dlq1gmcx5-mesa-24.0.2/lib:/nix/store/b885rdifi33nzvny93jds55zkwvsbspr-expat-2.6.0/lib:/nix/store/8lcswha0vn2hcqzl2cr6gpjww59sspy3-libxcb-1.16/lib:/nix/store/nvjylhp4ihsw1njffcmfna7gqmkrs6si-libxkbcommon-1.5.0/lib:/nix/store/1mgf7ypkji82ap9cm65h17mfqslrjr19-alsa-lib-1.2.11/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2/lib:/nix/store/8a58z28s3vih5ahq3m8bkwmapblkqsq2-fontconfig-2.15.0-lib/lib:/nix/store/q30cprlfhac23hwjb91a0zgjbqanlj16-libdbusmenu-glib-16.04.0/lib:/nix/store/aw46mj49gr2x97hljgsg9wfizgf9l8is-wayland-1.22.0/lib:/nix/store/x8lgc5zis4smwv6j2fpcaryh3mpmb7ki-libsecret-0.21.4/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2/lib:/nix/store/8a58z28s3vih5ahq3m8bkwmapblkqsq2-fontconfig-2.15.0-lib/lib:/nix/store/q30cprlfhac23hwjb91a0zgjbqanlj16-libdbusmenu-glib-16.04.0/lib:/nix/store/aw46mj49gr2x97hljgsg9wfizgf9l8is-wayland-1.22.0/lib:/nix/store/x8lgc5zis4smwv6j2fpcaryh3mpmb7ki-libsecret-0.21.4/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7/lib
    libXext.so.6 -> found: /nix/store/ndrbwvfh7mqi7q84mmxblxjikb3v731x-libXext-1.3.6/lib
    libxcb.so.1 -> found: /nix/store/8lcswha0vn2hcqzl2cr6gpjww59sspy3-libxcb-1.16/lib
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7/lib:/nix/store/ndrbwvfh7mqi7q84mmxblxjikb3v731x-libXext-1.3.6/lib:/nix/store/8lcswha0vn2hcqzl2cr6gpjww59sspy3-libxcb-1.16/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/6nsvqyvmprzsk361fmhfijx1cq2l0lqc-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7/lib:/nix/store/6nsvqyvmprzsk361fmhfijx1cq2l0lqc-libxkbfile-1.1.3/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
setting interpreter of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/bqwpsy99nbgp918w3mwn73jygm1i5ck4-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/pp0jsd045xvfsz60kpbkfxbs9pbpk8z5-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2/lib:/nix/store/8a58z28s3vih5ahq3m8bkwmapblkqsq2-fontconfig-2.15.0-lib/lib:/nix/store/q30cprlfhac23hwjb91a0zgjbqanlj16-libdbusmenu-glib-16.04.0/lib:/nix/store/aw46mj49gr2x97hljgsg9wfizgf9l8is-wayland-1.22.0/lib:/nix/store/x8lgc5zis4smwv6j2fpcaryh3mpmb7ki-libsecret-0.21.4/lib:/nix/store/bqwpsy99nbgp918w3mwn73jygm1i5ck4-zlib-1.3.1/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib:/nix/store/pp0jsd045xvfsz60kpbkfxbs9pbpk8z5-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/6nsvqyvmprzsk361fmhfijx1cq2l0lqc-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a3fhvy76y01zs6dpjcpp4iwpfg4pb4h4-libX11-1.8.7/lib:/nix/store/6nsvqyvmprzsk361fmhfijx1cq2l0lqc-libxkbfile-1.1.3/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/bqwpsy99nbgp918w3mwn73jygm1i5ck4-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/pp0jsd045xvfsz60kpbkfxbs9pbpk8z5-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2/lib:/nix/store/8a58z28s3vih5ahq3m8bkwmapblkqsq2-fontconfig-2.15.0-lib/lib:/nix/store/q30cprlfhac23hwjb91a0zgjbqanlj16-libdbusmenu-glib-16.04.0/lib:/nix/store/aw46mj49gr2x97hljgsg9wfizgf9l8is-wayland-1.22.0/lib:/nix/store/x8lgc5zis4smwv6j2fpcaryh3mpmb7ki-libsecret-0.21.4/lib:/nix/store/bqwpsy99nbgp918w3mwn73jygm1i5ck4-zlib-1.3.1/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib:/nix/store/pp0jsd045xvfsz60kpbkfxbs9pbpk8z5-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/mmccprkxbzn2iqn1rsj3lx32lcrgpg3j-libkrb5-1.21.2/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/bqwpsy99nbgp918w3mwn73jygm1i5ck4-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/klc3y2c97sc22wsv1cjwf4dfwcws095l-systemd-255.2/lib:/nix/store/8a58z28s3vih5ahq3m8bkwmapblkqsq2-fontconfig-2.15.0-lib/lib:/nix/store/q30cprlfhac23hwjb91a0zgjbqanlj16-libdbusmenu-glib-16.04.0/lib:/nix/store/aw46mj49gr2x97hljgsg9wfizgf9l8is-wayland-1.22.0/lib:/nix/store/x8lgc5zis4smwv6j2fpcaryh3mpmb7ki-libsecret-0.21.4/lib:/nix/store/bqwpsy99nbgp918w3mwn73jygm1i5ck4-zlib-1.3.1/lib:/nix/store/alxp4kb0dgfczqwd7xfrpflhq50w0wck-gcc-13.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/gpjqxqbz43d5mk03iy55qs737v9hsp1d-vscode-1.87.2
```
