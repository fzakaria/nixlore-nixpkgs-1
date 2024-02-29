From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.86.2 -> 1.87.0
Date: Thu, 29 Feb 2024 00:26:42 +0000
Message-ID: <292191.c1970160128@nixpkgs.nixlore.dev>
In-Reply-To: <292191@nixpkgs.nixlore.dev>
References: <292191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292191#issuecomment-1970160128
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/2ga7zphccml7fa8p47sp660868v7smwf-VSCode_1.87.0_linux-x64.tar.gz.drv
  /nix/store/rzql0cwy9jqppywafvpscd9p47p9j3hp-code.desktop.drv
  /nix/store/xlh84yip5k899kzjv156sgky1gf1wvfq-code-url-handler.desktop.drv
  /nix/store/f1ql94fnl5dx577fpn7rvfg8m0d3rphd-vscode-1.87.0.drv
these 210 paths will be fetched (103.31 MiB download, 571.36 MiB unpacked):
  /nix/store/54341b5q2wjqrzg27i1vgykswj00h3yh-alsa-lib-1.2.11
  /nix/store/gmb1v3jw09lf1mrp8n9ka19bf8j36n9b-alsa-lib-1.2.11-dev
  /nix/store/4zl386a4mgn82zl6zfg4k396wwcpjnms-alsa-topology-conf-1.2.5.1
  /nix/store/8d4djsm0gjn1nx0rrwdnrbimb5w9vaix-alsa-ucm-conf-1.2.11
  /nix/store/gqf5ixhbfsizc15ndmdnir8bir5b87qj-at-spi2-core-2.50.0
  /nix/store/1w7alvl0ypkcyylv6pjcvc8k75lbls4i-at-spi2-core-2.50.0-dev
  /nix/store/ryw20mwn5z4bgm2gxm3fiypjlaqqwrrv-audit-3.1.2
  /nix/store/qb2nsiinl48lh9bpy2sgyysrm2sklc6n-auto-patchelf-hook
  /nix/store/5insnq2l4x4qjd56n35a23swdmhf5vgz-avahi-0.8
  /nix/store/1ryv6lfa2v3fi0j5w1s15njfy9fk5x84-binutils-wrapper-2.40
  /nix/store/kh542xlg6mgb14xwz22mvqpm8810aidp-bzip2-1.0.8-dev
  /nix/store/jp83hbx84zxiqmpprcj8g5ff0jlmh7rz-cairo-1.18.0
  /nix/store/p78m3rmr5g1xqyizlsbg39cgbvjbjz74-cairo-1.18.0-dev
  /nix/store/k1k7bmmnrhdb9w59a4s79fwqbzv9359a-cracklib-2.9.11
  /nix/store/kxms15w26ay0b8pns8lpaa4pkfqal28q-cryptsetup-2.7.0
  /nix/store/ynhw0hg46as49gi12gh3kz2cxhz2wbqd-cups-2.4.7
  /nix/store/r6pps5pd3ngg0q2yjzk9rk1iw2qvl966-cups-2.4.7-dev
  /nix/store/vvppaypzgg8a0ry5sk5hn6lh2y50ss7c-cups-2.4.7-lib
  /nix/store/mp970g3wljilnkn37ah9gwjj2aqhj0ih-curl-8.6.0
  /nix/store/cqa7d8p2jg7zhi3c3c1h4wc1pazsnr07-curl-8.6.0-bin
  /nix/store/wg14m5x4x1ch1076kl9vrnxfg65005dx-curl-8.6.0-dev
  /nix/store/j6cfl6vqy9iydnli0nz5dgy4cwm94qll-curl-8.6.0-man
  /nix/store/xd7k5f0pjg4qs4ihdyvpq61922lpgvcp-db-4.8.30
  /nix/store/h3zv7932ymvq41z7dh92v02h9pmnb583-dbus-1.14.10
  /nix/store/s3gyml9g2x7124zbghvnzrfifbkhyfnq-dbus-1.14.10-dev
  /nix/store/sfmmrjb9fkr8crkz4h8iz3zgrdc6g5np-dbus-1.14.10-lib
  /nix/store/amlvanjz1nvf4y0cl7df6g2akf2kdfy2-dconf-0.40.0-lib
  /nix/store/yhpn3bdwn5wdzh0sc6bnh573xlknjd8p-dejavu-fonts-minimal-2.37
  /nix/store/01zz9909hq3ir1f39q71gb47s2706grq-desktop-file-utils-0.27
  /nix/store/l3hj8i3qaj2afk8a4gkqx0gw3v1v5pyc-die-hook
  /nix/store/nxgy0s46bw9z3ysqv48nfszbrjxqy2dn-dns-root-data-2023-11-27
  /nix/store/i9ir8hvza01i18jk63r54wflj8fj9316-electron-asar-3.2.4
  /nix/store/vsfmyyvdiri10v11fi7pfmyfbla308h7-elfutils-0.190
  /nix/store/64xwm13bfsjs2xmf1iclhqh32mfzdbc9-expand-response-params
  /nix/store/vfz65n2hxy0r3ss0k9vm2bhnap80w2d3-expat-2.6.0-dev
  /nix/store/asx31yckfq278vbr7xiyv663nqkc8l7g-fontconfig-2.15.0
  /nix/store/8nps3wi9dx76qslmbhfkn5qvyhz9pj3s-fontconfig-2.15.0-bin
  /nix/store/cs16dfmzrrdf88ghkh44vxwd6j17wjzn-fontconfig-2.15.0-dev
  /nix/store/qnwqnsl37hqkxsg9z88aspg1yaxmgj98-fontconfig-2.15.0-lib
  /nix/store/nh0d25z7si5ap98bpgyrfrnqh9zszbkd-freetype-2.13.2
  /nix/store/0bkz0x8vsb92kcr3inkgs0ba2dqlla5a-freetype-2.13.2-dev
  /nix/store/h0zl6c17w6rcw0hhrrc1qyhv13ghsmzf-fribidi-1.0.13
  /nix/store/xx4kw0glrvmnl7lxzqa6kxk30q3z7ylx-fribidi-1.0.13-dev
  /nix/store/jrlkyy3pzizi39lywafsd1psd9vg3p9b-gdk-pixbuf-2.42.10
  /nix/store/jvv5cyrd3mq66lcyhijl57gdhf8fg5c6-gdk-pixbuf-2.42.10-dev
  /nix/store/g0gc1ls4p1rwcx7k5qr153rs71ir8ixn-glib-2.78.4
  /nix/store/i0z5q7g923rplryks7ifnx1fijsx0kc1-glib-2.78.4-bin
  /nix/store/lz55qmq1sdayqvs96lzds4zim6g2m6kz-glib-2.78.4-dev
  /nix/store/sw0wd1grsv2xrf5swlaaaim6wh5jcibx-glibc-iconv-2.38
  /nix/store/k66kv7j7jrgdrv82lw3m7497kaqsnac4-gmp-with-cxx-6.3.0
  /nix/store/ngn2dcks7bhn1lf6aw3i87vxz57bzzbm-gmp-with-cxx-6.3.0-dev
  /nix/store/rw3f56vdxyfpmfw7krzzwlvqvfwg2hgk-gnupg-2.4.4
  /nix/store/zmrilabnz6k27gnz42xmh2kaqg3pcnkq-gnutls-3.8.3
  /nix/store/bg3qymmzpfmv8n0bj8kbv3ha6nas85hf-gobject-introspection-1.78.1
  /nix/store/yc5h39631n1rss0k2wb1gfpi4xfl96hm-graphite2-1.3.14
  /nix/store/yza9lrc5v8g914wfz8abggqbqzn7lcal-graphite2-1.3.14-dev
  /nix/store/8gdcfdqnj9rfbk2833vpbqbj6wc0vpvr-gsettings-desktop-schemas-45.0
  /nix/store/lk8kgif9ynk1l6aiqnbvzvys83n0h956-gtk+3-3.24.41
  /nix/store/ii7ml4bdrpsv1z3qzs9qlfnk7armp2g2-gtk+3-3.24.41-dev
  /nix/store/c7m7x38l8xlxlgqfgca0753pzzhki90r-harfbuzz-8.3.0
  /nix/store/wbnc9vygplxrysw19r0hw9i0d6g7ryac-harfbuzz-8.3.0-dev
  /nix/store/l61c7jsz8g7iimm4vjfbmlc7f41kzvnh-hwdata-0.379
  /nix/store/fwxhlwaqppzsdf1ql8jssjllq8ycgkmz-icu4c-73.2
  /nix/store/m24zpvwc6k1ndipwqc7pwb1cvlrpxdaf-icu4c-73.2-dev
  /nix/store/d6cgcv00y60iagfbm91x8fbhsk149nbd-iptables-1.8.10
  /nix/store/hly3mal15h62q9li0rvhys62mrsvhgp6-iso-codes-4.16.0
  /nix/store/3lz4sl1xq7rfqr5279rj74qqrc7lpsr7-json-c-0.17
  /nix/store/sskwgqnaw7qci7cvdj0lyiawxsagzq75-json-glib-1.8.0
  /nix/store/xav6z6xz0n9bb9zvvvivsjyzyzx4lh9q-libGL-1.7.0
  /nix/store/477xpc7ffpkds6a20v4gdx9hkq2y08kx-libGL-1.7.0-dev
  /nix/store/4jfygyka98g5g4gh30ya4cwf7gvjcbds-libICE-1.1.1
  /nix/store/4d1897c3c2n4smvv8jgj3bxkpnggs5nh-libICE-1.1.1-dev
  /nix/store/m5pmpnlmi2bc7cl0caqpmdgd86ag4w82-libSM-1.2.4
  /nix/store/46bc0iaxlg0fzrgc7gi8bjhysnmzgp5k-libSM-1.2.4-dev
  /nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7
  /nix/store/pirdcrf04q6qm2yq8w6w4gam0ax1vlnd-libX11-1.8.7-dev
  /nix/store/v1bmclspd8lhn7dqifrqh2aaxbnndjvh-libXScrnSaver-1.2.4
  /nix/store/3hqdcdym2v1i2g57xpma73fg5fa4qh3y-libXau-1.0.11
  /nix/store/1jkdxgxri7licnqphwzgm3gr0gp8fhwb-libXau-1.0.11-dev
  /nix/store/a2pck7xhm76ks4p0pcxwxv6i6yngnnsr-libXcomposite-0.4.6
  /nix/store/qh9z9n8gaacphwbsmfs9fy3rjj5hksj5-libXcomposite-0.4.6-dev
  /nix/store/cyzz4amsa0494fw8m8vir942phx4j8c2-libXcursor-1.2.1
  /nix/store/c0nrwcgd1lamm219am68f3db7srldg62-libXcursor-1.2.1-dev
  /nix/store/s1cpf4kb3ijpamc0v6hlc7jjb4lfm44c-libXdamage-1.1.6
  /nix/store/wl0rj6bx8wkn35ra778bz7ncjia9l9f9-libXdamage-1.1.6-dev
  /nix/store/srh9dmhzc1zg1cwmndhagxiaswmjnvmp-libXdmcp-1.1.4
  /nix/store/7zkcm91ylnlip3xp1kn1xrn7d5zqzq1r-libXext-1.3.6
  /nix/store/drz4r0b20cl5r4lsw600h9l59jsanvr6-libXext-1.3.6-dev
  /nix/store/w3cmwg74p7qzbvrchhlnrfxjzqv2wdl1-libXfixes-6.0.1
  /nix/store/caki1i4w96kiqr5flnwh3v8dva70nd5p-libXfixes-6.0.1-dev
  /nix/store/q4fggymyxkhiagpnlxl45p4mczsiknmn-libXft-2.3.8
  /nix/store/l52jky64pp4ghhdncc3f915dhyir0gxs-libXft-2.3.8-dev
  /nix/store/5l428kln1f73p6l9940nnb10xjrczq0h-libXi-1.8.1
  /nix/store/bpq2ax3jks7cam3h3s75xz2jk90ni3f9-libXi-1.8.1-dev
  /nix/store/8pi531z82gi0gpc5hfa6d5k5y842kh4f-libXinerama-1.1.5
  /nix/store/yd5chkgn27ayxlyxm1d92b43sfxijcbs-libXinerama-1.1.5-dev
  /nix/store/xc853d005nwnwngz2fh9alsay280i5rr-libXrandr-1.5.4
  /nix/store/y5645bkjc0k1mxn9p2nkma0qi7h84d2a-libXrandr-1.5.4-dev
  /nix/store/8c4f4sibkn5pwvqrjfbjzd483xd6qjd0-libXrender-0.9.11
  /nix/store/13m2njz5m4wwrmf4n74zmfpcczi6kk8s-libXrender-0.9.11-dev
  /nix/store/0djqa4i973a5sxngnrv15cqlar1y3zhb-libXtst-1.2.4
  /nix/store/sb0s3v1a4a6a8g7hq4gsipg0gc7hcfaz-libXxf86vm-1.1.5
  /nix/store/g96kg0flgdkq9aqyymyhp8vqzlgpdn6x-libXxf86vm-1.1.5-dev
  /nix/store/5ifxpaqf203xbxqga47z8d4g29h18xjx-libapparmor-3.1.7
  /nix/store/vgbv831r5sjcxpw5zyjdh9pvhpcf3sbr-libargon2-20190702
  /nix/store/rkrxij0pi190snzralrcswqvqchaa41f-libassuan-2.5.6
  /nix/store/i31sj33gm6rwy1h1h7jvbrz1xqq3i0j8-libbpf-1.3.0
  /nix/store/05b7f9v95v6m8wlfdrc2bq8nr442zmgp-libcbor-0.10.2
  /nix/store/15ngpdyl9qam73h2ap1xl2bqznwaa7p0-libdaemon-0.14
  /nix/store/8v5iqbyqfvdpjk865ddbc36h0lkx25fy-libdatrie-2019-12-20-lib
  /nix/store/s5vnz6fqh7ik1qb5c45pvdijh797zpbf-libdbusmenu-glib-16.04.0
  /nix/store/1pnrplzkfyp3317ydjm37lizi8lhscg6-libdeflate-1.19
  /nix/store/0jpykszj3h71fmfajgfzmzr167qhak7p-libdrm-2.4.120
  /nix/store/b5m4ssaan4865ihx09dxf6mrl6vsphsx-libdrm-2.4.120-bin
  /nix/store/sg7sijswn5a2mb9ycjbir22mrbgib70n-libdrm-2.4.120-dev
  /nix/store/6v485ckg2z9k9dzg16ybxi84b477vnbk-libelf-0.8.13
  /nix/store/pmblw6dn00sgws2fp4fvgl1q4jly6mls-libepoxy-1.5.10
  /nix/store/f6lp1hj01dbb8847db3gy26x0q9016di-libevent-2.1.12
  /nix/store/7sg7d748qf9lc8cq0ywhs1y2qbxain3n-libffi-3.4.4-dev
  /nix/store/65nr66kzbxgx7qcd6biy1yb7ik08p405-libfido2-1.14.0
  /nix/store/2pzwimd7yj40f32kngjyzxszbd2bp5a2-libgcrypt-1.10.3
  /nix/store/ncwrra4bx8rl39f4bcs4ykav3y98m2lp-libglvnd-1.7.0
  /nix/store/ls29iy0k1lhvwnigkshm6yirsxr1jgn6-libglvnd-1.7.0-dev
  /nix/store/j21z9ckmpbbsxn6ygsdsjwqhagyknz45-libgpg-error-1.47
  /nix/store/4r53v4j1idnm1i4ssdqzh4cn0g7k5slf-libjpeg-turbo-3.0.2
  /nix/store/g4sv5rwvsqb7z0fjabb77xfbkmz2nf9b-libjpeg-turbo-3.0.2-bin
  /nix/store/r2z54nm9xkrz7z6cv09a0g3j3am5chaj-libjpeg-turbo-3.0.2-dev
  /nix/store/h3xykibwm2a4mhwnjdijbld4990bkj34-libkrb5-1.21.2
  /nix/store/ib49n88p3ac641nh9f9r0w8v96g472x4-libkrb5-1.21.2-dev
  /nix/store/2qbi07pp8sjm4qa4vyb5iv5fqdgj3dfh-libmicrohttpd-0.9.71
  /nix/store/8h8vqngzc2mahwilxiywxya7lrxiayl9-libmnl-1.0.5
  /nix/store/siwqb0rb4awngv6xl94z03n0p117yxaj-libnetfilter_conntrack-1.0.9
  /nix/store/zl3slsz44hrjpq2ccvxal06pdl47d3d3-libnfnetlink-1.0.2
  /nix/store/x6q5n6fwv8v1q7warl7yj93h8cgbq1wk-libnftnl-1.2.6
  /nix/store/mmp70z4jd8wc71gnx3ypx8x4fy05k5l1-libnl-3.8.0
  /nix/store/s7xp0fvm460zmhag99xa3wz1dslvpzi5-libpaper-1.1.29
  /nix/store/byllijrdpdyqv8gszfjdq7ndrsjxz2q2-libpcap-1.10.4
  /nix/store/slq4n9fkpn2p430a0xx17b2nimwvs87c-libpciaccess-0.18
  /nix/store/amx4pam12xyavdfkyb3xjmdb9h2wf4hn-libpng-apng-1.6.40
  /nix/store/831hplq82ppf633fv1qchlrsihhkryz4-libpng-apng-1.6.40-dev
  /nix/store/9m3f8rq1di68jawhy1r8y5hkvlahglh4-libpwquality-1.4.5-lib
  /nix/store/y70dn4x8rgs0dsskrx0kjvrchdvsi83h-librsvg-2.57.1
  /nix/store/si9v0ifhw0i6xka566kgxxlcz8h1n0j5-librsvg-2.57.1-dev
  /nix/store/9wv0k4b7hrzhj19a1k7vflsh2af0rw25-libsecret-0.21.3
  /nix/store/byi5i6jcv02hiyjmjgrjcws3h0i8c8q3-libsecret-0.21.3-dev
  /nix/store/8krrw01r9f9miknllr5d95dndk6zrnfm-libselinux-3.6
  /nix/store/mkh7ify3rlb46svdpa08d9jiv9z6pg0i-libsoup-2.74.3
  /nix/store/jblnwvhm8nb0j7l6h7cb65nv0r5wzm41-libsoup-3.4.4
  /nix/store/v62kjr3g13qm21ikk0snkjjg9xwqha38-libssh2-1.11.0
  /nix/store/fsq5v5s57l2vyys8qbxrfd6f0k0hffg2-libssh2-1.11.0-dev
  /nix/store/nk9mxqw4692hx7zaipswl2n8f3m2c4q3-libtasn1-4.19.0
  /nix/store/w9806v81b4h6nxq0b77xpbvwsb1g6kb8-libthai-0.1.29
  /nix/store/86fak7jlv7k387gin1b068b0f5mb3c7l-libtiff-4.6.0
  /nix/store/8ncfqxznpbifd97ly359xd6dbll3wqix-libtiff-4.6.0-bin
  /nix/store/b1a4g7a7cxh1sl0y4rzbqyc4nmxhi874-libtiff-4.6.0-dev
  /nix/store/163k43xjfnqkzqjgm0xf083zlscz9naw-libusb-1.0.27
  /nix/store/ayl3qrwyc007w8hv9djm07519sl3pmha-libuv-1.48.0
  /nix/store/s6xy6avacx8r67a4vv4bgi5halsp4rs3-libuv-1.48.0-dev
  /nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16
  /nix/store/hdzim0zvasrzw9mzh1c4qsqa9d3r5afq-libxcb-1.16-dev
  /nix/store/w9vx36lxhz4p9z3dj3i3496l2rmfddl0-libxkbcommon-1.5.0
  /nix/store/1zlv9jk01pqsw6prwsipsiyp7mc2lhwm-libxkbfile-1.1.3
  /nix/store/s5kgsgxls79qgq04p09b5c4nympl7fib-libxkbfile-1.1.3-dev
  /nix/store/2ihac12p9427ggs7lpkn308zkgcr50lr-libxshmfence-1.3.2
  /nix/store/yyp7a35hfq7aspk8xl1nknw5h9f7chad-libxshmfence-1.3.2-dev
  /nix/store/3l0hv5mgdfqgmnd2vd1zv4v7sfrj6nbi-linux-pam-1.6.0
  /nix/store/gs9xfr35ydwhznfrc5w3skg55rmgi89w-lvm2-2.03.23-lib
  /nix/store/qyh61bhf3s7jgmczpmdq5ps72xqizsnq-make-shell-wrapper-hook
  /nix/store/ax9952vwkgzv8af9k5dasbabdr51xcz8-mesa-24.0.1
  /nix/store/mvx2kgk77pfghjpyfig9r6929xq9a062-mesa-24.0.1-dev
  /nix/store/aks687wvpx3pvads2cdjss6iwjybfi4w-mirrors-list
  /nix/store/ps6lz75yc3b31rn4lxy96zvx4xyrwrci-nettle-3.9.1
  /nix/store/i6brqyk83yvcn3s7gsya8zw6nj69c7xl-nghttp2-1.59.0
  /nix/store/ki6ndin3dr8n0m4wqjwfdxax826g6ydy-nghttp2-1.59.0-dev
  /nix/store/cwyr122i3hwj3k05r5gs55zgb3243k87-nghttp2-1.59.0-lib
  /nix/store/vz13mi0w75q96sfjxz2ylnv8812hvf34-nodejs-20.11.1
  /nix/store/hzraqmz3is1wcm09k81y64jibcqcxikd-npth-1.6
  /nix/store/4cgch94swgii923pk75mc41d7akr46ri-nspr-4.35
  /nix/store/lqbi35bwcha3yijgs6nvkqvj83nl0728-nspr-4.35-dev
  /nix/store/hyr1b63j0l61vy9l0f8idp12q6wv6flb-nss-3.90.2
  /nix/store/mhv0iw69ykj1abfl9ljd3g7w5x5r7zdh-nss-3.90.2-dev
  /nix/store/gfi1mbnaf1229j9lbailqfal8fgql52r-openssl-3.0.13
  /nix/store/p39y547kl35m6jh4plvlzhwyydymazha-openssl-3.0.13-bin
  /nix/store/m5m7rybxpry1vx3a5kq6g895vkr73a1s-openssl-3.0.13-dev
  /nix/store/x5lna88c83xbbsr5c1fn5s91zv3wr3kv-p11-kit-0.25.3
  /nix/store/ahf3r66zp3c8hg0y9b151xr29x8b6gjv-pango-1.51.0
  /nix/store/6iy4y2lb6644wilpikqi9vn4xcr80a51-pango-1.51.0-bin
  /nix/store/03rhvhl5a3g9vry2njzmva7h27vimvcx-pango-1.51.0-dev
  /nix/store/ycshl3x5fzn8b8c83k2px4536j1bjzxy-pcsclite-2.0.1-lib
  /nix/store/mk3hpjywv0hkkn2bwplcb9lwvzsv2j0i-pixman-0.43.2
  /nix/store/gihvpmbcmsy5kndbggqdj1a73wk9q4w5-python3-3.11.8-env
  /nix/store/h0xdylcbxj543vb4vdlrrc4b9qk1iqly-python3.11-pyelftools-0.30
  /nix/store/irfn5mzbf2051ngh6yjrjy6j4c3xl77h-qrencode-4.1.1
  /nix/store/pgkbvml3qyzgq5bjf1q2vbm7wr0s0kv4-ripgrep-14.1.0
  /nix/store/skxbg344dmhw30k95y1cwlbi30m7klzb-shared-mime-info-2.4
  /nix/store/s5dx34869kl4fd5p913j5mis32c7f98k-systemd-255.2
  /nix/store/nwx0v2d4s51q90bywd1bd4w01a7xddgf-systemd-255.2-dev
  /nix/store/kynh7h0jd0vgvfj4ysm99z5405wwx7d1-systemd-minimal-libs-255.2
  /nix/store/4rfh0gvxjh7qxb7m5bgw6sbrbiz5y3b4-tpm2-tss-4.0.1
  /nix/store/fm7r0lzqdnnwwa8iqcn2gkn5maknff58-tracker-3.6.0
  /nix/store/wd82kww3pag2yp5fknzy58ya2b7lv4x9-unbound-1.19.1-lib
  /nix/store/61s4ss2mivplziqlccdnd5xfndrx266w-unzip-6.0
  /nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0
  /nix/store/yy6nwcb3k3bx1rv77n4qjgj7gdmnlk5b-wayland-1.22.0-bin
  /nix/store/13ay8131gj00mjz9vmg37ypqyb5pppms-wayland-1.22.0-dev
  /nix/store/2rnny7gvwn2mdrmiaysb5z5pdgjl4rly-wayland-protocols-1.33
  /nix/store/df3bacnw8521fksmdlnrv9hq73f2vlqa-wrap-gapps-hook
  /nix/store/v3s6f9bnlc33xnfqda3rsc72q1y7i8p9-xkeyboard-config-2.41
  /nix/store/hkkwx6m0g0hz87ckjzmyvzxj2gr9fnzn-xorgproto-2023.2
  /nix/store/cyxbqa1v3bphanvzp43jpq0b5nij0jxn-xz-5.4.6-dev
