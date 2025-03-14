From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.98.1 -> 1.98.2
Date: Fri, 14 Mar 2025 00:29:03 +0000
Message-ID: <389690.c2723003397@nixpkgs.nixlore.dev>
In-Reply-To: <389690@nixpkgs.nixlore.dev>
References: <389690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389690#issuecomment-2723003397
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/5rf23ynsby5im5a87y2c9wvn25mxv2zd-code.desktop.drv
  /nix/store/7dac3j7h1j6fkw5c509djk1j6wgv4dlh-VSCode_1.98.2_linux-x64.tar.gz.drv
  /nix/store/i75fqhq8jan91gcj0sybzc69wm0x0b0x-code-url-handler.desktop.drv
  /nix/store/0g6vcd3ls3mn9lz8pfcjpv08gfwibayw-vscode-1.98.2.drv
these 221 paths will be fetched (96.16 MiB download, 482.01 MiB unpacked):
  /nix/store/b05jmmwqr5xcsrsawhgyl8424jfx0wgw-alsa-lib-1.2.13
  /nix/store/1pdiq1yqbafa7spjx4ilifskaia60h1v-alsa-lib-1.2.13-dev
  /nix/store/2bqks2pl8zsfp7v372vzbag15w4bfd3w-alsa-topology-conf-1.2.5.1
  /nix/store/rwdy3744llyjdl3cm9705h189wmlf9z5-alsa-ucm-conf-1.2.12
  /nix/store/xb5f0wggghgr9nszxivyiikdzn5kjq0i-asar-3.2.4
  /nix/store/hzl40saj89h434ifz0a0byzzhp7dgb0p-at-spi2-core-2.54.1
  /nix/store/vb9czh19gldp8dfk4qg0b6s1pp35rjhr-at-spi2-core-2.54.1-dev
  /nix/store/n6ip18jq9izn2mbv9gi0rxfnxhlgbr6x-audit-4.0.3-lib
  /nix/store/a1ilr3vg1pr7nbfpffyr8v2rl4027h6p-auto-patchelf-0-unstable-2024-08-14
  /nix/store/zxrk2fdm5yrgy7xmc92psd7xg6abw670-auto-patchelf-hook
  /nix/store/zpfv469ax2h7as1bzkqr4pn4knvvdbqi-avahi-0.8
  /nix/store/lnl88h2ywpzpky963bdb5hlp9la14fiq-binutils-wrapper-2.43.1
  /nix/store/pzrwsng2dz40py22lf9x5kcz02z0b118-bzip2-1.0.8-dev
  /nix/store/0713644mps95ixcbbpip5kbvyzaad8r0-cairo-1.18.2
  /nix/store/hnqd8hy29lms41fy7r8ccyhq0xahlfgf-cairo-1.18.2-dev
  /nix/store/nvqkw3prwimr9m6id2ya2i29azysflhm-copy-desktop-items-hook
  /nix/store/h4lh5gk8gijmxc8n8qa2hkbpwp638zc4-cracklib-2.10.0
  /nix/store/w08q0fyqq1qqqdgnjvljdld3rdzki0c2-cryptsetup-2.7.5
  /nix/store/8xxq0pmjnn8jdrcbnd3kddgdvl5vdcgm-cups-2.4.11
  /nix/store/wldlkd6vjpvyxa3rh97km9v7q1ipk526-cups-2.4.11-dev
  /nix/store/wn71xsf1qzpy7wnn3zf2r6aqs6fh5ziq-cups-2.4.11-lib
  /nix/store/ssrb11xyyfsccjmy98mhqn6yb6dnsq6d-curl-8.12.1
  /nix/store/7fkfkn2pgp4i8kblymii5l5c4b79ws57-curl-8.12.1-bin
  /nix/store/4nra0djq6vb9j7x37qwr56ac18lbbvrv-curl-8.12.1-dev
  /nix/store/9vmr91v8nvkdffw57vnxy4ylxxfns7d9-curl-8.12.1-man
  /nix/store/w40k3238c4zqwzlkcqgcnxdbn6bfk395-dav1d-1.5.1
  /nix/store/wp6lh9ix3nif68y5vz9l51mg2jv3aldn-db-4.8.30
  /nix/store/nvvd48q7xzjqmyicv73sld8pinm3plil-dbus-1.14.10
  /nix/store/xvpfrs93fxkgyc02m1hxds37cvhlfvy2-dbus-1.14.10-dev
  /nix/store/ngwc7i21p0j58kfy6s98mgi2ik72iy9b-dbus-1.14.10-lib
  /nix/store/jl0pnzmsj1ychf1cp1n2fkfparm5cp9p-dconf-0.40.0-lib
  /nix/store/qk068ad5l7apf9hywq0hm989swfa3n27-dejavu-fonts-minimal-2.37
  /nix/store/sgmxxwpa896bfhkv8zil7azpyvfd2af4-desktop-file-utils-0.28
  /nix/store/i10fddfmvbr44kr2whzh71148f3vf1gf-die-hook
  /nix/store/0j0h1qm3mk76m65bdj8zv5cjxjxhcrwx-dns-root-data-2024-06-20
  /nix/store/7vp6n2vr8614k9x8lk5k47y94g7968fy-elfutils-0.192
  /nix/store/klnqq4b2gkc5g29yyhp29179syh3xfjv-expand-response-params
  /nix/store/s5x1df2wynczwzgjy21y0v4wfbqrwvl9-expat-2.6.4-dev
  /nix/store/na6mjnr71cc6asjgyhbdcy35g8ig2xsb-fontconfig-2.16.0
  /nix/store/v1c15p7j62gbynixscpp7i0wbiwmqwvk-fontconfig-2.16.0-bin
  /nix/store/bvnhld53v9lc6ammfcrjj1cip1l3c1b0-fontconfig-2.16.0-dev
  /nix/store/8ff7mlbd3hqa4rxa2g3arj04nha09a52-fontconfig-2.16.0-lib
  /nix/store/xh7ipnl7yrsz3vzbk175v5chbp8n3gg1-freetype-2.13.3
  /nix/store/90g3mg3c7w9hs78n9c29bbbz80cpcvq2-freetype-2.13.3-dev
  /nix/store/1252ymb6k4wc0bxj7fs1q6grils6bgr4-fribidi-1.0.16
  /nix/store/arhb8c7754ikzd90gw088lnhrcdhikvj-fribidi-1.0.16-dev
  /nix/store/y5rlflbz243634kjxhxixn2y8dvghyf0-gdk-pixbuf-2.42.12
  /nix/store/2m51xyw6vbhq9miq982bm0i3dzaw3ls6-gdk-pixbuf-2.42.12-dev
  /nix/store/qjmryvm2qmvw44wn2s29zb5lcszbpj1f-getent-glibc-2.40-66
  /nix/store/1qgg81mfb3l8vm8s240rbiyzisv7y21m-giflib-5.2.2
  /nix/store/7ly9p55j21sr0rl93lb6vpi1k1sbb3x3-glib-2.82.4
  /nix/store/hagh8q3p2w9qvxwbmbaxbhyypp38f5p9-glib-2.82.4-bin
  /nix/store/bry9cijf53mjxhfcwv77ps5y2f9zak8k-glib-2.82.4-dev
  /nix/store/apf1wpa2y9w0fnm1mvzqj8j40xzrj7l7-glibc-2.40-66-getent
  /nix/store/sf44rxm9m32aj0393h6m5q45kb8nxmbi-glibc-iconv-2.40
  /nix/store/0gk9vq3g3s7vc01czb11sj7kffypnhcw-gmp-with-cxx-6.3.0
  /nix/store/2p9wbym5nzmlb7jflsr17nswcfd1j8q1-gmp-with-cxx-6.3.0-dev
  /nix/store/bs9c110pjz40sq53agsc90x25bxgfz4b-gnupg-2.4.7
  /nix/store/a7zp0wvd6dlfr9na0mfx0c6y144a0yrx-gnutls-3.8.9
  /nix/store/9nadrb24pgf30rclk2w9xdjajs3fh3gm-gobject-introspection-1.82.0
  /nix/store/llak604xvnlsrl8vwij6q3kdk4nyqmrr-graphite2-1.3.14
  /nix/store/mhz9gbayc8i4qaf0rsq0ng8cpmxcvhjx-graphite2-1.3.14-dev
  /nix/store/czh9lnhdlj813j87fgqb8292v175n343-gsettings-desktop-schemas-47.1
  /nix/store/d5cnnrr7dl73wbxfcvvl5jbmzyr16m38-gtk+3-3.24.48
  /nix/store/r4w4i8rsrvhcgg2ly5wfc5hrxbji4jj2-gtk+3-3.24.48-dev
  /nix/store/zr9wda9pmmzrkv8hisck3vplcpds7k7b-harfbuzz-10.2.0
  /nix/store/gr2rixxmaplly7cgc78bmscdyxvalmgc-harfbuzz-10.2.0-dev
  /nix/store/19lnwi85piic5rrh8g4adx277apwp0xn-hwdata-0.392
  /nix/store/l7niplq5bpkch0g71vc9xg60bx0y997q-icu4c-76.1-dev
  /nix/store/50jyaycanjyf24xzmxxdjsfyrc8phrl3-iptables-1.8.11
  /nix/store/lz929ybayr76mwkw6la2vkkxs5xl8zx4-iso-codes-4.17.0
  /nix/store/1a1pcypqfsianfnp106as003g4ymkgr6-json-c-0.18
  /nix/store/2379ppkm5hk8fdw8p0n8nnz450i71951-json-glib-1.10.6
  /nix/store/dx71ncjiada3bls5152i55i6wq4ln72w-kbd-2.7.1
  /nix/store/338id4lvxxzyiqjl1khim8vylmdzkb46-kexec-tools-2.0.29
  /nix/store/8xk5znmnxdgh35ml7js535c4avdxrd34-kmod-31
  /nix/store/997gs6xb844rmnqxzyfdccvlbiq4zqz9-kmod-31-lib
  /nix/store/b0gjyqsn7cy1yc3kwjjw5s97418ab7b5-krb5-1.21.3
  /nix/store/90k2w3shla0pbk4434ljxkx8h2b3p3xv-krb5-1.21.3-dev
  /nix/store/439al4n3ms8liaxvp5jvfxp1c1s051zp-krb5-1.21.3-lib
  /nix/store/x66walrs5djk7n7sdwgdlk9jkdz0vpns-lerc-4.0.0
  /nix/store/y5zp3jsfbd5pr1776p1wzq46cy2icrv2-libICE-1.1.2
  /nix/store/9dg17qd3wncp93k5wv1m666h8z3d7a81-libICE-1.1.2-dev
  /nix/store/gqj6vsqcaz4s1k9z5x53zmkfy72qcyvg-libSM-1.2.5
  /nix/store/dxak26mcnvv1kvbih0khac1wl0k2dvf8-libSM-1.2.5-dev
  /nix/store/36hi8pih3syxja76ilvg2ff0zv9av0vh-libX11-1.8.11
  /nix/store/5wgchab246j0xpdggvkf1m1k6vzayvmz-libX11-1.8.11-dev
  /nix/store/4v4b06lk0grjbj8k0cgfs7shqq41z1z3-libXScrnSaver-1.2.4
  /nix/store/683hsw17xd0p4hvi1pwkz5d7canc2cvn-libXau-1.0.12
  /nix/store/bifi0b6ir8jfk0mpzy7px2ds5887av1z-libXau-1.0.12-dev
  /nix/store/jif22kvcgd8kjl91qrrw0jn6i5ghk9jx-libXcomposite-0.4.6
  /nix/store/7dn7wm618alpsyr4qrz530v60qdm5gj7-libXcomposite-0.4.6-dev
  /nix/store/siz8q22qqkpvq694pmlyxyzjs3w7444b-libXcursor-1.2.3
  /nix/store/gcp9zm7z7c8lkl0cvsyjwdfjvq4hsmiz-libXcursor-1.2.3-dev
  /nix/store/d4fkwqswg1ggazgplms0yycx5g2y3giz-libXdamage-1.1.6
  /nix/store/h6qrds12dgd5jpabm6a63zw6cx499kbr-libXdamage-1.1.6-dev
  /nix/store/3z4z5ja0p64lbscvbgj659rwdhrqcnkw-libXdmcp-1.1.5
  /nix/store/zwqnjfpnj6cclf6gsbpix1gxvr4gs8n4-libXext-1.3.6
  /nix/store/43yzpq0g3vsmi4647480fx02bm167rfp-libXext-1.3.6-dev
  /nix/store/nyzqh5cvf9a3vg8bwi3g0mhsnzhj318v-libXfixes-6.0.1
  /nix/store/7hp34rp3cfdwa8hj0wz9hy04ld8wdg03-libXfixes-6.0.1-dev
  /nix/store/5sk5ppwjr0l70mc2bp5hl5kbrwik1jzf-libXft-2.3.8
  /nix/store/p3si339fj7fi9nj3p82wzlk373psidr4-libXft-2.3.8-dev
  /nix/store/9y5y666qhr2bkkcvak6945klsv14p508-libXi-1.8.2
  /nix/store/h5wssgcdyq1s6mmsksc0issb4xl7i5df-libXi-1.8.2-dev
  /nix/store/2p5rhibs1w05h5rp5kixp5y8gwa7xy9h-libXinerama-1.1.5
  /nix/store/mjy3phaj5i50xjkxa22q28wgs84w2hpn-libXinerama-1.1.5-dev
  /nix/store/vx6a5ixvfasfgpba3pwki7k8ychjhknz-libXrandr-1.5.4
  /nix/store/y63pk0zm2gaqwjhiz9v8yqc69v9x9hh4-libXrandr-1.5.4-dev
  /nix/store/gwxf3igi7118jig4k4052rp8dbib6654-libXrender-0.9.12
  /nix/store/cs0w5655ilx66ybr2v56z1399bdlxqk8-libXrender-0.9.12-dev
  /nix/store/n8c1ybjxz0xl4i7w9yzpig36035r0ns3-libXtst-1.2.5
  /nix/store/h6cc45nk1lrwv0krzs21spijbhvr9kxh-libapparmor-4.0.3
  /nix/store/4yn52d20cknnl1cd24lap84kamw02sg7-libassuan-3.0.2
  /nix/store/mwyfwxrjpwk3wwcfjs6d2gijaf54z4wd-libbpf-1.5.0
  /nix/store/fkhf638ik2wawnps2p4iz14ps8yr91xi-libcap-2.73-lib
  /nix/store/jlrja1bgm26znag14c0n1va5w88b2p75-libcbor-0.11.0
  /nix/store/dhvsdy2afmca1ag375s9p4kfsv2ymc24-libdaemon-0.14
  /nix/store/1b5zr182x9191236v1dwvkl8vcch9fqj-libdatrie-2019-12-20-lib
  /nix/store/z0sn0xm9rckldhf3s5nigj3rvzljs942-libdbusmenu-glib-16.04.0
  /nix/store/zxhz1q2bmxa4q0ds5dkmxj6x7j9wddwp-libdeflate-1.23
  /nix/store/qi1y5jaw4r6yr1zrwb44nifdhnb2fhib-libdrm-2.4.124
  /nix/store/9qj5i8affxj6xxwa2bcdd3l9y37m1x3k-libdrm-2.4.124-bin
  /nix/store/9pxabmi7kfnkk7m6b6b13wryyd5lzb16-libdrm-2.4.124-dev
  /nix/store/2f5bzrypi9yz4jkxzry052vicvcfi211-libepoxy-1.5.10
  /nix/store/qj1clxgbzlc3n8nxjnkmgacywj03bk7y-libevent-2.1.12
  /nix/store/gn8mi81rscn4gwb7b0nmp8qxnrxpzmas-libffi-3.4.6-dev
  /nix/store/dchcgh2xhaciipai6vbhb9hqygxdx721-libfido2-1.15.0
  /nix/store/z1da52clnjapd8avys0s0vncbxz1f5n7-libgcrypt-1.10.3-lib
  /nix/store/k0gg3ng3dhl0cywm1mj19fg94p6hhzn1-libglvnd-1.7.0
  /nix/store/wa9dr41m1c1k0gvmxqyn2f0dd4nrai2p-libglvnd-1.7.0-dev
  /nix/store/fk3xv5d03w6vf14irz90mjmp34kd7r4c-libgpg-error-1.51
  /nix/store/kd2c5p6sfls8vaqlx6ifcp7py14nvx24-libjpeg-turbo-3.0.4
  /nix/store/md86jr1a334wzpxj7alq2rm5nkcdmfgw-libjpeg-turbo-3.0.4-bin
  /nix/store/91hlh0fn7ym9ynkjzsmam0zhhm6772ny-libjpeg-turbo-3.0.4-dev
  /nix/store/13nhwfc2iagh1l6f4b658k1q76kx3gbx-libmicrohttpd-1.0.1
  /nix/store/jpwjwl02zif3a9k4hl4nr6i2icxghq73-libmnl-1.0.5
  /nix/store/jayw9rw5lrd85aswaq60aclfbx9p2li3-libnetfilter_conntrack-1.1.0
  /nix/store/h2wpsz55vkaip9vcr4flkd1q0711g0bc-libnfnetlink-1.0.2
  /nix/store/z1z8hbqw08az2lcsqwri7yf5vrs018kh-libnftnl-1.2.8
  /nix/store/n4xf0zwah2id52asjyg2k632hlxajixz-libnl-3.11.0
  /nix/store/0255d7g9dhwz4rh67mhcj17yjybpq777-libpaper-1.1.29
  /nix/store/hfph8p5pwv7rzzy90qhyk482rwkh8qfm-libpcap-1.10.5
  /nix/store/nk9899chm3dcb1cqxbanyg2rdf224hw8-libpciaccess-0.18.1
  /nix/store/2ghrm8d3pqn71zshc1q4csh2icdh5m60-libpng-apng-1.6.46
  /nix/store/y2rxd2cswvvm0nzpvrc1656iggjjmlbw-libpng-apng-1.6.46-dev
  /nix/store/89xdxan7fxq3wx3z41vprzfbh0zdqxpq-libpwquality-1.4.5-lib
  /nix/store/nnr062cxxjb7b80r8ikk9kq6j40zsxp0-librsvg-2.59.2
  /nix/store/578nrsw5igld1mzfk30qvv2hqv68a7gn-librsvg-2.59.2-dev
  /nix/store/n89mqwwvp2ihd32zlgzxyvkqm0ccmhdm-libsecret-0.21.6
  /nix/store/09whapn10b6nx1kfy0kqdwssni74d8rc-libsecret-0.21.6-dev
  /nix/store/3yjd2baj06lbby5rwnqarwjdqk0a78r8-libselinux-3.8
  /nix/store/r1pmaq3q0fga5ibh66f4c0p23q0hwkb9-libsoup-3.6.4
  /nix/store/jr1jlb7zj1s2l80njdqg4xidd57drsbb-libssh2-1.11.1
  /nix/store/4nasp2al8vldyfrfq63vvjip7cz8nmfy-libssh2-1.11.1-dev
  /nix/store/xbb2z6mf8d55fkrawqn77g4g2iab7qx0-libtasn1-4.20.0
  /nix/store/y30c03ryn7ij4kbm3zgr1b31amy7gi89-libthai-0.1.29
  /nix/store/br98mvza2274509h0a3y1244icvwkjm4-libtiff-4.7.0
  /nix/store/l2cfcl27dcsdc75ay87rqwzhik5hh92q-libtiff-4.7.0-bin
  /nix/store/jzvj7019ba0ly7f2rpikjz2mzwb1z76h-libtiff-4.7.0-dev
  /nix/store/4ysjlyv31rsv6vflsws9gig0m9g3rqsp-libtpms-0.10.0
  /nix/store/y8jiyyj8725b7a9vbq8s4bj7qgdcfk54-libusb-1.0.27
  /nix/store/53fw8yxjzn9pb6qfqbizbf7rbkk0iymm-libuv-1.50.0
  /nix/store/2ybbjvx3xbiwc48xc7mybdclws6a1prx-libuv-1.50.0-dev
  /nix/store/jc7sxw55xgj7qvisrsfn47n95f3b4zv1-libwebp-1.5.0
  /nix/store/pf27vx7fdkbl33q8n02smx9m0h04k77x-libxcb-1.17.0
  /nix/store/28iy7x8x6pk3mcfda1lafbgdd53fgdyw-libxcb-1.17.0-dev
  /nix/store/zniavyyw5bsnlxca1jmkipm97hpfxiip-libxkbcommon-1.7.0
  /nix/store/in52vwf6ak8r6qgp3arqk0x1c1ansrx5-libxkbfile-1.1.3
  /nix/store/g4q8q7khjagah005hbb382bcr5bv2110-libxkbfile-1.1.3-dev
  /nix/store/5by1rm1rlgb62bbc0hk7cl5743gcb77h-libxshmfence-1.3.3
  /nix/store/hi3s7m7whcl9qas3l7zzv89d84pap6mj-libxshmfence-1.3.3-dev
  /nix/store/g928dngdfy30jyi1cs2m2a5wfimxgnkr-linux-pam-1.6.1
  /nix/store/b9a7bni2achp06ml59f11nnfrzkcxryg-lvm2-2.03.30-lib
  /nix/store/kacd4xwsqdyxp9c0hp2kv8r684qb7x53-make-shell-wrapper-hook
  /nix/store/rxc32mwp4pcisqajrvyiadaif67zzrdx-mesa-libgbm-25.0.1
  /nix/store/n8kzp3rcy38iaxg0cbx9bfqjxiiwh2nz-mirrors-list
  /nix/store/6yz1d911rkr1fdk4nfrgf58r5lk38axk-nettle-3.10.1
  /nix/store/2p9avmp5yl06nw54r2kf0g68ilr46p32-nghttp2-1.64.0
  /nix/store/v67xvh2v2zpib5ng1bg0017n8306qls2-nghttp2-1.64.0-dev
  /nix/store/vm9lpbid6ams0kmqn7ly9rrk7a4cl57q-nghttp2-1.64.0-lib
  /nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0
  /nix/store/xg3fkm0if8ip7bpcyagkmwsha0xgvv52-npth-1.8
  /nix/store/cyn1ykxgqi5218chsyaq02kvn2n3j0hn-nspr-4.36
  /nix/store/fic1n60w627dwjb4q54wqrcyjzrnb6hs-nspr-4.36-dev
  /nix/store/6hq3kr8bj7d56l6ng5vfag0yfnif4kxr-nss-3.101.2
  /nix/store/x2i5rf27ba397s8h9qf59crnm4gwx2nx-nss-3.101.2-dev
  /nix/store/hcfjhs5glmyrai5nrh09rbyim4qwvgki-openssl-3.4.1
  /nix/store/gyvjphjhz0m5xvbbfafj9inv7bvd9baf-openssl-3.4.1-bin
  /nix/store/7sxqbca5dhdrlcawpjvh569fzwyqb3mk-openssl-3.4.1-dev
  /nix/store/jzysshc3143hq41a973gv4a732gxlnwd-p11-kit-0.25.5
  /nix/store/3fnl15840l1pjj7k6yypwv3hxdsp5wam-pango-1.56.1
  /nix/store/zmzi9n4ih9q8ndwszshga3nawha4q1pg-pango-1.56.1-bin
  /nix/store/g93ivkzmhggli8rwhwqbqbf8kgy9h7hr-pango-1.56.1-dev
  /nix/store/hcc7359dhgpxhnj3b8ymvmpk63j9mk9q-pcsclite-2.3.0-lib
  /nix/store/8k6yc12fjsabc9a8msc7hwv6rxzm0fi0-pixman-0.44.2
  /nix/store/c6cmjl1jydif7h5m7sg3ylpp62vmffxl-python3-3.12.9-env
  /nix/store/arxkzc9j278wkk5s98ffk05w00kryiv5-python3.12-pyelftools-0.31
  /nix/store/nd2d39mkn00gnhpw2nraapjk1s7rrf7q-qrencode-4.1.1
  /nix/store/3mlj8k3yn1nmc6qa0snnqmjxqvfd467n-ripgrep-14.1.1
  /nix/store/8kg1nijhvd1wh7zyhcqwli4c09ygdjlb-shared-mime-info-2.4
  /nix/store/zxn0vwvfzsviwm0hhyvqr4wzd86py0n8-sqlite-3.48.0-bin
  /nix/store/5b56zmhilvhla9yv9970ik6kmj46dys1-sqlite-3.48.0-dev
  /nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3
  /nix/store/5h6kg59hd4p3ihfc9i4g716vgk8fzakk-systemd-257.3-dev
  /nix/store/6q4k0nwgdfs3q7dkqmxhrmg43z5ij2n9-systemd-minimal-257.3
  /nix/store/48jgb2ihb9ccgqmwcdgwkg8vbrwcn169-systemd-minimal-libs-257.3
  /nix/store/564ldhqmc468b73f924qhfrk4rvjfk3r-tinysparql-3.8.2
  /nix/store/ni68s58xp5wl568m3cs82iz50p1v7wgg-tpm2-tss-4.1.3
  /nix/store/aralzzhxn0rid3bxv9h9jly0pr4zkbhz-unbound-1.22.0-lib
  /nix/store/9476npas7nxlj8j898jvvvjk7cciyw0c-unzip-6.0
  /nix/store/akx11y40gqfqxscgv52mhg0x8b15q18r-util-linux-minimal-2.40.4-login
  /nix/store/3kvja7316n6djwv9mfa4awaa57sn7kzc-util-linux-minimal-2.40.4-mount
  /nix/store/fsmyn3ppncfabmnna812pl14ccascdbc-util-linux-minimal-2.40.4-swap
  /nix/store/v5s2s61b37pmjkdaliad1hcxk18apmm7-wayland-1.23.1
  /nix/store/kdvf8bl620s9mf1izprm596jmi489srx-wayland-1.23.1-dev
  /nix/store/bwrphid2brw59bkhjkmpz8w2hqgxqszp-wayland-protocols-1.41
  /nix/store/r34ngn6wb3xfkkij65rbfh9ragq6dik5-wrap-gapps-hook
  /nix/store/qar5qamw2rqawq4av040ak27b8ly9v4w-xkeyboard-config-2.44
  /nix/store/mhjxl34kd3ifz42h858h0xmpzvxdn1ry-xorgproto-2024.1
  /nix/store/cizd0f0sifvg0bsbc84q7ga6fsg0ba8l-xz-5.6.4-dev
