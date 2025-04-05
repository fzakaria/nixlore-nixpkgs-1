From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.98.2 -> 1.99.0
Date: Sat, 05 Apr 2025 00:34:09 +0000
Message-ID: <396158.c2779953981@nixpkgs.nixlore.dev>
In-Reply-To: <396158@nixpkgs.nixlore.dev>
References: <396158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396158#issuecomment-2779953981
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/mizd4vm6piwd197hp2r0bb96qadrx9nw-code.desktop.drv
  /nix/store/ppxh29lh3h4d84xq8wzv4x4xyvnkkm89-VSCode_1.99.0_linux-x64.tar.gz.drv
  /nix/store/s4b6llxnr441q62igawhbh9vnwwcr70p-code-url-handler.desktop.drv
  /nix/store/df4313098n6qxl399sgpa4h90p896b9c-vscode-1.99.0.drv
these 221 paths will be fetched (96.22 MiB download, 482.26 MiB unpacked):
  /nix/store/3vp6c1l75z0kw6wp9lpbc8lkdpvsmxyx-alsa-lib-1.2.13
  /nix/store/d41giw4lfs1xnv5534qdnjannmj0wcb7-alsa-lib-1.2.13-dev
  /nix/store/phvdngdrvkwa0lyg1zgrkr46h1p44443-alsa-topology-conf-1.2.5.1
  /nix/store/ihfa49hzibjn4w6chlay0p2kg30198x0-alsa-ucm-conf-1.2.12
  /nix/store/cjv1npxl5xgrv02392c2mqs78ay6i7xk-asar-3.2.4
  /nix/store/3h9a7n84x8nwb0lzfvgqakdcfhhm0ll1-at-spi2-core-2.54.1
  /nix/store/3d8rcrzwn5c1lp28r5jrwmfj3z7jq5az-at-spi2-core-2.54.1-dev
  /nix/store/hxv1nhajv5f4qx45fsx0jdw1bba2yqay-audit-4.0.3-lib
  /nix/store/214vrsiv784x6marqh27ips2r4p6pq34-auto-patchelf-0-unstable-2024-08-14
  /nix/store/yip39c32hz27ix425p14q6pw7w8i598g-auto-patchelf-hook
  /nix/store/l4ng5cmvf3wp03q96qxl1ablwsbplxzc-avahi-0.8
  /nix/store/b1y4f1xab6svz8in8azp7c8bl5r6sx2s-binutils-wrapper-2.43.1
  /nix/store/la7r5fbm42lphf71znlk900mj25x57m6-bzip2-1.0.8-dev
  /nix/store/gqaawaddz6q8z56w31vq7qr2ywmb40dq-cairo-1.18.2
  /nix/store/kb0z5xw7fg5aic8zcmz1vvwwj7kzzdbf-cairo-1.18.2-dev
  /nix/store/5yklxl7ss7mcasyykjdm7nh170yggr8d-copy-desktop-items-hook
  /nix/store/lrw2l1ygcnrd74wjp4r9sw5r5ycfwwj6-cracklib-2.10.0
  /nix/store/wr01ivcrqxrq4ziqc9v7df1lldhad9qa-cryptsetup-2.7.5
  /nix/store/c4kyy1z4qik28kvjy9qd9s96v24xclnd-cups-2.4.11
  /nix/store/gjagr8kcnl3rhc71wdbrk9bk5g7w0m5q-cups-2.4.11-dev
  /nix/store/70f2n4nda8jkqw7mxw6cij74i7v433nb-cups-2.4.11-lib
  /nix/store/4z22knghgj1fapxzfznh102cykpc2i22-curl-8.12.1
  /nix/store/61xn019zyyiccr40jnkr5jzx4b8ymkpx-curl-8.12.1-bin
  /nix/store/pclfkq8l6i735dv66mip358dq05wj22k-curl-8.12.1-dev
  /nix/store/b8kck9x64fkggcxi04x7zzx7frb45lq8-curl-8.12.1-man
  /nix/store/jfa17qdadghc941jjgz4qxbxsw3c5ymg-dav1d-1.5.1
  /nix/store/75wkk19pbk141znbf3w4c686mr9488k4-db-4.8.30
  /nix/store/5frr8jbqss1a8gbb17kpf4982v8p900j-dbus-1.14.10
  /nix/store/pldly4vrdfmnqb5i9yxpd63i65yg6gq5-dbus-1.14.10-dev
  /nix/store/25530szazsn249fjh6mhd0pr43paa3hq-dbus-1.14.10-lib
  /nix/store/8fvx528a7fgi55gacsyd9v0rgsw3bfnq-dconf-0.40.0-lib
  /nix/store/9caya68qm2fam74aplm4qmrvzk21ji95-dejavu-fonts-minimal-2.37
  /nix/store/lfq54fvhvnabzzb1hal24l9ivlhjimb1-desktop-file-utils-0.28
  /nix/store/5z8ff1wfq3f5yd74jbv3g5vzd27cq0nh-die-hook
  /nix/store/jzysf1ngm0897z6yb9484slkgp0ai4qy-dns-root-data-2024-06-20
  /nix/store/cy649s4771zabjmxxljx0p2vn9mxs0yc-elfutils-0.192
  /nix/store/c5lh3g4zj625rzy297zxb14slyl02pd9-expand-response-params
  /nix/store/14rd6ah3l2my254rgbvnw2gf8rlmxa8r-expat-2.6.4-dev
  /nix/store/n4iqx5jwcsgzcb1wpia5kfclgamrwj6l-fontconfig-2.16.0
  /nix/store/680v0c7qkdpvnqng1aa8vamwmk9llznh-fontconfig-2.16.0-bin
  /nix/store/nziailpyy0d90vq5pi1kckbxzvjcg5ng-fontconfig-2.16.0-dev
  /nix/store/pqb8qbd3bq9r7vndbphavjgmvcd8zs66-fontconfig-2.16.0-lib
  /nix/store/2mmsgkggc79x1ayvd4hkbs6k2bqvw091-freetype-2.13.3
  /nix/store/2dgzl64w68mglcn6mi82rnvk37df33qz-freetype-2.13.3-dev
  /nix/store/6hxiipj4w7p6dxmrx840h2d2r6zjvisy-fribidi-1.0.16
  /nix/store/4gxxfv4p49fidqphzp2xbjdf0w4rr3sm-fribidi-1.0.16-dev
  /nix/store/51l1cplskpyg7zwqmh7f4ha8jcpsqisj-gdk-pixbuf-2.42.12
  /nix/store/mn3bczq5y6bxnbhpfr8ckplqyl891vcg-gdk-pixbuf-2.42.12-dev
  /nix/store/zy2n4id5gcxcbx2x8jbblkmcpdlpsypk-getent-glibc-2.40-66
  /nix/store/5z112gk0k73wgdiljb1l3n5jq6hkkzfw-giflib-5.2.2
  /nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5
  /nix/store/k7kp69c42w707mwadiwrsswj6q57nk1a-glib-2.82.5-bin
  /nix/store/q2kq73njmjzh97n2j72wzfygmhshglfc-glib-2.82.5-dev
  /nix/store/3gbjdkkqzinpjg7za37qkjjirq9zswz7-glibc-2.40-66-getent
  /nix/store/flk27vl808lqjdw6d1v14gcjq57lqaxl-glibc-iconv-2.40
  /nix/store/h89gh873zcsfjjp7w0f2mw357np32br7-gmp-with-cxx-6.3.0
  /nix/store/5rj14f8rsv82krh3fnswrg63wq0rl2lp-gmp-with-cxx-6.3.0-dev
  /nix/store/rc3wprzgic84797wvyw218r5fgp6hc5c-gnupg-2.4.7
  /nix/store/rxph0va3ibmp57dvk1ym5lzlp9ck2hh8-gnutls-3.8.9
  /nix/store/zs1zlg5awyxl74lqzkkc6g46wm4faxzy-gobject-introspection-1.82.0
  /nix/store/mfhahm2jw2x3nliqphcc4cc0f0w538yf-graphite2-1.3.14
  /nix/store/dndbdhdcfay4z1zh49q3nzrhgj27van2-graphite2-1.3.14-dev
  /nix/store/lp1n3fdfisbzvdgvmk7jk7xivl8hg2n5-gsettings-desktop-schemas-47.1
  /nix/store/s6sg70v6kkwmgkd6nv0rjr5kr28m9777-gtk+3-3.24.48
  /nix/store/rn8wicsd7hfsmymx65bmgaqrmaknlyll-gtk+3-3.24.48-dev
  /nix/store/a8105kj1z98ycyq6ki16ccav5fkvjf6f-harfbuzz-10.2.0
  /nix/store/r5iajf7yh32jw3c0hmnw0iwyx5lxhky0-harfbuzz-10.2.0-dev
  /nix/store/xa1mr1y5ps5pw6m559lyl3lh6gc6cajq-hwdata-0.393
  /nix/store/3xiw2ng0hg6ck7mzir3wpa1vh6vhsisb-icu4c-76.1-dev
  /nix/store/4gb562nhb03scxhpndfynfl1bd1w9vjf-iptables-1.8.11
  /nix/store/ak0d97ck0mjq9b5khhqg817j4ny3dqwv-iso-codes-4.17.0
  /nix/store/iwlabmwfw8shz7kh4kara81gmmicq9pk-json-c-0.18
  /nix/store/qjd2jscxshzlzdwn01x1c2bxvpk6x0rl-json-glib-1.10.6
  /nix/store/mjdgh8k4q3j2zj1f4ninp2r218j47qvd-kbd-2.7.1
  /nix/store/ng0w98hfl5zan700dbsl2hfzv3d24407-kexec-tools-2.0.29
  /nix/store/nx27idxpvi3fk3p7admvhipny73nr25n-kmod-31
  /nix/store/dgbkwc55pj8f4wksq0dw315jxvcgvdah-kmod-31-lib
  /nix/store/473bbj2wc3964gnm1h7z9rw8n93mkzi1-krb5-1.21.3
  /nix/store/ln126rywgryyg81xi16935bh88zj7fhv-krb5-1.21.3-dev
  /nix/store/2v3vfmg5dn2xfsnjn3gnznid99qvspwc-krb5-1.21.3-lib
  /nix/store/r6j66y631l90bzrbdf8zp5wpa4m9f2la-lerc-4.0.0
  /nix/store/yfzybapk62b49dxdcf5yi06zikx322hl-libICE-1.1.2
  /nix/store/x7vfq0ldi4zdpngs505bc7nz7xn5whhl-libICE-1.1.2-dev
  /nix/store/5c00mfvdy9yzrg0kc5608yk8vr1s64zs-libSM-1.2.5
  /nix/store/k1hyplvj7ywjgpqfh9bw4viv061mx45l-libSM-1.2.5-dev
  /nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12
  /nix/store/4lk7dvwsii9dcp11bxqbigj6549avnqy-libX11-1.8.12-dev
  /nix/store/y7a06sim2zvil7h5r5r5w3n4p8knc3km-libXScrnSaver-1.2.4
  /nix/store/ia5k8g4zzjsa2vkax834m0p8sp72q5fb-libXau-1.0.12
  /nix/store/gg1rd4m2bfw1bw609rjqzkg85pwx4hbi-libXau-1.0.12-dev
  /nix/store/badvi75hk69ax6lfpjk03prl01lyirfl-libXcomposite-0.4.6
  /nix/store/nmlirm4wcah5yhwwi6nvdfm63qfphidf-libXcomposite-0.4.6-dev
  /nix/store/f90pwkhqw3ddp8a006l536ckxnx8rlax-libXcursor-1.2.3
  /nix/store/95aw0yklg4sqnggydwqsa358qc617ccx-libXcursor-1.2.3-dev
  /nix/store/nwi3kgq9q7kvkj1w5lw6yhmgv0yk0grj-libXdamage-1.1.6
  /nix/store/qj5xh7azq2qj4kcs7n96m8pi7z7b3jbw-libXdamage-1.1.6-dev
  /nix/store/qw9qk0sk4q9790w6qh27z5zgn93hcwmn-libXdmcp-1.1.5
  /nix/store/inh6jc1w3fl95j7crcp5vyih7macq4py-libXext-1.3.6
  /nix/store/kcrf1d714ly9s7bppjrnj7smngy900ls-libXext-1.3.6-dev
  /nix/store/k5lslg4k7jd105wmiahvfymwad14r3zr-libXfixes-6.0.1
  /nix/store/ml4j4qkp55qn9qf7r6x1h3pw18b4dczk-libXfixes-6.0.1-dev
  /nix/store/iv9jfm7scprsvax6kzjr3flm09pak7kc-libXft-2.3.8
  /nix/store/611bplx5gqw9kjb7ppdpar3la9kmk9s3-libXft-2.3.8-dev
  /nix/store/yn7wjwgjlk7y53l73fljfvvzyw6hn624-libXi-1.8.2
  /nix/store/kfx8fmqka793wqc19h5wkyxffb0s3jdn-libXi-1.8.2-dev
  /nix/store/344qwdpsgflcv3j2l2nn30r7p9816kpg-libXinerama-1.1.5
  /nix/store/s6kn354pxysnv2c9cxasqxbxl10xy7y9-libXinerama-1.1.5-dev
  /nix/store/m5mvqvx6fyrsayz2rnab0yy64885fz6x-libXrandr-1.5.4
  /nix/store/1xs2hlqxg7yk059xl2aqkji4s4psq894-libXrandr-1.5.4-dev
  /nix/store/l3138hd3gy3i0gcpw9xs41h6a8hf0m00-libXrender-0.9.12
  /nix/store/cz5gva0jndn2273p2b23ad3n34rwgfha-libXrender-0.9.12-dev
  /nix/store/2xnmq4a16cjgblpddj0jz1iwxwxw3c0f-libXtst-1.2.5
  /nix/store/q8vijqn87m774ihn1ivw6q0nxf9fqigp-libapparmor-4.0.3
  /nix/store/rkgldjwrrrbx9f6fsifny6y2s8x2k4xq-libassuan-3.0.2
  /nix/store/iy7j3a1x1ym5sqrixx8kfq5942gd8i1b-libbpf-1.5.0
  /nix/store/i20j88gykyv6m9bifcbmhjslxi3bl098-libcap-2.74-lib
  /nix/store/rhd509sds8450p8zmb3ggkz8v3nww3rf-libcbor-0.11.0
  /nix/store/qwsrg8nga72gc8zizdcjda7wlji568z5-libdaemon-0.14
  /nix/store/d6kf5d3n4s2lv3lr6ahnvq84gi7719sh-libdatrie-2019-12-20-lib
  /nix/store/miya7y5wphi4pi6idffbfslmf6aa72cy-libdbusmenu-glib-16.04.0
  /nix/store/k2wh2kgwc0hjm5j30bpdi7p3z9vs8b99-libdeflate-1.23
  /nix/store/rqv3prq2iryrvqh1dq9az1nrhid3yp1b-libdrm-2.4.124
  /nix/store/59323gfsjhlq6r7h44xgp6227ccd1f8f-libdrm-2.4.124-bin
  /nix/store/23ppmr3g8h42w1vs094kryprmm3byinv-libdrm-2.4.124-dev
  /nix/store/xdc7337pixdwfjgwi0gqrmzkf48xfxrv-libepoxy-1.5.10
  /nix/store/5h9hj8nkfvpbynkk9ax4x55cj08wsg09-libevent-2.1.12
  /nix/store/7vf76fscw4v7h90pb8ai2mrs0bgk5qli-libffi-3.4.6-dev
  /nix/store/n5m24qixw99kxyjfzpj3hxy6y49j9qs3-libfido2-1.15.0
  /nix/store/js3rxdflsidpdwdqfmcsziqclvn3wy04-libgcrypt-1.10.3-lib
  /nix/store/ylzpk54f82kc888pr4325ynshk48la6i-libglvnd-1.7.0
  /nix/store/s38jf0la3gdx1v2gr6317fjc2czlhf2q-libglvnd-1.7.0-dev
  /nix/store/grl08517ahvq7fmx7vxbcb5jmqkbd0xa-libgpg-error-1.51
  /nix/store/vpnxv9pd10i69df260bmilkgf8fylxng-libjpeg-turbo-3.0.4
  /nix/store/9c9z5d6ii9jh2s15yznvfnmb95jayjkk-libjpeg-turbo-3.0.4-bin
  /nix/store/d8z67z9by0ny2rxy8np38irn9xvym2ma-libjpeg-turbo-3.0.4-dev
  /nix/store/6k7ffvksx73461y0848lw4811pa7yrpa-libmicrohttpd-1.0.1
  /nix/store/lpbbvlz1v74w6md35qp7dgrvlzy9j074-libmnl-1.0.5
  /nix/store/2hyccydrpixk8f30j2bg2ac97ff819ca-libnetfilter_conntrack-1.1.0
  /nix/store/253gfqpz0lwyjsqrc1mkv02qncfpihif-libnfnetlink-1.0.2
  /nix/store/9x4d5ps4vhcqwyasbps4gg2pxhjs9yv7-libnftnl-1.2.8
  /nix/store/xz5havpgyyrfvvrmpk36884vf296cnib-libnl-3.11.0
  /nix/store/3ahmzaj4z6azi0mhki6xfdnawp8h3svy-libpaper-1.1.29
  /nix/store/wfihml2g7bm6crj4bfbsqg4iw6w60m3q-libpcap-1.10.5
  /nix/store/g3mwygr9v9kb09q5r6a97mx5fvfncqdb-libpciaccess-0.18.1
  /nix/store/miq99gylww7177pdm7n7ygcryvlnyp70-libpng-apng-1.6.46
  /nix/store/0z4cz1mfpwbs7k1zikfimaq80hcpn103-libpng-apng-1.6.46-dev
  /nix/store/f8yfpqngp53yp51lxr8hhflzkkccprha-libpwquality-1.4.5-lib
  /nix/store/nnbp7fjmka7fijjsn35pfflh4qb4303r-librsvg-2.59.2
  /nix/store/9f46yl4slh6wzmlcig6f7pmnrjnmzd12-librsvg-2.59.2-dev
  /nix/store/nvqlhhcmmad83s14w869vipbr5g1g1pn-libsecret-0.21.6
  /nix/store/67hwg62bhjg3wcr0lnm0nv9ki464m401-libsecret-0.21.6-dev
  /nix/store/szpy4jwrsmpd8m0ynvsagi7d2w4szxa8-libselinux-3.8
  /nix/store/pnv9461psw3ch84miqmqfydqyzn2wmji-libsoup-3.6.4
  /nix/store/67br3zczgzrc6xi1v5hpwnwigmc50576-libssh2-1.11.1
  /nix/store/5hk1my3a9r0ayjg2q6ic7qzfqn69wamg-libssh2-1.11.1-dev
  /nix/store/5al86359smx17kbsnki2qkiv5i8hw8n8-libtasn1-4.20.0
  /nix/store/y89b7rh1bqkf9nryr9yp6hh45kjfqn1m-libthai-0.1.29
  /nix/store/0ncvzgf8r52dnc1dbdpz6ns55nbyrwng-libtiff-4.7.0
  /nix/store/3nk5ii8dzqs1n7x181ldvbi5h5qfjc0j-libtiff-4.7.0-bin
  /nix/store/9y5xsmzwc1mllapsy2ni5xq4vv2adqb6-libtiff-4.7.0-dev
  /nix/store/8jga156kdk5gjya99qb7ryhkc8m0nqz1-libtpms-0.10.0
  /nix/store/kdq1virhajmsc9c1d7622napfzmn46h1-libusb-1.0.27
  /nix/store/k7ahgbgfjhw3lr8g8vdpxns2y538h3zg-libuv-1.50.0
  /nix/store/i169j3zbya7ykp6vj8aa2l2zlw08r85k-libuv-1.50.0-dev
  /nix/store/dr4yq68w26y50qs64vbzzkxgggrhddj2-libwebp-1.5.0
  /nix/store/nfkkx2iz3injlh130y3b0zgip5981y33-libxcb-1.17.0
  /nix/store/0c6hy7ih8hgx070k0jric3rabwc68nj6-libxcb-1.17.0-dev
  /nix/store/qmlmyfxra64fvd42w7xkxxxnbvhzvh3w-libxkbcommon-1.7.0
  /nix/store/namdqda1msmvi7zql8k89sy4cky4fwsj-libxkbfile-1.1.3
  /nix/store/dc6mzskw2v3bi9f8jjyh3d9m3hpm8a4y-libxkbfile-1.1.3-dev
  /nix/store/39v8xwmf43461pjak7q109402x2gs0jf-libxshmfence-1.3.3
  /nix/store/zv1vidwbx2qnhjayh3z3yi8chb3adfpg-libxshmfence-1.3.3-dev
  /nix/store/f5y58qz2fzpzgkhp0nizixi10x04ppyy-linux-pam-1.6.1
  /nix/store/bk4cj67w3r6pjkalp2smdkbbmwwd1wsm-lvm2-2.03.31-lib
  /nix/store/43jxq9r017vpwkmph5x4mphk38r8v3fp-make-shell-wrapper-hook
  /nix/store/5pbk6c9gmxangfl3kh36h98f7n4y58zg-mesa-libgbm-25.0.1
  /nix/store/99dqs4qdmdwikzfxsjkqa61fh34s695v-mirrors-list
  /nix/store/c2wvni2zlkz3qaxixcplwy4cdrvxl991-nettle-3.10.1
  /nix/store/d3pl5mlka7iygsyr6sbwvrkn280w9i46-nghttp2-1.64.0
  /nix/store/5g3pjb5i32q6z5lpiw7y42c6fqcjhwf7-nghttp2-1.64.0-dev
  /nix/store/flj59i205wvj1j44abhfdj9rhkp1vill-nghttp2-1.64.0-lib
  /nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0
  /nix/store/si430izcndhfsq31dd3yxbfm6zkfn200-npth-1.8
  /nix/store/alhxs07di5w2qy2z70f0yl3y4ls8w8r4-nspr-4.36
  /nix/store/zwjdvv7p17zmv7mw46vdhhg4b2g1wj1i-nspr-4.36-dev
  /nix/store/z1vdqlvln53ln3l5dxgk1mk5khcr27bz-nss-3.101.2
  /nix/store/7z7j53p86s0qkhj595msq0xn7cf618h1-nss-3.101.2-dev
  /nix/store/wqishawqrdvv5dqqhyppbb0vi3f0g4xq-openssl-3.4.1
  /nix/store/566kaj47c287rypmrajjyn22snl974ri-openssl-3.4.1-bin
  /nix/store/pbxkhm8pwd3lpj887q4bk9059b283mb6-openssl-3.4.1-dev
  /nix/store/agqjld656f801gc27siikvvsv9q2r5cj-p11-kit-0.25.5
  /nix/store/hz9k2haspya13z61v5y5566xa1scv9lr-pango-1.56.1
  /nix/store/silh2j8gfw8xvpn7kdz3m0kx1ipnbmnn-pango-1.56.1-bin
  /nix/store/g91r9lwgahm8l5n9wbxb5l7988i517zb-pango-1.56.1-dev
  /nix/store/xqql044fgmpp97kz6gdphl177y0vzhcd-pcsclite-2.3.0-lib
  /nix/store/cdzad6l9xgbf5gkhn1si3c1g11427ivl-pixman-0.44.2
  /nix/store/bn1x712ap3g2mcg2x55jhqq6wlaj7vaw-python3-3.12.9-env
  /nix/store/13jn8xg97bqaphrlgxk7m6nh3vi164ba-python3.12-pyelftools-0.32
  /nix/store/mg4v9cl7vxk4njxn7wk26z8j0pfljvk6-qrencode-4.1.1
  /nix/store/sbn6iya0mr3z14xvrz8s4ink4mi6w7in-ripgrep-14.1.1
  /nix/store/fwx5j57s6m63yx10xf3z4i7r4f1fmshz-shared-mime-info-2.4
  /nix/store/7f7pwbl3wx3kxpflxc66yrqqsdiwzvwj-sqlite-3.48.0-bin
  /nix/store/n2qk0bd06qk75jwy8nlh2iadpkxvaff6-sqlite-3.48.0-dev
  /nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3
  /nix/store/mxhrh0ab6kn9xlwcdf476zfpyr88bm7l-systemd-257.3-dev
  /nix/store/9jpnvdzzf5qlibawrqnlgm03l41k332a-systemd-minimal-257.3
  /nix/store/vpybwyy8np0680dwnpsqc143r7lgwhkz-systemd-minimal-libs-257.3
  /nix/store/svp9c5nrbdd4m02w9x2dga0c0zbb0dcb-tinysparql-3.8.2
  /nix/store/lc5fyzn4kxw5aaprmf888icjnn3d40hr-tpm2-tss-4.1.3
  /nix/store/fg0ry3vh1165w6xnlbdznarnw1plsl39-unbound-1.22.0-lib
  /nix/store/ycli2afmijaqi9vmv6rwz4jbcrbly3x7-unzip-6.0
  /nix/store/nffa4k51svp4x8sygznd1vqacmg6k4qj-util-linux-minimal-2.40.4-login
  /nix/store/390mgf6zr42l1f0bv986xn9p3rp2rsp0-util-linux-minimal-2.40.4-mount
  /nix/store/9q21szf7syv6z1fqyksnq2gwjf7jblak-util-linux-minimal-2.40.4-swap
  /nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1
  /nix/store/vvhpl4fklia6pvzvk47px2az59wqv58j-wayland-1.23.1-dev
  /nix/store/6yfj6f11cxvva2yii1h5ss31h4qibcxz-wayland-protocols-1.41
  /nix/store/xb5zmdndi6h073gqkm0ixf1x6sdgv7dd-wrap-gapps-hook
  /nix/store/6pann5hcl4jrzwfivz7j4b71kqw850ac-xkeyboard-config-2.44
  /nix/store/i8vqy9y74dxnxyc9636db5kxmbs0ckvf-xorgproto-2024.1
  /nix/store/7ib5nc55hr3f3j3lpyhismw4cixrka2h-xz-5.6.4-dev