copying path '/nix/store/yhpn3bdwn5wdzh0sc6bnh573xlknjd8p-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/hkkwx6m0g0hz87ckjzmyvzxj2gr9fnzn-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4zl386a4mgn82zl6zfg4k396wwcpjnms-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8d4djsm0gjn1nx0rrwdnrbimb5w9vaix-alsa-ucm-conf-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/ryw20mwn5z4bgm2gxm3fiypjlaqqwrrv-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/l3hj8i3qaj2afk8a4gkqx0gw3v1v5pyc-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/8gdcfdqnj9rfbk2833vpbqbj6wc0vpvr-gsettings-desktop-schemas-45.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pgkbvml3qyzgq5bjf1q2vbm7wr0s0kv4-ripgrep-14.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/61s4ss2mivplziqlccdnd5xfndrx266w-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2rnny7gvwn2mdrmiaysb5z5pdgjl4rly-wayland-protocols-1.33' from 'https://cache.nixos.org'...
copying path '/nix/store/xd7k5f0pjg4qs4ihdyvpq61922lpgvcp-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/nxgy0s46bw9z3ysqv48nfszbrjxqy2dn-dns-root-data-2023-11-27' from 'https://cache.nixos.org'...
copying path '/nix/store/vsfmyyvdiri10v11fi7pfmyfbla308h7-elfutils-0.190' from 'https://cache.nixos.org'...
copying path '/nix/store/64xwm13bfsjs2xmf1iclhqh32mfzdbc9-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/hly3mal15h62q9li0rvhys62mrsvhgp6-iso-codes-4.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kh542xlg6mgb14xwz22mvqpm8810aidp-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j6cfl6vqy9iydnli0nz5dgy4cwm94qll-curl-8.6.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/k1k7bmmnrhdb9w59a4s79fwqbzv9359a-cracklib-2.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/vfz65n2hxy0r3ss0k9vm2bhnap80w2d3-expat-2.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/asx31yckfq278vbr7xiyv663nqkc8l7g-fontconfig-2.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1ryv6lfa2v3fi0j5w1s15njfy9fk5x84-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/h0zl6c17w6rcw0hhrrc1qyhv13ghsmzf-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/54341b5q2wjqrzg27i1vgykswj00h3yh-alsa-lib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/sw0wd1grsv2xrf5swlaaaim6wh5jcibx-glibc-iconv-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/k66kv7j7jrgdrv82lw3m7497kaqsnac4-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yc5h39631n1rss0k2wb1gfpi4xfl96hm-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/l61c7jsz8g7iimm4vjfbmlc7f41kzvnh-hwdata-0.379' from 'https://cache.nixos.org'...
copying path '/nix/store/fwxhlwaqppzsdf1ql8jssjllq8ycgkmz-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3lz4sl1xq7rfqr5279rj74qqrc7lpsr7-json-c-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/xx4kw0glrvmnl7lxzqa6kxk30q3z7ylx-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4jfygyka98g5g4gh30ya4cwf7gvjcbds-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3hqdcdym2v1i2g57xpma73fg5fa4qh3y-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/srh9dmhzc1zg1cwmndhagxiaswmjnvmp-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/yza9lrc5v8g914wfz8abggqbqzn7lcal-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5ifxpaqf203xbxqga47z8d4g29h18xjx-libapparmor-3.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/vgbv831r5sjcxpw5zyjdh9pvhpcf3sbr-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/1jkdxgxri7licnqphwzgm3gr0gp8fhwb-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4d1897c3c2n4smvv8jgj3bxkpnggs5nh-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m5pmpnlmi2bc7cl0caqpmdgd86ag4w82-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/05b7f9v95v6m8wlfdrc2bq8nr442zmgp-libcbor-0.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/15ngpdyl9qam73h2ap1xl2bqznwaa7p0-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/8v5iqbyqfvdpjk865ddbc36h0lkx25fy-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ngn2dcks7bhn1lf6aw3i87vxz57bzzbm-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1pnrplzkfyp3317ydjm37lizi8lhscg6-libdeflate-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/i31sj33gm6rwy1h1h7jvbrz1xqq3i0j8-libbpf-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6v485ckg2z9k9dzg16ybxi84b477vnbk-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/46bc0iaxlg0fzrgc7gi8bjhysnmzgp5k-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gmb1v3jw09lf1mrp8n9ka19bf8j36n9b-alsa-lib-1.2.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f6lp1hj01dbb8847db3gy26x0q9016di-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/7sg7d748qf9lc8cq0ywhs1y2qbxain3n-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j21z9ckmpbbsxn6ygsdsjwqhagyknz45-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/4r53v4j1idnm1i4ssdqzh4cn0g7k5slf-libjpeg-turbo-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/h3xykibwm2a4mhwnjdijbld4990bkj34-libkrb5-1.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/8h8vqngzc2mahwilxiywxya7lrxiayl9-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/zl3slsz44hrjpq2ccvxal06pdl47d3d3-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mmp70z4jd8wc71gnx3ypx8x4fy05k5l1-libnl-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/s7xp0fvm460zmhag99xa3wz1dslvpzi5-libpaper-1.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/amx4pam12xyavdfkyb3xjmdb9h2wf4hn-libpng-apng-1.6.40' from 'https://cache.nixos.org'...
copying path '/nix/store/8krrw01r9f9miknllr5d95dndk6zrnfm-libselinux-3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/nk9mxqw4692hx7zaipswl2n8f3m2c4q3-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/x6q5n6fwv8v1q7warl7yj93h8cgbq1wk-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/w9806v81b4h6nxq0b77xpbvwsb1g6kb8-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/ayl3qrwyc007w8hv9djm07519sl3pmha-libuv-1.48.0' from 'https://cache.nixos.org'...
copying path '/nix/store/siwqb0rb4awngv6xl94z03n0p117yxaj-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/rkrxij0pi190snzralrcswqvqchaa41f-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/2pzwimd7yj40f32kngjyzxszbd2bp5a2-libgcrypt-1.10.3' from 'https://cache.nixos.org'...
copying path '/nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16' from 'https://cache.nixos.org'...
copying path '/nix/store/nh0d25z7si5ap98bpgyrfrnqh9zszbkd-freetype-2.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/g4sv5rwvsqb7z0fjabb77xfbkmz2nf9b-libjpeg-turbo-3.0.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/831hplq82ppf633fv1qchlrsihhkryz4-libpng-apng-1.6.40-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/slq4n9fkpn2p430a0xx17b2nimwvs87c-libpciaccess-0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/86fak7jlv7k387gin1b068b0f5mb3c7l-libtiff-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/byllijrdpdyqv8gszfjdq7ndrsjxz2q2-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/g0gc1ls4p1rwcx7k5qr153rs71ir8ixn-glib-2.78.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ib49n88p3ac641nh9f9r0w8v96g472x4-libkrb5-1.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2ihac12p9427ggs7lpkn308zkgcr50lr-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/s6xy6avacx8r67a4vv4bgi5halsp4rs3-libuv-1.48.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3l0hv5mgdfqgmnd2vd1zv4v7sfrj6nbi-linux-pam-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qyh61bhf3s7jgmczpmdq5ps72xqizsnq-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/0jpykszj3h71fmfajgfzmzr167qhak7p-libdrm-2.4.120' from 'https://cache.nixos.org'...
copying path '/nix/store/r2z54nm9xkrz7z6cv09a0g3j3am5chaj-libjpeg-turbo-3.0.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ps6lz75yc3b31rn4lxy96zvx4xyrwrci-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/aks687wvpx3pvads2cdjss6iwjybfi4w-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/hdzim0zvasrzw9mzh1c4qsqa9d3r5afq-libxcb-1.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yyp7a35hfq7aspk8xl1nknw5h9f7chad-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8ncfqxznpbifd97ly359xd6dbll3wqix-libtiff-4.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/i6brqyk83yvcn3s7gsya8zw6nj69c7xl-nghttp2-1.59.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cwyr122i3hwj3k05r5gs55zgb3243k87-nghttp2-1.59.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/d6cgcv00y60iagfbm91x8fbhsk149nbd-iptables-1.8.10' from 'https://cache.nixos.org'...
copying path '/nix/store/qnwqnsl37hqkxsg9z88aspg1yaxmgj98-fontconfig-2.15.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/0bkz0x8vsb92kcr3inkgs0ba2dqlla5a-freetype-2.13.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hzraqmz3is1wcm09k81y64jibcqcxikd-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/b5m4ssaan4865ihx09dxf6mrl6vsphsx-libdrm-2.4.120-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4cgch94swgii923pk75mc41d7akr46ri-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/ax9952vwkgzv8af9k5dasbabdr51xcz8-mesa-24.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gfi1mbnaf1229j9lbailqfal8fgql52r-openssl-3.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/x5lna88c83xbbsr5c1fn5s91zv3wr3kv-p11-kit-0.25.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ycshl3x5fzn8b8c83k2px4536j1bjzxy-pcsclite-2.0.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ki6ndin3dr8n0m4wqjwfdxax826g6ydy-nghttp2-1.59.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mk3hpjywv0hkkn2bwplcb9lwvzsv2j0i-pixman-0.43.2' from 'https://cache.nixos.org'...
copying path '/nix/store/9m3f8rq1di68jawhy1r8y5hkvlahglh4-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/8nps3wi9dx76qslmbhfkn5qvyhz9pj3s-fontconfig-2.15.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rw3f56vdxyfpmfw7krzzwlvqvfwg2hgk-gnupg-2.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/h0xdylcbxj543vb4vdlrrc4b9qk1iqly-python3.11-pyelftools-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/sg7sijswn5a2mb9ycjbir22mrbgib70n-libdrm-2.4.120-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lqbi35bwcha3yijgs6nvkqvj83nl0728-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/irfn5mzbf2051ngh6yjrjy6j4c3xl77h-qrencode-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4rfh0gvxjh7qxb7m5bgw6sbrbiz5y3b4-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wd82kww3pag2yp5fknzy58ya2b7lv4x9-unbound-1.19.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/kynh7h0jd0vgvfj4ysm99z5405wwx7d1-systemd-minimal-libs-255.2' from 'https://cache.nixos.org'...
copying path '/nix/store/yy6nwcb3k3bx1rv77n4qjgj7gdmnlk5b-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/sfmmrjb9fkr8crkz4h8iz3zgrdc6g5np-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/cs16dfmzrrdf88ghkh44vxwd6j17wjzn-fontconfig-2.15.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pirdcrf04q6qm2yq8w6w4gam0ax1vlnd-libX11-1.8.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7zkcm91ylnlip3xp1kn1xrn7d5zqzq1r-libXext-1.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/w3cmwg74p7qzbvrchhlnrfxjzqv2wdl1-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/a2pck7xhm76ks4p0pcxwxv6i6yngnnsr-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/8c4f4sibkn5pwvqrjfbjzd483xd6qjd0-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/1zlv9jk01pqsw6prwsipsiyp7mc2lhwm-libxkbfile-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/13ay8131gj00mjz9vmg37ypqyb5pppms-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v3s6f9bnlc33xnfqda3rsc72q1y7i8p9-xkeyboard-config-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/h3zv7932ymvq41z7dh92v02h9pmnb583-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/cyxbqa1v3bphanvzp43jpq0b5nij0jxn-xz-5.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gihvpmbcmsy5kndbggqdj1a73wk9q4w5-python3-3.11.8-env' from 'https://cache.nixos.org'...
copying path '/nix/store/65nr66kzbxgx7qcd6biy1yb7ik08p405-libfido2-1.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/163k43xjfnqkzqjgm0xf083zlscz9naw-libusb-1.0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/zmrilabnz6k27gnz42xmh2kaqg3pcnkq-gnutls-3.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/s1cpf4kb3ijpamc0v6hlc7jjb4lfm44c-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/caki1i4w96kiqr5flnwh3v8dva70nd5p-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v1bmclspd8lhn7dqifrqh2aaxbnndjvh-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/drz4r0b20cl5r4lsw600h9l59jsanvr6-libXext-1.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cyzz4amsa0494fw8m8vir942phx4j8c2-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/q4fggymyxkhiagpnlxl45p4mczsiknmn-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/5insnq2l4x4qjd56n35a23swdmhf5vgz-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/jp83hbx84zxiqmpprcj8g5ff0jlmh7rz-cairo-1.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/amlvanjz1nvf4y0cl7df6g2akf2kdfy2-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/01zz9909hq3ir1f39q71gb47s2706grq-desktop-file-utils-0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/s3gyml9g2x7124zbghvnzrfifbkhyfnq-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jrlkyy3pzizi39lywafsd1psd9vg3p9b-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/i0z5q7g923rplryks7ifnx1fijsx0kc1-glib-2.78.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/c7m7x38l8xlxlgqfgca0753pzzhki90r-harfbuzz-8.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qb2nsiinl48lh9bpy2sgyysrm2sklc6n-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/sskwgqnaw7qci7cvdj0lyiawxsagzq75-json-glib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qh9z9n8gaacphwbsmfs9fy3rjj5hksj5-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c0nrwcgd1lamm219am68f3db7srldg62-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wl0rj6bx8wkn35ra778bz7ncjia9l9f9-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5l428kln1f73p6l9940nnb10xjrczq0h-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8pi531z82gi0gpc5hfa6d5k5y842kh4f-libXinerama-1.1.5' from 'https://cache.nixos.org'...
building '/nix/store/xlh84yip5k899kzjv156sgky1gf1wvfq-code-url-handler.desktop.drv'...
building '/nix/store/rzql0cwy9jqppywafvpscd9p47p9j3hp-code.desktop.drv'...
copying path '/nix/store/xc853d005nwnwngz2fh9alsay280i5rr-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/13m2njz5m4wwrmf4n74zmfpcczi6kk8s-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
/nix/store/09363kj9l0ca4i8h1sg5rgickizkydbm-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/jx5plajk9bnvyh2afnj4zrm4c273d6zq-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/sb0s3v1a4a6a8g7hq4gsipg0gc7hcfaz-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ncwrra4bx8rl39f4bcs4ykav3y98m2lp-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mkh7ify3rlb46svdpa08d9jiv9z6pg0i-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/w9vx36lxhz4p9z3dj3i3496l2rmfddl0-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jblnwvhm8nb0j7l6h7cb65nv0r5wzm41-libsoup-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/hyr1b63j0l61vy9l0f8idp12q6wv6flb-nss-3.90.2' from 'https://cache.nixos.org'...
copying path '/nix/store/b1a4g7a7cxh1sl0y4rzbqyc4nmxhi874-libtiff-4.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lz55qmq1sdayqvs96lzds4zim6g2m6kz-glib-2.78.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gs9xfr35ydwhznfrc5w3skg55rmgi89w-lvm2-2.03.23-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/9wv0k4b7hrzhj19a1k7vflsh2af0rw25-libsecret-0.21.3' from 'https://cache.nixos.org'...
copying path '/nix/store/v62kjr3g13qm21ikk0snkjjg9xwqha38-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/s5kgsgxls79qgq04p09b5c4nympl7fib-libxkbfile-1.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l52jky64pp4ghhdncc3f915dhyir0gxs-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bpq2ax3jks7cam3h3s75xz2jk90ni3f9-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vvppaypzgg8a0ry5sk5hn6lh2y50ss7c-cups-2.4.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/bg3qymmzpfmv8n0bj8kbv3ha6nas85hf-gobject-introspection-1.78.1' from 'https://cache.nixos.org'...
copying path '/nix/store/mp970g3wljilnkn37ah9gwjj2aqhj0ih-curl-8.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yd5chkgn27ayxlyxm1d92b43sfxijcbs-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kxms15w26ay0b8pns8lpaa4pkfqal28q-cryptsetup-2.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0djqa4i973a5sxngnrv15cqlar1y3zhb-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/y5645bkjc0k1mxn9p2nkma0qi7h84d2a-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g96kg0flgdkq9aqyymyhp8vqzlgpdn6x-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s5vnz6fqh7ik1qb5c45pvdijh797zpbf-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2qbi07pp8sjm4qa4vyb5iv5fqdgj3dfh-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/p39y547kl35m6jh4plvlzhwyydymazha-openssl-3.0.13-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mvx2kgk77pfghjpyfig9r6929xq9a062-mesa-24.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/skxbg344dmhw30k95y1cwlbi30m7klzb-shared-mime-info-2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/xav6z6xz0n9bb9zvvvivsjyzyzx4lh9q-libGL-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ls29iy0k1lhvwnigkshm6yirsxr1jgn6-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pmblw6dn00sgws2fp4fvgl1q4jly6mls-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/cqa7d8p2jg7zhi3c3c1h4wc1pazsnr07-curl-8.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/wbnc9vygplxrysw19r0hw9i0d6g7ryac-harfbuzz-8.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ahf3r66zp3c8hg0y9b151xr29x8b6gjv-pango-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ynhw0hg46as49gi12gh3kz2cxhz2wbqd-cups-2.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/m5m7rybxpry1vx3a5kq6g895vkr73a1s-openssl-3.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s5dx34869kl4fd5p913j5mis32c7f98k-systemd-255.2' from 'https://cache.nixos.org'...
copying path '/nix/store/477xpc7ffpkds6a20v4gdx9hkq2y08kx-libGL-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p78m3rmr5g1xqyizlsbg39cgbvjbjz74-cairo-1.18.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/byi5i6jcv02hiyjmjgrjcws3h0i8c8q3-libsecret-0.21.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jvv5cyrd3mq66lcyhijl57gdhf8fg5c6-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/y70dn4x8rgs0dsskrx0kjvrchdvsi83h-librsvg-2.57.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6iy4y2lb6644wilpikqi9vn4xcr80a51-pango-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mhv0iw69ykj1abfl9ljd3g7w5x5r7zdh-nss-3.90.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/03rhvhl5a3g9vry2njzmva7h27vimvcx-pango-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fm7r0lzqdnnwwa8iqcn2gkn5maknff58-tracker-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/m24zpvwc6k1ndipwqc7pwb1cvlrpxdaf-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fsq5v5s57l2vyys8qbxrfd6f0k0hffg2-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wg14m5x4x1ch1076kl9vrnxfg65005dx-curl-8.6.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/2ga7zphccml7fa8p47sp660868v7smwf-VSCode_1.87.0_linux-x64.tar.gz.drv'...
copying path '/nix/store/vz13mi0w75q96sfjxz2ylnv8812hvf34-nodejs-20.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/si9v0ifhw0i6xka566kgxxlcz8h1n0j5-librsvg-2.57.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r6pps5pd3ngg0q2yjzk9rk1iw2qvl966-cups-2.4.7-dev' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.87.0/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   163  100   163    0     0   1809      0 --:--:-- --:--:-- --:--:--  1831
copying path '/nix/store/gqf5ixhbfsizc15ndmdnir8bir5b87qj-at-spi2-core-2.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nwx0v2d4s51q90bywd1bd4w01a7xddgf-systemd-255.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1w7alvl0ypkcyylv6pjcvc8k75lbls4i-at-spi2-core-2.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lk8kgif9ynk1l6aiqnbvzvys83n0h956-gtk+3-3.24.41' from 'https://cache.nixos.org'...
100  134M  100  134M    0     0   127M      0  0:00:01  0:00:01 --:--:--  196M
copying path '/nix/store/i9ir8hvza01i18jk63r54wflj8fj9316-electron-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ii7ml4bdrpsv1z3qzs9qlfnk7armp2g2-gtk+3-3.24.41-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/df3bacnw8521fksmdlnrv9hq73f2vlqa-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/f1ql94fnl5dx577fpn7rvfg8m0d3rphd-vscode-1.87.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/inrpg8dx4brbsfay35r4841s4hyqkhxl-VSCode_1.87.0_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1709077346 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/code
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/libEGL.so
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/libGLESv2.so
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/libvulkan.so.1
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/libffmpeg.so
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/chrome-sandbox
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/bin/code-tunnel
checking for references to /build/ in /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0...
patching script interpreter paths in /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/bash"
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/bash"
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/sh"
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/sh"
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/sh"
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/sh"
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/sh"
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/sh"
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/sh"
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/bash"
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/sh"
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/61s4ss2mivplziqlccdnd5xfndrx266w-unzip-6.0/lib'),
          PosixPath('/nix/store/qb2nsiinl48lh9bpy2sgyysrm2sklc6n-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/1ryv6lfa2v3fi0j5w1s15njfy9fk5x84-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/i9ir8hvza01i18jk63r54wflj8fj9316-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/df3bacnw8521fksmdlnrv9hq73f2vlqa-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/qyh61bhf3s7jgmczpmdq5ps72xqizsnq-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/l3hj8i3qaj2afk8a4gkqx0gw3v1v5pyc-die-hook/lib'),
          PosixPath('/nix/store/ii7ml4bdrpsv1z3qzs9qlfnk7armp2g2-gtk+3-3.24.41-dev/lib'),
          PosixPath('/nix/store/1w7alvl0ypkcyylv6pjcvc8k75lbls4i-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/s3gyml9g2x7124zbghvnzrfifbkhyfnq-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/vfz65n2hxy0r3ss0k9vm2bhnap80w2d3-expat-2.6.0-dev/lib'),
          PosixPath('/nix/store/rf6ks8cj035fc6p1prv6alvnl161hilr-expat-2.6.0/lib'),
          PosixPath('/nix/store/sfmmrjb9fkr8crkz4h8iz3zgrdc6g5np-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/h3zv7932ymvq41z7dh92v02h9pmnb583-dbus-1.14.10/lib'),
          PosixPath('/nix/store/lz55qmq1sdayqvs96lzds4zim6g2m6kz-glib-2.78.4-dev/lib'),
          PosixPath('/nix/store/hwlm6akqm83lapl79y8r9r2vw741sppd-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/bnqa606cwwff6ja8l6gz7milm7ajd1zi-zlib-1.3.1/lib'),
          PosixPath('/nix/store/7sg7d748qf9lc8cq0ywhs1y2qbxain3n-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/5r3r06j8hzvb2cm0sjhdadgdmzrfh3nj-libffi-3.4.4/lib'),
          PosixPath('/nix/store/zd1a9i36yqs6bfamfqa3hbxf7a2si2vq-gettext-0.21.1/lib'),
          PosixPath('/nix/store/sw0wd1grsv2xrf5swlaaaim6wh5jcibx-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/i0z5q7g923rplryks7ifnx1fijsx0kc1-glib-2.78.4-bin/lib'),
          PosixPath('/nix/store/g0gc1ls4p1rwcx7k5qr153rs71ir8ixn-glib-2.78.4/lib'),
          PosixPath('/nix/store/gqf5ixhbfsizc15ndmdnir8bir5b87qj-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/p78m3rmr5g1xqyizlsbg39cgbvjbjz74-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/cs16dfmzrrdf88ghkh44vxwd6j17wjzn-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/0bkz0x8vsb92kcr3inkgs0ba2dqlla5a-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/kh542xlg6mgb14xwz22mvqpm8810aidp-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/b0gdx2hz2nyf9ap2n0zixczc7k2kqk9j-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/qnmpyjc4ambvwswqgscjq85qqgvwdyh3-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/9kk0fm2s7c3269ph62av2l8hf95356ab-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/ys38fd9sl7b8iylz16jawm94xfzgyzgq-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/q3cy5qh090yxjj1z6n9psha713yzjp4d-brotli-1.1.0/lib'),
          PosixPath('/nix/store/831hplq82ppf633fv1qchlrsihhkryz4-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/amx4pam12xyavdfkyb3xjmdb9h2wf4hn-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/nh0d25z7si5ap98bpgyrfrnqh9zszbkd-freetype-2.13.2/lib'),
          PosixPath('/nix/store/8nps3wi9dx76qslmbhfkn5qvyhz9pj3s-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/qnwqnsl37hqkxsg9z88aspg1yaxmgj98-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/mk3hpjywv0hkkn2bwplcb9lwvzsv2j0i-pixman-0.43.2/lib'),
          PosixPath('/nix/store/drz4r0b20cl5r4lsw600h9l59jsanvr6-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/hkkwx6m0g0hz87ckjzmyvzxj2gr9fnzn-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/1jkdxgxri7licnqphwzgm3gr0gp8fhwb-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/3hqdcdym2v1i2g57xpma73fg5fa4qh3y-libXau-1.0.11/lib'),
          PosixPath('/nix/store/7zkcm91ylnlip3xp1kn1xrn7d5zqzq1r-libXext-1.3.6/lib'),
          PosixPath('/nix/store/13m2njz5m4wwrmf4n74zmfpcczi6kk8s-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/pirdcrf04q6qm2yq8w6w4gam0ax1vlnd-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/hdzim0zvasrzw9mzh1c4qsqa9d3r5afq-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib'),
          PosixPath('/nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib'),
          PosixPath('/nix/store/8c4f4sibkn5pwvqrjfbjzd483xd6qjd0-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/jp83hbx84zxiqmpprcj8g5ff0jlmh7rz-cairo-1.18.0/lib'),
          PosixPath('/nix/store/xx4kw0glrvmnl7lxzqa6kxk30q3z7ylx-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/h0zl6c17w6rcw0hhrrc1qyhv13ghsmzf-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/jvv5cyrd3mq66lcyhijl57gdhf8fg5c6-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/b1a4g7a7cxh1sl0y4rzbqyc4nmxhi874-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/1pnrplzkfyp3317ydjm37lizi8lhscg6-libdeflate-1.19/lib'),
          PosixPath('/nix/store/r2z54nm9xkrz7z6cv09a0g3j3am5chaj-libjpeg-turbo-3.0.2-dev/lib'),
          PosixPath('/nix/store/g4sv5rwvsqb7z0fjabb77xfbkmz2nf9b-libjpeg-turbo-3.0.2-bin/lib'),
          PosixPath('/nix/store/4r53v4j1idnm1i4ssdqzh4cn0g7k5slf-libjpeg-turbo-3.0.2/lib'),
          PosixPath('/nix/store/cyxbqa1v3bphanvzp43jpq0b5nij0jxn-xz-5.4.6-dev/lib'),
          PosixPath('/nix/store/xl7x35n2v2m398hki8q4ib235zn3hv20-xz-5.4.6-bin/lib'),
          PosixPath('/nix/store/g2pj8l10qd9ikcri4s04bj762k9qx81z-xz-5.4.6/lib'),
          PosixPath('/nix/store/8ncfqxznpbifd97ly359xd6dbll3wqix-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/86fak7jlv7k387gin1b068b0f5mb3c7l-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/jrlkyy3pzizi39lywafsd1psd9vg3p9b-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/8gdcfdqnj9rfbk2833vpbqbj6wc0vpvr-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/4d1897c3c2n4smvv8jgj3bxkpnggs5nh-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/4jfygyka98g5g4gh30ya4cwf7gvjcbds-libICE-1.1.1/lib'),
          PosixPath('/nix/store/46bc0iaxlg0fzrgc7gi8bjhysnmzgp5k-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/m5pmpnlmi2bc7cl0caqpmdgd86ag4w82-libSM-1.2.4/lib'),
          PosixPath('/nix/store/qh9z9n8gaacphwbsmfs9fy3rjj5hksj5-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/caki1i4w96kiqr5flnwh3v8dva70nd5p-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/w3cmwg74p7qzbvrchhlnrfxjzqv2wdl1-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/a2pck7xhm76ks4p0pcxwxv6i6yngnnsr-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/c0nrwcgd1lamm219am68f3db7srldg62-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/cyzz4amsa0494fw8m8vir942phx4j8c2-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/wl0rj6bx8wkn35ra778bz7ncjia9l9f9-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/s1cpf4kb3ijpamc0v6hlc7jjb4lfm44c-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/bpq2ax3jks7cam3h3s75xz2jk90ni3f9-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/5l428kln1f73p6l9940nnb10xjrczq0h-libXi-1.8.1/lib'),
          PosixPath('/nix/store/y5645bkjc0k1mxn9p2nkma0qi7h84d2a-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/xc853d005nwnwngz2fh9alsay280i5rr-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/03rhvhl5a3g9vry2njzmva7h27vimvcx-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/wbnc9vygplxrysw19r0hw9i0d6g7ryac-harfbuzz-8.3.0-dev/lib'),
          PosixPath('/nix/store/yza9lrc5v8g914wfz8abggqbqzn7lcal-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/yc5h39631n1rss0k2wb1gfpi4xfl96hm-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/c7m7x38l8xlxlgqfgca0753pzzhki90r-harfbuzz-8.3.0/lib'),
          PosixPath('/nix/store/l52jky64pp4ghhdncc3f915dhyir0gxs-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/q4fggymyxkhiagpnlxl45p4mczsiknmn-libXft-2.3.8/lib'),
          PosixPath('/nix/store/6iy4y2lb6644wilpikqi9vn4xcr80a51-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/ahf3r66zp3c8hg0y9b151xr29x8b6gjv-pango-1.51.0/lib'),
          PosixPath('/nix/store/477xpc7ffpkds6a20v4gdx9hkq2y08kx-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/xav6z6xz0n9bb9zvvvivsjyzyzx4lh9q-libGL-1.7.0/lib'),
          PosixPath('/nix/store/ncwrra4bx8rl39f4bcs4ykav3y98m2lp-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/ls29iy0k1lhvwnigkshm6yirsxr1jgn6-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/13ay8131gj00mjz9vmg37ypqyb5pppms-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/yy6nwcb3k3bx1rv77n4qjgj7gdmnlk5b-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0/lib'),
          PosixPath('/nix/store/2rnny7gvwn2mdrmiaysb5z5pdgjl4rly-wayland-protocols-1.33/lib'),
          PosixPath('/nix/store/yd5chkgn27ayxlyxm1d92b43sfxijcbs-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/8pi531z82gi0gpc5hfa6d5k5y842kh4f-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/r6pps5pd3ngg0q2yjzk9rk1iw2qvl966-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/ngn2dcks7bhn1lf6aw3i87vxz57bzzbm-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/k66kv7j7jrgdrv82lw3m7497kaqsnac4-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/vvppaypzgg8a0ry5sk5hn6lh2y50ss7c-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/ynhw0hg46as49gi12gh3kz2cxhz2wbqd-cups-2.4.7/lib'),
          PosixPath('/nix/store/lk8kgif9ynk1l6aiqnbvzvys83n0h956-gtk+3-3.24.41/lib'),
          PosixPath('/nix/store/si9v0ifhw0i6xka566kgxxlcz8h1n0j5-librsvg-2.57.1-dev/lib'),
          PosixPath('/nix/store/y70dn4x8rgs0dsskrx0kjvrchdvsi83h-librsvg-2.57.1/lib'),
          PosixPath('/nix/store/xwsq5dj63439l1pphrb76zjrididi3vn-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/hcrhrs1mmm2q5a3rzd6xwypqgkpm13vx-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/cc92grinhsyp2mq5sxlmz06z68gz1h98-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/amlvanjz1nvf4y0cl7df6g2akf2kdfy2-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/byi5i6jcv02hiyjmjgrjcws3h0i8c8q3-libsecret-0.21.3-dev/lib'),
          PosixPath('/nix/store/9wv0k4b7hrzhj19a1k7vflsh2af0rw25-libsecret-0.21.3/lib'),
          PosixPath('/nix/store/v1bmclspd8lhn7dqifrqh2aaxbnndjvh-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/yyp7a35hfq7aspk8xl1nknw5h9f7chad-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/2ihac12p9427ggs7lpkn308zkgcr50lr-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/gmb1v3jw09lf1mrp8n9ka19bf8j36n9b-alsa-lib-1.2.11-dev/lib'),
          PosixPath('/nix/store/54341b5q2wjqrzg27i1vgykswj00h3yh-alsa-lib-1.2.11/lib'),
          PosixPath('/nix/store/anwzqdcjdllrqpb7g2f84p8dpki87xzi-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/mvx2kgk77pfghjpyfig9r6929xq9a062-mesa-24.0.1-dev/lib'),
          PosixPath('/nix/store/g96kg0flgdkq9aqyymyhp8vqzlgpdn6x-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/sb0s3v1a4a6a8g7hq4gsipg0gc7hcfaz-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/sg7sijswn5a2mb9ycjbir22mrbgib70n-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/b5m4ssaan4865ihx09dxf6mrl6vsphsx-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/0jpykszj3h71fmfajgfzmzr167qhak7p-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/ax9952vwkgzv8af9k5dasbabdr51xcz8-mesa-24.0.1/lib'),
          PosixPath('/nix/store/mhv0iw69ykj1abfl9ljd3g7w5x5r7zdh-nss-3.90.2-dev/lib'),
          PosixPath('/nix/store/lqbi35bwcha3yijgs6nvkqvj83nl0728-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/4cgch94swgii923pk75mc41d7akr46ri-nspr-4.35/lib'),
          PosixPath('/nix/store/hyr1b63j0l61vy9l0f8idp12q6wv6flb-nss-3.90.2/lib'),
          PosixPath('/nix/store/nwx0v2d4s51q90bywd1bd4w01a7xddgf-systemd-255.2-dev/lib'),
          PosixPath('/nix/store/s5dx34869kl4fd5p913j5mis32c7f98k-systemd-255.2/lib'),
          PosixPath('/nix/store/s5kgsgxls79qgq04p09b5c4nympl7fib-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/1zlv9jk01pqsw6prwsipsiyp7mc2lhwm-libxkbfile-1.1.3/lib'),
          PosixPath('/nix/store/61s4ss2mivplziqlccdnd5xfndrx266w-unzip-6.0/lib'),
          PosixPath('/nix/store/qb2nsiinl48lh9bpy2sgyysrm2sklc6n-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/1ryv6lfa2v3fi0j5w1s15njfy9fk5x84-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/i9ir8hvza01i18jk63r54wflj8fj9316-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/df3bacnw8521fksmdlnrv9hq73f2vlqa-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/qyh61bhf3s7jgmczpmdq5ps72xqizsnq-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/l3hj8i3qaj2afk8a4gkqx0gw3v1v5pyc-die-hook/lib'),
          PosixPath('/nix/store/ii7ml4bdrpsv1z3qzs9qlfnk7armp2g2-gtk+3-3.24.41-dev/lib'),
          PosixPath('/nix/store/1w7alvl0ypkcyylv6pjcvc8k75lbls4i-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/s3gyml9g2x7124zbghvnzrfifbkhyfnq-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/vfz65n2hxy0r3ss0k9vm2bhnap80w2d3-expat-2.6.0-dev/lib'),
          PosixPath('/nix/store/rf6ks8cj035fc6p1prv6alvnl161hilr-expat-2.6.0/lib'),
          PosixPath('/nix/store/sfmmrjb9fkr8crkz4h8iz3zgrdc6g5np-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/h3zv7932ymvq41z7dh92v02h9pmnb583-dbus-1.14.10/lib'),
          PosixPath('/nix/store/lz55qmq1sdayqvs96lzds4zim6g2m6kz-glib-2.78.4-dev/lib'),
          PosixPath('/nix/store/hwlm6akqm83lapl79y8r9r2vw741sppd-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/bnqa606cwwff6ja8l6gz7milm7ajd1zi-zlib-1.3.1/lib'),
          PosixPath('/nix/store/7sg7d748qf9lc8cq0ywhs1y2qbxain3n-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/5r3r06j8hzvb2cm0sjhdadgdmzrfh3nj-libffi-3.4.4/lib'),
          PosixPath('/nix/store/zd1a9i36yqs6bfamfqa3hbxf7a2si2vq-gettext-0.21.1/lib'),
          PosixPath('/nix/store/sw0wd1grsv2xrf5swlaaaim6wh5jcibx-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/i0z5q7g923rplryks7ifnx1fijsx0kc1-glib-2.78.4-bin/lib'),
          PosixPath('/nix/store/g0gc1ls4p1rwcx7k5qr153rs71ir8ixn-glib-2.78.4/lib'),
          PosixPath('/nix/store/gqf5ixhbfsizc15ndmdnir8bir5b87qj-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/p78m3rmr5g1xqyizlsbg39cgbvjbjz74-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/cs16dfmzrrdf88ghkh44vxwd6j17wjzn-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/0bkz0x8vsb92kcr3inkgs0ba2dqlla5a-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/kh542xlg6mgb14xwz22mvqpm8810aidp-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/b0gdx2hz2nyf9ap2n0zixczc7k2kqk9j-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/qnmpyjc4ambvwswqgscjq85qqgvwdyh3-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/9kk0fm2s7c3269ph62av2l8hf95356ab-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/ys38fd9sl7b8iylz16jawm94xfzgyzgq-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/q3cy5qh090yxjj1z6n9psha713yzjp4d-brotli-1.1.0/lib'),
          PosixPath('/nix/store/831hplq82ppf633fv1qchlrsihhkryz4-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/amx4pam12xyavdfkyb3xjmdb9h2wf4hn-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/nh0d25z7si5ap98bpgyrfrnqh9zszbkd-freetype-2.13.2/lib'),
          PosixPath('/nix/store/8nps3wi9dx76qslmbhfkn5qvyhz9pj3s-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/qnwqnsl37hqkxsg9z88aspg1yaxmgj98-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/mk3hpjywv0hkkn2bwplcb9lwvzsv2j0i-pixman-0.43.2/lib'),
          PosixPath('/nix/store/drz4r0b20cl5r4lsw600h9l59jsanvr6-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/hkkwx6m0g0hz87ckjzmyvzxj2gr9fnzn-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/1jkdxgxri7licnqphwzgm3gr0gp8fhwb-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/3hqdcdym2v1i2g57xpma73fg5fa4qh3y-libXau-1.0.11/lib'),
          PosixPath('/nix/store/7zkcm91ylnlip3xp1kn1xrn7d5zqzq1r-libXext-1.3.6/lib'),
          PosixPath('/nix/store/13m2njz5m4wwrmf4n74zmfpcczi6kk8s-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/pirdcrf04q6qm2yq8w6w4gam0ax1vlnd-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/hdzim0zvasrzw9mzh1c4qsqa9d3r5afq-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib'),
          PosixPath('/nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib'),
          PosixPath('/nix/store/8c4f4sibkn5pwvqrjfbjzd483xd6qjd0-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/jp83hbx84zxiqmpprcj8g5ff0jlmh7rz-cairo-1.18.0/lib'),
          PosixPath('/nix/store/xx4kw0glrvmnl7lxzqa6kxk30q3z7ylx-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/h0zl6c17w6rcw0hhrrc1qyhv13ghsmzf-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/jvv5cyrd3mq66lcyhijl57gdhf8fg5c6-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/b1a4g7a7cxh1sl0y4rzbqyc4nmxhi874-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/1pnrplzkfyp3317ydjm37lizi8lhscg6-libdeflate-1.19/lib'),
          PosixPath('/nix/store/r2z54nm9xkrz7z6cv09a0g3j3am5chaj-libjpeg-turbo-3.0.2-dev/lib'),
          PosixPath('/nix/store/g4sv5rwvsqb7z0fjabb77xfbkmz2nf9b-libjpeg-turbo-3.0.2-bin/lib'),
          PosixPath('/nix/store/4r53v4j1idnm1i4ssdqzh4cn0g7k5slf-libjpeg-turbo-3.0.2/lib'),
          PosixPath('/nix/store/cyxbqa1v3bphanvzp43jpq0b5nij0jxn-xz-5.4.6-dev/lib'),
          PosixPath('/nix/store/xl7x35n2v2m398hki8q4ib235zn3hv20-xz-5.4.6-bin/lib'),
          PosixPath('/nix/store/g2pj8l10qd9ikcri4s04bj762k9qx81z-xz-5.4.6/lib'),
          PosixPath('/nix/store/8ncfqxznpbifd97ly359xd6dbll3wqix-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/86fak7jlv7k387gin1b068b0f5mb3c7l-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/jrlkyy3pzizi39lywafsd1psd9vg3p9b-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/8gdcfdqnj9rfbk2833vpbqbj6wc0vpvr-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/4d1897c3c2n4smvv8jgj3bxkpnggs5nh-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/4jfygyka98g5g4gh30ya4cwf7gvjcbds-libICE-1.1.1/lib'),
          PosixPath('/nix/store/46bc0iaxlg0fzrgc7gi8bjhysnmzgp5k-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/m5pmpnlmi2bc7cl0caqpmdgd86ag4w82-libSM-1.2.4/lib'),
          PosixPath('/nix/store/qh9z9n8gaacphwbsmfs9fy3rjj5hksj5-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/caki1i4w96kiqr5flnwh3v8dva70nd5p-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/w3cmwg74p7qzbvrchhlnrfxjzqv2wdl1-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/a2pck7xhm76ks4p0pcxwxv6i6yngnnsr-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/c0nrwcgd1lamm219am68f3db7srldg62-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/cyzz4amsa0494fw8m8vir942phx4j8c2-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/wl0rj6bx8wkn35ra778bz7ncjia9l9f9-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/s1cpf4kb3ijpamc0v6hlc7jjb4lfm44c-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/bpq2ax3jks7cam3h3s75xz2jk90ni3f9-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/5l428kln1f73p6l9940nnb10xjrczq0h-libXi-1.8.1/lib'),
          PosixPath('/nix/store/y5645bkjc0k1mxn9p2nkma0qi7h84d2a-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/xc853d005nwnwngz2fh9alsay280i5rr-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/03rhvhl5a3g9vry2njzmva7h27vimvcx-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/wbnc9vygplxrysw19r0hw9i0d6g7ryac-harfbuzz-8.3.0-dev/lib'),
          PosixPath('/nix/store/yza9lrc5v8g914wfz8abggqbqzn7lcal-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/yc5h39631n1rss0k2wb1gfpi4xfl96hm-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/c7m7x38l8xlxlgqfgca0753pzzhki90r-harfbuzz-8.3.0/lib'),
          PosixPath('/nix/store/l52jky64pp4ghhdncc3f915dhyir0gxs-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/q4fggymyxkhiagpnlxl45p4mczsiknmn-libXft-2.3.8/lib'),
          PosixPath('/nix/store/6iy4y2lb6644wilpikqi9vn4xcr80a51-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/ahf3r66zp3c8hg0y9b151xr29x8b6gjv-pango-1.51.0/lib'),
          PosixPath('/nix/store/477xpc7ffpkds6a20v4gdx9hkq2y08kx-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/xav6z6xz0n9bb9zvvvivsjyzyzx4lh9q-libGL-1.7.0/lib'),
          PosixPath('/nix/store/ncwrra4bx8rl39f4bcs4ykav3y98m2lp-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/ls29iy0k1lhvwnigkshm6yirsxr1jgn6-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/13ay8131gj00mjz9vmg37ypqyb5pppms-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/yy6nwcb3k3bx1rv77n4qjgj7gdmnlk5b-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0/lib'),
          PosixPath('/nix/store/2rnny7gvwn2mdrmiaysb5z5pdgjl4rly-wayland-protocols-1.33/lib'),
          PosixPath('/nix/store/yd5chkgn27ayxlyxm1d92b43sfxijcbs-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/8pi531z82gi0gpc5hfa6d5k5y842kh4f-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/r6pps5pd3ngg0q2yjzk9rk1iw2qvl966-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/ngn2dcks7bhn1lf6aw3i87vxz57bzzbm-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/k66kv7j7jrgdrv82lw3m7497kaqsnac4-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/vvppaypzgg8a0ry5sk5hn6lh2y50ss7c-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/ynhw0hg46as49gi12gh3kz2cxhz2wbqd-cups-2.4.7/lib'),
          PosixPath('/nix/store/lk8kgif9ynk1l6aiqnbvzvys83n0h956-gtk+3-3.24.41/lib'),
          PosixPath('/nix/store/si9v0ifhw0i6xka566kgxxlcz8h1n0j5-librsvg-2.57.1-dev/lib'),
          PosixPath('/nix/store/y70dn4x8rgs0dsskrx0kjvrchdvsi83h-librsvg-2.57.1/lib'),
          PosixPath('/nix/store/xwsq5dj63439l1pphrb76zjrididi3vn-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/hcrhrs1mmm2q5a3rzd6xwypqgkpm13vx-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/cc92grinhsyp2mq5sxlmz06z68gz1h98-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/amlvanjz1nvf4y0cl7df6g2akf2kdfy2-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/byi5i6jcv02hiyjmjgrjcws3h0i8c8q3-libsecret-0.21.3-dev/lib'),
          PosixPath('/nix/store/9wv0k4b7hrzhj19a1k7vflsh2af0rw25-libsecret-0.21.3/lib'),
          PosixPath('/nix/store/v1bmclspd8lhn7dqifrqh2aaxbnndjvh-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/yyp7a35hfq7aspk8xl1nknw5h9f7chad-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/2ihac12p9427ggs7lpkn308zkgcr50lr-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/gmb1v3jw09lf1mrp8n9ka19bf8j36n9b-alsa-lib-1.2.11-dev/lib'),
          PosixPath('/nix/store/54341b5q2wjqrzg27i1vgykswj00h3yh-alsa-lib-1.2.11/lib'),
          PosixPath('/nix/store/anwzqdcjdllrqpb7g2f84p8dpki87xzi-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/mvx2kgk77pfghjpyfig9r6929xq9a062-mesa-24.0.1-dev/lib'),
          PosixPath('/nix/store/g96kg0flgdkq9aqyymyhp8vqzlgpdn6x-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/sb0s3v1a4a6a8g7hq4gsipg0gc7hcfaz-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/sg7sijswn5a2mb9ycjbir22mrbgib70n-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/b5m4ssaan4865ihx09dxf6mrl6vsphsx-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/0jpykszj3h71fmfajgfzmzr167qhak7p-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/ax9952vwkgzv8af9k5dasbabdr51xcz8-mesa-24.0.1/lib'),
          PosixPath('/nix/store/mhv0iw69ykj1abfl9ljd3g7w5x5r7zdh-nss-3.90.2-dev/lib'),
          PosixPath('/nix/store/lqbi35bwcha3yijgs6nvkqvj83nl0728-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/4cgch94swgii923pk75mc41d7akr46ri-nspr-4.35/lib'),
          PosixPath('/nix/store/hyr1b63j0l61vy9l0f8idp12q6wv6flb-nss-3.90.2/lib'),
          PosixPath('/nix/store/nwx0v2d4s51q90bywd1bd4w01a7xddgf-systemd-255.2-dev/lib'),
          PosixPath('/nix/store/s5dx34869kl4fd5p913j5mis32c7f98k-systemd-255.2/lib'),
          PosixPath('/nix/store/s5kgsgxls79qgq04p09b5c4nympl7fib-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/1zlv9jk01pqsw6prwsipsiyp7mc2lhwm-libxkbfile-1.1.3/lib')],
 'paths': [PosixPath('/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/s5dx34869kl4fd5p913j5mis32c7f98k-systemd-255.2/lib'),
                          PosixPath('/nix/store/qnwqnsl37hqkxsg9z88aspg1yaxmgj98-fontconfig-2.15.0-lib/lib'),
                          PosixPath('/nix/store/s5vnz6fqh7ik1qb5c45pvdijh797zpbf-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/9wv0k4b7hrzhj19a1k7vflsh2af0rw25-libsecret-0.21.3/lib')]}