copying path '/nix/store/nvqkw3prwimr9m6id2ya2i29azysflhm-copy-desktop-items-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/qk068ad5l7apf9hywq0hm989swfa3n27-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/mhjxl34kd3ifz42h858h0xmpzvxdn1ry-xorgproto-2024.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2bqks2pl8zsfp7v372vzbag15w4bfd3w-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n6ip18jq9izn2mbv9gi0rxfnxhlgbr6x-audit-4.0.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/i10fddfmvbr44kr2whzh71148f3vf1gf-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/czh9lnhdlj813j87fgqb8292v175n343-gsettings-desktop-schemas-47.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3mlj8k3yn1nmc6qa0snnqmjxqvfd467n-ripgrep-14.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bwrphid2brw59bkhjkmpz8w2hqgxqszp-wayland-protocols-1.41' from 'https://cache.nixos.org'...
copying path '/nix/store/9476npas7nxlj8j898jvvvjk7cciyw0c-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v5s2s61b37pmjkdaliad1hcxk18apmm7-wayland-1.23.1' from 'https://cache.nixos.org'...
copying path '/nix/store/klnqq4b2gkc5g29yyhp29179syh3xfjv-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/0j0h1qm3mk76m65bdj8zv5cjxjxhcrwx-dns-root-data-2024-06-20' from 'https://cache.nixos.org'...
copying path '/nix/store/wp6lh9ix3nif68y5vz9l51mg2jv3aldn-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/19lnwi85piic5rrh8g4adx277apwp0xn-hwdata-0.392' from 'https://cache.nixos.org'...
copying path '/nix/store/lz929ybayr76mwkw6la2vkkxs5xl8zx4-iso-codes-4.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9vmr91v8nvkdffw57vnxy4ylxxfns7d9-curl-8.12.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/pzrwsng2dz40py22lf9x5kcz02z0b118-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h4lh5gk8gijmxc8n8qa2hkbpwp638zc4-cracklib-2.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w40k3238c4zqwzlkcqgcnxdbn6bfk395-dav1d-1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/s5x1df2wynczwzgjy21y0v4wfbqrwvl9-expat-2.6.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1252ymb6k4wc0bxj7fs1q6grils6bgr4-fribidi-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/na6mjnr71cc6asjgyhbdcy35g8ig2xsb-fontconfig-2.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lnl88h2ywpzpky963bdb5hlp9la14fiq-binutils-wrapper-2.43.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1qgg81mfb3l8vm8s240rbiyzisv7y21m-giflib-5.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/apf1wpa2y9w0fnm1mvzqj8j40xzrj7l7-glibc-2.40-66-getent' from 'https://cache.nixos.org'...
copying path '/nix/store/arhb8c7754ikzd90gw088lnhrcdhikvj-fribidi-1.0.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0gk9vq3g3s7vc01czb11sj7kffypnhcw-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sf44rxm9m32aj0393h6m5q45kb8nxmbi-glibc-iconv-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/llak604xvnlsrl8vwij6q3kdk4nyqmrr-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/l7niplq5bpkch0g71vc9xg60bx0y997q-icu4c-76.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1a1pcypqfsianfnp106as003g4ymkgr6-json-c-0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/dx71ncjiada3bls5152i55i6wq4ln72w-kbd-2.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/338id4lvxxzyiqjl1khim8vylmdzkb46-kexec-tools-2.0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/8xk5znmnxdgh35ml7js535c4avdxrd34-kmod-31' from 'https://cache.nixos.org'...
copying path '/nix/store/qjmryvm2qmvw44wn2s29zb5lcszbpj1f-getent-glibc-2.40-66' from 'https://cache.nixos.org'...
copying path '/nix/store/997gs6xb844rmnqxzyfdccvlbiq4zqz9-kmod-31-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/x66walrs5djk7n7sdwgdlk9jkdz0vpns-lerc-4.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y5zp3jsfbd5pr1776p1wzq46cy2icrv2-libICE-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/683hsw17xd0p4hvi1pwkz5d7canc2cvn-libXau-1.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/7vp6n2vr8614k9x8lk5k47y94g7968fy-elfutils-0.192' from 'https://cache.nixos.org'...
copying path '/nix/store/3z4z5ja0p64lbscvbgj659rwdhrqcnkw-libXdmcp-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/h6cc45nk1lrwv0krzs21spijbhvr9kxh-libapparmor-4.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/mhz9gbayc8i4qaf0rsq0ng8cpmxcvhjx-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fkhf638ik2wawnps2p4iz14ps8yr91xi-libcap-2.73-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/2p9wbym5nzmlb7jflsr17nswcfd1j8q1-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rwdy3744llyjdl3cm9705h189wmlf9z5-alsa-ucm-conf-1.2.12' from 'https://cache.nixos.org'...
copying path '/nix/store/jlrja1bgm26znag14c0n1va5w88b2p75-libcbor-0.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1b5zr182x9191236v1dwvkl8vcch9fqj-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/dhvsdy2afmca1ag375s9p4kfsv2ymc24-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/bifi0b6ir8jfk0mpzy7px2ds5887av1z-libXau-1.0.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9dg17qd3wncp93k5wv1m666h8z3d7a81-libICE-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gqj6vsqcaz4s1k9z5x53zmkfy72qcyvg-libSM-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/zxhz1q2bmxa4q0ds5dkmxj6x7j9wddwp-libdeflate-1.23' from 'https://cache.nixos.org'...
copying path '/nix/store/qj1clxgbzlc3n8nxjnkmgacywj03bk7y-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/gn8mi81rscn4gwb7b0nmp8qxnrxpzmas-libffi-3.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fk3xv5d03w6vf14irz90mjmp34kd7r4c-libgpg-error-1.51' from 'https://cache.nixos.org'...
copying path '/nix/store/kd2c5p6sfls8vaqlx6ifcp7py14nvx24-libjpeg-turbo-3.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/jpwjwl02zif3a9k4hl4nr6i2icxghq73-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/h2wpsz55vkaip9vcr4flkd1q0711g0bc-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/n4xf0zwah2id52asjyg2k632hlxajixz-libnl-3.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0255d7g9dhwz4rh67mhcj17yjybpq777-libpaper-1.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/dxak26mcnvv1kvbih0khac1wl0k2dvf8-libSM-1.2.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nk9899chm3dcb1cqxbanyg2rdf224hw8-libpciaccess-0.18.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2ghrm8d3pqn71zshc1q4csh2icdh5m60-libpng-apng-1.6.46' from 'https://cache.nixos.org'...
copying path '/nix/store/xbb2z6mf8d55fkrawqn77g4g2iab7qx0-libtasn1-4.20.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3yjd2baj06lbby5rwnqarwjdqk0a78r8-libselinux-3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/mwyfwxrjpwk3wwcfjs6d2gijaf54z4wd-libbpf-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y30c03ryn7ij4kbm3zgr1b31amy7gi89-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/4ysjlyv31rsv6vflsws9gig0m9g3rqsp-libtpms-0.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/53fw8yxjzn9pb6qfqbizbf7rbkk0iymm-libuv-1.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4yn52d20cknnl1cd24lap84kamw02sg7-libassuan-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/pf27vx7fdkbl33q8n02smx9m0h04k77x-libxcb-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z1da52clnjapd8avys0s0vncbxz1f5n7-libgcrypt-1.10.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/5by1rm1rlgb62bbc0hk7cl5743gcb77h-libxshmfence-1.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/z1z8hbqw08az2lcsqwri7yf5vrs018kh-libnftnl-1.2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/jayw9rw5lrd85aswaq60aclfbx9p2li3-libnetfilter_conntrack-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qi1y5jaw4r6yr1zrwb44nifdhnb2fhib-libdrm-2.4.124' from 'https://cache.nixos.org'...
copying path '/nix/store/b05jmmwqr5xcsrsawhgyl8424jfx0wgw-alsa-lib-1.2.13' from 'https://cache.nixos.org'...
copying path '/nix/store/7ly9p55j21sr0rl93lb6vpi1k1sbb3x3-glib-2.82.4' from 'https://cache.nixos.org'...
copying path '/nix/store/xh7ipnl7yrsz3vzbk175v5chbp8n3gg1-freetype-2.13.3' from 'https://cache.nixos.org'...
copying path '/nix/store/y2rxd2cswvvm0nzpvrc1656iggjjmlbw-libpng-apng-1.6.46-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2ybbjvx3xbiwc48xc7mybdclws6a1prx-libuv-1.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hi3s7m7whcl9qas3l7zzv89d84pap6mj-libxshmfence-1.3.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g928dngdfy30jyi1cs2m2a5wfimxgnkr-linux-pam-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kacd4xwsqdyxp9c0hp2kv8r684qb7x53-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/md86jr1a334wzpxj7alq2rm5nkcdmfgw-libjpeg-turbo-3.0.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/jc7sxw55xgj7qvisrsfn47n95f3b4zv1-libwebp-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hfph8p5pwv7rzzy90qhyk482rwkh8qfm-libpcap-1.10.5' from 'https://cache.nixos.org'...
copying path '/nix/store/9qj5i8affxj6xxwa2bcdd3l9y37m1x3k-libdrm-2.4.124-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/n8kzp3rcy38iaxg0cbx9bfqjxiiwh2nz-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/36hi8pih3syxja76ilvg2ff0zv9av0vh-libX11-1.8.11' from 'https://cache.nixos.org'...
copying path '/nix/store/28iy7x8x6pk3mcfda1lafbgdd53fgdyw-libxcb-1.17.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6yz1d911rkr1fdk4nfrgf58r5lk38axk-nettle-3.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1pdiq1yqbafa7spjx4ilifskaia60h1v-alsa-lib-1.2.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2p9avmp5yl06nw54r2kf0g68ilr46p32-nghttp2-1.64.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vm9lpbid6ams0kmqn7ly9rrk7a4cl57q-nghttp2-1.64.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/xg3fkm0if8ip7bpcyagkmwsha0xgvv52-npth-1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/cyn1ykxgqi5218chsyaq02kvn2n3j0hn-nspr-4.36' from 'https://cache.nixos.org'...
copying path '/nix/store/hcfjhs5glmyrai5nrh09rbyim4qwvgki-openssl-3.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jzysshc3143hq41a973gv4a732gxlnwd-p11-kit-0.25.5' from 'https://cache.nixos.org'...
copying path '/nix/store/hcc7359dhgpxhnj3b8ymvmpk63j9mk9q-pcsclite-2.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/8k6yc12fjsabc9a8msc7hwv6rxzm0fi0-pixman-0.44.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bs9c110pjz40sq53agsc90x25bxgfz4b-gnupg-2.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/91hlh0fn7ym9ynkjzsmam0zhhm6772ny-libjpeg-turbo-3.0.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9pxabmi7kfnkk7m6b6b13wryyd5lzb16-libdrm-2.4.124-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v67xvh2v2zpib5ng1bg0017n8306qls2-nghttp2-1.64.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/arxkzc9j278wkk5s98ffk05w00kryiv5-python3.12-pyelftools-0.31' from 'https://cache.nixos.org'...
copying path '/nix/store/fic1n60w627dwjb4q54wqrcyjzrnb6hs-nspr-4.36-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nd2d39mkn00gnhpw2nraapjk1s7rrf7q-qrencode-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/zxn0vwvfzsviwm0hhyvqr4wzd86py0n8-sqlite-3.48.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/50jyaycanjyf24xzmxxdjsfyrc8phrl3-iptables-1.8.11' from 'https://cache.nixos.org'...
copying path '/nix/store/8ff7mlbd3hqa4rxa2g3arj04nha09a52-fontconfig-2.16.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/90g3mg3c7w9hs78n9c29bbbz80cpcvq2-freetype-2.13.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/89xdxan7fxq3wx3z41vprzfbh0zdqxpq-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/5wgchab246j0xpdggvkf1m1k6vzayvmz-libX11-1.8.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jif22kvcgd8kjl91qrrw0jn6i5ghk9jx-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/zwqnjfpnj6cclf6gsbpix1gxvr4gs8n4-libXext-1.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/nyzqh5cvf9a3vg8bwi3g0mhsnzhj318v-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gwxf3igi7118jig4k4052rp8dbib6654-libXrender-0.9.12' from 'https://cache.nixos.org'...
copying path '/nix/store/v1c15p7j62gbynixscpp7i0wbiwmqwvk-fontconfig-2.16.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/br98mvza2274509h0a3y1244icvwkjm4-libtiff-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4v4b06lk0grjbj8k0cgfs7shqq41z1z3-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/7hp34rp3cfdwa8hj0wz9hy04ld8wdg03-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d4fkwqswg1ggazgplms0yycx5g2y3giz-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/43yzpq0g3vsmi4647480fx02bm167rfp-libXext-1.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/siz8q22qqkpvq694pmlyxyzjs3w7444b-libXcursor-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/5sk5ppwjr0l70mc2bp5hl5kbrwik1jzf-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/in52vwf6ak8r6qgp3arqk0x1c1ansrx5-libxkbfile-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/k0gg3ng3dhl0cywm1mj19fg94p6hhzn1-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2p5rhibs1w05h5rp5kixp5y8gwa7xy9h-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/9y5y666qhr2bkkcvak6945klsv14p508-libXi-1.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/vx6a5ixvfasfgpba3pwki7k8ychjhknz-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/bvnhld53v9lc6ammfcrjj1cip1l3c1b0-fontconfig-2.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cs0w5655ilx66ybr2v56z1399bdlxqk8-libXrender-0.9.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7dn7wm618alpsyr4qrz530v60qdm5gj7-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mjy3phaj5i50xjkxa22q28wgs84w2hpn-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h6qrds12dgd5jpabm6a63zw6cx499kbr-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gcp9zm7z7c8lkl0cvsyjwdfjvq4hsmiz-libXcursor-1.2.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n8c1ybjxz0xl4i7w9yzpig36035r0ns3-libXtst-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/rxc32mwp4pcisqajrvyiadaif67zzrdx-mesa-libgbm-25.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6hq3kr8bj7d56l6ng5vfag0yfnif4kxr-nss-3.101.2' from 'https://cache.nixos.org'...
copying path '/nix/store/48jgb2ihb9ccgqmwcdgwkg8vbrwcn169-systemd-minimal-libs-257.3' from 'https://cache.nixos.org'...
copying path '/nix/store/y63pk0zm2gaqwjhiz9v8yqc69v9x9hh4-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h5wssgcdyq1s6mmsksc0issb4xl7i5df-libXi-1.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p3si339fj7fi9nj3p82wzlk373psidr4-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g4q8q7khjagah005hbb382bcr5bv2110-libxkbfile-1.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/aralzzhxn0rid3bxv9h9jly0pr4zkbhz-unbound-1.22.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/0713644mps95ixcbbpip5kbvyzaad8r0-cairo-1.18.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ni68s58xp5wl568m3cs82iz50p1v7wgg-tpm2-tss-4.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/jl0pnzmsj1ychf1cp1n2fkfparm5cp9p-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/hagh8q3p2w9qvxwbmbaxbhyypp38f5p9-glib-2.82.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/y5rlflbz243634kjxhxixn2y8dvghyf0-gdk-pixbuf-2.42.12' from 'https://cache.nixos.org'...
copying path '/nix/store/sgmxxwpa896bfhkv8zil7azpyvfd2af4-desktop-file-utils-0.28' from 'https://cache.nixos.org'...
copying path '/nix/store/zr9wda9pmmzrkv8hisck3vplcpds7k7b-harfbuzz-10.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/n89mqwwvp2ihd32zlgzxyvkqm0ccmhdm-libsecret-0.21.6' from 'https://cache.nixos.org'...
copying path '/nix/store/2379ppkm5hk8fdw8p0n8nnz450i71951-json-glib-1.10.6' from 'https://cache.nixos.org'...
copying path '/nix/store/r1pmaq3q0fga5ibh66f4c0p23q0hwkb9-libsoup-3.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/l2cfcl27dcsdc75ay87rqwzhik5hh92q-libtiff-4.7.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/c6cmjl1jydif7h5m7sg3ylpp62vmffxl-python3-3.12.9-env' from 'https://cache.nixos.org'...
copying path '/nix/store/8kg1nijhvd1wh7zyhcqwli4c09ygdjlb-shared-mime-info-2.4' from 'https://cache.nixos.org'...
building '/nix/store/i75fqhq8jan91gcj0sybzc69wm0x0b0x-code-url-handler.desktop.drv'...
building '/nix/store/5rf23ynsby5im5a87y2c9wvn25mxv2zd-code.desktop.drv'...
copying path '/nix/store/5b56zmhilvhla9yv9970ik6kmj46dys1-sqlite-3.48.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/akx11y40gqfqxscgv52mhg0x8b15q18r-util-linux-minimal-2.40.4-login' from 'https://cache.nixos.org'...
copying path '/nix/store/fsmyn3ppncfabmnna812pl14ccascdbc-util-linux-minimal-2.40.4-swap' from 'https://cache.nixos.org'...
copying path '/nix/store/kdvf8bl620s9mf1izprm596jmi489srx-wayland-1.23.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qar5qamw2rqawq4av040ak27b8ly9v4w-xkeyboard-config-2.44' from 'https://cache.nixos.org'...
copying path '/nix/store/cizd0f0sifvg0bsbc84q7ga6fsg0ba8l-xz-5.6.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a7zp0wvd6dlfr9na0mfx0c6y144a0yrx-gnutls-3.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/2f5bzrypi9yz4jkxzry052vicvcfi211-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/a1ilr3vg1pr7nbfpffyr8v2rl4027h6p-auto-patchelf-0-unstable-2024-08-14' from 'https://cache.nixos.org'...
copying path '/nix/store/bry9cijf53mjxhfcwv77ps5y2f9zak8k-glib-2.82.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3kvja7316n6djwv9mfa4awaa57sn7kzc-util-linux-minimal-2.40.4-mount' from 'https://cache.nixos.org'...
copying path '/nix/store/9nadrb24pgf30rclk2w9xdjajs3fh3gm-gobject-introspection-1.82.0' from 'https://cache.nixos.org'...
/nix/store/6b1kfp2ni4j4hnb5iz05yy1aklw0pxvg-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
running post-build-hook '/home/runner/work/_temp/cachix-daemon-o2MWNS/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
/nix/store/vmjyydfz9xbp2d8nw1zvqhp6zib5wlwi-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/z0sn0xm9rckldhf3s5nigj3rvzljs942-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/439al4n3ms8liaxvp5jvfxp1c1s051zp-krb5-1.21.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/y8jiyyj8725b7a9vbq8s4bj7qgdcfk54-libusb-1.0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/gyvjphjhz0m5xvbbfafj9inv7bvd9baf-openssl-3.4.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/dchcgh2xhaciipai6vbhb9hqygxdx721-libfido2-1.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zxrk2fdm5yrgy7xmc92psd7xg6abw670-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/wa9dr41m1c1k0gvmxqyn2f0dd4nrai2p-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jr1jlb7zj1s2l80njdqg4xidd57drsbb-libssh2-1.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/b9a7bni2achp06ml59f11nnfrzkcxryg-lvm2-2.03.30-lib' from 'https://cache.nixos.org'...
running post-build-hook '/home/runner/work/_temp/cachix-daemon-o2MWNS/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
copying path '/nix/store/jzvj7019ba0ly7f2rpikjz2mzwb1z76h-libtiff-4.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gr2rixxmaplly7cgc78bmscdyxvalmgc-harfbuzz-10.2.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6q4k0nwgdfs3q7dkqmxhrmg43z5ij2n9-systemd-minimal-257.3' from 'https://cache.nixos.org'...
copying path '/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3fnl15840l1pjj7k6yypwv3hxdsp5wam-pango-1.56.1' from 'https://cache.nixos.org'...
copying path '/nix/store/x2i5rf27ba397s8h9qf59crnm4gwx2nx-nss-3.101.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w08q0fyqq1qqqdgnjvljdld3rdzki0c2-cryptsetup-2.7.5' from 'https://cache.nixos.org'...
copying path '/nix/store/13nhwfc2iagh1l6f4b658k1q76kx3gbx-libmicrohttpd-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nnr062cxxjb7b80r8ikk9kq6j40zsxp0-librsvg-2.59.2' from 'https://cache.nixos.org'...
copying path '/nix/store/zmzi9n4ih9q8ndwszshga3nawha4q1pg-pango-1.56.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/7sxqbca5dhdrlcawpjvh569fzwyqb3mk-openssl-3.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ssrb11xyyfsccjmy98mhqn6yb6dnsq6d-curl-8.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/b0gjyqsn7cy1yc3kwjjw5s97418ab7b5-krb5-1.21.3' from 'https://cache.nixos.org'...
copying path '/nix/store/zniavyyw5bsnlxca1jmkipm97hpfxiip-libxkbcommon-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3' from 'https://cache.nixos.org'...
copying path '/nix/store/hnqd8hy29lms41fy7r8ccyhq0xahlfgf-cairo-1.18.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2m51xyw6vbhq9miq982bm0i3dzaw3ls6-gdk-pixbuf-2.42.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/09whapn10b6nx1kfy0kqdwssni74d8rc-libsecret-0.21.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g93ivkzmhggli8rwhwqbqbf8kgy9h7hr-pango-1.56.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7fkfkn2pgp4i8kblymii5l5c4b79ws57-curl-8.12.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4nasp2al8vldyfrfq63vvjip7cz8nmfy-libssh2-1.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/90k2w3shla0pbk4434ljxkx8h2b3p3xv-krb5-1.21.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ngwc7i21p0j58kfy6s98mgi2ik72iy9b-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/4nra0djq6vb9j7x37qwr56ac18lbbvrv-curl-8.12.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zpfv469ax2h7as1bzkqr4pn4knvvdbqi-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/nvvd48q7xzjqmyicv73sld8pinm3plil-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/578nrsw5igld1mzfk30qvv2hqv68a7gn-librsvg-2.59.2-dev' from 'https://cache.nixos.org'...
building '/nix/store/7dac3j7h1j6fkw5c509djk1j6wgv4dlh-VSCode_1.98.2_linux-x64.tar.gz.drv'...
copying path '/nix/store/xvpfrs93fxkgyc02m1hxds37cvhlfvy2-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wn71xsf1qzpy7wnn3zf2r6aqs6fh5ziq-cups-2.4.11-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/564ldhqmc468b73f924qhfrk4rvjfk3r-tinysparql-3.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hzl40saj89h434ifz0a0byzzhp7dgb0p-at-spi2-core-2.54.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5h6kg59hd4p3ihfc9i4g716vgk8fzakk-systemd-257.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8xxq0pmjnn8jdrcbnd3kddgdvl5vdcgm-cups-2.4.11' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.98.2/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   163  100   163    0     0   4297      0 --:--:-- --:--:-- --:--:--  4405
copying path '/nix/store/vb9czh19gldp8dfk4qg0b6s1pp35rjhr-at-spi2-core-2.54.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d5cnnrr7dl73wbxfcvvl5jbmzyr16m38-gtk+3-3.24.48' from 'https://cache.nixos.org'...
copying path '/nix/store/wldlkd6vjpvyxa3rh97km9v7q1ipk526-cups-2.4.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xb5f0wggghgr9nszxivyiikdzn5kjq0i-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/r4w4i8rsrvhcgg2ly5wfc5hrxbji4jj2-gtk+3-3.24.48-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r34ngn6wb3xfkkij65rbfh9ragq6dik5-wrap-gapps-hook' from 'https://cache.nixos.org'...
100  141M  100  141M    0     0  95.5M      0  0:00:01  0:00:01 --:--:--  106M
running post-build-hook '/home/runner/work/_temp/cachix-daemon-o2MWNS/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
building '/nix/store/0g6vcd3ls3mn9lz8pfcjpv08gfwibayw-vscode-1.98.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/qvqfva85mnfpq1iwc1a6j2sy0dkvci2f-VSCode_1.98.2_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1741787903 of file "VSCode-linux-x64/resources/app/node_modules.asar"
Running phase: patchPhase
substituteStream() in derivation vscode-1.98.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'resources/app/node_modules/@vscode/sudo-prompt/index.js')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Copying '/nix/store/vmjyydfz9xbp2d8nw1zvqhp6zib5wlwi-code.desktop/share/applications/code.desktop' into '/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/share/applications'
Copying '/nix/store/6b1kfp2ni4j4hnb5iz05yy1aklw0pxvg-code-url-handler.desktop/share/applications/code-url-handler.desktop' into '/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/share/applications'
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
Wrapping program '/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/code
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/libffmpeg.so
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@vscode/deviceid/build/Release/windows.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/libGLESv2.so
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/libEGL.so
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/bin/code-tunnel
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/chrome-sandbox
shrinking /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/libvulkan.so.1
checking for references to /build/ in /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2...
patching script interpreter paths in /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/jschardet/scripts/run-workflow.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/jschardet/scripts/show-size-changes.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/bin
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/9476npas7nxlj8j898jvvvjk7cciyw0c-unzip-6.0/lib'),
          PosixPath('/nix/store/zxrk2fdm5yrgy7xmc92psd7xg6abw670-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/a1ilr3vg1pr7nbfpffyr8v2rl4027h6p-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/lnl88h2ywpzpky963bdb5hlp9la14fiq-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/xb5f0wggghgr9nszxivyiikdzn5kjq0i-asar-3.2.4/lib'),
          PosixPath('/nix/store/nvqkw3prwimr9m6id2ya2i29azysflhm-copy-desktop-items-hook/lib'),
          PosixPath('/nix/store/r34ngn6wb3xfkkij65rbfh9ragq6dik5-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/kacd4xwsqdyxp9c0hp2kv8r684qb7x53-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/i10fddfmvbr44kr2whzh71148f3vf1gf-die-hook/lib'),
          PosixPath('/nix/store/r4w4i8rsrvhcgg2ly5wfc5hrxbji4jj2-gtk+3-3.24.48-dev/lib'),
          PosixPath('/nix/store/vb9czh19gldp8dfk4qg0b6s1pp35rjhr-at-spi2-core-2.54.1-dev/lib'),
          PosixPath('/nix/store/xvpfrs93fxkgyc02m1hxds37cvhlfvy2-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/s5x1df2wynczwzgjy21y0v4wfbqrwvl9-expat-2.6.4-dev/lib'),
          PosixPath('/nix/store/a3nihpi9j1s1yf9ina2qiajwdn70gr75-expat-2.6.4/lib'),
          PosixPath('/nix/store/ngwc7i21p0j58kfy6s98mgi2ik72iy9b-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/nvvd48q7xzjqmyicv73sld8pinm3plil-dbus-1.14.10/lib'),
          PosixPath('/nix/store/bry9cijf53mjxhfcwv77ps5y2f9zak8k-glib-2.82.4-dev/lib'),
          PosixPath('/nix/store/zlngkjx33w1lj8f0w32swlbzwl838s5v-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/mn3p4hf44iwkijkwjpbsjs82bwg1xfap-zlib-1.3.1/lib'),
          PosixPath('/nix/store/gn8mi81rscn4gwb7b0nmp8qxnrxpzmas-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/ixvjg40bxg59mmzjjgs6f2nf2hbal1y4-libffi-3.4.6/lib'),
          PosixPath('/nix/store/4ls7162s9rkw6axz3hdnhxss4v0xjq81-gettext-0.22.5/lib'),
          PosixPath('/nix/store/sf44rxm9m32aj0393h6m5q45kb8nxmbi-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/hagh8q3p2w9qvxwbmbaxbhyypp38f5p9-glib-2.82.4-bin/lib'),
          PosixPath('/nix/store/7ly9p55j21sr0rl93lb6vpi1k1sbb3x3-glib-2.82.4/lib'),
          PosixPath('/nix/store/hzl40saj89h434ifz0a0byzzhp7dgb0p-at-spi2-core-2.54.1/lib'),
          PosixPath('/nix/store/hnqd8hy29lms41fy7r8ccyhq0xahlfgf-cairo-1.18.2-dev/lib'),
          PosixPath('/nix/store/bvnhld53v9lc6ammfcrjj1cip1l3c1b0-fontconfig-2.16.0-dev/lib'),
          PosixPath('/nix/store/90g3mg3c7w9hs78n9c29bbbz80cpcvq2-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/pzrwsng2dz40py22lf9x5kcz02z0b118-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/p406mc3r448lfrl0qgqm4cg8qax7jw5v-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/fkrsaskxaa3jlxih84w5c7kward5gdkl-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/ryln9vijfxivvsjqar8p2j6rbc86svl8-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/9rr5lmjg18n6vxx382h0zadr3x3bhrmy-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/21q7674vnbv9nhh80b3qvfsv92w7d6g5-brotli-1.1.0/lib'),
          PosixPath('/nix/store/y2rxd2cswvvm0nzpvrc1656iggjjmlbw-libpng-apng-1.6.46-dev/lib'),
          PosixPath('/nix/store/2ghrm8d3pqn71zshc1q4csh2icdh5m60-libpng-apng-1.6.46/lib'),
          PosixPath('/nix/store/xh7ipnl7yrsz3vzbk175v5chbp8n3gg1-freetype-2.13.3/lib'),
          PosixPath('/nix/store/v1c15p7j62gbynixscpp7i0wbiwmqwvk-fontconfig-2.16.0-bin/lib'),
          PosixPath('/nix/store/8ff7mlbd3hqa4rxa2g3arj04nha09a52-fontconfig-2.16.0-lib/lib'),
          PosixPath('/nix/store/8k6yc12fjsabc9a8msc7hwv6rxzm0fi0-pixman-0.44.2/lib'),
          PosixPath('/nix/store/43yzpq0g3vsmi4647480fx02bm167rfp-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/mhjxl34kd3ifz42h858h0xmpzvxdn1ry-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/bifi0b6ir8jfk0mpzy7px2ds5887av1z-libXau-1.0.12-dev/lib'),
          PosixPath('/nix/store/683hsw17xd0p4hvi1pwkz5d7canc2cvn-libXau-1.0.12/lib'),
          PosixPath('/nix/store/zwqnjfpnj6cclf6gsbpix1gxvr4gs8n4-libXext-1.3.6/lib'),
          PosixPath('/nix/store/cs0w5655ilx66ybr2v56z1399bdlxqk8-libXrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/5wgchab246j0xpdggvkf1m1k6vzayvmz-libX11-1.8.11-dev/lib'),
          PosixPath('/nix/store/28iy7x8x6pk3mcfda1lafbgdd53fgdyw-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/pf27vx7fdkbl33q8n02smx9m0h04k77x-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/36hi8pih3syxja76ilvg2ff0zv9av0vh-libX11-1.8.11/lib'),
          PosixPath('/nix/store/gwxf3igi7118jig4k4052rp8dbib6654-libXrender-0.9.12/lib'),
          PosixPath('/nix/store/0713644mps95ixcbbpip5kbvyzaad8r0-cairo-1.18.2/lib'),
          PosixPath('/nix/store/arhb8c7754ikzd90gw088lnhrcdhikvj-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/1252ymb6k4wc0bxj7fs1q6grils6bgr4-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/2m51xyw6vbhq9miq982bm0i3dzaw3ls6-gdk-pixbuf-2.42.12-dev/lib'),
          PosixPath('/nix/store/jzvj7019ba0ly7f2rpikjz2mzwb1z76h-libtiff-4.7.0-dev/lib'),
          PosixPath('/nix/store/zxhz1q2bmxa4q0ds5dkmxj6x7j9wddwp-libdeflate-1.23/lib'),
          PosixPath('/nix/store/91hlh0fn7ym9ynkjzsmam0zhhm6772ny-libjpeg-turbo-3.0.4-dev/lib'),
          PosixPath('/nix/store/md86jr1a334wzpxj7alq2rm5nkcdmfgw-libjpeg-turbo-3.0.4-bin/lib'),
          PosixPath('/nix/store/kd2c5p6sfls8vaqlx6ifcp7py14nvx24-libjpeg-turbo-3.0.4/lib'),
          PosixPath('/nix/store/jc7sxw55xgj7qvisrsfn47n95f3b4zv1-libwebp-1.5.0/lib'),
          PosixPath('/nix/store/cizd0f0sifvg0bsbc84q7ga6fsg0ba8l-xz-5.6.4-dev/lib'),
          PosixPath('/nix/store/7w6d3dwm5zs6vn37wmsbi0szvx0w98gy-xz-5.6.4-bin/lib'),
          PosixPath('/nix/store/5f9d9sh15sk3xw80cbx8m5aiiqn0g3nw-xz-5.6.4/lib'),
          PosixPath('/nix/store/2kj3bl7addkv78vd68jzvwb59hhb74p2-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/jbl8yvq0hd6w9bxvhzav6p35f3nwa3jh-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/5rpwd9rn5hkygmmjpq3i3ilaw3p7y43l-zstd-1.5.6/lib'),
          PosixPath('/nix/store/l2cfcl27dcsdc75ay87rqwzhik5hh92q-libtiff-4.7.0-bin/lib'),
          PosixPath('/nix/store/br98mvza2274509h0a3y1244icvwkjm4-libtiff-4.7.0/lib'),
          PosixPath('/nix/store/y5rlflbz243634kjxhxixn2y8dvghyf0-gdk-pixbuf-2.42.12/lib'),
          PosixPath('/nix/store/czh9lnhdlj813j87fgqb8292v175n343-gsettings-desktop-schemas-47.1/lib'),
          PosixPath('/nix/store/9dg17qd3wncp93k5wv1m666h8z3d7a81-libICE-1.1.2-dev/lib'),
          PosixPath('/nix/store/y5zp3jsfbd5pr1776p1wzq46cy2icrv2-libICE-1.1.2/lib'),
          PosixPath('/nix/store/dxak26mcnvv1kvbih0khac1wl0k2dvf8-libSM-1.2.5-dev/lib'),
          PosixPath('/nix/store/gqj6vsqcaz4s1k9z5x53zmkfy72qcyvg-libSM-1.2.5/lib'),
          PosixPath('/nix/store/7dn7wm618alpsyr4qrz530v60qdm5gj7-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/7hp34rp3cfdwa8hj0wz9hy04ld8wdg03-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/nyzqh5cvf9a3vg8bwi3g0mhsnzhj318v-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/jif22kvcgd8kjl91qrrw0jn6i5ghk9jx-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/gcp9zm7z7c8lkl0cvsyjwdfjvq4hsmiz-libXcursor-1.2.3-dev/lib'),
          PosixPath('/nix/store/siz8q22qqkpvq694pmlyxyzjs3w7444b-libXcursor-1.2.3/lib'),
          PosixPath('/nix/store/h6qrds12dgd5jpabm6a63zw6cx499kbr-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/d4fkwqswg1ggazgplms0yycx5g2y3giz-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/h5wssgcdyq1s6mmsksc0issb4xl7i5df-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/9y5y666qhr2bkkcvak6945klsv14p508-libXi-1.8.2/lib'),
          PosixPath('/nix/store/y63pk0zm2gaqwjhiz9v8yqc69v9x9hh4-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/vx6a5ixvfasfgpba3pwki7k8ychjhknz-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/g93ivkzmhggli8rwhwqbqbf8kgy9h7hr-pango-1.56.1-dev/lib'),
          PosixPath('/nix/store/gr2rixxmaplly7cgc78bmscdyxvalmgc-harfbuzz-10.2.0-dev/lib'),
          PosixPath('/nix/store/mhz9gbayc8i4qaf0rsq0ng8cpmxcvhjx-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/llak604xvnlsrl8vwij6q3kdk4nyqmrr-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/zr9wda9pmmzrkv8hisck3vplcpds7k7b-harfbuzz-10.2.0/lib'),
          PosixPath('/nix/store/p3si339fj7fi9nj3p82wzlk373psidr4-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/5sk5ppwjr0l70mc2bp5hl5kbrwik1jzf-libXft-2.3.8/lib'),
          PosixPath('/nix/store/zmzi9n4ih9q8ndwszshga3nawha4q1pg-pango-1.56.1-bin/lib'),
          PosixPath('/nix/store/3fnl15840l1pjj7k6yypwv3hxdsp5wam-pango-1.56.1/lib'),
          PosixPath('/nix/store/wa9dr41m1c1k0gvmxqyn2f0dd4nrai2p-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/k0gg3ng3dhl0cywm1mj19fg94p6hhzn1-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/kdvf8bl620s9mf1izprm596jmi489srx-wayland-1.23.1-dev/lib'),
          PosixPath('/nix/store/v5s2s61b37pmjkdaliad1hcxk18apmm7-wayland-1.23.1/lib'),
          PosixPath('/nix/store/bwrphid2brw59bkhjkmpz8w2hqgxqszp-wayland-protocols-1.41/lib'),
          PosixPath('/nix/store/mjy3phaj5i50xjkxa22q28wgs84w2hpn-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/2p5rhibs1w05h5rp5kixp5y8gwa7xy9h-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/wldlkd6vjpvyxa3rh97km9v7q1ipk526-cups-2.4.11-dev/lib'),
          PosixPath('/nix/store/2p9wbym5nzmlb7jflsr17nswcfd1j8q1-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/0gk9vq3g3s7vc01czb11sj7kffypnhcw-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/wn71xsf1qzpy7wnn3zf2r6aqs6fh5ziq-cups-2.4.11-lib/lib'),
          PosixPath('/nix/store/8xxq0pmjnn8jdrcbnd3kddgdvl5vdcgm-cups-2.4.11/lib'),
          PosixPath('/nix/store/d5cnnrr7dl73wbxfcvvl5jbmzyr16m38-gtk+3-3.24.48/lib'),
          PosixPath('/nix/store/578nrsw5igld1mzfk30qvv2hqv68a7gn-librsvg-2.59.2-dev/lib'),
          PosixPath('/nix/store/nnr062cxxjb7b80r8ikk9kq6j40zsxp0-librsvg-2.59.2/lib'),
          PosixPath('/nix/store/qp4a5bxdck7c0w7l2mf47phhfk2nmscs-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/x604hxrmd9ck0irksbd3ilfnygc98x7a-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/jxknwvfj6kw8awi3lsjx1807q5q1sybz-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/gj9lra51hwhxnhz05jqk5lh03wipamv0-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/kinjsav83qgiiy8mwgypnnc9sn8m8r9y-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/jl0pnzmsj1ychf1cp1n2fkfparm5cp9p-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/09whapn10b6nx1kfy0kqdwssni74d8rc-libsecret-0.21.6-dev/lib'),
          PosixPath('/nix/store/n89mqwwvp2ihd32zlgzxyvkqm0ccmhdm-libsecret-0.21.6/lib'),
          PosixPath('/nix/store/4v4b06lk0grjbj8k0cgfs7shqq41z1z3-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/hi3s7m7whcl9qas3l7zzv89d84pap6mj-libxshmfence-1.3.3-dev/lib'),
          PosixPath('/nix/store/5by1rm1rlgb62bbc0hk7cl5743gcb77h-libxshmfence-1.3.3/lib'),
          PosixPath('/nix/store/1pdiq1yqbafa7spjx4ilifskaia60h1v-alsa-lib-1.2.13-dev/lib'),
          PosixPath('/nix/store/b05jmmwqr5xcsrsawhgyl8424jfx0wgw-alsa-lib-1.2.13/lib'),
          PosixPath('/nix/store/wy00ci6k39h4md6id3adkacj69cywh12-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/js2ynjf9qllmpvhm41996m8063523s02-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/4ii5va47d5v480xdi8csn1c1pijcqv72-krb5-1.21.3/lib'),
          PosixPath('/nix/store/rxc32mwp4pcisqajrvyiadaif67zzrdx-mesa-libgbm-25.0.1/lib'),
          PosixPath('/nix/store/9pxabmi7kfnkk7m6b6b13wryyd5lzb16-libdrm-2.4.124-dev/lib'),
          PosixPath('/nix/store/9qj5i8affxj6xxwa2bcdd3l9y37m1x3k-libdrm-2.4.124-bin/lib'),
          PosixPath('/nix/store/qi1y5jaw4r6yr1zrwb44nifdhnb2fhib-libdrm-2.4.124/lib'),
          PosixPath('/nix/store/x2i5rf27ba397s8h9qf59crnm4gwx2nx-nss-3.101.2-dev/lib'),
          PosixPath('/nix/store/fic1n60w627dwjb4q54wqrcyjzrnb6hs-nspr-4.36-dev/lib'),
          PosixPath('/nix/store/cyn1ykxgqi5218chsyaq02kvn2n3j0hn-nspr-4.36/lib'),
          PosixPath('/nix/store/6hq3kr8bj7d56l6ng5vfag0yfnif4kxr-nss-3.101.2/lib'),
          PosixPath('/nix/store/5h6kg59hd4p3ihfc9i4g716vgk8fzakk-systemd-257.3-dev/lib'),
          PosixPath('/nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3/lib'),
          PosixPath('/nix/store/g4q8q7khjagah005hbb382bcr5bv2110-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/in52vwf6ak8r6qgp3arqk0x1c1ansrx5-libxkbfile-1.1.3/lib'),
          PosixPath('/nix/store/9476npas7nxlj8j898jvvvjk7cciyw0c-unzip-6.0/lib'),
          PosixPath('/nix/store/zxrk2fdm5yrgy7xmc92psd7xg6abw670-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/a1ilr3vg1pr7nbfpffyr8v2rl4027h6p-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/lnl88h2ywpzpky963bdb5hlp9la14fiq-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/xb5f0wggghgr9nszxivyiikdzn5kjq0i-asar-3.2.4/lib'),
          PosixPath('/nix/store/nvqkw3prwimr9m6id2ya2i29azysflhm-copy-desktop-items-hook/lib'),
          PosixPath('/nix/store/r34ngn6wb3xfkkij65rbfh9ragq6dik5-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/kacd4xwsqdyxp9c0hp2kv8r684qb7x53-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/i10fddfmvbr44kr2whzh71148f3vf1gf-die-hook/lib'),
          PosixPath('/nix/store/r4w4i8rsrvhcgg2ly5wfc5hrxbji4jj2-gtk+3-3.24.48-dev/lib'),
          PosixPath('/nix/store/vb9czh19gldp8dfk4qg0b6s1pp35rjhr-at-spi2-core-2.54.1-dev/lib'),
          PosixPath('/nix/store/xvpfrs93fxkgyc02m1hxds37cvhlfvy2-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/s5x1df2wynczwzgjy21y0v4wfbqrwvl9-expat-2.6.4-dev/lib'),
          PosixPath('/nix/store/a3nihpi9j1s1yf9ina2qiajwdn70gr75-expat-2.6.4/lib'),
          PosixPath('/nix/store/ngwc7i21p0j58kfy6s98mgi2ik72iy9b-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/nvvd48q7xzjqmyicv73sld8pinm3plil-dbus-1.14.10/lib'),
          PosixPath('/nix/store/bry9cijf53mjxhfcwv77ps5y2f9zak8k-glib-2.82.4-dev/lib'),
          PosixPath('/nix/store/zlngkjx33w1lj8f0w32swlbzwl838s5v-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/mn3p4hf44iwkijkwjpbsjs82bwg1xfap-zlib-1.3.1/lib'),
          PosixPath('/nix/store/gn8mi81rscn4gwb7b0nmp8qxnrxpzmas-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/ixvjg40bxg59mmzjjgs6f2nf2hbal1y4-libffi-3.4.6/lib'),
          PosixPath('/nix/store/4ls7162s9rkw6axz3hdnhxss4v0xjq81-gettext-0.22.5/lib'),
          PosixPath('/nix/store/sf44rxm9m32aj0393h6m5q45kb8nxmbi-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/hagh8q3p2w9qvxwbmbaxbhyypp38f5p9-glib-2.82.4-bin/lib'),
          PosixPath('/nix/store/7ly9p55j21sr0rl93lb6vpi1k1sbb3x3-glib-2.82.4/lib'),
          PosixPath('/nix/store/hzl40saj89h434ifz0a0byzzhp7dgb0p-at-spi2-core-2.54.1/lib'),
          PosixPath('/nix/store/hnqd8hy29lms41fy7r8ccyhq0xahlfgf-cairo-1.18.2-dev/lib'),
          PosixPath('/nix/store/bvnhld53v9lc6ammfcrjj1cip1l3c1b0-fontconfig-2.16.0-dev/lib'),
          PosixPath('/nix/store/90g3mg3c7w9hs78n9c29bbbz80cpcvq2-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/pzrwsng2dz40py22lf9x5kcz02z0b118-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/p406mc3r448lfrl0qgqm4cg8qax7jw5v-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/fkrsaskxaa3jlxih84w5c7kward5gdkl-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/ryln9vijfxivvsjqar8p2j6rbc86svl8-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/9rr5lmjg18n6vxx382h0zadr3x3bhrmy-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/21q7674vnbv9nhh80b3qvfsv92w7d6g5-brotli-1.1.0/lib'),
          PosixPath('/nix/store/y2rxd2cswvvm0nzpvrc1656iggjjmlbw-libpng-apng-1.6.46-dev/lib'),
          PosixPath('/nix/store/2ghrm8d3pqn71zshc1q4csh2icdh5m60-libpng-apng-1.6.46/lib'),
          PosixPath('/nix/store/xh7ipnl7yrsz3vzbk175v5chbp8n3gg1-freetype-2.13.3/lib'),
          PosixPath('/nix/store/v1c15p7j62gbynixscpp7i0wbiwmqwvk-fontconfig-2.16.0-bin/lib'),
          PosixPath('/nix/store/8ff7mlbd3hqa4rxa2g3arj04nha09a52-fontconfig-2.16.0-lib/lib'),
          PosixPath('/nix/store/8k6yc12fjsabc9a8msc7hwv6rxzm0fi0-pixman-0.44.2/lib'),
          PosixPath('/nix/store/43yzpq0g3vsmi4647480fx02bm167rfp-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/mhjxl34kd3ifz42h858h0xmpzvxdn1ry-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/bifi0b6ir8jfk0mpzy7px2ds5887av1z-libXau-1.0.12-dev/lib'),
          PosixPath('/nix/store/683hsw17xd0p4hvi1pwkz5d7canc2cvn-libXau-1.0.12/lib'),
          PosixPath('/nix/store/zwqnjfpnj6cclf6gsbpix1gxvr4gs8n4-libXext-1.3.6/lib'),
          PosixPath('/nix/store/cs0w5655ilx66ybr2v56z1399bdlxqk8-libXrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/5wgchab246j0xpdggvkf1m1k6vzayvmz-libX11-1.8.11-dev/lib'),
          PosixPath('/nix/store/28iy7x8x6pk3mcfda1lafbgdd53fgdyw-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/pf27vx7fdkbl33q8n02smx9m0h04k77x-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/36hi8pih3syxja76ilvg2ff0zv9av0vh-libX11-1.8.11/lib'),
          PosixPath('/nix/store/gwxf3igi7118jig4k4052rp8dbib6654-libXrender-0.9.12/lib'),
          PosixPath('/nix/store/0713644mps95ixcbbpip5kbvyzaad8r0-cairo-1.18.2/lib'),
          PosixPath('/nix/store/arhb8c7754ikzd90gw088lnhrcdhikvj-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/1252ymb6k4wc0bxj7fs1q6grils6bgr4-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/2m51xyw6vbhq9miq982bm0i3dzaw3ls6-gdk-pixbuf-2.42.12-dev/lib'),
          PosixPath('/nix/store/jzvj7019ba0ly7f2rpikjz2mzwb1z76h-libtiff-4.7.0-dev/lib'),
          PosixPath('/nix/store/zxhz1q2bmxa4q0ds5dkmxj6x7j9wddwp-libdeflate-1.23/lib'),
          PosixPath('/nix/store/91hlh0fn7ym9ynkjzsmam0zhhm6772ny-libjpeg-turbo-3.0.4-dev/lib'),
          PosixPath('/nix/store/md86jr1a334wzpxj7alq2rm5nkcdmfgw-libjpeg-turbo-3.0.4-bin/lib'),
          PosixPath('/nix/store/kd2c5p6sfls8vaqlx6ifcp7py14nvx24-libjpeg-turbo-3.0.4/lib'),
          PosixPath('/nix/store/jc7sxw55xgj7qvisrsfn47n95f3b4zv1-libwebp-1.5.0/lib'),
          PosixPath('/nix/store/cizd0f0sifvg0bsbc84q7ga6fsg0ba8l-xz-5.6.4-dev/lib'),
          PosixPath('/nix/store/7w6d3dwm5zs6vn37wmsbi0szvx0w98gy-xz-5.6.4-bin/lib'),
          PosixPath('/nix/store/5f9d9sh15sk3xw80cbx8m5aiiqn0g3nw-xz-5.6.4/lib'),
          PosixPath('/nix/store/2kj3bl7addkv78vd68jzvwb59hhb74p2-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/jbl8yvq0hd6w9bxvhzav6p35f3nwa3jh-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/5rpwd9rn5hkygmmjpq3i3ilaw3p7y43l-zstd-1.5.6/lib'),
          PosixPath('/nix/store/l2cfcl27dcsdc75ay87rqwzhik5hh92q-libtiff-4.7.0-bin/lib'),
          PosixPath('/nix/store/br98mvza2274509h0a3y1244icvwkjm4-libtiff-4.7.0/lib'),
          PosixPath('/nix/store/y5rlflbz243634kjxhxixn2y8dvghyf0-gdk-pixbuf-2.42.12/lib'),
          PosixPath('/nix/store/czh9lnhdlj813j87fgqb8292v175n343-gsettings-desktop-schemas-47.1/lib'),
          PosixPath('/nix/store/9dg17qd3wncp93k5wv1m666h8z3d7a81-libICE-1.1.2-dev/lib'),
          PosixPath('/nix/store/y5zp3jsfbd5pr1776p1wzq46cy2icrv2-libICE-1.1.2/lib'),
          PosixPath('/nix/store/dxak26mcnvv1kvbih0khac1wl0k2dvf8-libSM-1.2.5-dev/lib'),
          PosixPath('/nix/store/gqj6vsqcaz4s1k9z5x53zmkfy72qcyvg-libSM-1.2.5/lib'),
          PosixPath('/nix/store/7dn7wm618alpsyr4qrz530v60qdm5gj7-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/7hp34rp3cfdwa8hj0wz9hy04ld8wdg03-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/nyzqh5cvf9a3vg8bwi3g0mhsnzhj318v-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/jif22kvcgd8kjl91qrrw0jn6i5ghk9jx-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/gcp9zm7z7c8lkl0cvsyjwdfjvq4hsmiz-libXcursor-1.2.3-dev/lib'),
          PosixPath('/nix/store/siz8q22qqkpvq694pmlyxyzjs3w7444b-libXcursor-1.2.3/lib'),
          PosixPath('/nix/store/h6qrds12dgd5jpabm6a63zw6cx499kbr-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/d4fkwqswg1ggazgplms0yycx5g2y3giz-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/h5wssgcdyq1s6mmsksc0issb4xl7i5df-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/9y5y666qhr2bkkcvak6945klsv14p508-libXi-1.8.2/lib'),
          PosixPath('/nix/store/y63pk0zm2gaqwjhiz9v8yqc69v9x9hh4-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/vx6a5ixvfasfgpba3pwki7k8ychjhknz-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/g93ivkzmhggli8rwhwqbqbf8kgy9h7hr-pango-1.56.1-dev/lib'),
          PosixPath('/nix/store/gr2rixxmaplly7cgc78bmscdyxvalmgc-harfbuzz-10.2.0-dev/lib'),
          PosixPath('/nix/store/mhz9gbayc8i4qaf0rsq0ng8cpmxcvhjx-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/llak604xvnlsrl8vwij6q3kdk4nyqmrr-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/zr9wda9pmmzrkv8hisck3vplcpds7k7b-harfbuzz-10.2.0/lib'),
          PosixPath('/nix/store/p3si339fj7fi9nj3p82wzlk373psidr4-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/5sk5ppwjr0l70mc2bp5hl5kbrwik1jzf-libXft-2.3.8/lib'),
          PosixPath('/nix/store/zmzi9n4ih9q8ndwszshga3nawha4q1pg-pango-1.56.1-bin/lib'),
          PosixPath('/nix/store/3fnl15840l1pjj7k6yypwv3hxdsp5wam-pango-1.56.1/lib'),
          PosixPath('/nix/store/wa9dr41m1c1k0gvmxqyn2f0dd4nrai2p-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/k0gg3ng3dhl0cywm1mj19fg94p6hhzn1-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/kdvf8bl620s9mf1izprm596jmi489srx-wayland-1.23.1-dev/lib'),
          PosixPath('/nix/store/v5s2s61b37pmjkdaliad1hcxk18apmm7-wayland-1.23.1/lib'),
          PosixPath('/nix/store/bwrphid2brw59bkhjkmpz8w2hqgxqszp-wayland-protocols-1.41/lib'),
          PosixPath('/nix/store/mjy3phaj5i50xjkxa22q28wgs84w2hpn-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/2p5rhibs1w05h5rp5kixp5y8gwa7xy9h-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/wldlkd6vjpvyxa3rh97km9v7q1ipk526-cups-2.4.11-dev/lib'),
          PosixPath('/nix/store/2p9wbym5nzmlb7jflsr17nswcfd1j8q1-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/0gk9vq3g3s7vc01czb11sj7kffypnhcw-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/wn71xsf1qzpy7wnn3zf2r6aqs6fh5ziq-cups-2.4.11-lib/lib'),
          PosixPath('/nix/store/8xxq0pmjnn8jdrcbnd3kddgdvl5vdcgm-cups-2.4.11/lib'),
          PosixPath('/nix/store/d5cnnrr7dl73wbxfcvvl5jbmzyr16m38-gtk+3-3.24.48/lib'),
          PosixPath('/nix/store/578nrsw5igld1mzfk30qvv2hqv68a7gn-librsvg-2.59.2-dev/lib'),
          PosixPath('/nix/store/nnr062cxxjb7b80r8ikk9kq6j40zsxp0-librsvg-2.59.2/lib'),
          PosixPath('/nix/store/qp4a5bxdck7c0w7l2mf47phhfk2nmscs-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/x604hxrmd9ck0irksbd3ilfnygc98x7a-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/jxknwvfj6kw8awi3lsjx1807q5q1sybz-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/gj9lra51hwhxnhz05jqk5lh03wipamv0-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/kinjsav83qgiiy8mwgypnnc9sn8m8r9y-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/jl0pnzmsj1ychf1cp1n2fkfparm5cp9p-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/09whapn10b6nx1kfy0kqdwssni74d8rc-libsecret-0.21.6-dev/lib'),
          PosixPath('/nix/store/n89mqwwvp2ihd32zlgzxyvkqm0ccmhdm-libsecret-0.21.6/lib'),
          PosixPath('/nix/store/4v4b06lk0grjbj8k0cgfs7shqq41z1z3-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/hi3s7m7whcl9qas3l7zzv89d84pap6mj-libxshmfence-1.3.3-dev/lib'),
          PosixPath('/nix/store/5by1rm1rlgb62bbc0hk7cl5743gcb77h-libxshmfence-1.3.3/lib'),
          PosixPath('/nix/store/1pdiq1yqbafa7spjx4ilifskaia60h1v-alsa-lib-1.2.13-dev/lib'),
          PosixPath('/nix/store/b05jmmwqr5xcsrsawhgyl8424jfx0wgw-alsa-lib-1.2.13/lib'),
          PosixPath('/nix/store/wy00ci6k39h4md6id3adkacj69cywh12-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/js2ynjf9qllmpvhm41996m8063523s02-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/4ii5va47d5v480xdi8csn1c1pijcqv72-krb5-1.21.3/lib'),
          PosixPath('/nix/store/rxc32mwp4pcisqajrvyiadaif67zzrdx-mesa-libgbm-25.0.1/lib'),
          PosixPath('/nix/store/9pxabmi7kfnkk7m6b6b13wryyd5lzb16-libdrm-2.4.124-dev/lib'),
          PosixPath('/nix/store/9qj5i8affxj6xxwa2bcdd3l9y37m1x3k-libdrm-2.4.124-bin/lib'),
          PosixPath('/nix/store/qi1y5jaw4r6yr1zrwb44nifdhnb2fhib-libdrm-2.4.124/lib'),
          PosixPath('/nix/store/x2i5rf27ba397s8h9qf59crnm4gwx2nx-nss-3.101.2-dev/lib'),
          PosixPath('/nix/store/fic1n60w627dwjb4q54wqrcyjzrnb6hs-nspr-4.36-dev/lib'),
          PosixPath('/nix/store/cyn1ykxgqi5218chsyaq02kvn2n3j0hn-nspr-4.36/lib'),
          PosixPath('/nix/store/6hq3kr8bj7d56l6ng5vfag0yfnif4kxr-nss-3.101.2/lib'),
          PosixPath('/nix/store/5h6kg59hd4p3ihfc9i4g716vgk8fzakk-systemd-257.3-dev/lib'),
          PosixPath('/nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3/lib'),
          PosixPath('/nix/store/g4q8q7khjagah005hbb382bcr5bv2110-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/in52vwf6ak8r6qgp3arqk0x1c1ansrx5-libxkbfile-1.1.3/lib')],
 'paths': [PosixPath('/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3/lib'),
                          PosixPath('/nix/store/8ff7mlbd3hqa4rxa2g3arj04nha09a52-fontconfig-2.16.0-lib/lib'),
                          PosixPath('/nix/store/z0sn0xm9rckldhf3s5nigj3rvzljs942-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/v5s2s61b37pmjkdaliad1hcxk18apmm7-wayland-1.23.1/lib'),
                          PosixPath('/nix/store/n89mqwwvp2ihd32zlgzxyvkqm0ccmhdm-libsecret-0.21.6/lib')]}