copying path '/nix/store/5yklxl7ss7mcasyykjdm7nh170yggr8d-copy-desktop-items-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/9caya68qm2fam74aplm4qmrvzk21ji95-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/i8vqy9y74dxnxyc9636db5kxmbs0ckvf-xorgproto-2024.1' from 'https://cache.nixos.org'...
copying path '/nix/store/phvdngdrvkwa0lyg1zgrkr46h1p44443-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hxv1nhajv5f4qx45fsx0jdw1bba2yqay-audit-4.0.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/5z8ff1wfq3f5yd74jbv3g5vzd27cq0nh-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/lp1n3fdfisbzvdgvmk7jk7xivl8hg2n5-gsettings-desktop-schemas-47.1' from 'https://cache.nixos.org'...
copying path '/nix/store/sbn6iya0mr3z14xvrz8s4ink4mi6w7in-ripgrep-14.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ycli2afmijaqi9vmv6rwz4jbcrbly3x7-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6yfj6f11cxvva2yii1h5ss31h4qibcxz-wayland-protocols-1.41' from 'https://cache.nixos.org'...
copying path '/nix/store/75wkk19pbk141znbf3w4c686mr9488k4-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/jzysf1ngm0897z6yb9484slkgp0ai4qy-dns-root-data-2024-06-20' from 'https://cache.nixos.org'...
copying path '/nix/store/c5lh3g4zj625rzy297zxb14slyl02pd9-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/ak0d97ck0mjq9b5khhqg817j4ny3dqwv-iso-codes-4.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xa1mr1y5ps5pw6m559lyl3lh6gc6cajq-hwdata-0.393' from 'https://cache.nixos.org'...
copying path '/nix/store/la7r5fbm42lphf71znlk900mj25x57m6-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lrw2l1ygcnrd74wjp4r9sw5r5ycfwwj6-cracklib-2.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/b8kck9x64fkggcxi04x7zzx7frb45lq8-curl-8.12.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/14rd6ah3l2my254rgbvnw2gf8rlmxa8r-expat-2.6.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jfa17qdadghc941jjgz4qxbxsw3c5ymg-dav1d-1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/b1y4f1xab6svz8in8azp7c8bl5r6sx2s-binutils-wrapper-2.43.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n4iqx5jwcsgzcb1wpia5kfclgamrwj6l-fontconfig-2.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6hxiipj4w7p6dxmrx840h2d2r6zjvisy-fribidi-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/5z112gk0k73wgdiljb1l3n5jq6hkkzfw-giflib-5.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3gbjdkkqzinpjg7za37qkjjirq9zswz7-glibc-2.40-66-getent' from 'https://cache.nixos.org'...
copying path '/nix/store/flk27vl808lqjdw6d1v14gcjq57lqaxl-glibc-iconv-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/h89gh873zcsfjjp7w0f2mw357np32br7-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mfhahm2jw2x3nliqphcc4cc0f0w538yf-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/3xiw2ng0hg6ck7mzir3wpa1vh6vhsisb-icu4c-76.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/iwlabmwfw8shz7kh4kara81gmmicq9pk-json-c-0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/mjdgh8k4q3j2zj1f4ninp2r218j47qvd-kbd-2.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ng0w98hfl5zan700dbsl2hfzv3d24407-kexec-tools-2.0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/nx27idxpvi3fk3p7admvhipny73nr25n-kmod-31' from 'https://cache.nixos.org'...
copying path '/nix/store/dgbkwc55pj8f4wksq0dw315jxvcgvdah-kmod-31-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/4gxxfv4p49fidqphzp2xbjdf0w4rr3sm-fribidi-1.0.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r6j66y631l90bzrbdf8zp5wpa4m9f2la-lerc-4.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yfzybapk62b49dxdcf5yi06zikx322hl-libICE-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/zy2n4id5gcxcbx2x8jbblkmcpdlpsypk-getent-glibc-2.40-66' from 'https://cache.nixos.org'...
copying path '/nix/store/ia5k8g4zzjsa2vkax834m0p8sp72q5fb-libXau-1.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/qw9qk0sk4q9790w6qh27z5zgn93hcwmn-libXdmcp-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/dndbdhdcfay4z1zh49q3nzrhgj27van2-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5rj14f8rsv82krh3fnswrg63wq0rl2lp-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/q8vijqn87m774ihn1ivw6q0nxf9fqigp-libapparmor-4.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/cy649s4771zabjmxxljx0p2vn9mxs0yc-elfutils-0.192' from 'https://cache.nixos.org'...
copying path '/nix/store/i20j88gykyv6m9bifcbmhjslxi3bl098-libcap-2.74-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/x7vfq0ldi4zdpngs505bc7nz7xn5whhl-libICE-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5c00mfvdy9yzrg0kc5608yk8vr1s64zs-libSM-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/qwsrg8nga72gc8zizdcjda7wlji568z5-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/rhd509sds8450p8zmb3ggkz8v3nww3rf-libcbor-0.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/d6kf5d3n4s2lv3lr6ahnvq84gi7719sh-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/gg1rd4m2bfw1bw609rjqzkg85pwx4hbi-libXau-1.0.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k2wh2kgwc0hjm5j30bpdi7p3z9vs8b99-libdeflate-1.23' from 'https://cache.nixos.org'...
copying path '/nix/store/ihfa49hzibjn4w6chlay0p2kg30198x0-alsa-ucm-conf-1.2.12' from 'https://cache.nixos.org'...
copying path '/nix/store/5h9hj8nkfvpbynkk9ax4x55cj08wsg09-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/7vf76fscw4v7h90pb8ai2mrs0bgk5qli-libffi-3.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/grl08517ahvq7fmx7vxbcb5jmqkbd0xa-libgpg-error-1.51' from 'https://cache.nixos.org'...
copying path '/nix/store/vpnxv9pd10i69df260bmilkgf8fylxng-libjpeg-turbo-3.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/k1hyplvj7ywjgpqfh9bw4viv061mx45l-libSM-1.2.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lpbbvlz1v74w6md35qp7dgrvlzy9j074-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/3ahmzaj4z6azi0mhki6xfdnawp8h3svy-libpaper-1.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/xz5havpgyyrfvvrmpk36884vf296cnib-libnl-3.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/253gfqpz0lwyjsqrc1mkv02qncfpihif-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/g3mwygr9v9kb09q5r6a97mx5fvfncqdb-libpciaccess-0.18.1' from 'https://cache.nixos.org'...
copying path '/nix/store/szpy4jwrsmpd8m0ynvsagi7d2w4szxa8-libselinux-3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/miq99gylww7177pdm7n7ygcryvlnyp70-libpng-apng-1.6.46' from 'https://cache.nixos.org'...
copying path '/nix/store/9x4d5ps4vhcqwyasbps4gg2pxhjs9yv7-libnftnl-1.2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/5al86359smx17kbsnki2qkiv5i8hw8n8-libtasn1-4.20.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y89b7rh1bqkf9nryr9yp6hh45kjfqn1m-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/2hyccydrpixk8f30j2bg2ac97ff819ca-libnetfilter_conntrack-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rqv3prq2iryrvqh1dq9az1nrhid3yp1b-libdrm-2.4.124' from 'https://cache.nixos.org'...
copying path '/nix/store/8jga156kdk5gjya99qb7ryhkc8m0nqz1-libtpms-0.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9c9z5d6ii9jh2s15yznvfnmb95jayjkk-libjpeg-turbo-3.0.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/2mmsgkggc79x1ayvd4hkbs6k2bqvw091-freetype-2.13.3' from 'https://cache.nixos.org'...
copying path '/nix/store/0z4cz1mfpwbs7k1zikfimaq80hcpn103-libpng-apng-1.6.46-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5' from 'https://cache.nixos.org'...
copying path '/nix/store/k7ahgbgfjhw3lr8g8vdpxns2y538h3zg-libuv-1.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rkgldjwrrrbx9f6fsifny6y2s8x2k4xq-libassuan-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/js3rxdflsidpdwdqfmcsziqclvn3wy04-libgcrypt-1.10.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/3vp6c1l75z0kw6wp9lpbc8lkdpvsmxyx-alsa-lib-1.2.13' from 'https://cache.nixos.org'...
copying path '/nix/store/dr4yq68w26y50qs64vbzzkxgggrhddj2-libwebp-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/d8z67z9by0ny2rxy8np38irn9xvym2ma-libjpeg-turbo-3.0.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wfihml2g7bm6crj4bfbsqg4iw6w60m3q-libpcap-1.10.5' from 'https://cache.nixos.org'...
copying path '/nix/store/nfkkx2iz3injlh130y3b0zgip5981y33-libxcb-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/39v8xwmf43461pjak7q109402x2gs0jf-libxshmfence-1.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/i169j3zbya7ykp6vj8aa2l2zlw08r85k-libuv-1.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/59323gfsjhlq6r7h44xgp6227ccd1f8f-libdrm-2.4.124-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/iy7j3a1x1ym5sqrixx8kfq5942gd8i1b-libbpf-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/f5y58qz2fzpzgkhp0nizixi10x04ppyy-linux-pam-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/43jxq9r017vpwkmph5x4mphk38r8v3fp-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/pqb8qbd3bq9r7vndbphavjgmvcd8zs66-fontconfig-2.16.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/2dgzl64w68mglcn6mi82rnvk37df33qz-freetype-2.13.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/99dqs4qdmdwikzfxsjkqa61fh34s695v-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/zv1vidwbx2qnhjayh3z3yi8chb3adfpg-libxshmfence-1.3.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c2wvni2zlkz3qaxixcplwy4cdrvxl991-nettle-3.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/23ppmr3g8h42w1vs094kryprmm3byinv-libdrm-2.4.124-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d3pl5mlka7iygsyr6sbwvrkn280w9i46-nghttp2-1.64.0' from 'https://cache.nixos.org'...
copying path '/nix/store/si430izcndhfsq31dd3yxbfm6zkfn200-npth-1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/alhxs07di5w2qy2z70f0yl3y4ls8w8r4-nspr-4.36' from 'https://cache.nixos.org'...
copying path '/nix/store/flj59i205wvj1j44abhfdj9rhkp1vill-nghttp2-1.64.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/wqishawqrdvv5dqqhyppbb0vi3f0g4xq-openssl-3.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/680v0c7qkdpvnqng1aa8vamwmk9llznh-fontconfig-2.16.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/agqjld656f801gc27siikvvsv9q2r5cj-p11-kit-0.25.5' from 'https://cache.nixos.org'...
copying path '/nix/store/rc3wprzgic84797wvyw218r5fgp6hc5c-gnupg-2.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/5g3pjb5i32q6z5lpiw7y42c6fqcjhwf7-nghttp2-1.64.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zwjdvv7p17zmv7mw46vdhhg4b2g1wj1i-nspr-4.36-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xqql044fgmpp97kz6gdphl177y0vzhcd-pcsclite-2.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/d41giw4lfs1xnv5534qdnjannmj0wcb7-alsa-lib-1.2.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0ncvzgf8r52dnc1dbdpz6ns55nbyrwng-libtiff-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cdzad6l9xgbf5gkhn1si3c1g11427ivl-pixman-0.44.2' from 'https://cache.nixos.org'...
copying path '/nix/store/13jn8xg97bqaphrlgxk7m6nh3vi164ba-python3.12-pyelftools-0.32' from 'https://cache.nixos.org'...
copying path '/nix/store/5pbk6c9gmxangfl3kh36h98f7n4y58zg-mesa-libgbm-25.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4gb562nhb03scxhpndfynfl1bd1w9vjf-iptables-1.8.11' from 'https://cache.nixos.org'...
copying path '/nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12' from 'https://cache.nixos.org'...
copying path '/nix/store/f8yfpqngp53yp51lxr8hhflzkkccprha-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/0c6hy7ih8hgx070k0jric3rabwc68nj6-libxcb-1.17.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mg4v9cl7vxk4njxn7wk26z8j0pfljvk6-qrencode-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nziailpyy0d90vq5pi1kckbxzvjcg5ng-fontconfig-2.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7f7pwbl3wx3kxpflxc66yrqqsdiwzvwj-sqlite-3.48.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/vpybwyy8np0680dwnpsqc143r7lgwhkz-systemd-minimal-libs-257.3' from 'https://cache.nixos.org'...
copying path '/nix/store/lc5fyzn4kxw5aaprmf888icjnn3d40hr-tpm2-tss-4.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/fg0ry3vh1165w6xnlbdznarnw1plsl39-unbound-1.22.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/3nk5ii8dzqs1n7x181ldvbi5h5qfjc0j-libtiff-4.7.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/390mgf6zr42l1f0bv986xn9p3rp2rsp0-util-linux-minimal-2.40.4-mount' from 'https://cache.nixos.org'...
copying path '/nix/store/nffa4k51svp4x8sygznd1vqacmg6k4qj-util-linux-minimal-2.40.4-login' from 'https://cache.nixos.org'...
copying path '/nix/store/9q21szf7syv6z1fqyksnq2gwjf7jblak-util-linux-minimal-2.40.4-swap' from 'https://cache.nixos.org'...
copying path '/nix/store/vvhpl4fklia6pvzvk47px2az59wqv58j-wayland-1.23.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6pann5hcl4jrzwfivz7j4b71kqw850ac-xkeyboard-config-2.44' from 'https://cache.nixos.org'...
copying path '/nix/store/7ib5nc55hr3f3j3lpyhismw4cixrka2h-xz-5.6.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9jpnvdzzf5qlibawrqnlgm03l41k332a-systemd-minimal-257.3' from 'https://cache.nixos.org'...
copying path '/nix/store/bn1x712ap3g2mcg2x55jhqq6wlaj7vaw-python3-3.12.9-env' from 'https://cache.nixos.org'...
copying path '/nix/store/9y5xsmzwc1mllapsy2ni5xq4vv2adqb6-libtiff-4.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n2qk0bd06qk75jwy8nlh2iadpkxvaff6-sqlite-3.48.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4lk7dvwsii9dcp11bxqbigj6549avnqy-libX11-1.8.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/namdqda1msmvi7zql8k89sy4cky4fwsj-libxkbfile-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/inh6jc1w3fl95j7crcp5vyih7macq4py-libXext-1.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/badvi75hk69ax6lfpjk03prl01lyirfl-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/k5lslg4k7jd105wmiahvfymwad14r3zr-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l3138hd3gy3i0gcpw9xs41h6a8hf0m00-libXrender-0.9.12' from 'https://cache.nixos.org'...
copying path '/nix/store/n5m24qixw99kxyjfzpj3hxy6y49j9qs3-libfido2-1.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kdq1virhajmsc9c1d7622napfzmn46h1-libusb-1.0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/rxph0va3ibmp57dvk1ym5lzlp9ck2hh8-gnutls-3.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/bk4cj67w3r6pjkalp2smdkbbmwwd1wsm-lvm2-2.03.31-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/2v3vfmg5dn2xfsnjn3gnznid99qvspwc-krb5-1.21.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/8fvx528a7fgi55gacsyd9v0rgsw3bfnq-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/lfq54fvhvnabzzb1hal24l9ivlhjimb1-desktop-file-utils-0.28' from 'https://cache.nixos.org'...
copying path '/nix/store/k7kp69c42w707mwadiwrsswj6q57nk1a-glib-2.82.5-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/51l1cplskpyg7zwqmh7f4ha8jcpsqisj-gdk-pixbuf-2.42.12' from 'https://cache.nixos.org'...
copying path '/nix/store/wr01ivcrqxrq4ziqc9v7df1lldhad9qa-cryptsetup-2.7.5' from 'https://cache.nixos.org'...
copying path '/nix/store/a8105kj1z98ycyq6ki16ccav5fkvjf6f-harfbuzz-10.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y7a06sim2zvil7h5r5r5w3n4p8knc3km-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/nwi3kgq9q7kvkj1w5lw6yhmgv0yk0grj-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/qjd2jscxshzlzdwn01x1c2bxvpk6x0rl-json-glib-1.10.6' from 'https://cache.nixos.org'...
copying path '/nix/store/gqaawaddz6q8z56w31vq7qr2ywmb40dq-cairo-1.18.2' from 'https://cache.nixos.org'...
copying path '/nix/store/kcrf1d714ly9s7bppjrnj7smngy900ls-libXext-1.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f90pwkhqw3ddp8a006l536ckxnx8rlax-libXcursor-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ml4j4qkp55qn9qf7r6x1h3pw18b4dczk-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/214vrsiv784x6marqh27ips2r4p6pq34-auto-patchelf-0-unstable-2024-08-14' from 'https://cache.nixos.org'...
copying path '/nix/store/yn7wjwgjlk7y53l73fljfvvzyw6hn624-libXi-1.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/iv9jfm7scprsvax6kzjr3flm09pak7kc-libXft-2.3.8' from 'https://cache.nixos.org'...
building '/nix/store/s4b6llxnr441q62igawhbh9vnwwcr70p-code-url-handler.desktop.drv'...
building '/nix/store/mizd4vm6piwd197hp2r0bb96qadrx9nw-code.desktop.drv'...
copying path '/nix/store/344qwdpsgflcv3j2l2nn30r7p9816kpg-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/cz5gva0jndn2273p2b23ad3n34rwgfha-libXrender-0.9.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m5mvqvx6fyrsayz2rnab0yy64885fz6x-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/pnv9461psw3ch84miqmqfydqyzn2wmji-libsoup-3.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/nvqlhhcmmad83s14w869vipbr5g1g1pn-libsecret-0.21.6' from 'https://cache.nixos.org'...
copying path '/nix/store/67br3zczgzrc6xi1v5hpwnwigmc50576-libssh2-1.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ylzpk54f82kc888pr4325ynshk48la6i-libglvnd-1.7.0' from 'https://cache.nixos.org'...
/nix/store/dvdpg3h7ks116jagwvs6ph05sa39dw5a-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/qmlmyfxra64fvd42w7xkxxxnbvhzvh3w-libxkbcommon-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/q2kq73njmjzh97n2j72wzfygmhshglfc-glib-2.82.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yip39c32hz27ix425p14q6pw7w8i598g-auto-patchelf-hook' from 'https://cache.nixos.org'...
running post-build-hook '/home/runner/work/_temp/cachix-daemon-R4PbKU/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
/nix/store/7y7zl1dip2h6z05jzvadm89f6wcrswyh-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/nmlirm4wcah5yhwwi6nvdfm63qfphidf-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/473bbj2wc3964gnm1h7z9rw8n93mkzi1-krb5-1.21.3' from 'https://cache.nixos.org'...
copying path '/nix/store/95aw0yklg4sqnggydwqsa358qc617ccx-libXcursor-1.2.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qj5xh7azq2qj4kcs7n96m8pi7z7b3jbw-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kfx8fmqka793wqc19h5wkyxffb0s3jdn-libXi-1.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/611bplx5gqw9kjb7ppdpar3la9kmk9s3-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s6kn354pxysnv2c9cxasqxbxl10xy7y9-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2xnmq4a16cjgblpddj0jz1iwxwxw3c0f-libXtst-1.2.5' from 'https://cache.nixos.org'...
running post-build-hook '/home/runner/work/_temp/cachix-daemon-R4PbKU/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
copying path '/nix/store/4z22knghgj1fapxzfznh102cykpc2i22-curl-8.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r5iajf7yh32jw3c0hmnw0iwyx5lxhky0-harfbuzz-10.2.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1xs2hlqxg7yk059xl2aqkji4s4psq894-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/miya7y5wphi4pi6idffbfslmf6aa72cy-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6k7ffvksx73461y0848lw4811pa7yrpa-libmicrohttpd-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dc6mzskw2v3bi9f8jjyh3d9m3hpm8a4y-libxkbfile-1.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/z1vdqlvln53ln3l5dxgk1mk5khcr27bz-nss-3.101.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/566kaj47c287rypmrajjyn22snl974ri-openssl-3.4.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/25530szazsn249fjh6mhd0pr43paa3hq-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/fwx5j57s6m63yx10xf3z4i7r4f1fmshz-shared-mime-info-2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/zs1zlg5awyxl74lqzkkc6g46wm4faxzy-gobject-introspection-1.82.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ln126rywgryyg81xi16935bh88zj7fhv-krb5-1.21.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xdc7337pixdwfjgwi0gqrmzkf48xfxrv-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/s38jf0la3gdx1v2gr6317fjc2czlhf2q-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hz9k2haspya13z61v5y5566xa1scv9lr-pango-1.56.1' from 'https://cache.nixos.org'...
copying path '/nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3' from 'https://cache.nixos.org'...
copying path '/nix/store/l4ng5cmvf3wp03q96qxl1ablwsbplxzc-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/5frr8jbqss1a8gbb17kpf4982v8p900j-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/61xn019zyyiccr40jnkr5jzx4b8ymkpx-curl-8.12.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/pbxkhm8pwd3lpj887q4bk9059b283mb6-openssl-3.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mn3bczq5y6bxnbhpfr8ckplqyl891vcg-gdk-pixbuf-2.42.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kb0z5xw7fg5aic8zcmz1vvwwj7kzzdbf-cairo-1.18.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/67hwg62bhjg3wcr0lnm0nv9ki464m401-libsecret-0.21.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7z7j53p86s0qkhj595msq0xn7cf618h1-nss-3.101.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nnbp7fjmka7fijjsn35pfflh4qb4303r-librsvg-2.59.2' from 'https://cache.nixos.org'...
copying path '/nix/store/silh2j8gfw8xvpn7kdz3m0kx1ipnbmnn-pango-1.56.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/pldly4vrdfmnqb5i9yxpd63i65yg6gq5-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/70f2n4nda8jkqw7mxw6cij74i7v433nb-cups-2.4.11-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/svp9c5nrbdd4m02w9x2dga0c0zbb0dcb-tinysparql-3.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/5hk1my3a9r0ayjg2q6ic7qzfqn69wamg-libssh2-1.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g91r9lwgahm8l5n9wbxb5l7988i517zb-pango-1.56.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3h9a7n84x8nwb0lzfvgqakdcfhhm0ll1-at-spi2-core-2.54.1' from 'https://cache.nixos.org'...
copying path '/nix/store/mxhrh0ab6kn9xlwcdf476zfpyr88bm7l-systemd-257.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pclfkq8l6i735dv66mip358dq05wj22k-curl-8.12.1-dev' from 'https://cache.nixos.org'...
building '/nix/store/ppxh29lh3h4d84xq8wzv4x4xyvnkkm89-VSCode_1.99.0_linux-x64.tar.gz.drv'...
copying path '/nix/store/c4kyy1z4qik28kvjy9qd9s96v24xclnd-cups-2.4.11' from 'https://cache.nixos.org'...
copying path '/nix/store/cjv1npxl5xgrv02392c2mqs78ay6i7xk-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/3d8rcrzwn5c1lp28r5jrwmfj3z7jq5az-at-spi2-core-2.54.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s6sg70v6kkwmgkd6nv0rjr5kr28m9777-gtk+3-3.24.48' from 'https://cache.nixos.org'...
copying path '/nix/store/9f46yl4slh6wzmlcig6f7pmnrjnmzd12-librsvg-2.59.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gjagr8kcnl3rhc71wdbrk9bk5g7w0m5q-cups-2.4.11-dev' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.99.0/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   163  100   163    0     0   1707      0 --:--:-- --:--:-- --:--:--  1715
copying path '/nix/store/rn8wicsd7hfsmymx65bmgaqrmaknlyll-gtk+3-3.24.48-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xb5zmdndi6h073gqkm0ixf1x6sdgv7dd-wrap-gapps-hook' from 'https://cache.nixos.org'...
100  141M  100  141M    0     0   140M      0  0:00:01  0:00:01 --:--:--  167M
running post-build-hook '/home/runner/work/_temp/cachix-daemon-R4PbKU/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
building '/nix/store/df4313098n6qxl399sgpa4h90p896b9c-vscode-1.99.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/vrnpxcb4xr2w2y3bzask3hd4zzdjiih7-VSCode_1.99.0_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1743631306 of file "VSCode-linux-x64/resources/app/node_modules.asar"
Running phase: patchPhase
substituteStream() in derivation vscode-1.99.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'resources/app/node_modules/@vscode/sudo-prompt/index.js')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Copying '/nix/store/7y7zl1dip2h6z05jzvadm89f6wcrswyh-code.desktop/share/applications/code.desktop' into '/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/share/applications'
Copying '/nix/store/dvdpg3h7ks116jagwvs6ph05sa39dw5a-code-url-handler.desktop/share/applications/code-url-handler.desktop' into '/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/share/applications'
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
Wrapping program '/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/code
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/libffmpeg.so
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@vscode/deviceid/build/Release/windows.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/libGLESv2.so
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/libEGL.so
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/bin/code-tunnel
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/chrome-sandbox
shrinking /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/libvulkan.so.1
checking for references to /build/ in /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0...
patching script interpreter paths in /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/jschardet/scripts/run-workflow.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/jschardet/scripts/show-size-changes.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/bin
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/ycli2afmijaqi9vmv6rwz4jbcrbly3x7-unzip-6.0/lib'),
          PosixPath('/nix/store/yip39c32hz27ix425p14q6pw7w8i598g-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/214vrsiv784x6marqh27ips2r4p6pq34-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/b1y4f1xab6svz8in8azp7c8bl5r6sx2s-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/cjv1npxl5xgrv02392c2mqs78ay6i7xk-asar-3.2.4/lib'),
          PosixPath('/nix/store/5yklxl7ss7mcasyykjdm7nh170yggr8d-copy-desktop-items-hook/lib'),
          PosixPath('/nix/store/xb5zmdndi6h073gqkm0ixf1x6sdgv7dd-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/43jxq9r017vpwkmph5x4mphk38r8v3fp-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/5z8ff1wfq3f5yd74jbv3g5vzd27cq0nh-die-hook/lib'),
          PosixPath('/nix/store/rn8wicsd7hfsmymx65bmgaqrmaknlyll-gtk+3-3.24.48-dev/lib'),
          PosixPath('/nix/store/3d8rcrzwn5c1lp28r5jrwmfj3z7jq5az-at-spi2-core-2.54.1-dev/lib'),
          PosixPath('/nix/store/pldly4vrdfmnqb5i9yxpd63i65yg6gq5-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/14rd6ah3l2my254rgbvnw2gf8rlmxa8r-expat-2.6.4-dev/lib'),
          PosixPath('/nix/store/spb4xrswkigavjyhri271xqfzhazxgar-expat-2.6.4/lib'),
          PosixPath('/nix/store/25530szazsn249fjh6mhd0pr43paa3hq-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/5frr8jbqss1a8gbb17kpf4982v8p900j-dbus-1.14.10/lib'),
          PosixPath('/nix/store/q2kq73njmjzh97n2j72wzfygmhshglfc-glib-2.82.5-dev/lib'),
          PosixPath('/nix/store/h1ryid6kgb2s8nbghn4wg750z5jl27nk-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/xijpnhg8mg0g4lahwrxdwylpcq7249gc-zlib-1.3.1/lib'),
          PosixPath('/nix/store/7vf76fscw4v7h90pb8ai2mrs0bgk5qli-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/k9hqqrqws9jsvl1ip8890nrsgavn3kyb-libffi-3.4.6/lib'),
          PosixPath('/nix/store/mhmgm739aagj4x7hr6ag2wjmxhmpy8mf-gettext-0.22.5/lib'),
          PosixPath('/nix/store/flk27vl808lqjdw6d1v14gcjq57lqaxl-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/k7kp69c42w707mwadiwrsswj6q57nk1a-glib-2.82.5-bin/lib'),
          PosixPath('/nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5/lib'),
          PosixPath('/nix/store/3h9a7n84x8nwb0lzfvgqakdcfhhm0ll1-at-spi2-core-2.54.1/lib'),
          PosixPath('/nix/store/kb0z5xw7fg5aic8zcmz1vvwwj7kzzdbf-cairo-1.18.2-dev/lib'),
          PosixPath('/nix/store/nziailpyy0d90vq5pi1kckbxzvjcg5ng-fontconfig-2.16.0-dev/lib'),
          PosixPath('/nix/store/2dgzl64w68mglcn6mi82rnvk37df33qz-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/la7r5fbm42lphf71znlk900mj25x57m6-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/pcf18502sz0b25qya2lzm5f7wy0pd7a6-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/r2cw2amwdjwdfcdrvfbq1cj4ryi6yfs5-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/3yscaaha27gnrvch82lck0a11wjr1z3y-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/ka86qsp50hdljs1qmn888yw1s75grxac-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/lyxzc2wkdq36kphdak0v12lg1pmmy1m8-brotli-1.1.0/lib'),
          PosixPath('/nix/store/0z4cz1mfpwbs7k1zikfimaq80hcpn103-libpng-apng-1.6.46-dev/lib'),
          PosixPath('/nix/store/miq99gylww7177pdm7n7ygcryvlnyp70-libpng-apng-1.6.46/lib'),
          PosixPath('/nix/store/2mmsgkggc79x1ayvd4hkbs6k2bqvw091-freetype-2.13.3/lib'),
          PosixPath('/nix/store/680v0c7qkdpvnqng1aa8vamwmk9llznh-fontconfig-2.16.0-bin/lib'),
          PosixPath('/nix/store/pqb8qbd3bq9r7vndbphavjgmvcd8zs66-fontconfig-2.16.0-lib/lib'),
          PosixPath('/nix/store/cdzad6l9xgbf5gkhn1si3c1g11427ivl-pixman-0.44.2/lib'),
          PosixPath('/nix/store/kcrf1d714ly9s7bppjrnj7smngy900ls-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/i8vqy9y74dxnxyc9636db5kxmbs0ckvf-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/gg1rd4m2bfw1bw609rjqzkg85pwx4hbi-libXau-1.0.12-dev/lib'),
          PosixPath('/nix/store/ia5k8g4zzjsa2vkax834m0p8sp72q5fb-libXau-1.0.12/lib'),
          PosixPath('/nix/store/inh6jc1w3fl95j7crcp5vyih7macq4py-libXext-1.3.6/lib'),
          PosixPath('/nix/store/cz5gva0jndn2273p2b23ad3n34rwgfha-libXrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/4lk7dvwsii9dcp11bxqbigj6549avnqy-libX11-1.8.12-dev/lib'),
          PosixPath('/nix/store/0c6hy7ih8hgx070k0jric3rabwc68nj6-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/nfkkx2iz3injlh130y3b0zgip5981y33-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12/lib'),
          PosixPath('/nix/store/l3138hd3gy3i0gcpw9xs41h6a8hf0m00-libXrender-0.9.12/lib'),
          PosixPath('/nix/store/gqaawaddz6q8z56w31vq7qr2ywmb40dq-cairo-1.18.2/lib'),
          PosixPath('/nix/store/4gxxfv4p49fidqphzp2xbjdf0w4rr3sm-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/6hxiipj4w7p6dxmrx840h2d2r6zjvisy-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/mn3bczq5y6bxnbhpfr8ckplqyl891vcg-gdk-pixbuf-2.42.12-dev/lib'),
          PosixPath('/nix/store/9y5xsmzwc1mllapsy2ni5xq4vv2adqb6-libtiff-4.7.0-dev/lib'),
          PosixPath('/nix/store/k2wh2kgwc0hjm5j30bpdi7p3z9vs8b99-libdeflate-1.23/lib'),
          PosixPath('/nix/store/d8z67z9by0ny2rxy8np38irn9xvym2ma-libjpeg-turbo-3.0.4-dev/lib'),
          PosixPath('/nix/store/9c9z5d6ii9jh2s15yznvfnmb95jayjkk-libjpeg-turbo-3.0.4-bin/lib'),
          PosixPath('/nix/store/vpnxv9pd10i69df260bmilkgf8fylxng-libjpeg-turbo-3.0.4/lib'),
          PosixPath('/nix/store/dr4yq68w26y50qs64vbzzkxgggrhddj2-libwebp-1.5.0/lib'),
          PosixPath('/nix/store/7ib5nc55hr3f3j3lpyhismw4cixrka2h-xz-5.6.4-dev/lib'),
          PosixPath('/nix/store/f246qzchy7zy00z1f42dqz9jiwcf5n7f-xz-5.6.4-bin/lib'),
          PosixPath('/nix/store/qkmlj9xwg316pxsprhq1jldjc3xqvim1-xz-5.6.4/lib'),
          PosixPath('/nix/store/fl5grbix1q35xw27wcq2wfnchlczwbyf-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/kacmz3l42i1xckn537ifkwsfc7fg2w6f-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/wy0slah6yvchgra8nhp6vgrqa6ay72cq-zstd-1.5.6/lib'),
          PosixPath('/nix/store/3nk5ii8dzqs1n7x181ldvbi5h5qfjc0j-libtiff-4.7.0-bin/lib'),
          PosixPath('/nix/store/0ncvzgf8r52dnc1dbdpz6ns55nbyrwng-libtiff-4.7.0/lib'),
          PosixPath('/nix/store/51l1cplskpyg7zwqmh7f4ha8jcpsqisj-gdk-pixbuf-2.42.12/lib'),
          PosixPath('/nix/store/lp1n3fdfisbzvdgvmk7jk7xivl8hg2n5-gsettings-desktop-schemas-47.1/lib'),
          PosixPath('/nix/store/x7vfq0ldi4zdpngs505bc7nz7xn5whhl-libICE-1.1.2-dev/lib'),
          PosixPath('/nix/store/yfzybapk62b49dxdcf5yi06zikx322hl-libICE-1.1.2/lib'),
          PosixPath('/nix/store/k1hyplvj7ywjgpqfh9bw4viv061mx45l-libSM-1.2.5-dev/lib'),
          PosixPath('/nix/store/5c00mfvdy9yzrg0kc5608yk8vr1s64zs-libSM-1.2.5/lib'),
          PosixPath('/nix/store/nmlirm4wcah5yhwwi6nvdfm63qfphidf-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/ml4j4qkp55qn9qf7r6x1h3pw18b4dczk-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/k5lslg4k7jd105wmiahvfymwad14r3zr-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/badvi75hk69ax6lfpjk03prl01lyirfl-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/95aw0yklg4sqnggydwqsa358qc617ccx-libXcursor-1.2.3-dev/lib'),
          PosixPath('/nix/store/f90pwkhqw3ddp8a006l536ckxnx8rlax-libXcursor-1.2.3/lib'),
          PosixPath('/nix/store/qj5xh7azq2qj4kcs7n96m8pi7z7b3jbw-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/nwi3kgq9q7kvkj1w5lw6yhmgv0yk0grj-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/kfx8fmqka793wqc19h5wkyxffb0s3jdn-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/yn7wjwgjlk7y53l73fljfvvzyw6hn624-libXi-1.8.2/lib'),
          PosixPath('/nix/store/1xs2hlqxg7yk059xl2aqkji4s4psq894-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/m5mvqvx6fyrsayz2rnab0yy64885fz6x-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/g91r9lwgahm8l5n9wbxb5l7988i517zb-pango-1.56.1-dev/lib'),
          PosixPath('/nix/store/r5iajf7yh32jw3c0hmnw0iwyx5lxhky0-harfbuzz-10.2.0-dev/lib'),
          PosixPath('/nix/store/dndbdhdcfay4z1zh49q3nzrhgj27van2-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/mfhahm2jw2x3nliqphcc4cc0f0w538yf-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/a8105kj1z98ycyq6ki16ccav5fkvjf6f-harfbuzz-10.2.0/lib'),
          PosixPath('/nix/store/611bplx5gqw9kjb7ppdpar3la9kmk9s3-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/iv9jfm7scprsvax6kzjr3flm09pak7kc-libXft-2.3.8/lib'),
          PosixPath('/nix/store/silh2j8gfw8xvpn7kdz3m0kx1ipnbmnn-pango-1.56.1-bin/lib'),
          PosixPath('/nix/store/hz9k2haspya13z61v5y5566xa1scv9lr-pango-1.56.1/lib'),
          PosixPath('/nix/store/s38jf0la3gdx1v2gr6317fjc2czlhf2q-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/ylzpk54f82kc888pr4325ynshk48la6i-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/vvhpl4fklia6pvzvk47px2az59wqv58j-wayland-1.23.1-dev/lib'),
          PosixPath('/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib'),
          PosixPath('/nix/store/6yfj6f11cxvva2yii1h5ss31h4qibcxz-wayland-protocols-1.41/lib'),
          PosixPath('/nix/store/s6kn354pxysnv2c9cxasqxbxl10xy7y9-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/344qwdpsgflcv3j2l2nn30r7p9816kpg-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/gjagr8kcnl3rhc71wdbrk9bk5g7w0m5q-cups-2.4.11-dev/lib'),
          PosixPath('/nix/store/5rj14f8rsv82krh3fnswrg63wq0rl2lp-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/h89gh873zcsfjjp7w0f2mw357np32br7-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/70f2n4nda8jkqw7mxw6cij74i7v433nb-cups-2.4.11-lib/lib'),
          PosixPath('/nix/store/c4kyy1z4qik28kvjy9qd9s96v24xclnd-cups-2.4.11/lib'),
          PosixPath('/nix/store/s6sg70v6kkwmgkd6nv0rjr5kr28m9777-gtk+3-3.24.48/lib'),
          PosixPath('/nix/store/9f46yl4slh6wzmlcig6f7pmnrjnmzd12-librsvg-2.59.2-dev/lib'),
          PosixPath('/nix/store/nnbp7fjmka7fijjsn35pfflh4qb4303r-librsvg-2.59.2/lib'),
          PosixPath('/nix/store/nk427kbyf9l6fpfdxb8hmrq2nlkl8nfl-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/qjb61crwqjr60mgd75z8cfx0cmjgd1i9-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/jjhw2phnaip4kg0qjas3x3fsaifi8y0w-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/r8gajll0yb0c08hd734lyj3jmqav3p9a-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/8fvx528a7fgi55gacsyd9v0rgsw3bfnq-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/67hwg62bhjg3wcr0lnm0nv9ki464m401-libsecret-0.21.6-dev/lib'),
          PosixPath('/nix/store/nvqlhhcmmad83s14w869vipbr5g1g1pn-libsecret-0.21.6/lib'),
          PosixPath('/nix/store/y7a06sim2zvil7h5r5r5w3n4p8knc3km-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/zv1vidwbx2qnhjayh3z3yi8chb3adfpg-libxshmfence-1.3.3-dev/lib'),
          PosixPath('/nix/store/39v8xwmf43461pjak7q109402x2gs0jf-libxshmfence-1.3.3/lib'),
          PosixPath('/nix/store/d41giw4lfs1xnv5534qdnjannmj0wcb7-alsa-lib-1.2.13-dev/lib'),
          PosixPath('/nix/store/3vp6c1l75z0kw6wp9lpbc8lkdpvsmxyx-alsa-lib-1.2.13/lib'),
          PosixPath('/nix/store/5whbjs10qadqlzp1ip8s8dpb093kb2p4-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/fcs0sjyqgk0xxfdh96d37lg89dvm1z46-krb5-1.21.3/lib'),
          PosixPath('/nix/store/5pbk6c9gmxangfl3kh36h98f7n4y58zg-mesa-libgbm-25.0.1/lib'),
          PosixPath('/nix/store/23ppmr3g8h42w1vs094kryprmm3byinv-libdrm-2.4.124-dev/lib'),
          PosixPath('/nix/store/59323gfsjhlq6r7h44xgp6227ccd1f8f-libdrm-2.4.124-bin/lib'),
          PosixPath('/nix/store/rqv3prq2iryrvqh1dq9az1nrhid3yp1b-libdrm-2.4.124/lib'),
          PosixPath('/nix/store/7z7j53p86s0qkhj595msq0xn7cf618h1-nss-3.101.2-dev/lib'),
          PosixPath('/nix/store/zwjdvv7p17zmv7mw46vdhhg4b2g1wj1i-nspr-4.36-dev/lib'),
          PosixPath('/nix/store/alhxs07di5w2qy2z70f0yl3y4ls8w8r4-nspr-4.36/lib'),
          PosixPath('/nix/store/z1vdqlvln53ln3l5dxgk1mk5khcr27bz-nss-3.101.2/lib'),
          PosixPath('/nix/store/mxhrh0ab6kn9xlwcdf476zfpyr88bm7l-systemd-257.3-dev/lib'),
          PosixPath('/nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3/lib'),
          PosixPath('/nix/store/dc6mzskw2v3bi9f8jjyh3d9m3hpm8a4y-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/namdqda1msmvi7zql8k89sy4cky4fwsj-libxkbfile-1.1.3/lib'),
          PosixPath('/nix/store/ycli2afmijaqi9vmv6rwz4jbcrbly3x7-unzip-6.0/lib'),
          PosixPath('/nix/store/yip39c32hz27ix425p14q6pw7w8i598g-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/214vrsiv784x6marqh27ips2r4p6pq34-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/b1y4f1xab6svz8in8azp7c8bl5r6sx2s-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/cjv1npxl5xgrv02392c2mqs78ay6i7xk-asar-3.2.4/lib'),
          PosixPath('/nix/store/5yklxl7ss7mcasyykjdm7nh170yggr8d-copy-desktop-items-hook/lib'),
          PosixPath('/nix/store/xb5zmdndi6h073gqkm0ixf1x6sdgv7dd-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/43jxq9r017vpwkmph5x4mphk38r8v3fp-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/5z8ff1wfq3f5yd74jbv3g5vzd27cq0nh-die-hook/lib'),
          PosixPath('/nix/store/rn8wicsd7hfsmymx65bmgaqrmaknlyll-gtk+3-3.24.48-dev/lib'),
          PosixPath('/nix/store/3d8rcrzwn5c1lp28r5jrwmfj3z7jq5az-at-spi2-core-2.54.1-dev/lib'),
          PosixPath('/nix/store/pldly4vrdfmnqb5i9yxpd63i65yg6gq5-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/14rd6ah3l2my254rgbvnw2gf8rlmxa8r-expat-2.6.4-dev/lib'),
          PosixPath('/nix/store/spb4xrswkigavjyhri271xqfzhazxgar-expat-2.6.4/lib'),
          PosixPath('/nix/store/25530szazsn249fjh6mhd0pr43paa3hq-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/5frr8jbqss1a8gbb17kpf4982v8p900j-dbus-1.14.10/lib'),
          PosixPath('/nix/store/q2kq73njmjzh97n2j72wzfygmhshglfc-glib-2.82.5-dev/lib'),
          PosixPath('/nix/store/h1ryid6kgb2s8nbghn4wg750z5jl27nk-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/xijpnhg8mg0g4lahwrxdwylpcq7249gc-zlib-1.3.1/lib'),
          PosixPath('/nix/store/7vf76fscw4v7h90pb8ai2mrs0bgk5qli-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/k9hqqrqws9jsvl1ip8890nrsgavn3kyb-libffi-3.4.6/lib'),
          PosixPath('/nix/store/mhmgm739aagj4x7hr6ag2wjmxhmpy8mf-gettext-0.22.5/lib'),
          PosixPath('/nix/store/flk27vl808lqjdw6d1v14gcjq57lqaxl-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/k7kp69c42w707mwadiwrsswj6q57nk1a-glib-2.82.5-bin/lib'),
          PosixPath('/nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5/lib'),
          PosixPath('/nix/store/3h9a7n84x8nwb0lzfvgqakdcfhhm0ll1-at-spi2-core-2.54.1/lib'),
          PosixPath('/nix/store/kb0z5xw7fg5aic8zcmz1vvwwj7kzzdbf-cairo-1.18.2-dev/lib'),
          PosixPath('/nix/store/nziailpyy0d90vq5pi1kckbxzvjcg5ng-fontconfig-2.16.0-dev/lib'),
          PosixPath('/nix/store/2dgzl64w68mglcn6mi82rnvk37df33qz-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/la7r5fbm42lphf71znlk900mj25x57m6-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/pcf18502sz0b25qya2lzm5f7wy0pd7a6-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/r2cw2amwdjwdfcdrvfbq1cj4ryi6yfs5-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/3yscaaha27gnrvch82lck0a11wjr1z3y-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/ka86qsp50hdljs1qmn888yw1s75grxac-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/lyxzc2wkdq36kphdak0v12lg1pmmy1m8-brotli-1.1.0/lib'),
          PosixPath('/nix/store/0z4cz1mfpwbs7k1zikfimaq80hcpn103-libpng-apng-1.6.46-dev/lib'),
          PosixPath('/nix/store/miq99gylww7177pdm7n7ygcryvlnyp70-libpng-apng-1.6.46/lib'),
          PosixPath('/nix/store/2mmsgkggc79x1ayvd4hkbs6k2bqvw091-freetype-2.13.3/lib'),
          PosixPath('/nix/store/680v0c7qkdpvnqng1aa8vamwmk9llznh-fontconfig-2.16.0-bin/lib'),
          PosixPath('/nix/store/pqb8qbd3bq9r7vndbphavjgmvcd8zs66-fontconfig-2.16.0-lib/lib'),
          PosixPath('/nix/store/cdzad6l9xgbf5gkhn1si3c1g11427ivl-pixman-0.44.2/lib'),
          PosixPath('/nix/store/kcrf1d714ly9s7bppjrnj7smngy900ls-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/i8vqy9y74dxnxyc9636db5kxmbs0ckvf-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/gg1rd4m2bfw1bw609rjqzkg85pwx4hbi-libXau-1.0.12-dev/lib'),
          PosixPath('/nix/store/ia5k8g4zzjsa2vkax834m0p8sp72q5fb-libXau-1.0.12/lib'),
          PosixPath('/nix/store/inh6jc1w3fl95j7crcp5vyih7macq4py-libXext-1.3.6/lib'),
          PosixPath('/nix/store/cz5gva0jndn2273p2b23ad3n34rwgfha-libXrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/4lk7dvwsii9dcp11bxqbigj6549avnqy-libX11-1.8.12-dev/lib'),
          PosixPath('/nix/store/0c6hy7ih8hgx070k0jric3rabwc68nj6-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/nfkkx2iz3injlh130y3b0zgip5981y33-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12/lib'),
          PosixPath('/nix/store/l3138hd3gy3i0gcpw9xs41h6a8hf0m00-libXrender-0.9.12/lib'),
          PosixPath('/nix/store/gqaawaddz6q8z56w31vq7qr2ywmb40dq-cairo-1.18.2/lib'),
          PosixPath('/nix/store/4gxxfv4p49fidqphzp2xbjdf0w4rr3sm-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/6hxiipj4w7p6dxmrx840h2d2r6zjvisy-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/mn3bczq5y6bxnbhpfr8ckplqyl891vcg-gdk-pixbuf-2.42.12-dev/lib'),
          PosixPath('/nix/store/9y5xsmzwc1mllapsy2ni5xq4vv2adqb6-libtiff-4.7.0-dev/lib'),
          PosixPath('/nix/store/k2wh2kgwc0hjm5j30bpdi7p3z9vs8b99-libdeflate-1.23/lib'),
          PosixPath('/nix/store/d8z67z9by0ny2rxy8np38irn9xvym2ma-libjpeg-turbo-3.0.4-dev/lib'),
          PosixPath('/nix/store/9c9z5d6ii9jh2s15yznvfnmb95jayjkk-libjpeg-turbo-3.0.4-bin/lib'),
          PosixPath('/nix/store/vpnxv9pd10i69df260bmilkgf8fylxng-libjpeg-turbo-3.0.4/lib'),
          PosixPath('/nix/store/dr4yq68w26y50qs64vbzzkxgggrhddj2-libwebp-1.5.0/lib'),
          PosixPath('/nix/store/7ib5nc55hr3f3j3lpyhismw4cixrka2h-xz-5.6.4-dev/lib'),
          PosixPath('/nix/store/f246qzchy7zy00z1f42dqz9jiwcf5n7f-xz-5.6.4-bin/lib'),
          PosixPath('/nix/store/qkmlj9xwg316pxsprhq1jldjc3xqvim1-xz-5.6.4/lib'),
          PosixPath('/nix/store/fl5grbix1q35xw27wcq2wfnchlczwbyf-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/kacmz3l42i1xckn537ifkwsfc7fg2w6f-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/wy0slah6yvchgra8nhp6vgrqa6ay72cq-zstd-1.5.6/lib'),
          PosixPath('/nix/store/3nk5ii8dzqs1n7x181ldvbi5h5qfjc0j-libtiff-4.7.0-bin/lib'),
          PosixPath('/nix/store/0ncvzgf8r52dnc1dbdpz6ns55nbyrwng-libtiff-4.7.0/lib'),
          PosixPath('/nix/store/51l1cplskpyg7zwqmh7f4ha8jcpsqisj-gdk-pixbuf-2.42.12/lib'),
          PosixPath('/nix/store/lp1n3fdfisbzvdgvmk7jk7xivl8hg2n5-gsettings-desktop-schemas-47.1/lib'),
          PosixPath('/nix/store/x7vfq0ldi4zdpngs505bc7nz7xn5whhl-libICE-1.1.2-dev/lib'),
          PosixPath('/nix/store/yfzybapk62b49dxdcf5yi06zikx322hl-libICE-1.1.2/lib'),
          PosixPath('/nix/store/k1hyplvj7ywjgpqfh9bw4viv061mx45l-libSM-1.2.5-dev/lib'),
          PosixPath('/nix/store/5c00mfvdy9yzrg0kc5608yk8vr1s64zs-libSM-1.2.5/lib'),
          PosixPath('/nix/store/nmlirm4wcah5yhwwi6nvdfm63qfphidf-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/ml4j4qkp55qn9qf7r6x1h3pw18b4dczk-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/k5lslg4k7jd105wmiahvfymwad14r3zr-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/badvi75hk69ax6lfpjk03prl01lyirfl-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/95aw0yklg4sqnggydwqsa358qc617ccx-libXcursor-1.2.3-dev/lib'),
          PosixPath('/nix/store/f90pwkhqw3ddp8a006l536ckxnx8rlax-libXcursor-1.2.3/lib'),
          PosixPath('/nix/store/qj5xh7azq2qj4kcs7n96m8pi7z7b3jbw-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/nwi3kgq9q7kvkj1w5lw6yhmgv0yk0grj-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/kfx8fmqka793wqc19h5wkyxffb0s3jdn-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/yn7wjwgjlk7y53l73fljfvvzyw6hn624-libXi-1.8.2/lib'),
          PosixPath('/nix/store/1xs2hlqxg7yk059xl2aqkji4s4psq894-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/m5mvqvx6fyrsayz2rnab0yy64885fz6x-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/g91r9lwgahm8l5n9wbxb5l7988i517zb-pango-1.56.1-dev/lib'),
          PosixPath('/nix/store/r5iajf7yh32jw3c0hmnw0iwyx5lxhky0-harfbuzz-10.2.0-dev/lib'),
          PosixPath('/nix/store/dndbdhdcfay4z1zh49q3nzrhgj27van2-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/mfhahm2jw2x3nliqphcc4cc0f0w538yf-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/a8105kj1z98ycyq6ki16ccav5fkvjf6f-harfbuzz-10.2.0/lib'),
          PosixPath('/nix/store/611bplx5gqw9kjb7ppdpar3la9kmk9s3-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/iv9jfm7scprsvax6kzjr3flm09pak7kc-libXft-2.3.8/lib'),
          PosixPath('/nix/store/silh2j8gfw8xvpn7kdz3m0kx1ipnbmnn-pango-1.56.1-bin/lib'),
          PosixPath('/nix/store/hz9k2haspya13z61v5y5566xa1scv9lr-pango-1.56.1/lib'),
          PosixPath('/nix/store/s38jf0la3gdx1v2gr6317fjc2czlhf2q-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/ylzpk54f82kc888pr4325ynshk48la6i-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/vvhpl4fklia6pvzvk47px2az59wqv58j-wayland-1.23.1-dev/lib'),
          PosixPath('/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib'),
          PosixPath('/nix/store/6yfj6f11cxvva2yii1h5ss31h4qibcxz-wayland-protocols-1.41/lib'),
          PosixPath('/nix/store/s6kn354pxysnv2c9cxasqxbxl10xy7y9-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/344qwdpsgflcv3j2l2nn30r7p9816kpg-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/gjagr8kcnl3rhc71wdbrk9bk5g7w0m5q-cups-2.4.11-dev/lib'),
          PosixPath('/nix/store/5rj14f8rsv82krh3fnswrg63wq0rl2lp-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/h89gh873zcsfjjp7w0f2mw357np32br7-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/70f2n4nda8jkqw7mxw6cij74i7v433nb-cups-2.4.11-lib/lib'),
          PosixPath('/nix/store/c4kyy1z4qik28kvjy9qd9s96v24xclnd-cups-2.4.11/lib'),
          PosixPath('/nix/store/s6sg70v6kkwmgkd6nv0rjr5kr28m9777-gtk+3-3.24.48/lib'),
          PosixPath('/nix/store/9f46yl4slh6wzmlcig6f7pmnrjnmzd12-librsvg-2.59.2-dev/lib'),
          PosixPath('/nix/store/nnbp7fjmka7fijjsn35pfflh4qb4303r-librsvg-2.59.2/lib'),
          PosixPath('/nix/store/nk427kbyf9l6fpfdxb8hmrq2nlkl8nfl-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/qjb61crwqjr60mgd75z8cfx0cmjgd1i9-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/jjhw2phnaip4kg0qjas3x3fsaifi8y0w-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/r8gajll0yb0c08hd734lyj3jmqav3p9a-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/8fvx528a7fgi55gacsyd9v0rgsw3bfnq-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/67hwg62bhjg3wcr0lnm0nv9ki464m401-libsecret-0.21.6-dev/lib'),
          PosixPath('/nix/store/nvqlhhcmmad83s14w869vipbr5g1g1pn-libsecret-0.21.6/lib'),
          PosixPath('/nix/store/y7a06sim2zvil7h5r5r5w3n4p8knc3km-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/zv1vidwbx2qnhjayh3z3yi8chb3adfpg-libxshmfence-1.3.3-dev/lib'),
          PosixPath('/nix/store/39v8xwmf43461pjak7q109402x2gs0jf-libxshmfence-1.3.3/lib'),
          PosixPath('/nix/store/d41giw4lfs1xnv5534qdnjannmj0wcb7-alsa-lib-1.2.13-dev/lib'),
          PosixPath('/nix/store/3vp6c1l75z0kw6wp9lpbc8lkdpvsmxyx-alsa-lib-1.2.13/lib'),
          PosixPath('/nix/store/5whbjs10qadqlzp1ip8s8dpb093kb2p4-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/fcs0sjyqgk0xxfdh96d37lg89dvm1z46-krb5-1.21.3/lib'),
          PosixPath('/nix/store/5pbk6c9gmxangfl3kh36h98f7n4y58zg-mesa-libgbm-25.0.1/lib'),
          PosixPath('/nix/store/23ppmr3g8h42w1vs094kryprmm3byinv-libdrm-2.4.124-dev/lib'),
          PosixPath('/nix/store/59323gfsjhlq6r7h44xgp6227ccd1f8f-libdrm-2.4.124-bin/lib'),
          PosixPath('/nix/store/rqv3prq2iryrvqh1dq9az1nrhid3yp1b-libdrm-2.4.124/lib'),
          PosixPath('/nix/store/7z7j53p86s0qkhj595msq0xn7cf618h1-nss-3.101.2-dev/lib'),
          PosixPath('/nix/store/zwjdvv7p17zmv7mw46vdhhg4b2g1wj1i-nspr-4.36-dev/lib'),
          PosixPath('/nix/store/alhxs07di5w2qy2z70f0yl3y4ls8w8r4-nspr-4.36/lib'),
          PosixPath('/nix/store/z1vdqlvln53ln3l5dxgk1mk5khcr27bz-nss-3.101.2/lib'),
          PosixPath('/nix/store/mxhrh0ab6kn9xlwcdf476zfpyr88bm7l-systemd-257.3-dev/lib'),
          PosixPath('/nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3/lib'),
          PosixPath('/nix/store/dc6mzskw2v3bi9f8jjyh3d9m3hpm8a4y-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/namdqda1msmvi7zql8k89sy4cky4fwsj-libxkbfile-1.1.3/lib')],
 'paths': [PosixPath('/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3/lib'),
                          PosixPath('/nix/store/pqb8qbd3bq9r7vndbphavjgmvcd8zs66-fontconfig-2.16.0-lib/lib'),
                          PosixPath('/nix/store/miya7y5wphi4pi6idffbfslmf6aa72cy-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib'),
                          PosixPath('/nix/store/nvqlhhcmmad83s14w869vipbr5g1g1pn-libsecret-0.21.6/lib')]}