setting interpreter of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/code
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/code
    libffmpeg.so -> found: /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/g0gc1ls4p1rwcx7k5qr153rs71ir8ixn-glib-2.78.4/lib
    libglib-2.0.so.0 -> found: /nix/store/g0gc1ls4p1rwcx7k5qr153rs71ir8ixn-glib-2.78.4/lib
    libgio-2.0.so.0 -> found: /nix/store/g0gc1ls4p1rwcx7k5qr153rs71ir8ixn-glib-2.78.4/lib
    libnss3.so -> found: /nix/store/hyr1b63j0l61vy9l0f8idp12q6wv6flb-nss-3.90.2/lib
    libnssutil3.so -> found: /nix/store/hyr1b63j0l61vy9l0f8idp12q6wv6flb-nss-3.90.2/lib
    libsmime3.so -> found: /nix/store/hyr1b63j0l61vy9l0f8idp12q6wv6flb-nss-3.90.2/lib
    libnspr4.so -> found: /nix/store/4cgch94swgii923pk75mc41d7akr46ri-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/gqf5ixhbfsizc15ndmdnir8bir5b87qj-at-spi2-core-2.50.0/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/gqf5ixhbfsizc15ndmdnir8bir5b87qj-at-spi2-core-2.50.0/lib
    libdbus-1.so.3 -> found: /nix/store/sfmmrjb9fkr8crkz4h8iz3zgrdc6g5np-dbus-1.14.10-lib/lib
    libdrm.so.2 -> found: /nix/store/0jpykszj3h71fmfajgfzmzr167qhak7p-libdrm-2.4.120/lib
    libgtk-3.so.0 -> found: /nix/store/lk8kgif9ynk1l6aiqnbvzvys83n0h956-gtk+3-3.24.41/lib
    libpango-1.0.so.0 -> found: /nix/store/ahf3r66zp3c8hg0y9b151xr29x8b6gjv-pango-1.51.0/lib
    libcairo.so.2 -> found: /nix/store/jp83hbx84zxiqmpprcj8g5ff0jlmh7rz-cairo-1.18.0/lib
    libX11.so.6 -> found: /nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib
    libXcomposite.so.1 -> found: /nix/store/a2pck7xhm76ks4p0pcxwxv6i6yngnnsr-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/s1cpf4kb3ijpamc0v6hlc7jjb4lfm44c-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/7zkcm91ylnlip3xp1kn1xrn7d5zqzq1r-libXext-1.3.6/lib
    libXfixes.so.3 -> found: /nix/store/w3cmwg74p7qzbvrchhlnrfxjzqv2wdl1-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/xc853d005nwnwngz2fh9alsay280i5rr-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/ax9952vwkgzv8af9k5dasbabdr51xcz8-mesa-24.0.1/lib
    libexpat.so.1 -> found: /nix/store/rf6ks8cj035fc6p1prv6alvnl161hilr-expat-2.6.0/lib
    libxcb.so.1 -> found: /nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib
    libxkbcommon.so.0 -> found: /nix/store/w9vx36lxhz4p9z3dj3i3496l2rmfddl0-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/54341b5q2wjqrzg27i1vgykswj00h3yh-alsa-lib-1.2.11/lib
    libatspi.so.0 -> found: /nix/store/gqf5ixhbfsizc15ndmdnir8bir5b87qj-at-spi2-core-2.50.0/lib
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/s5dx34869kl4fd5p913j5mis32c7f98k-systemd-255.2/lib:/nix/store/qnwqnsl37hqkxsg9z88aspg1yaxmgj98-fontconfig-2.15.0-lib/lib:/nix/store/s5vnz6fqh7ik1qb5c45pvdijh797zpbf-libdbusmenu-glib-16.04.0/lib:/nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0/lib:/nix/store/9wv0k4b7hrzhj19a1k7vflsh2af0rw25-libsecret-0.21.3/lib:/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode:/nix/store/g0gc1ls4p1rwcx7k5qr153rs71ir8ixn-glib-2.78.4/lib:/nix/store/hyr1b63j0l61vy9l0f8idp12q6wv6flb-nss-3.90.2/lib:/nix/store/4cgch94swgii923pk75mc41d7akr46ri-nspr-4.35/lib:/nix/store/gqf5ixhbfsizc15ndmdnir8bir5b87qj-at-spi2-core-2.50.0/lib:/nix/store/sfmmrjb9fkr8crkz4h8iz3zgrdc6g5np-dbus-1.14.10-lib/lib:/nix/store/0jpykszj3h71fmfajgfzmzr167qhak7p-libdrm-2.4.120/lib:/nix/store/lk8kgif9ynk1l6aiqnbvzvys83n0h956-gtk+3-3.24.41/lib:/nix/store/ahf3r66zp3c8hg0y9b151xr29x8b6gjv-pango-1.51.0/lib:/nix/store/jp83hbx84zxiqmpprcj8g5ff0jlmh7rz-cairo-1.18.0/lib:/nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib:/nix/store/a2pck7xhm76ks4p0pcxwxv6i6yngnnsr-libXcomposite-0.4.6/lib:/nix/store/s1cpf4kb3ijpamc0v6hlc7jjb4lfm44c-libXdamage-1.1.6/lib:/nix/store/7zkcm91ylnlip3xp1kn1xrn7d5zqzq1r-libXext-1.3.6/lib:/nix/store/w3cmwg74p7qzbvrchhlnrfxjzqv2wdl1-libXfixes-6.0.1/lib:/nix/store/xc853d005nwnwngz2fh9alsay280i5rr-libXrandr-1.5.4/lib:/nix/store/ax9952vwkgzv8af9k5dasbabdr51xcz8-mesa-24.0.1/lib:/nix/store/rf6ks8cj035fc6p1prv6alvnl161hilr-expat-2.6.0/lib:/nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib:/nix/store/w9vx36lxhz4p9z3dj3i3496l2rmfddl0-libxkbcommon-1.5.0/lib:/nix/store/54341b5q2wjqrzg27i1vgykswj00h3yh-alsa-lib-1.2.11/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/s5dx34869kl4fd5p913j5mis32c7f98k-systemd-255.2/lib:/nix/store/qnwqnsl37hqkxsg9z88aspg1yaxmgj98-fontconfig-2.15.0-lib/lib:/nix/store/s5vnz6fqh7ik1qb5c45pvdijh797zpbf-libdbusmenu-glib-16.04.0/lib:/nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0/lib:/nix/store/9wv0k4b7hrzhj19a1k7vflsh2af0rw25-libsecret-0.21.3/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib
    libXext.so.6 -> found: /nix/store/7zkcm91ylnlip3xp1kn1xrn7d5zqzq1r-libXext-1.3.6/lib
    libxcb.so.1 -> found: /nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib:/nix/store/7zkcm91ylnlip3xp1kn1xrn7d5zqzq1r-libXext-1.3.6/lib:/nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/s5dx34869kl4fd5p913j5mis32c7f98k-systemd-255.2/lib:/nix/store/qnwqnsl37hqkxsg9z88aspg1yaxmgj98-fontconfig-2.15.0-lib/lib:/nix/store/s5vnz6fqh7ik1qb5c45pvdijh797zpbf-libdbusmenu-glib-16.04.0/lib:/nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0/lib:/nix/store/9wv0k4b7hrzhj19a1k7vflsh2af0rw25-libsecret-0.21.3/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/bnqa606cwwff6ja8l6gz7milm7ajd1zi-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/9r8z1qr5jhv90fl2457qqml7qgk88fd6-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/s5dx34869kl4fd5p913j5mis32c7f98k-systemd-255.2/lib:/nix/store/qnwqnsl37hqkxsg9z88aspg1yaxmgj98-fontconfig-2.15.0-lib/lib:/nix/store/s5vnz6fqh7ik1qb5c45pvdijh797zpbf-libdbusmenu-glib-16.04.0/lib:/nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0/lib:/nix/store/9wv0k4b7hrzhj19a1k7vflsh2af0rw25-libsecret-0.21.3/lib:/nix/store/bnqa606cwwff6ja8l6gz7milm7ajd1zi-zlib-1.3.1/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib:/nix/store/9r8z1qr5jhv90fl2457qqml7qgk88fd6-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/1zlv9jk01pqsw6prwsipsiyp7mc2lhwm-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib:/nix/store/1zlv9jk01pqsw6prwsipsiyp7mc2lhwm-libxkbfile-1.1.3/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/bnqa606cwwff6ja8l6gz7milm7ajd1zi-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/9r8z1qr5jhv90fl2457qqml7qgk88fd6-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/s5dx34869kl4fd5p913j5mis32c7f98k-systemd-255.2/lib:/nix/store/qnwqnsl37hqkxsg9z88aspg1yaxmgj98-fontconfig-2.15.0-lib/lib:/nix/store/s5vnz6fqh7ik1qb5c45pvdijh797zpbf-libdbusmenu-glib-16.04.0/lib:/nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0/lib:/nix/store/9wv0k4b7hrzhj19a1k7vflsh2af0rw25-libsecret-0.21.3/lib:/nix/store/bnqa606cwwff6ja8l6gz7milm7ajd1zi-zlib-1.3.1/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib:/nix/store/9r8z1qr5jhv90fl2457qqml7qgk88fd6-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/av9pqjxnrhsbrrjzs246l7xkwvwqrv9d-libkrb5-1.21.2/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/1zlv9jk01pqsw6prwsipsiyp7mc2lhwm-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib:/nix/store/1zlv9jk01pqsw6prwsipsiyp7mc2lhwm-libxkbfile-1.1.3/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/bnqa606cwwff6ja8l6gz7milm7ajd1zi-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/s5dx34869kl4fd5p913j5mis32c7f98k-systemd-255.2/lib:/nix/store/qnwqnsl37hqkxsg9z88aspg1yaxmgj98-fontconfig-2.15.0-lib/lib:/nix/store/s5vnz6fqh7ik1qb5c45pvdijh797zpbf-libdbusmenu-glib-16.04.0/lib:/nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0/lib:/nix/store/9wv0k4b7hrzhj19a1k7vflsh2af0rw25-libsecret-0.21.3/lib:/nix/store/bnqa606cwwff6ja8l6gz7milm7ajd1zi-zlib-1.3.1/lib:/nix/store/nzvnm5wsigdi3akjkavhx0rmvc8q8q17-gcc-13.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/0jkkfm5qm9zxnwv8rxwfxhs48p5i66jb-vscode-1.87.0
```