setting interpreter of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3/lib:/nix/store/8ff7mlbd3hqa4rxa2g3arj04nha09a52-fontconfig-2.16.0-lib/lib:/nix/store/z0sn0xm9rckldhf3s5nigj3rvzljs942-libdbusmenu-glib-16.04.0/lib:/nix/store/v5s2s61b37pmjkdaliad1hcxk18apmm7-wayland-1.23.1/lib:/nix/store/n89mqwwvp2ihd32zlgzxyvkqm0ccmhdm-libsecret-0.21.6/lib:/nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/code
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/code
    libffmpeg.so -> found: /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode
    libglib-2.0.so.0 -> found: /nix/store/7ly9p55j21sr0rl93lb6vpi1k1sbb3x3-glib-2.82.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/7ly9p55j21sr0rl93lb6vpi1k1sbb3x3-glib-2.82.4/lib
    libgio-2.0.so.0 -> found: /nix/store/7ly9p55j21sr0rl93lb6vpi1k1sbb3x3-glib-2.82.4/lib
    libnss3.so -> found: /nix/store/6hq3kr8bj7d56l6ng5vfag0yfnif4kxr-nss-3.101.2/lib
    libnssutil3.so -> found: /nix/store/6hq3kr8bj7d56l6ng5vfag0yfnif4kxr-nss-3.101.2/lib
    libsmime3.so -> found: /nix/store/6hq3kr8bj7d56l6ng5vfag0yfnif4kxr-nss-3.101.2/lib
    libnspr4.so -> found: /nix/store/cyn1ykxgqi5218chsyaq02kvn2n3j0hn-nspr-4.36/lib
    libdbus-1.so.3 -> found: /nix/store/ngwc7i21p0j58kfy6s98mgi2ik72iy9b-dbus-1.14.10-lib/lib
    libatk-1.0.so.0 -> found: /nix/store/hzl40saj89h434ifz0a0byzzhp7dgb0p-at-spi2-core-2.54.1/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/hzl40saj89h434ifz0a0byzzhp7dgb0p-at-spi2-core-2.54.1/lib
    libgtk-3.so.0 -> found: /nix/store/d5cnnrr7dl73wbxfcvvl5jbmzyr16m38-gtk+3-3.24.48/lib
    libpango-1.0.so.0 -> found: /nix/store/3fnl15840l1pjj7k6yypwv3hxdsp5wam-pango-1.56.1/lib
    libcairo.so.2 -> found: /nix/store/0713644mps95ixcbbpip5kbvyzaad8r0-cairo-1.18.2/lib
    libX11.so.6 -> found: /nix/store/36hi8pih3syxja76ilvg2ff0zv9av0vh-libX11-1.8.11/lib
    libXcomposite.so.1 -> found: /nix/store/jif22kvcgd8kjl91qrrw0jn6i5ghk9jx-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/d4fkwqswg1ggazgplms0yycx5g2y3giz-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/zwqnjfpnj6cclf6gsbpix1gxvr4gs8n4-libXext-1.3.6/lib
    libXfixes.so.3 -> found: /nix/store/nyzqh5cvf9a3vg8bwi3g0mhsnzhj318v-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/vx6a5ixvfasfgpba3pwki7k8ychjhknz-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/rxc32mwp4pcisqajrvyiadaif67zzrdx-mesa-libgbm-25.0.1/lib
    libexpat.so.1 -> found: /nix/store/a3nihpi9j1s1yf9ina2qiajwdn70gr75-expat-2.6.4/lib
    libxcb.so.1 -> found: /nix/store/pf27vx7fdkbl33q8n02smx9m0h04k77x-libxcb-1.17.0/lib
    libxkbcommon.so.0 -> found: /nix/store/zniavyyw5bsnlxca1jmkipm97hpfxiip-libxkbcommon-1.7.0/lib
    libudev.so.1 -> found: /nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3/lib
    libasound.so.2 -> found: /nix/store/b05jmmwqr5xcsrsawhgyl8424jfx0wgw-alsa-lib-1.2.13/lib
    libatspi.so.0 -> found: /nix/store/hzl40saj89h434ifz0a0byzzhp7dgb0p-at-spi2-core-2.54.1/lib
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3/lib:/nix/store/8ff7mlbd3hqa4rxa2g3arj04nha09a52-fontconfig-2.16.0-lib/lib:/nix/store/z0sn0xm9rckldhf3s5nigj3rvzljs942-libdbusmenu-glib-16.04.0/lib:/nix/store/v5s2s61b37pmjkdaliad1hcxk18apmm7-wayland-1.23.1/lib:/nix/store/n89mqwwvp2ihd32zlgzxyvkqm0ccmhdm-libsecret-0.21.6/lib:/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode:/nix/store/7ly9p55j21sr0rl93lb6vpi1k1sbb3x3-glib-2.82.4/lib:/nix/store/6hq3kr8bj7d56l6ng5vfag0yfnif4kxr-nss-3.101.2/lib:/nix/store/cyn1ykxgqi5218chsyaq02kvn2n3j0hn-nspr-4.36/lib:/nix/store/ngwc7i21p0j58kfy6s98mgi2ik72iy9b-dbus-1.14.10-lib/lib:/nix/store/hzl40saj89h434ifz0a0byzzhp7dgb0p-at-spi2-core-2.54.1/lib:/nix/store/d5cnnrr7dl73wbxfcvvl5jbmzyr16m38-gtk+3-3.24.48/lib:/nix/store/3fnl15840l1pjj7k6yypwv3hxdsp5wam-pango-1.56.1/lib:/nix/store/0713644mps95ixcbbpip5kbvyzaad8r0-cairo-1.18.2/lib:/nix/store/36hi8pih3syxja76ilvg2ff0zv9av0vh-libX11-1.8.11/lib:/nix/store/jif22kvcgd8kjl91qrrw0jn6i5ghk9jx-libXcomposite-0.4.6/lib:/nix/store/d4fkwqswg1ggazgplms0yycx5g2y3giz-libXdamage-1.1.6/lib:/nix/store/zwqnjfpnj6cclf6gsbpix1gxvr4gs8n4-libXext-1.3.6/lib:/nix/store/nyzqh5cvf9a3vg8bwi3g0mhsnzhj318v-libXfixes-6.0.1/lib:/nix/store/vx6a5ixvfasfgpba3pwki7k8ychjhknz-libXrandr-1.5.4/lib:/nix/store/rxc32mwp4pcisqajrvyiadaif67zzrdx-mesa-libgbm-25.0.1/lib:/nix/store/a3nihpi9j1s1yf9ina2qiajwdn70gr75-expat-2.6.4/lib:/nix/store/pf27vx7fdkbl33q8n02smx9m0h04k77x-libxcb-1.17.0/lib:/nix/store/zniavyyw5bsnlxca1jmkipm97hpfxiip-libxkbcommon-1.7.0/lib:/nix/store/b05jmmwqr5xcsrsawhgyl8424jfx0wgw-alsa-lib-1.2.13/lib:/nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/36hi8pih3syxja76ilvg2ff0zv9av0vh-libX11-1.8.11/lib
    libXext.so.6 -> found: /nix/store/zwqnjfpnj6cclf6gsbpix1gxvr4gs8n4-libXext-1.3.6/lib
    libxcb.so.1 -> found: /nix/store/pf27vx7fdkbl33q8n02smx9m0h04k77x-libxcb-1.17.0/lib
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/36hi8pih3syxja76ilvg2ff0zv9av0vh-libX11-1.8.11/lib:/nix/store/zwqnjfpnj6cclf6gsbpix1gxvr4gs8n4-libXext-1.3.6/lib:/nix/store/pf27vx7fdkbl33q8n02smx9m0h04k77x-libxcb-1.17.0/lib:/nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3/lib:/nix/store/8ff7mlbd3hqa4rxa2g3arj04nha09a52-fontconfig-2.16.0-lib/lib:/nix/store/z0sn0xm9rckldhf3s5nigj3rvzljs942-libdbusmenu-glib-16.04.0/lib:/nix/store/v5s2s61b37pmjkdaliad1hcxk18apmm7-wayland-1.23.1/lib:/nix/store/n89mqwwvp2ihd32zlgzxyvkqm0ccmhdm-libsecret-0.21.6/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/bin/code-tunnel
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3/lib:/nix/store/8ff7mlbd3hqa4rxa2g3arj04nha09a52-fontconfig-2.16.0-lib/lib:/nix/store/z0sn0xm9rckldhf3s5nigj3rvzljs942-libdbusmenu-glib-16.04.0/lib:/nix/store/v5s2s61b37pmjkdaliad1hcxk18apmm7-wayland-1.23.1/lib:/nix/store/n89mqwwvp2ihd32zlgzxyvkqm0ccmhdm-libsecret-0.21.6/lib:/nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/mn3p4hf44iwkijkwjpbsjs82bwg1xfap-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/6kbrc4ca98srlfpgyaayl2q9zpg1gys6-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3/lib:/nix/store/8ff7mlbd3hqa4rxa2g3arj04nha09a52-fontconfig-2.16.0-lib/lib:/nix/store/z0sn0xm9rckldhf3s5nigj3rvzljs942-libdbusmenu-glib-16.04.0/lib:/nix/store/v5s2s61b37pmjkdaliad1hcxk18apmm7-wayland-1.23.1/lib:/nix/store/n89mqwwvp2ihd32zlgzxyvkqm0ccmhdm-libsecret-0.21.6/lib:/nix/store/mn3p4hf44iwkijkwjpbsjs82bwg1xfap-zlib-1.3.1/lib:/nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib:/nix/store/6kbrc4ca98srlfpgyaayl2q9zpg1gys6-gcc-14-20241116-lib/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@vscode/deviceid/build/Release/windows.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/36hi8pih3syxja76ilvg2ff0zv9av0vh-libX11-1.8.11/lib
    libxkbfile.so.1 -> found: /nix/store/in52vwf6ak8r6qgp3arqk0x1c1ansrx5-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/36hi8pih3syxja76ilvg2ff0zv9av0vh-libX11-1.8.11/lib:/nix/store/in52vwf6ak8r6qgp3arqk0x1c1ansrx5-libxkbfile-1.1.3/lib:/nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
running post-build-hook '/home/runner/work/_temp/cachix-daemon-o2MWNS/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
/nix/store/qsq8pyvxvwfwsvhsq6xqw1276hxzvv50-vscode-1.98.2
```