setting interpreter of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3/lib:/nix/store/pqb8qbd3bq9r7vndbphavjgmvcd8zs66-fontconfig-2.16.0-lib/lib:/nix/store/miya7y5wphi4pi6idffbfslmf6aa72cy-libdbusmenu-glib-16.04.0/lib:/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib:/nix/store/nvqlhhcmmad83s14w869vipbr5g1g1pn-libsecret-0.21.6/lib:/nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/code
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/code
    libffmpeg.so -> found: /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode
    libglib-2.0.so.0 -> found: /nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5/lib
    libgobject-2.0.so.0 -> found: /nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5/lib
    libgio-2.0.so.0 -> found: /nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5/lib
    libnss3.so -> found: /nix/store/z1vdqlvln53ln3l5dxgk1mk5khcr27bz-nss-3.101.2/lib
    libnssutil3.so -> found: /nix/store/z1vdqlvln53ln3l5dxgk1mk5khcr27bz-nss-3.101.2/lib
    libsmime3.so -> found: /nix/store/z1vdqlvln53ln3l5dxgk1mk5khcr27bz-nss-3.101.2/lib
    libnspr4.so -> found: /nix/store/alhxs07di5w2qy2z70f0yl3y4ls8w8r4-nspr-4.36/lib
    libdbus-1.so.3 -> found: /nix/store/25530szazsn249fjh6mhd0pr43paa3hq-dbus-1.14.10-lib/lib
    libatk-1.0.so.0 -> found: /nix/store/3h9a7n84x8nwb0lzfvgqakdcfhhm0ll1-at-spi2-core-2.54.1/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/3h9a7n84x8nwb0lzfvgqakdcfhhm0ll1-at-spi2-core-2.54.1/lib
    libgtk-3.so.0 -> found: /nix/store/s6sg70v6kkwmgkd6nv0rjr5kr28m9777-gtk+3-3.24.48/lib
    libpango-1.0.so.0 -> found: /nix/store/hz9k2haspya13z61v5y5566xa1scv9lr-pango-1.56.1/lib
    libcairo.so.2 -> found: /nix/store/gqaawaddz6q8z56w31vq7qr2ywmb40dq-cairo-1.18.2/lib
    libX11.so.6 -> found: /nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12/lib
    libXcomposite.so.1 -> found: /nix/store/badvi75hk69ax6lfpjk03prl01lyirfl-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/nwi3kgq9q7kvkj1w5lw6yhmgv0yk0grj-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/inh6jc1w3fl95j7crcp5vyih7macq4py-libXext-1.3.6/lib
    libXfixes.so.3 -> found: /nix/store/k5lslg4k7jd105wmiahvfymwad14r3zr-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/m5mvqvx6fyrsayz2rnab0yy64885fz6x-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/5pbk6c9gmxangfl3kh36h98f7n4y58zg-mesa-libgbm-25.0.1/lib
    libexpat.so.1 -> found: /nix/store/spb4xrswkigavjyhri271xqfzhazxgar-expat-2.6.4/lib
    libxcb.so.1 -> found: /nix/store/nfkkx2iz3injlh130y3b0zgip5981y33-libxcb-1.17.0/lib
    libxkbcommon.so.0 -> found: /nix/store/qmlmyfxra64fvd42w7xkxxxnbvhzvh3w-libxkbcommon-1.7.0/lib
    libudev.so.1 -> found: /nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3/lib
    libasound.so.2 -> found: /nix/store/3vp6c1l75z0kw6wp9lpbc8lkdpvsmxyx-alsa-lib-1.2.13/lib
    libatspi.so.0 -> found: /nix/store/3h9a7n84x8nwb0lzfvgqakdcfhhm0ll1-at-spi2-core-2.54.1/lib
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3/lib:/nix/store/pqb8qbd3bq9r7vndbphavjgmvcd8zs66-fontconfig-2.16.0-lib/lib:/nix/store/miya7y5wphi4pi6idffbfslmf6aa72cy-libdbusmenu-glib-16.04.0/lib:/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib:/nix/store/nvqlhhcmmad83s14w869vipbr5g1g1pn-libsecret-0.21.6/lib:/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode:/nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5/lib:/nix/store/z1vdqlvln53ln3l5dxgk1mk5khcr27bz-nss-3.101.2/lib:/nix/store/alhxs07di5w2qy2z70f0yl3y4ls8w8r4-nspr-4.36/lib:/nix/store/25530szazsn249fjh6mhd0pr43paa3hq-dbus-1.14.10-lib/lib:/nix/store/3h9a7n84x8nwb0lzfvgqakdcfhhm0ll1-at-spi2-core-2.54.1/lib:/nix/store/s6sg70v6kkwmgkd6nv0rjr5kr28m9777-gtk+3-3.24.48/lib:/nix/store/hz9k2haspya13z61v5y5566xa1scv9lr-pango-1.56.1/lib:/nix/store/gqaawaddz6q8z56w31vq7qr2ywmb40dq-cairo-1.18.2/lib:/nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12/lib:/nix/store/badvi75hk69ax6lfpjk03prl01lyirfl-libXcomposite-0.4.6/lib:/nix/store/nwi3kgq9q7kvkj1w5lw6yhmgv0yk0grj-libXdamage-1.1.6/lib:/nix/store/inh6jc1w3fl95j7crcp5vyih7macq4py-libXext-1.3.6/lib:/nix/store/k5lslg4k7jd105wmiahvfymwad14r3zr-libXfixes-6.0.1/lib:/nix/store/m5mvqvx6fyrsayz2rnab0yy64885fz6x-libXrandr-1.5.4/lib:/nix/store/5pbk6c9gmxangfl3kh36h98f7n4y58zg-mesa-libgbm-25.0.1/lib:/nix/store/spb4xrswkigavjyhri271xqfzhazxgar-expat-2.6.4/lib:/nix/store/nfkkx2iz3injlh130y3b0zgip5981y33-libxcb-1.17.0/lib:/nix/store/qmlmyfxra64fvd42w7xkxxxnbvhzvh3w-libxkbcommon-1.7.0/lib:/nix/store/3vp6c1l75z0kw6wp9lpbc8lkdpvsmxyx-alsa-lib-1.2.13/lib:/nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12/lib
    libXext.so.6 -> found: /nix/store/inh6jc1w3fl95j7crcp5vyih7macq4py-libXext-1.3.6/lib
    libxcb.so.1 -> found: /nix/store/nfkkx2iz3injlh130y3b0zgip5981y33-libxcb-1.17.0/lib
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12/lib:/nix/store/inh6jc1w3fl95j7crcp5vyih7macq4py-libXext-1.3.6/lib:/nix/store/nfkkx2iz3injlh130y3b0zgip5981y33-libxcb-1.17.0/lib:/nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3/lib:/nix/store/pqb8qbd3bq9r7vndbphavjgmvcd8zs66-fontconfig-2.16.0-lib/lib:/nix/store/miya7y5wphi4pi6idffbfslmf6aa72cy-libdbusmenu-glib-16.04.0/lib:/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib:/nix/store/nvqlhhcmmad83s14w869vipbr5g1g1pn-libsecret-0.21.6/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/bin/code-tunnel
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3/lib:/nix/store/pqb8qbd3bq9r7vndbphavjgmvcd8zs66-fontconfig-2.16.0-lib/lib:/nix/store/miya7y5wphi4pi6idffbfslmf6aa72cy-libdbusmenu-glib-16.04.0/lib:/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib:/nix/store/nvqlhhcmmad83s14w869vipbr5g1g1pn-libsecret-0.21.6/lib:/nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/xijpnhg8mg0g4lahwrxdwylpcq7249gc-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3/lib:/nix/store/pqb8qbd3bq9r7vndbphavjgmvcd8zs66-fontconfig-2.16.0-lib/lib:/nix/store/miya7y5wphi4pi6idffbfslmf6aa72cy-libdbusmenu-glib-16.04.0/lib:/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib:/nix/store/nvqlhhcmmad83s14w869vipbr5g1g1pn-libsecret-0.21.6/lib:/nix/store/xijpnhg8mg0g4lahwrxdwylpcq7249gc-zlib-1.3.1/lib:/nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib:/nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@vscode/deviceid/build/Release/windows.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12/lib
    libxkbfile.so.1 -> found: /nix/store/namdqda1msmvi7zql8k89sy4cky4fwsj-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12/lib:/nix/store/namdqda1msmvi7zql8k89sy4cky4fwsj-libxkbfile-1.1.3/lib:/nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
running post-build-hook '/home/runner/work/_temp/cachix-daemon-R4PbKU/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
/nix/store/cb4rcc4zpkspl2ialrp6c42yy0r89ima-vscode-1.99.0
```
