From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.97.2 -> 1.98.0
Date: Thu, 06 Mar 2025 00:33:29 +0000
Message-ID: <387454.c2702399817@nixpkgs.nixlore.dev>
In-Reply-To: <387454@nixpkgs.nixlore.dev>
References: <387454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387454#issuecomment-2702399817
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 6 derivations will be built:
  /nix/store/0xlqpqlqavkc5l84j5862vy89nvxg4rq-code-url-handler.desktop.drv
  /nix/store/hjp3nlrax37xhzcv98jgljgrxj3iy2an-code.desktop.drv
  /nix/store/pg6540ff7r3lxf0miby3bii50pqh2431-yarn-config-hook.drv
  /nix/store/jv6cbjiy6x9j2yhdwh49qd3i7986zvn3-asar-3.2.4.drv
  /nix/store/kbd1cc2fgyy34iv06q36jdz1ycpcbwkd-VSCode_1.98.0_linux-x64.tar.gz.drv
  /nix/store/mndfcqzh4br1k98bwp5hl1i2x1vv0i19-vscode-1.98.0.drv
these 230 paths will be fetched (137.41 MiB download, 586.65 MiB unpacked):
  /nix/store/aqyhcksdz3ng4v0dqvzrfzncq865gwfp-alsa-lib-1.2.13
  /nix/store/9ksgm5mczyzjjngsyy0b23kjh9wyzr2s-alsa-lib-1.2.13-dev
  /nix/store/nzl6dw0zr3s9zc4mi4s1k4w945hpdqzg-alsa-topology-conf-1.2.5.1
  /nix/store/l781gs88hbgiwp39bfy33f50f6ila0h3-alsa-ucm-conf-1.2.12
  /nix/store/g3sa64l6qmhm94m7mvccip0mrsphs3yx-at-spi2-core-2.54.1
  /nix/store/5cx6fb7qi20g956spx650c2c3v32q8s7-at-spi2-core-2.54.1-dev
  /nix/store/pq0razaqsyc61a4hkb9f4xan50w5dmzi-audit-4.0.3-lib
  /nix/store/y2x3wcbzpk74c357k5qkzv8pzz18jbs0-auto-patchelf-0-unstable-2024-08-14
  /nix/store/wg3bgiln1084qvv2bhz517wyb8xymz6x-auto-patchelf-hook
  /nix/store/08hyil22326k6rzs5pazx2z7znzjhac4-avahi-0.8
  /nix/store/9jqpnb0lbkv0y5cqhafcx05wiqy1c4i4-binutils-wrapper-2.43.1
  /nix/store/93zpc1qaq64v4b50qxxchd6sfqfg13c2-bzip2-1.0.8-dev
  /nix/store/84hyxhqj8ly2iwlzki5yil6nsz5w4ba3-cairo-1.18.2
  /nix/store/jzm3c9znmlbfi7is9yyxr5dw6lr4jymd-cairo-1.18.2-dev
  /nix/store/hgm0j7jxy9cpnqmwfm2wcyqyj3kh2mga-copy-desktop-items-hook
  /nix/store/nrqn8rh2dciw3ishsayk63ppxh4ajchy-cracklib-2.10.0
  /nix/store/r2j4xhlvcz47v9qd6l5w5gl9fxgz8chb-cryptsetup-2.7.5
  /nix/store/7pbpcnv2q818fm711q4wjri04mqj3430-cups-2.4.11
  /nix/store/jq6famqj3w7x4m3p39hq9ym93vb6c93d-cups-2.4.11-dev
  /nix/store/zd7bm9brnlbsw10kdnpvpwgvylsg46r6-cups-2.4.11-lib
  /nix/store/3cg339h4v2hw2nl5n9hcr4124qzag3r6-curl-8.12.0
  /nix/store/s36av0j3mf9mjfm2lmcvbmy4nmjqiqi8-curl-8.12.0-bin
  /nix/store/xm116258zf6al9pa6rv9s3c9r1jqll91-curl-8.12.0-dev
  /nix/store/j3xdprmgi3xxhkp8l4p2lknsd035ddv8-curl-8.12.0-man
  /nix/store/295kd1g185r49amb7dyi94h0p67jjlm2-dav1d-1.5.1
  /nix/store/bd8h5scw9h3493z5scc49zi934ycwp0m-db-4.8.30
  /nix/store/g21v26i7zcbqc6yd9j8lb3n02fqgsz98-dbus-1.14.10
  /nix/store/s9ygxv6khlvmr8wjkip7r8imp4xvdpsn-dbus-1.14.10-dev
  /nix/store/0hwjxv6z4myq1s2ncj1kapbb8vzbj15p-dbus-1.14.10-lib
  /nix/store/lali9nl2xq0g5m3dbrws2nw62wanxmxp-dconf-0.40.0-lib
  /nix/store/ii79a9jik2bnxws5kgxdmh9xi2vpn2z6-dejavu-fonts-minimal-2.37
  /nix/store/8kpvv9fgq8zj391m3675yay0k9yi4bqm-desktop-file-utils-0.28
  /nix/store/64c8xj2gm68gz2fiy6k51slha3pmxyph-die-hook
  /nix/store/clp84nbp2bf3baxna0is4inrzh5950vl-dns-root-data-2024-06-20
  /nix/store/lbv7axlp7mkzm42mxi90aamxzj7r3s32-elfutils-0.192
  /nix/store/v12p37wj6kh7s0cb0am3a2lgfc07klk7-expand-response-params
  /nix/store/9yq1c36gwp7g0al7lp6zhl8k9jfvc979-expat-2.6.4-dev
  /nix/store/qwj12rgsnrdh4dx0lw6fin51ifi8m0bk-fixup-yarn-lock
  /nix/store/aj9ghn372sw2yvw7lg0wknxwljfs7il9-fontconfig-2.16.0
  /nix/store/5za5b47pbj9z03qym37c4m6lbh2zcgbp-fontconfig-2.16.0-bin
  /nix/store/jww3brzhq47m8an8f0q0xf99aa0gkd8b-fontconfig-2.16.0-dev
  /nix/store/lqbd7m5hbvhyqs2vha2g60dxfy9mw19z-fontconfig-2.16.0-lib
  /nix/store/ic13kn15vx7wfp0cwizqxxi84ligi93j-freetype-2.13.3
  /nix/store/b09crwvrqdz6qynhjjz78db27vkzap5v-freetype-2.13.3-dev
  /nix/store/0qxqpg2wp7wf7m2p4mxqv8arwj71ixq2-fribidi-1.0.16
  /nix/store/q813dgfhl3apn8lhvjspplmgl65yd2pf-fribidi-1.0.16-dev
  /nix/store/pwx85z3qpqcg1y1dsgnqv61w2mkk2xnw-gdk-pixbuf-2.42.12
  /nix/store/mvnysgbyg5w452hdchmcy6y6yyqr85n8-gdk-pixbuf-2.42.12-dev
  /nix/store/fcdkag93vlvv7b7833yd1fkx0b1nnp18-getent-glibc-2.40-66
  /nix/store/cvqcgs15w4ddrmq1k9a8hy9fgpmcrc6a-giflib-5.2.2
  /nix/store/w1nz8qqc1l0dk6af9s36zchba3hm04ry-glib-2.82.4
  /nix/store/nlr4v7ydiwmsz9wzvf0x4ax77j89ri9x-glib-2.82.4-bin
  /nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev
  /nix/store/8v8zywxx7wrr5lzq48rmbai0gc7jnrxl-glibc-2.40-66-getent
  /nix/store/5pbn6lx2cbrr1arlcb86y18hvand66l1-glibc-iconv-2.40
  /nix/store/yr1w7yzbqqj30a7qnn1yhzn2a2jb6h7h-gmp-with-cxx-6.3.0
  /nix/store/cx6dnq9nhkjdssfd5vjmhbc3k4nzv2dk-gmp-with-cxx-6.3.0-dev
  /nix/store/igb4cs8hkwgfhydg1gngjisrl4rbzcwb-gnupg-2.4.7
  /nix/store/7pjr9w641d1zjavypajwzzbngj1qz7kj-gnutls-3.8.6
  /nix/store/wxh1kan1q69cd1s6a3yvcxhp6b300k2d-gobject-introspection-1.82.0
  /nix/store/631xgpgdbjr0ywj2fqvc0rxiari3hm0d-graphite2-1.3.14
  /nix/store/vhw35fwy0qfmyvih5qa1v0r2yzvfdvr8-graphite2-1.3.14-dev
  /nix/store/f4ibz405hh39ln366g38hr96dvb85q84-gsettings-desktop-schemas-47.1
  /nix/store/lfjyqlk2q4dk1idfq6lfdqijflx6khqs-gtk+3-3.24.48
  /nix/store/52gy0i964y4za25r4i4b4p55i0y42asl-gtk+3-3.24.48-dev
  /nix/store/33pqwy7v52hkknizv779l8gly58rkb4h-harfbuzz-10.2.0
  /nix/store/nfshcmab8vv7cqrnb37i2lid67p03gj8-harfbuzz-10.2.0-dev
  /nix/store/6w4xn3krvqgq701c3pki64zj9nca4jgx-hwdata-0.392
  /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev
  /nix/store/p6qa2pbiq5l2117hxxbl63hvql2pkdwp-install-shell-files
  /nix/store/wkn8wb5isq2m99d7043fklcf4z72hb79-iptables-1.8.11
  /nix/store/4k50fx9ig8qby5hs3rv24951lqf61c3x-iso-codes-4.17.0
  /nix/store/qjklaa29w72bi1jhvp176yms1a51s4x1-json-c-0.18
  /nix/store/jxhxfbjkhyycs7lm58sq28py8bzi4sb8-json-glib-1.10.6
  /nix/store/k244ypypcdj98ys9vw1x2nlrdl2wx6hv-kbd-2.7.1
  /nix/store/ph6c5sdpf25p7l37j6bnl6snwg8gd3yz-kexec-tools-2.0.29
  /nix/store/d60481jmwlgh80kxrn4bmfmkpxmv2cip-kmod-31
  /nix/store/qa0gr6y7cn11ngnv40xvqzx0cnx0nk89-kmod-31-lib
  /nix/store/avfy56kiwcc2gkwg6dwihs8rigy0v096-krb5-1.21.3
  /nix/store/15ajl1zmdf04bxdhpcysvxwkw3qlbnmx-krb5-1.21.3-dev
  /nix/store/yybmblw7md9jra2rlgsslz93gfza47yb-krb5-1.21.3-lib
  /nix/store/yk718k8cqn4csqqdmj0c949p66cf5hpa-lerc-4.0.0
  /nix/store/y12mnfgyr15fp4zjx4j5yilbaxr1h7bl-libICE-1.1.2
  /nix/store/cypr5jldwldgxjprp62sk7n7hqk099iy-libICE-1.1.2-dev
  /nix/store/zngic6ia4sfd7mjnflcjpv2qa0nlryn3-libSM-1.2.5
  /nix/store/dsqvrw207zish1gaai8clnj0d2mam8rc-libSM-1.2.5-dev
  /nix/store/3gbmgijyy53d1cm551zxhgaglkvvv44m-libX11-1.8.11
  /nix/store/0dzc6lpnpyzxmr0ajxysqraclzkrnq7y-libX11-1.8.11-dev
  /nix/store/fb4w73ncvhsfqqbn6a1v79v4hsc2nwly-libXScrnSaver-1.2.4
  /nix/store/ljc79jd05mj30nrvdj29gqpaqyzrby54-libXau-1.0.12
  /nix/store/s3hxk68qh18karkngz0assv9c9738gbz-libXau-1.0.12-dev
  /nix/store/1qdi1jwq5jivs7zqkccwwk24wbmiici6-libXcomposite-0.4.6
  /nix/store/yf1n2pwsq5y2hi3k95l608r35h6isa93-libXcomposite-0.4.6-dev
  /nix/store/6xc6cxassd09k64fz0qdx1qmcl1nycwv-libXcursor-1.2.3
  /nix/store/yhq2hnld5ircbwzhqxz33irldr3c378f-libXcursor-1.2.3-dev
  /nix/store/4nwh0wirk7iifiy699sfvcdr4383y88v-libXdamage-1.1.6
  /nix/store/0856lcrg7vysfsjvgyzp8ccykqxy57x1-libXdamage-1.1.6-dev
  /nix/store/cwlgpi6p0v508z9fs7a5d8knkw49q16q-libXdmcp-1.1.5
  /nix/store/lf3xlba7qp1fjiw8n9bafx8jnlyviqj5-libXext-1.3.6
  /nix/store/0xbkxc11gkm55zj4rmvaiici4v2zbm7c-libXext-1.3.6-dev
  /nix/store/b9n5316865nhjimn08wl7vj7r6kaazc2-libXfixes-6.0.1
  /nix/store/8gqg2fp7ldqazmgcd0cv73k63j3igzs7-libXfixes-6.0.1-dev
  /nix/store/zz17s9qb8xmjkjqw71km98sdqbvxgc32-libXft-2.3.8
  /nix/store/6g3f8cflds6fd3f3mqcg1xdz3msmjhlv-libXft-2.3.8-dev
  /nix/store/bmfsil78m487k4y59d9j27k484nqv5vm-libXi-1.8.2
  /nix/store/7c5qb9zgcqgd1k4mqc2bpdj55j716cp9-libXi-1.8.2-dev
  /nix/store/pv8rsy7zhmb0l0vxf0pl2jwhg6iv8k8k-libXinerama-1.1.5
  /nix/store/hgnz968xf2bjbayidkl4fk77x5yvbdwz-libXinerama-1.1.5-dev
  /nix/store/vc71fdmh5aq6nhbli31d9bsaq8608a2q-libXrandr-1.5.4
  /nix/store/sbzn7p08xnd1pnx80j14ql7ghssjk30d-libXrandr-1.5.4-dev
  /nix/store/bkgn8q6wgdxcjzk75y8bzqpj3v179k9d-libXrender-0.9.12
  /nix/store/9zccrx2dbv1fh7nd17i6vzjvk8km84cx-libXrender-0.9.12-dev
  /nix/store/7v9wb40nbi50gvz7w7vvc8l8g7p07npc-libXtst-1.2.5
  /nix/store/ib2hpfc5fksm0jkr6yqv3s3syi59rbaf-libapparmor-4.0.3
  /nix/store/q9b913kwn7al0z6cmzicy0k2dd9m7f6c-libassuan-2.5.7
  /nix/store/6z44p7d7g8vghq4gchzddba661c35q6g-libbpf-1.5.0
  /nix/store/a62w4qh6z9zxr5scssnmd79mkdc7dd3x-libcap-2.73-lib
  /nix/store/j2q3dmjb4fcnm1wdi8sskb7n1xm3hhzp-libcbor-0.11.0
  /nix/store/0fpd6r01r98afjcwcg23yvnxaym2jnkf-libdaemon-0.14
  /nix/store/50vhqkz8zlk30bf1r27il2fjkigyp8kc-libdatrie-2019-12-20-lib
  /nix/store/c68317qr5yqchrqhb4n61a95zswlb4qy-libdbusmenu-glib-16.04.0
  /nix/store/lsh3hw6n2gj392n9f1p41rf13xks8dvy-libdeflate-1.23
  /nix/store/pjcwx10jxnp31z2hamc2nqjbpcsb1l9w-libdrm-2.4.124
  /nix/store/brxjcnwrz1hk6n44zb7hncafp49l4385-libdrm-2.4.124-bin
  /nix/store/virr0vc8nywlni3biacaci63xnfl8y9g-libdrm-2.4.124-dev
  /nix/store/mlsj1yiiqwkshrncicgh1s6v4ykc9394-libepoxy-1.5.10
  /nix/store/lk0j5j5a159q5900f91jr013pi3ydkpx-libevent-2.1.12
  /nix/store/67617jsv3msi2kdhms1xl30vzdnaqfg1-libffi-3.4.6-dev
  /nix/store/1lmvb2sjzfpxk57bvh7ly21q9nk5m2l8-libfido2-1.15.0
  /nix/store/jsh85zj9z1shxac199wyanbnyi3rdk5h-libgcrypt-1.10.3-lib
  /nix/store/4yhzwb09jja7wfifhh0qv9d671gf0g8c-libglvnd-1.7.0
  /nix/store/6zkicdhym019j3cz3rjg4m6qxqg4wyd4-libglvnd-1.7.0-dev
  /nix/store/6vv0cha67cjlx7314vznlqxazaxllz2w-libgpg-error-1.51
  /nix/store/svwdpkr5x0r8x93x1fzhqxzsb63d8157-libjpeg-turbo-3.0.4
  /nix/store/5qgw1w0izigi42hv2gh3q5ja38qc12mz-libjpeg-turbo-3.0.4-bin
  /nix/store/7iwxmy3057hx47wfb3vnk9s2xfk5z77l-libjpeg-turbo-3.0.4-dev
  /nix/store/0xd28aks75aiqh2pbn0w4rnmmn1gd0jz-libmicrohttpd-1.0.1
  /nix/store/5qcfx5ka11hqhwqlck5z90gvm30vz8x8-libmnl-1.0.5
  /nix/store/ngwibqh4m98gw37r0y1ll502zffh1fh1-libnetfilter_conntrack-1.1.0
  /nix/store/xp02mmsfn107pi2sqwvyms9ijp9llrnl-libnfnetlink-1.0.2
  /nix/store/2l74px7krl2cgpzd0sx25hrhiy1q06qg-libnftnl-1.2.8
  /nix/store/62b6z81lvy2sxj80q9zmi9h1ammv3rjj-libnl-3.11.0
  /nix/store/53i780zxxj94pqp7q326c8yf4hdh7lcg-libpaper-1.1.29
  /nix/store/xa2b082pn7vbxf277qxqbr7jr9mfmfvc-libpcap-1.10.5
  /nix/store/h7lw2fhd5yvabsmc4190mvygagzpwxjk-libpciaccess-0.18.1
  /nix/store/lji3yw95924cjhrb99xmsj2mazmq9ibc-libpng-apng-1.6.46
  /nix/store/xfsw9d5d1vi8891majlvd5nwix24w5m2-libpng-apng-1.6.46-dev
  /nix/store/p3xm6j4w1dkmj8wadzg49xmnq4yq42bp-libpwquality-1.4.5-lib
  /nix/store/vza1klvvj9gh3k56h419jfsdy6536mgj-librsvg-2.59.2
  /nix/store/zbafn6a281wy00lvrxfp9xiqvzpdbx4n-librsvg-2.59.2-dev
  /nix/store/3y1wyhzy2qxwd6s8lr8l4iip6kl5wyq7-libsecret-0.21.6
  /nix/store/9fd4gj693ab40408n7k36xbpig91i3r5-libsecret-0.21.6-dev
  /nix/store/dcq3qnhfj1h1dz3isgj9q778mc1zqw5k-libselinux-3.7
  /nix/store/5hf9d39saka0x6vs1lvff4xr8vl3cpf0-libsoup-3.6.4
  /nix/store/00iczfvr2r8vm16wyqhq7la58k6f0jqh-libssh2-1.11.1
  /nix/store/14z5i3hnlc4c22ikh8s13hr71aj2zg4y-libssh2-1.11.1-dev
  /nix/store/10knk56rgpnxqdxpsi1hqz4x5f8dcx4r-libtasn1-4.20.0
  /nix/store/cvnjlz3h6h15wnybxzfcpkhhd6savz44-libthai-0.1.29
  /nix/store/nl0f2s5fpm77g3008i7xj3wvpjyjpi77-libtiff-4.7.0
  /nix/store/75zx072bnasr4jd7ldn2zsqryi5sr9wb-libtiff-4.7.0-bin
  /nix/store/brnpqcq8j05iil727v8bxivf4d9jaji3-libtiff-4.7.0-dev
  /nix/store/ffyp2yvx5gj0c8705dihww011i16sfyw-libtpms-0.10.0
  /nix/store/wsdj7480zkw38m05ib7hs0hiv6i0p1y2-libusb-1.0.27
  /nix/store/v9kgk6wrwl4fc57pxsp857jqjn3fd1pq-libuv-1.50.0
  /nix/store/jys92hrgsmpf31cc6bw0dcbxax8m8dsj-libuv-1.50.0-dev
  /nix/store/499sw848rsz413147wrqsa8y739ivh04-libwebp-1.5.0
  /nix/store/nnq0lx0z6ncwsdmsn1prgh1d1m3hdp5i-libxcb-1.17.0
  /nix/store/sibgd1gglnjm3vzj9zwbd02i1zxg5air-libxcb-1.17.0-dev
  /nix/store/i4lsq7llz17yv7yyaishh0sv53rks7kd-libxkbcommon-1.7.0
  /nix/store/7kl8wc3vwnx8ln938kbmmrgr9sl7fnsn-libxkbfile-1.1.3
  /nix/store/v7civjjr2mzy8x0g16a3xswnc5a0a40j-libxkbfile-1.1.3-dev
  /nix/store/ry55w0lb3gj89zr0vfpmzcavwdpvqrzb-libxshmfence-1.3.3
  /nix/store/g6n4cbkqkd7z2fx35x5llaclq5rqh8c3-libxshmfence-1.3.3-dev
  /nix/store/l6dxx5g9mclg8n7vv83y1b00x0gigw6s-linux-pam-1.6.1
  /nix/store/ihgxyy1ijvjv52gxj3g27lwcwmcj20s7-lvm2-2.03.30-lib
  /nix/store/qi75cqx06d4d197pg8h2xfcn1lrj15cy-make-shell-wrapper-hook
  /nix/store/awdg2pi0zip6vdnmaww824d64vlhbcbw-mesa-libgbm-24.3.4
  /nix/store/clw3yivd2ydvq3avcrqfdm2vci2vpax4-mirrors-list
  /nix/store/crnsbs2v9lx0mqvwwi88mnvlx0xbcbm9-nettle-3.10.1
  /nix/store/mgayndwc4z35vsjcpz04d5fhlbxyf2f8-nghttp2-1.64.0
  /nix/store/pwnfj1wwsc8idq71a6igdzz2nm59iigw-nghttp2-1.64.0-dev
  /nix/store/ycplx1405jy87z6dcciyjs95kfwx9g8p-nghttp2-1.64.0-lib
  /nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0
  /nix/store/37h70f0i10p3phaz6smnmvfzs1ycz3zj-nodejs-install-executables
  /nix/store/zv545x0dm3jiixk43jd2p3c0djz23kbz-nodejs-install-manuals
  /nix/store/535nzil0ig2dbdd5nnj2lpxipqhcr9v1-nodejs-slim-22.14.0
  /nix/store/rvr2z5jn7irfg87qjx3zbvqxm4ip1gh2-npth-1.8
  /nix/store/dcc829wb9ynmkjjqgxvqnkc3llxbc9a0-nspr-4.36
  /nix/store/p5hfadv74p9jpr5cxgxbd7vv555fh9rq-nspr-4.36-dev
  /nix/store/rm5957834pg02hhz0g0vvn8iqc97qh3w-nss-3.101.2
  /nix/store/bqy4z26ig1qxaqndgjhwf1gbp2l1k1xa-nss-3.101.2-dev
  /nix/store/q59gxp6hr1rsi3vjqxlxlyv50czs4zdj-offline
  /nix/store/a4jxdvif8zl70d631ak6h2hjvqz5z5vh-openssl-3.4.1
  /nix/store/jzrn70lnkksaazqma76lj3il36673f31-openssl-3.4.1-bin
  /nix/store/kp04is086jclhncl2b5dprlfn04mid8z-openssl-3.4.1-dev
  /nix/store/g4wnpmlwi8j00dh9bz2jcal455w5ywjh-p11-kit-0.25.5
  /nix/store/j63vwq8lhj4rgix8an1bqnhlsis3qfma-pango-1.56.1
  /nix/store/6s4n9nrwrsycjb7mgpm61kgnibxdgzd9-pango-1.56.1-bin
  /nix/store/rznmp2sm3n8a3xvr0vyf4111fw2dkwn8-pango-1.56.1-dev
  /nix/store/9dv3lp8ia8v1bi81vjhlk21zhj8v65gl-pcsclite-2.3.0-lib
  /nix/store/c3yyq264dsw6s9q7mdj5748243dvjv7j-pixman-0.44.2
  /nix/store/c4mdr955x02k9g2w0yc9z9knli210c6w-python3-3.12.9-env
  /nix/store/m3kz3hrch1gh3l4ysw4nv3hjz5pqrhcd-python3.12-pyelftools-0.31
  /nix/store/d6xrn3nrfigwis3msw0iaa15kfc0k0bf-qrencode-4.1.1
  /nix/store/i407i79g1ch5pl1lq4s3l31jsr1g46ds-ripgrep-14.1.1
  /nix/store/dkvjr2vw6h1spm1i791zinivwsg27p3p-shared-mime-info-2.4
  /nix/store/7llk0h6jwxpqqgd2ixwy01lv1q4fijbc-source
  /nix/store/sany11pwjyh3pa2kp01m7h66c9qxaiia-source
  /nix/store/n4plkf97hvhyyddjb8szgl0qg8s3cysi-sqlite-3.48.0-bin
  /nix/store/zybr5ppzzqcr77ib9dkwdri5jj43jwx7-sqlite-3.48.0-dev
  /nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2
  /nix/store/gs7301hjs3hadxva2hxq9fnxnprwzaq2-systemd-257.2-dev
  /nix/store/418jyr3cpqh2awn7y6ksciydpmwfnd14-systemd-minimal-257.2
  /nix/store/hhi9131ma5gjwyxvv1wqishydl6jrwdg-systemd-minimal-libs-257.2
  /nix/store/vbikyfapszww843p2l4vkgw0hfd1q1sy-tinysparql-3.8.2
  /nix/store/ynp4mi31k05pzi4ka3j7yfkq2a8lqljn-tpm2-tss-4.1.3
  /nix/store/5z2g6q302s3g611i0fq5219g4qriasiq-unbound-1.22.0-lib
  /nix/store/x7ki6g58knbzqrl7pavs0fchzfbgwixs-unzip-6.0
  /nix/store/xl5lfmb7654gkfrbfj1f0yzbzlhj1nh5-util-linux-minimal-2.40.4-login
  /nix/store/r0r239s3irr132093y9775hhidhb9alk-util-linux-minimal-2.40.4-mount
  /nix/store/bxy529wacswmq8qlz9gwdaigybbspdl5-util-linux-minimal-2.40.4-swap
  /nix/store/isw40z674zdwaagwzlq0cf1hqb8s5xi4-wayland-1.23.1
  /nix/store/86ic4w9njzblc9v9951p45zknbv9x8wy-wayland-1.23.1-dev
  /nix/store/c0n51xqn4jpr64535drr4w4bd0129p9k-wayland-protocols-1.40
  /nix/store/d7i9i6x4z1v8pwcaag142n9bxqha3i8b-wrap-gapps-hook
  /nix/store/picy3xqh83a8a0l20f77ri9rdcpdnb58-xkeyboard-config-2.44
  /nix/store/bbka2a21hriaw5rr7fj8m8p63ayjn5rq-xorgproto-2024.1
  /nix/store/21rh7z4nfgx5fpxf7gsw4kfj8xicxzal-xz-5.6.4-dev
  /nix/store/giljyc6c1vfmw9yx1bvvfvxdbjd074rz-yarn-1.22.22
  /nix/store/pc7z9i30p4ymfv88hx32wzkkdrhz7ny5-yarn-install-hook
copying path '/nix/store/hgm0j7jxy9cpnqmwfm2wcyqyj3kh2mga-copy-desktop-items-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/ii79a9jik2bnxws5kgxdmh9xi2vpn2z6-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/bbka2a21hriaw5rr7fj8m8p63ayjn5rq-xorgproto-2024.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nzl6dw0zr3s9zc4mi4s1k4w945hpdqzg-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/pq0razaqsyc61a4hkb9f4xan50w5dmzi-audit-4.0.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/64c8xj2gm68gz2fiy6k51slha3pmxyph-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/f4ibz405hh39ln366g38hr96dvb85q84-gsettings-desktop-schemas-47.1' from 'https://cache.nixos.org'...
copying path '/nix/store/i407i79g1ch5pl1lq4s3l31jsr1g46ds-ripgrep-14.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/c0n51xqn4jpr64535drr4w4bd0129p9k-wayland-protocols-1.40' from 'https://cache.nixos.org'...
copying path '/nix/store/x7ki6g58knbzqrl7pavs0fchzfbgwixs-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/isw40z674zdwaagwzlq0cf1hqb8s5xi4-wayland-1.23.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bd8h5scw9h3493z5scc49zi934ycwp0m-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/v12p37wj6kh7s0cb0am3a2lgfc07klk7-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/clp84nbp2bf3baxna0is4inrzh5950vl-dns-root-data-2024-06-20' from 'https://cache.nixos.org'...
copying path '/nix/store/6w4xn3krvqgq701c3pki64zj9nca4jgx-hwdata-0.392' from 'https://cache.nixos.org'...
copying path '/nix/store/4k50fx9ig8qby5hs3rv24951lqf61c3x-iso-codes-4.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/93zpc1qaq64v4b50qxxchd6sfqfg13c2-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nrqn8rh2dciw3ishsayk63ppxh4ajchy-cracklib-2.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/j3xdprmgi3xxhkp8l4p2lknsd035ddv8-curl-8.12.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/295kd1g185r49amb7dyi94h0p67jjlm2-dav1d-1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9yq1c36gwp7g0al7lp6zhl8k9jfvc979-expat-2.6.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/aj9ghn372sw2yvw7lg0wknxwljfs7il9-fontconfig-2.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0qxqpg2wp7wf7m2p4mxqv8arwj71ixq2-fribidi-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/9jqpnb0lbkv0y5cqhafcx05wiqy1c4i4-binutils-wrapper-2.43.1' from 'https://cache.nixos.org'...
copying path '/nix/store/cvqcgs15w4ddrmq1k9a8hy9fgpmcrc6a-giflib-5.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/8v8zywxx7wrr5lzq48rmbai0gc7jnrxl-glibc-2.40-66-getent' from 'https://cache.nixos.org'...
copying path '/nix/store/5pbn6lx2cbrr1arlcb86y18hvand66l1-glibc-iconv-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/yr1w7yzbqqj30a7qnn1yhzn2a2jb6h7h-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/631xgpgdbjr0ywj2fqvc0rxiari3hm0d-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p6qa2pbiq5l2117hxxbl63hvql2pkdwp-install-shell-files' from 'https://cache.nixos.org'...
copying path '/nix/store/qjklaa29w72bi1jhvp176yms1a51s4x1-json-c-0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/k244ypypcdj98ys9vw1x2nlrdl2wx6hv-kbd-2.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ph6c5sdpf25p7l37j6bnl6snwg8gd3yz-kexec-tools-2.0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/qa0gr6y7cn11ngnv40xvqzx0cnx0nk89-kmod-31-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/d60481jmwlgh80kxrn4bmfmkpxmv2cip-kmod-31' from 'https://cache.nixos.org'...
copying path '/nix/store/q813dgfhl3apn8lhvjspplmgl65yd2pf-fribidi-1.0.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fcdkag93vlvv7b7833yd1fkx0b1nnp18-getent-glibc-2.40-66' from 'https://cache.nixos.org'...
copying path '/nix/store/yk718k8cqn4csqqdmj0c949p66cf5hpa-lerc-4.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y12mnfgyr15fp4zjx4j5yilbaxr1h7bl-libICE-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ljc79jd05mj30nrvdj29gqpaqyzrby54-libXau-1.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/cwlgpi6p0v508z9fs7a5d8knkw49q16q-libXdmcp-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/vhw35fwy0qfmyvih5qa1v0r2yzvfdvr8-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ib2hpfc5fksm0jkr6yqv3s3syi59rbaf-libapparmor-4.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/j2q3dmjb4fcnm1wdi8sskb7n1xm3hhzp-libcbor-0.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a62w4qh6z9zxr5scssnmd79mkdc7dd3x-libcap-2.73-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/cypr5jldwldgxjprp62sk7n7hqk099iy-libICE-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zngic6ia4sfd7mjnflcjpv2qa0nlryn3-libSM-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/s3hxk68qh18karkngz0assv9c9738gbz-libXau-1.0.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lbv7axlp7mkzm42mxi90aamxzj7r3s32-elfutils-0.192' from 'https://cache.nixos.org'...
copying path '/nix/store/50vhqkz8zlk30bf1r27il2fjkigyp8kc-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/lsh3hw6n2gj392n9f1p41rf13xks8dvy-libdeflate-1.23' from 'https://cache.nixos.org'...
copying path '/nix/store/6vv0cha67cjlx7314vznlqxazaxllz2w-libgpg-error-1.51' from 'https://cache.nixos.org'...
copying path '/nix/store/cx6dnq9nhkjdssfd5vjmhbc3k4nzv2dk-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0fpd6r01r98afjcwcg23yvnxaym2jnkf-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/67617jsv3msi2kdhms1xl30vzdnaqfg1-libffi-3.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l781gs88hbgiwp39bfy33f50f6ila0h3-alsa-ucm-conf-1.2.12' from 'https://cache.nixos.org'...
copying path '/nix/store/lk0j5j5a159q5900f91jr013pi3ydkpx-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/svwdpkr5x0r8x93x1fzhqxzsb63d8157-libjpeg-turbo-3.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/5qcfx5ka11hqhwqlck5z90gvm30vz8x8-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/xp02mmsfn107pi2sqwvyms9ijp9llrnl-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/dsqvrw207zish1gaai8clnj0d2mam8rc-libSM-1.2.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/62b6z81lvy2sxj80q9zmi9h1ammv3rjj-libnl-3.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/53i780zxxj94pqp7q326c8yf4hdh7lcg-libpaper-1.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/h7lw2fhd5yvabsmc4190mvygagzpwxjk-libpciaccess-0.18.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lji3yw95924cjhrb99xmsj2mazmq9ibc-libpng-apng-1.6.46' from 'https://cache.nixos.org'...
copying path '/nix/store/dcq3qnhfj1h1dz3isgj9q778mc1zqw5k-libselinux-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/ffyp2yvx5gj0c8705dihww011i16sfyw-libtpms-0.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/10knk56rgpnxqdxpsi1hqz4x5f8dcx4r-libtasn1-4.20.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cvnjlz3h6h15wnybxzfcpkhhd6savz44-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/2l74px7krl2cgpzd0sx25hrhiy1q06qg-libnftnl-1.2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/ngwibqh4m98gw37r0y1ll502zffh1fh1-libnetfilter_conntrack-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pjcwx10jxnp31z2hamc2nqjbpcsb1l9w-libdrm-2.4.124' from 'https://cache.nixos.org'...
copying path '/nix/store/v9kgk6wrwl4fc57pxsp857jqjn3fd1pq-libuv-1.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ic13kn15vx7wfp0cwizqxxi84ligi93j-freetype-2.13.3' from 'https://cache.nixos.org'...
copying path '/nix/store/xfsw9d5d1vi8891majlvd5nwix24w5m2-libpng-apng-1.6.46-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/q9b913kwn7al0z6cmzicy0k2dd9m7f6c-libassuan-2.5.7' from 'https://cache.nixos.org'...
copying path '/nix/store/nnq0lx0z6ncwsdmsn1prgh1d1m3hdp5i-libxcb-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jsh85zj9z1shxac199wyanbnyi3rdk5h-libgcrypt-1.10.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/499sw848rsz413147wrqsa8y739ivh04-libwebp-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5qgw1w0izigi42hv2gh3q5ja38qc12mz-libjpeg-turbo-3.0.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/w1nz8qqc1l0dk6af9s36zchba3hm04ry-glib-2.82.4' from 'https://cache.nixos.org'...
copying path '/nix/store/jys92hrgsmpf31cc6bw0dcbxax8m8dsj-libuv-1.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ry55w0lb3gj89zr0vfpmzcavwdpvqrzb-libxshmfence-1.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/l6dxx5g9mclg8n7vv83y1b00x0gigw6s-linux-pam-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/brxjcnwrz1hk6n44zb7hncafp49l4385-libdrm-2.4.124-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qi75cqx06d4d197pg8h2xfcn1lrj15cy-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/7iwxmy3057hx47wfb3vnk9s2xfk5z77l-libjpeg-turbo-3.0.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xa2b082pn7vbxf277qxqbr7jr9mfmfvc-libpcap-1.10.5' from 'https://cache.nixos.org'...
copying path '/nix/store/clw3yivd2ydvq3avcrqfdm2vci2vpax4-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/crnsbs2v9lx0mqvwwi88mnvlx0xbcbm9-nettle-3.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/aqyhcksdz3ng4v0dqvzrfzncq865gwfp-alsa-lib-1.2.13' from 'https://cache.nixos.org'...
copying path '/nix/store/6z44p7d7g8vghq4gchzddba661c35q6g-libbpf-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lqbd7m5hbvhyqs2vha2g60dxfy9mw19z-fontconfig-2.16.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/mgayndwc4z35vsjcpz04d5fhlbxyf2f8-nghttp2-1.64.0' from 'https://cache.nixos.org'...
copying path '/nix/store/b09crwvrqdz6qynhjjz78db27vkzap5v-freetype-2.13.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3gbmgijyy53d1cm551zxhgaglkvvv44m-libX11-1.8.11' from 'https://cache.nixos.org'...
copying path '/nix/store/nl0f2s5fpm77g3008i7xj3wvpjyjpi77-libtiff-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sibgd1gglnjm3vzj9zwbd02i1zxg5air-libxcb-1.17.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ycplx1405jy87z6dcciyjs95kfwx9g8p-nghttp2-1.64.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/g6n4cbkqkd7z2fx35x5llaclq5rqh8c3-libxshmfence-1.3.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zv545x0dm3jiixk43jd2p3c0djz23kbz-nodejs-install-manuals' from 'https://cache.nixos.org'...
copying path '/nix/store/rvr2z5jn7irfg87qjx3zbvqxm4ip1gh2-npth-1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/dcc829wb9ynmkjjqgxvqnkc3llxbc9a0-nspr-4.36' from 'https://cache.nixos.org'...
copying path '/nix/store/virr0vc8nywlni3biacaci63xnfl8y9g-libdrm-2.4.124-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/q59gxp6hr1rsi3vjqxlxlyv50czs4zdj-offline' from 'https://cache.nixos.org'...
copying path '/nix/store/a4jxdvif8zl70d631ak6h2hjvqz5z5vh-openssl-3.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9dv3lp8ia8v1bi81vjhlk21zhj8v65gl-pcsclite-2.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/g4wnpmlwi8j00dh9bz2jcal455w5ywjh-p11-kit-0.25.5' from 'https://cache.nixos.org'...
copying path '/nix/store/5za5b47pbj9z03qym37c4m6lbh2zcgbp-fontconfig-2.16.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/75zx072bnasr4jd7ldn2zsqryi5sr9wb-libtiff-4.7.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/p5hfadv74p9jpr5cxgxbd7vv555fh9rq-nspr-4.36-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c3yyq264dsw6s9q7mdj5748243dvjv7j-pixman-0.44.2' from 'https://cache.nixos.org'...
copying path '/nix/store/igb4cs8hkwgfhydg1gngjisrl4rbzcwb-gnupg-2.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/jww3brzhq47m8an8f0q0xf99aa0gkd8b-fontconfig-2.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pwnfj1wwsc8idq71a6igdzz2nm59iigw-nghttp2-1.64.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m3kz3hrch1gh3l4ysw4nv3hjz5pqrhcd-python3.12-pyelftools-0.31' from 'https://cache.nixos.org'...
copying path '/nix/store/wkn8wb5isq2m99d7043fklcf4z72hb79-iptables-1.8.11' from 'https://cache.nixos.org'...
copying path '/nix/store/d6xrn3nrfigwis3msw0iaa15kfc0k0bf-qrencode-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/awdg2pi0zip6vdnmaww824d64vlhbcbw-mesa-libgbm-24.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/9ksgm5mczyzjjngsyy0b23kjh9wyzr2s-alsa-lib-1.2.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0dzc6lpnpyzxmr0ajxysqraclzkrnq7y-libX11-1.8.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1qdi1jwq5jivs7zqkccwwk24wbmiici6-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/lf3xlba7qp1fjiw8n9bafx8jnlyviqj5-libXext-1.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/b9n5316865nhjimn08wl7vj7r6kaazc2-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bkgn8q6wgdxcjzk75y8bzqpj3v179k9d-libXrender-0.9.12' from 'https://cache.nixos.org'...
copying path '/nix/store/p3xm6j4w1dkmj8wadzg49xmnq4yq42bp-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/7kl8wc3vwnx8ln938kbmmrgr9sl7fnsn-libxkbfile-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/7llk0h6jwxpqqgd2ixwy01lv1q4fijbc-source' from 'https://cache.nixos.org'...
copying path '/nix/store/rm5957834pg02hhz0g0vvn8iqc97qh3w-nss-3.101.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lali9nl2xq0g5m3dbrws2nw62wanxmxp-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/8kpvv9fgq8zj391m3675yay0k9yi4bqm-desktop-file-utils-0.28' from 'https://cache.nixos.org'...
copying path '/nix/store/pwx85z3qpqcg1y1dsgnqv61w2mkk2xnw-gdk-pixbuf-2.42.12' from 'https://cache.nixos.org'...
copying path '/nix/store/nlr4v7ydiwmsz9wzvf0x4ax77j89ri9x-glib-2.82.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/33pqwy7v52hkknizv779l8gly58rkb4h-harfbuzz-10.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jxhxfbjkhyycs7lm58sq28py8bzi4sb8-json-glib-1.10.6' from 'https://cache.nixos.org'...
copying path '/nix/store/yybmblw7md9jra2rlgsslz93gfza47yb-krb5-1.21.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/3y1wyhzy2qxwd6s8lr8l4iip6kl5wyq7-libsecret-0.21.6' from 'https://cache.nixos.org'...
copying path '/nix/store/5hf9d39saka0x6vs1lvff4xr8vl3cpf0-libsoup-3.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/6xc6cxassd09k64fz0qdx1qmcl1nycwv-libXcursor-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/4nwh0wirk7iifiy699sfvcdr4383y88v-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/84hyxhqj8ly2iwlzki5yil6nsz5w4ba3-cairo-1.18.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fb4w73ncvhsfqqbn6a1v79v4hsc2nwly-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/0xbkxc11gkm55zj4rmvaiici4v2zbm7c-libXext-1.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8gqg2fp7ldqazmgcd0cv73k63j3igzs7-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zz17s9qb8xmjkjqw71km98sdqbvxgc32-libXft-2.3.8' from 'https://cache.nixos.org'...
building '/nix/store/0xlqpqlqavkc5l84j5862vy89nvxg4rq-code-url-handler.desktop.drv'...
building '/nix/store/hjp3nlrax37xhzcv98jgljgrxj3iy2an-code.desktop.drv'...
copying path '/nix/store/bmfsil78m487k4y59d9j27k484nqv5vm-libXi-1.8.2' from 'https://cache.nixos.org'...
/nix/store/1hg53nvkd5pypp4vqfl7j5hyy81pwpxm-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev' from 'https://cache.nixos.org'...
running post-build-hook '/home/runner/work/_temp/cachix-daemon-RLa0L3/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
/nix/store/1jfpbrkl8p5hvnvxknb0a5i5rq4914mf-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/vc71fdmh5aq6nhbli31d9bsaq8608a2q-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/c68317qr5yqchrqhb4n61a95zswlb4qy-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pv8rsy7zhmb0l0vxf0pl2jwhg6iv8k8k-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/9zccrx2dbv1fh7nd17i6vzjvk8km84cx-libXrender-0.9.12-dev' from 'https://cache.nixos.org'...
running post-build-hook '/home/runner/work/_temp/cachix-daemon-RLa0L3/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
copying path '/nix/store/nfshcmab8vv7cqrnb37i2lid67p03gj8-harfbuzz-10.2.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4yhzwb09jja7wfifhh0qv9d671gf0g8c-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v7civjjr2mzy8x0g16a3xswnc5a0a40j-libxkbfile-1.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yhq2hnld5ircbwzhqxz33irldr3c378f-libXcursor-1.2.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bqy4z26ig1qxaqndgjhwf1gbp2l1k1xa-nss-3.101.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/00iczfvr2r8vm16wyqhq7la58k6f0jqh-libssh2-1.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jzrn70lnkksaazqma76lj3il36673f31-openssl-3.4.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/avfy56kiwcc2gkwg6dwihs8rigy0v096-krb5-1.21.3' from 'https://cache.nixos.org'...
copying path '/nix/store/wxh1kan1q69cd1s6a3yvcxhp6b300k2d-gobject-introspection-1.82.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yf1n2pwsq5y2hi3k95l608r35h6isa93-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0856lcrg7vysfsjvgyzp8ccykqxy57x1-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7c5qb9zgcqgd1k4mqc2bpdj55j716cp9-libXi-1.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6g3f8cflds6fd3f3mqcg1xdz3msmjhlv-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hgnz968xf2bjbayidkl4fk77x5yvbdwz-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sbzn7p08xnd1pnx80j14ql7ghssjk30d-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7v9wb40nbi50gvz7w7vvc8l8g7p07npc-libXtst-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/j63vwq8lhj4rgix8an1bqnhlsis3qfma-pango-1.56.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3cg339h4v2hw2nl5n9hcr4124qzag3r6-curl-8.12.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c4mdr955x02k9g2w0yc9z9knli210c6w-python3-3.12.9-env' from 'https://cache.nixos.org'...
copying path '/nix/store/kp04is086jclhncl2b5dprlfn04mid8z-openssl-3.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dkvjr2vw6h1spm1i791zinivwsg27p3p-shared-mime-info-2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/sany11pwjyh3pa2kp01m7h66c9qxaiia-source' from 'https://cache.nixos.org'...
copying path '/nix/store/n4plkf97hvhyyddjb8szgl0qg8s3cysi-sqlite-3.48.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mlsj1yiiqwkshrncicgh1s6v4ykc9394-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/6zkicdhym019j3cz3rjg4m6qxqg4wyd4-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/15ajl1zmdf04bxdhpcysvxwkw3qlbnmx-krb5-1.21.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hhi9131ma5gjwyxvv1wqishydl6jrwdg-systemd-minimal-libs-257.2' from 'https://cache.nixos.org'...
copying path '/nix/store/5z2g6q302s3g611i0fq5219g4qriasiq-unbound-1.22.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ynp4mi31k05pzi4ka3j7yfkq2a8lqljn-tpm2-tss-4.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/xl5lfmb7654gkfrbfj1f0yzbzlhj1nh5-util-linux-minimal-2.40.4-login' from 'https://cache.nixos.org'...
copying path '/nix/store/r0r239s3irr132093y9775hhidhb9alk-util-linux-minimal-2.40.4-mount' from 'https://cache.nixos.org'...
copying path '/nix/store/bxy529wacswmq8qlz9gwdaigybbspdl5-util-linux-minimal-2.40.4-swap' from 'https://cache.nixos.org'...
copying path '/nix/store/y2x3wcbzpk74c357k5qkzv8pzz18jbs0-auto-patchelf-0-unstable-2024-08-14' from 'https://cache.nixos.org'...
copying path '/nix/store/86ic4w9njzblc9v9951p45zknbv9x8wy-wayland-1.23.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vza1klvvj9gh3k56h419jfsdy6536mgj-librsvg-2.59.2' from 'https://cache.nixos.org'...
copying path '/nix/store/s36av0j3mf9mjfm2lmcvbmy4nmjqiqi8-curl-8.12.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/6s4n9nrwrsycjb7mgpm61kgnibxdgzd9-pango-1.56.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/wg3bgiln1084qvv2bhz517wyb8xymz6x-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/418jyr3cpqh2awn7y6ksciydpmwfnd14-systemd-minimal-257.2' from 'https://cache.nixos.org'...
copying path '/nix/store/picy3xqh83a8a0l20f77ri9rdcpdnb58-xkeyboard-config-2.44' from 'https://cache.nixos.org'...
copying path '/nix/store/21rh7z4nfgx5fpxf7gsw4kfj8xicxzal-xz-5.6.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7pjr9w641d1zjavypajwzzbngj1qz7kj-gnutls-3.8.6' from 'https://cache.nixos.org'...
copying path '/nix/store/14z5i3hnlc4c22ikh8s13hr71aj2zg4y-libssh2-1.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1lmvb2sjzfpxk57bvh7ly21q9nk5m2l8-libfido2-1.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wsdj7480zkw38m05ib7hs0hiv6i0p1y2-libusb-1.0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/ihgxyy1ijvjv52gxj3g27lwcwmcj20s7-lvm2-2.03.30-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/zybr5ppzzqcr77ib9dkwdri5jj43jwx7-sqlite-3.48.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jzm3c9znmlbfi7is9yyxr5dw6lr4jymd-cairo-1.18.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9fd4gj693ab40408n7k36xbpig91i3r5-libsecret-0.21.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/brnpqcq8j05iil727v8bxivf4d9jaji3-libtiff-4.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i4lsq7llz17yv7yyaishh0sv53rks7kd-libxkbcommon-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xm116258zf6al9pa6rv9s3c9r1jqll91-curl-8.12.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rznmp2sm3n8a3xvr0vyf4111fw2dkwn8-pango-1.56.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/535nzil0ig2dbdd5nnj2lpxipqhcr9v1-nodejs-slim-22.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mvnysgbyg5w452hdchmcy6y6yyqr85n8-gdk-pixbuf-2.42.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r2j4xhlvcz47v9qd6l5w5gl9fxgz8chb-cryptsetup-2.7.5' from 'https://cache.nixos.org'...
building '/nix/store/kbd1cc2fgyy34iv06q36jdz1ycpcbwkd-VSCode_1.98.0_linux-x64.tar.gz.drv'...
copying path '/nix/store/zbafn6a281wy00lvrxfp9xiqvzpdbx4n-librsvg-2.59.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0xd28aks75aiqh2pbn0w4rnmmn1gd0jz-libmicrohttpd-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/0hwjxv6z4myq1s2ncj1kapbb8vzbj15p-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2' from 'https://cache.nixos.org'...
copying path '/nix/store/08hyil22326k6rzs5pazx2z7znzjhac4-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/g21v26i7zcbqc6yd9j8lb3n02fqgsz98-dbus-1.14.10' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.98.0/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   163  100   163    0     0   2008      0 --:--:-- --:--:-- --:--:--  2012
copying path '/nix/store/s9ygxv6khlvmr8wjkip7r8imp4xvdpsn-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zd7bm9brnlbsw10kdnpvpwgvylsg46r6-cups-2.4.11-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/vbikyfapszww843p2l4vkgw0hfd1q1sy-tinysparql-3.8.2' from 'https://cache.nixos.org'...
100  141M  100  141M    0     0   192M      0 --:--:-- --:--:-- --:--:--  192M
running post-build-hook '/home/runner/work/_temp/cachix-daemon-RLa0L3/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
copying path '/nix/store/7pbpcnv2q818fm711q4wjri04mqj3430-cups-2.4.11' from 'https://cache.nixos.org'...
copying path '/nix/store/qwj12rgsnrdh4dx0lw6fin51ifi8m0bk-fixup-yarn-lock' from 'https://cache.nixos.org'...
copying path '/nix/store/37h70f0i10p3phaz6smnmvfzs1ycz3zj-nodejs-install-executables' from 'https://cache.nixos.org'...
copying path '/nix/store/giljyc6c1vfmw9yx1bvvfvxdbjd074rz-yarn-1.22.22' from 'https://cache.nixos.org'...
copying path '/nix/store/g3sa64l6qmhm94m7mvccip0mrsphs3yx-at-spi2-core-2.54.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gs7301hjs3hadxva2hxq9fnxnprwzaq2-systemd-257.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pc7z9i30p4ymfv88hx32wzkkdrhz7ny5-yarn-install-hook' from 'https://cache.nixos.org'...
building '/nix/store/pg6540ff7r3lxf0miby3bii50pqh2431-yarn-config-hook.drv'...
copying path '/nix/store/5cx6fb7qi20g956spx650c2c3v32q8s7-at-spi2-core-2.54.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jq6famqj3w7x4m3p39hq9ym93vb6c93d-cups-2.4.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lfjyqlk2q4dk1idfq6lfdqijflx6khqs-gtk+3-3.24.48' from 'https://cache.nixos.org'...
running post-build-hook '/home/runner/work/_temp/cachix-daemon-RLa0L3/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
building '/nix/store/jv6cbjiy6x9j2yhdwh49qd3i7986zvn3-asar-3.2.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/7llk0h6jwxpqqgd2ixwy01lv1q4fijbc-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Executing yarnConfigHook
Validating consistency between /build/source/yarn.lock and /nix/store/q59gxp6hr1rsi3vjqxlxlyv50czs4zdj-offline/yarn.lock
yarn config v1.22.22
success Set "yarn-offline-mirror" to "/nix/store/q59gxp6hr1rsi3vjqxlxlyv50czs4zdj-offline".
Done in 0.05s.
copying path '/nix/store/52gy0i964y4za25r4i4b4p55i0y42asl-gtk+3-3.24.48-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d7i9i6x4z1v8pwcaag142n9bxqha3i8b-wrap-gapps-hook' from 'https://cache.nixos.org'...
yarn install v1.22.22
[1/4] Resolving packages...
[2/4] Fetching packages...
[3/4] Linking dependencies...
warning " > @continuous-auth/semantic-release-npm@3.0.0" has unmet peer dependency "semantic-release@>=19.0.0".
warning Workspaces can only be enabled in private projects.
[4/4] Rebuilding all packages...
warning Ignored scripts due to flag.
Done in 9.48s.
patching script interpreter paths in node_modules
node_modules/flat-cache/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/tsd/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/eslint/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/eslint/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/eslint/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/xvfb-maybe/src/xvfb-maybe.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/xvfb-maybe/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/flat/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/electron/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/opener/bin/opener-bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/electron-mocha/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/electron-mocha/node_modules/mocha/lib/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/electron-mocha/node_modules/mocha/bin/_mocha: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/electron-mocha/node_modules/mocha/bin/mocha: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/electron-mocha/bin/electron-mocha: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/standard/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/he/bin/he: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/normalize-package-data/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/pacote/lib/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/cross-spawn/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/cross-spawn/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/write/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/lib/utils/completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
node_modules/npm/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/opener/bin/opener-bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/pacote/lib/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/npm-packlist/bin/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/@npmcli/run-script/lib/node-gyp-bin/node-gyp: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
node_modules/npm/node_modules/@npmcli/arborist/bin/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/node-gyp/gyp/tools/emacs/run-unit-tests.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
node_modules/npm/node_modules/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
node_modules/npm/node_modules/node-gyp/node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/color-support/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/node_modules/qrcode-terminal/bin/qrcode-terminal.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/bin/node-gyp-bin/node-gyp: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
node_modules/npm/bin/npx-cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm/bin/npm: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
node_modules/npm/bin/npx: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
node_modules/npm/bin/npm-cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/@tsd/typescript/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/@tsd/typescript/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/npm-packlist/bin/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/@npmcli/run-script/lib/node-gyp-bin/node-gyp: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
node_modules/@npmcli/arborist/bin/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/mocha/lib/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/mocha/bin/mocha.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/mocha/bin/_mocha: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/eslint-plugin-node/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/@electron/get/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/node-gyp/gyp/tools/emacs/run-unit-tests.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
node_modules/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/color-support/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/rc/cli.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/qrcode-terminal/bin/qrcode-terminal.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/standard-engine/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
finished yarnConfigHook
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Executing yarnInstallHook
yarn pack v1.22.22
success Wrote tarball to "/build/tmp.59lnwnHpVJ/yarn-pack.tgz".
Done in 0.07s.
yarn install v1.22.22
[1/4] Resolving packages...
[2/4] Fetching packages...
[3/4] Linking dependencies...
warning " > @continuous-auth/semantic-release-npm@3.0.0" has unmet peer dependency "semantic-release@>=19.0.0".
warning Workspaces can only be enabled in private projects.
[4/4] Rebuilding all packages...
warning Ignored scripts due to flag.
Done in 1.35s.
Finished yarnInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/l0bmad3dxl273pihwlim6swaj6qxmcrs-asar-3.2.4
checking for references to /build/ in /nix/store/l0bmad3dxl273pihwlim6swaj6qxmcrs-asar-3.2.4...
patching script interpreter paths in /nix/store/l0bmad3dxl273pihwlim6swaj6qxmcrs-asar-3.2.4
stripping (with command strip and flags -S -p) in  /nix/store/l0bmad3dxl273pihwlim6swaj6qxmcrs-asar-3.2.4/lib /nix/store/l0bmad3dxl273pihwlim6swaj6qxmcrs-asar-3.2.4/bin
running post-build-hook '/home/runner/work/_temp/cachix-daemon-RLa0L3/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
building '/nix/store/mndfcqzh4br1k98bwp5hl1i2x1vv0i19-vscode-1.98.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/wws7vq6gnpx1lq5rax91wqc67chnl2hh-VSCode_1.98.0_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1741123754 of file "VSCode-linux-x64/resources/app/node_modules.asar"
Running phase: patchPhase
substituteStream() in derivation vscode-1.98.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'resources/app/node_modules/@vscode/sudo-prompt/index.js')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Copying '/nix/store/1hg53nvkd5pypp4vqfl7j5hyy81pwpxm-code.desktop/share/applications/code.desktop' into '/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/share/applications'
Copying '/nix/store/1jfpbrkl8p5hvnvxknb0a5i5rq4914mf-code-url-handler.desktop/share/applications/code-url-handler.desktop' into '/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/share/applications'
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
Wrapping program '/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/code
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/libffmpeg.so
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@vscode/deviceid/build/Release/windows.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/libGLESv2.so
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/libEGL.so
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/bin/code-tunnel
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/chrome-sandbox
shrinking /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/libvulkan.so.1
checking for references to /build/ in /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0...
patching script interpreter paths in /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/jschardet/scripts/run-workflow.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/jschardet/scripts/show-size-changes.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/bin
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/x7ki6g58knbzqrl7pavs0fchzfbgwixs-unzip-6.0/lib'),
          PosixPath('/nix/store/wg3bgiln1084qvv2bhz517wyb8xymz6x-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/y2x3wcbzpk74c357k5qkzv8pzz18jbs0-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/9jqpnb0lbkv0y5cqhafcx05wiqy1c4i4-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/l0bmad3dxl273pihwlim6swaj6qxmcrs-asar-3.2.4/lib'),
          PosixPath('/nix/store/hgm0j7jxy9cpnqmwfm2wcyqyj3kh2mga-copy-desktop-items-hook/lib'),
          PosixPath('/nix/store/d7i9i6x4z1v8pwcaag142n9bxqha3i8b-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/qi75cqx06d4d197pg8h2xfcn1lrj15cy-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/64c8xj2gm68gz2fiy6k51slha3pmxyph-die-hook/lib'),
          PosixPath('/nix/store/52gy0i964y4za25r4i4b4p55i0y42asl-gtk+3-3.24.48-dev/lib'),
          PosixPath('/nix/store/5cx6fb7qi20g956spx650c2c3v32q8s7-at-spi2-core-2.54.1-dev/lib'),
          PosixPath('/nix/store/s9ygxv6khlvmr8wjkip7r8imp4xvdpsn-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/9yq1c36gwp7g0al7lp6zhl8k9jfvc979-expat-2.6.4-dev/lib'),
          PosixPath('/nix/store/y6g2bmbgdk3c36fzwpzr8bd8cypx2cvj-expat-2.6.4/lib'),
          PosixPath('/nix/store/0hwjxv6z4myq1s2ncj1kapbb8vzbj15p-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/g21v26i7zcbqc6yd9j8lb3n02fqgsz98-dbus-1.14.10/lib'),
          PosixPath('/nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev/lib'),
          PosixPath('/nix/store/fidbdimfbqlhf93pmqdk50k0j9fgbafd-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib'),
          PosixPath('/nix/store/67617jsv3msi2kdhms1xl30vzdnaqfg1-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/yb4mmz2g10hvm0j0mzv2ns71f50kadwq-libffi-3.4.6/lib'),
          PosixPath('/nix/store/sn7508ryy1fsw7yfqyzjfsblma7226i3-gettext-0.22.5/lib'),
          PosixPath('/nix/store/5pbn6lx2cbrr1arlcb86y18hvand66l1-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/nlr4v7ydiwmsz9wzvf0x4ax77j89ri9x-glib-2.82.4-bin/lib'),
          PosixPath('/nix/store/w1nz8qqc1l0dk6af9s36zchba3hm04ry-glib-2.82.4/lib'),
          PosixPath('/nix/store/g3sa64l6qmhm94m7mvccip0mrsphs3yx-at-spi2-core-2.54.1/lib'),
          PosixPath('/nix/store/jzm3c9znmlbfi7is9yyxr5dw6lr4jymd-cairo-1.18.2-dev/lib'),
          PosixPath('/nix/store/jww3brzhq47m8an8f0q0xf99aa0gkd8b-fontconfig-2.16.0-dev/lib'),
          PosixPath('/nix/store/b09crwvrqdz6qynhjjz78db27vkzap5v-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/93zpc1qaq64v4b50qxxchd6sfqfg13c2-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/8n4p2v4kqy97qjfwg4hdrcjl9qjailqy-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/g7hygw4787q6fqsjrfaj11impms4bg52-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/h247qymmd9a6djjqm7gf5y868d8w1w8i-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/asz0h8na497lzq229rr0xwq2vy86dmw2-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/1w7jgpkaxv5plbwgmsccsn1sfax67qk0-brotli-1.1.0/lib'),
          PosixPath('/nix/store/xfsw9d5d1vi8891majlvd5nwix24w5m2-libpng-apng-1.6.46-dev/lib'),
          PosixPath('/nix/store/lji3yw95924cjhrb99xmsj2mazmq9ibc-libpng-apng-1.6.46/lib'),
          PosixPath('/nix/store/ic13kn15vx7wfp0cwizqxxi84ligi93j-freetype-2.13.3/lib'),
          PosixPath('/nix/store/5za5b47pbj9z03qym37c4m6lbh2zcgbp-fontconfig-2.16.0-bin/lib'),
          PosixPath('/nix/store/lqbd7m5hbvhyqs2vha2g60dxfy9mw19z-fontconfig-2.16.0-lib/lib'),
          PosixPath('/nix/store/c3yyq264dsw6s9q7mdj5748243dvjv7j-pixman-0.44.2/lib'),
          PosixPath('/nix/store/0xbkxc11gkm55zj4rmvaiici4v2zbm7c-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/bbka2a21hriaw5rr7fj8m8p63ayjn5rq-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/s3hxk68qh18karkngz0assv9c9738gbz-libXau-1.0.12-dev/lib'),
          PosixPath('/nix/store/ljc79jd05mj30nrvdj29gqpaqyzrby54-libXau-1.0.12/lib'),
          PosixPath('/nix/store/lf3xlba7qp1fjiw8n9bafx8jnlyviqj5-libXext-1.3.6/lib'),
          PosixPath('/nix/store/9zccrx2dbv1fh7nd17i6vzjvk8km84cx-libXrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/0dzc6lpnpyzxmr0ajxysqraclzkrnq7y-libX11-1.8.11-dev/lib'),
          PosixPath('/nix/store/sibgd1gglnjm3vzj9zwbd02i1zxg5air-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/nnq0lx0z6ncwsdmsn1prgh1d1m3hdp5i-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/3gbmgijyy53d1cm551zxhgaglkvvv44m-libX11-1.8.11/lib'),
          PosixPath('/nix/store/bkgn8q6wgdxcjzk75y8bzqpj3v179k9d-libXrender-0.9.12/lib'),
          PosixPath('/nix/store/84hyxhqj8ly2iwlzki5yil6nsz5w4ba3-cairo-1.18.2/lib'),
          PosixPath('/nix/store/q813dgfhl3apn8lhvjspplmgl65yd2pf-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/0qxqpg2wp7wf7m2p4mxqv8arwj71ixq2-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/mvnysgbyg5w452hdchmcy6y6yyqr85n8-gdk-pixbuf-2.42.12-dev/lib'),
          PosixPath('/nix/store/brnpqcq8j05iil727v8bxivf4d9jaji3-libtiff-4.7.0-dev/lib'),
          PosixPath('/nix/store/lsh3hw6n2gj392n9f1p41rf13xks8dvy-libdeflate-1.23/lib'),
          PosixPath('/nix/store/7iwxmy3057hx47wfb3vnk9s2xfk5z77l-libjpeg-turbo-3.0.4-dev/lib'),
          PosixPath('/nix/store/5qgw1w0izigi42hv2gh3q5ja38qc12mz-libjpeg-turbo-3.0.4-bin/lib'),
          PosixPath('/nix/store/svwdpkr5x0r8x93x1fzhqxzsb63d8157-libjpeg-turbo-3.0.4/lib'),
          PosixPath('/nix/store/499sw848rsz413147wrqsa8y739ivh04-libwebp-1.5.0/lib'),
          PosixPath('/nix/store/21rh7z4nfgx5fpxf7gsw4kfj8xicxzal-xz-5.6.4-dev/lib'),
          PosixPath('/nix/store/41y9rj41ni0j5x3diw5cv8f9nya2rj67-xz-5.6.4-bin/lib'),
          PosixPath('/nix/store/j3rkb3rqcss7gld04innkw8rxr29drpz-xz-5.6.4/lib'),
          PosixPath('/nix/store/jzcj1ik4c6nrj98khkmd36234c7gk86p-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/80ghgci4inc4676rdy4qn2vdswvxydxa-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/afrpj8g7i3hvvl1841apa6a7n3viv6pf-zstd-1.5.6/lib'),
          PosixPath('/nix/store/75zx072bnasr4jd7ldn2zsqryi5sr9wb-libtiff-4.7.0-bin/lib'),
          PosixPath('/nix/store/nl0f2s5fpm77g3008i7xj3wvpjyjpi77-libtiff-4.7.0/lib'),
          PosixPath('/nix/store/pwx85z3qpqcg1y1dsgnqv61w2mkk2xnw-gdk-pixbuf-2.42.12/lib'),
          PosixPath('/nix/store/f4ibz405hh39ln366g38hr96dvb85q84-gsettings-desktop-schemas-47.1/lib'),
          PosixPath('/nix/store/cypr5jldwldgxjprp62sk7n7hqk099iy-libICE-1.1.2-dev/lib'),
          PosixPath('/nix/store/y12mnfgyr15fp4zjx4j5yilbaxr1h7bl-libICE-1.1.2/lib'),
          PosixPath('/nix/store/dsqvrw207zish1gaai8clnj0d2mam8rc-libSM-1.2.5-dev/lib'),
          PosixPath('/nix/store/zngic6ia4sfd7mjnflcjpv2qa0nlryn3-libSM-1.2.5/lib'),
          PosixPath('/nix/store/yf1n2pwsq5y2hi3k95l608r35h6isa93-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/8gqg2fp7ldqazmgcd0cv73k63j3igzs7-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/b9n5316865nhjimn08wl7vj7r6kaazc2-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/1qdi1jwq5jivs7zqkccwwk24wbmiici6-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/yhq2hnld5ircbwzhqxz33irldr3c378f-libXcursor-1.2.3-dev/lib'),
          PosixPath('/nix/store/6xc6cxassd09k64fz0qdx1qmcl1nycwv-libXcursor-1.2.3/lib'),
          PosixPath('/nix/store/0856lcrg7vysfsjvgyzp8ccykqxy57x1-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/4nwh0wirk7iifiy699sfvcdr4383y88v-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/7c5qb9zgcqgd1k4mqc2bpdj55j716cp9-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/bmfsil78m487k4y59d9j27k484nqv5vm-libXi-1.8.2/lib'),
          PosixPath('/nix/store/sbzn7p08xnd1pnx80j14ql7ghssjk30d-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/vc71fdmh5aq6nhbli31d9bsaq8608a2q-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/rznmp2sm3n8a3xvr0vyf4111fw2dkwn8-pango-1.56.1-dev/lib'),
          PosixPath('/nix/store/nfshcmab8vv7cqrnb37i2lid67p03gj8-harfbuzz-10.2.0-dev/lib'),
          PosixPath('/nix/store/vhw35fwy0qfmyvih5qa1v0r2yzvfdvr8-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/631xgpgdbjr0ywj2fqvc0rxiari3hm0d-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/33pqwy7v52hkknizv779l8gly58rkb4h-harfbuzz-10.2.0/lib'),
          PosixPath('/nix/store/6g3f8cflds6fd3f3mqcg1xdz3msmjhlv-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/zz17s9qb8xmjkjqw71km98sdqbvxgc32-libXft-2.3.8/lib'),
          PosixPath('/nix/store/6s4n9nrwrsycjb7mgpm61kgnibxdgzd9-pango-1.56.1-bin/lib'),
          PosixPath('/nix/store/j63vwq8lhj4rgix8an1bqnhlsis3qfma-pango-1.56.1/lib'),
          PosixPath('/nix/store/6zkicdhym019j3cz3rjg4m6qxqg4wyd4-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/4yhzwb09jja7wfifhh0qv9d671gf0g8c-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/86ic4w9njzblc9v9951p45zknbv9x8wy-wayland-1.23.1-dev/lib'),
          PosixPath('/nix/store/isw40z674zdwaagwzlq0cf1hqb8s5xi4-wayland-1.23.1/lib'),
          PosixPath('/nix/store/c0n51xqn4jpr64535drr4w4bd0129p9k-wayland-protocols-1.40/lib'),
          PosixPath('/nix/store/hgnz968xf2bjbayidkl4fk77x5yvbdwz-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/pv8rsy7zhmb0l0vxf0pl2jwhg6iv8k8k-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/jq6famqj3w7x4m3p39hq9ym93vb6c93d-cups-2.4.11-dev/lib'),
          PosixPath('/nix/store/cx6dnq9nhkjdssfd5vjmhbc3k4nzv2dk-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/yr1w7yzbqqj30a7qnn1yhzn2a2jb6h7h-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/zd7bm9brnlbsw10kdnpvpwgvylsg46r6-cups-2.4.11-lib/lib'),
          PosixPath('/nix/store/7pbpcnv2q818fm711q4wjri04mqj3430-cups-2.4.11/lib'),
          PosixPath('/nix/store/lfjyqlk2q4dk1idfq6lfdqijflx6khqs-gtk+3-3.24.48/lib'),
          PosixPath('/nix/store/zbafn6a281wy00lvrxfp9xiqvzpdbx4n-librsvg-2.59.2-dev/lib'),
          PosixPath('/nix/store/vza1klvvj9gh3k56h419jfsdy6536mgj-librsvg-2.59.2/lib'),
          PosixPath('/nix/store/zsc85w8i8fd0sfqr7jiglmw106sxjx6b-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/fk7fh076bdczdy81cfibwc6fmqljvfgs-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/fjk8dwvzclmrwavmbmdj4p04v4dhw6bn-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/lali9nl2xq0g5m3dbrws2nw62wanxmxp-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/9fd4gj693ab40408n7k36xbpig91i3r5-libsecret-0.21.6-dev/lib'),
          PosixPath('/nix/store/3y1wyhzy2qxwd6s8lr8l4iip6kl5wyq7-libsecret-0.21.6/lib'),
          PosixPath('/nix/store/fb4w73ncvhsfqqbn6a1v79v4hsc2nwly-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/g6n4cbkqkd7z2fx35x5llaclq5rqh8c3-libxshmfence-1.3.3-dev/lib'),
          PosixPath('/nix/store/ry55w0lb3gj89zr0vfpmzcavwdpvqrzb-libxshmfence-1.3.3/lib'),
          PosixPath('/nix/store/9ksgm5mczyzjjngsyy0b23kjh9wyzr2s-alsa-lib-1.2.13-dev/lib'),
          PosixPath('/nix/store/aqyhcksdz3ng4v0dqvzrfzncq865gwfp-alsa-lib-1.2.13/lib'),
          PosixPath('/nix/store/5psqk8j1cackb01qqwg9r0wgqs9pwp93-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/896qm3s83q143zvm8q8lx4s9lmsypqb7-krb5-1.21.3/lib'),
          PosixPath('/nix/store/awdg2pi0zip6vdnmaww824d64vlhbcbw-mesa-libgbm-24.3.4/lib'),
          PosixPath('/nix/store/virr0vc8nywlni3biacaci63xnfl8y9g-libdrm-2.4.124-dev/lib'),
          PosixPath('/nix/store/brxjcnwrz1hk6n44zb7hncafp49l4385-libdrm-2.4.124-bin/lib'),
          PosixPath('/nix/store/pjcwx10jxnp31z2hamc2nqjbpcsb1l9w-libdrm-2.4.124/lib'),
          PosixPath('/nix/store/bqy4z26ig1qxaqndgjhwf1gbp2l1k1xa-nss-3.101.2-dev/lib'),
          PosixPath('/nix/store/p5hfadv74p9jpr5cxgxbd7vv555fh9rq-nspr-4.36-dev/lib'),
          PosixPath('/nix/store/dcc829wb9ynmkjjqgxvqnkc3llxbc9a0-nspr-4.36/lib'),
          PosixPath('/nix/store/rm5957834pg02hhz0g0vvn8iqc97qh3w-nss-3.101.2/lib'),
          PosixPath('/nix/store/gs7301hjs3hadxva2hxq9fnxnprwzaq2-systemd-257.2-dev/lib'),
          PosixPath('/nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2/lib'),
          PosixPath('/nix/store/v7civjjr2mzy8x0g16a3xswnc5a0a40j-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/7kl8wc3vwnx8ln938kbmmrgr9sl7fnsn-libxkbfile-1.1.3/lib'),
          PosixPath('/nix/store/x7ki6g58knbzqrl7pavs0fchzfbgwixs-unzip-6.0/lib'),
          PosixPath('/nix/store/wg3bgiln1084qvv2bhz517wyb8xymz6x-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/y2x3wcbzpk74c357k5qkzv8pzz18jbs0-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/9jqpnb0lbkv0y5cqhafcx05wiqy1c4i4-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/l0bmad3dxl273pihwlim6swaj6qxmcrs-asar-3.2.4/lib'),
          PosixPath('/nix/store/hgm0j7jxy9cpnqmwfm2wcyqyj3kh2mga-copy-desktop-items-hook/lib'),
          PosixPath('/nix/store/d7i9i6x4z1v8pwcaag142n9bxqha3i8b-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/qi75cqx06d4d197pg8h2xfcn1lrj15cy-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/64c8xj2gm68gz2fiy6k51slha3pmxyph-die-hook/lib'),
          PosixPath('/nix/store/52gy0i964y4za25r4i4b4p55i0y42asl-gtk+3-3.24.48-dev/lib'),
          PosixPath('/nix/store/5cx6fb7qi20g956spx650c2c3v32q8s7-at-spi2-core-2.54.1-dev/lib'),
          PosixPath('/nix/store/s9ygxv6khlvmr8wjkip7r8imp4xvdpsn-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/9yq1c36gwp7g0al7lp6zhl8k9jfvc979-expat-2.6.4-dev/lib'),
          PosixPath('/nix/store/y6g2bmbgdk3c36fzwpzr8bd8cypx2cvj-expat-2.6.4/lib'),
          PosixPath('/nix/store/0hwjxv6z4myq1s2ncj1kapbb8vzbj15p-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/g21v26i7zcbqc6yd9j8lb3n02fqgsz98-dbus-1.14.10/lib'),
          PosixPath('/nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev/lib'),
          PosixPath('/nix/store/fidbdimfbqlhf93pmqdk50k0j9fgbafd-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib'),
          PosixPath('/nix/store/67617jsv3msi2kdhms1xl30vzdnaqfg1-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/yb4mmz2g10hvm0j0mzv2ns71f50kadwq-libffi-3.4.6/lib'),
          PosixPath('/nix/store/sn7508ryy1fsw7yfqyzjfsblma7226i3-gettext-0.22.5/lib'),
          PosixPath('/nix/store/5pbn6lx2cbrr1arlcb86y18hvand66l1-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/nlr4v7ydiwmsz9wzvf0x4ax77j89ri9x-glib-2.82.4-bin/lib'),
          PosixPath('/nix/store/w1nz8qqc1l0dk6af9s36zchba3hm04ry-glib-2.82.4/lib'),
          PosixPath('/nix/store/g3sa64l6qmhm94m7mvccip0mrsphs3yx-at-spi2-core-2.54.1/lib'),
          PosixPath('/nix/store/jzm3c9znmlbfi7is9yyxr5dw6lr4jymd-cairo-1.18.2-dev/lib'),
          PosixPath('/nix/store/jww3brzhq47m8an8f0q0xf99aa0gkd8b-fontconfig-2.16.0-dev/lib'),
          PosixPath('/nix/store/b09crwvrqdz6qynhjjz78db27vkzap5v-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/93zpc1qaq64v4b50qxxchd6sfqfg13c2-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/8n4p2v4kqy97qjfwg4hdrcjl9qjailqy-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/g7hygw4787q6fqsjrfaj11impms4bg52-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/h247qymmd9a6djjqm7gf5y868d8w1w8i-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/asz0h8na497lzq229rr0xwq2vy86dmw2-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/1w7jgpkaxv5plbwgmsccsn1sfax67qk0-brotli-1.1.0/lib'),
          PosixPath('/nix/store/xfsw9d5d1vi8891majlvd5nwix24w5m2-libpng-apng-1.6.46-dev/lib'),
          PosixPath('/nix/store/lji3yw95924cjhrb99xmsj2mazmq9ibc-libpng-apng-1.6.46/lib'),
          PosixPath('/nix/store/ic13kn15vx7wfp0cwizqxxi84ligi93j-freetype-2.13.3/lib'),
          PosixPath('/nix/store/5za5b47pbj9z03qym37c4m6lbh2zcgbp-fontconfig-2.16.0-bin/lib'),
          PosixPath('/nix/store/lqbd7m5hbvhyqs2vha2g60dxfy9mw19z-fontconfig-2.16.0-lib/lib'),
          PosixPath('/nix/store/c3yyq264dsw6s9q7mdj5748243dvjv7j-pixman-0.44.2/lib'),
          PosixPath('/nix/store/0xbkxc11gkm55zj4rmvaiici4v2zbm7c-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/bbka2a21hriaw5rr7fj8m8p63ayjn5rq-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/s3hxk68qh18karkngz0assv9c9738gbz-libXau-1.0.12-dev/lib'),
          PosixPath('/nix/store/ljc79jd05mj30nrvdj29gqpaqyzrby54-libXau-1.0.12/lib'),
          PosixPath('/nix/store/lf3xlba7qp1fjiw8n9bafx8jnlyviqj5-libXext-1.3.6/lib'),
          PosixPath('/nix/store/9zccrx2dbv1fh7nd17i6vzjvk8km84cx-libXrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/0dzc6lpnpyzxmr0ajxysqraclzkrnq7y-libX11-1.8.11-dev/lib'),
          PosixPath('/nix/store/sibgd1gglnjm3vzj9zwbd02i1zxg5air-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/nnq0lx0z6ncwsdmsn1prgh1d1m3hdp5i-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/3gbmgijyy53d1cm551zxhgaglkvvv44m-libX11-1.8.11/lib'),
          PosixPath('/nix/store/bkgn8q6wgdxcjzk75y8bzqpj3v179k9d-libXrender-0.9.12/lib'),
          PosixPath('/nix/store/84hyxhqj8ly2iwlzki5yil6nsz5w4ba3-cairo-1.18.2/lib'),
          PosixPath('/nix/store/q813dgfhl3apn8lhvjspplmgl65yd2pf-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/0qxqpg2wp7wf7m2p4mxqv8arwj71ixq2-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/mvnysgbyg5w452hdchmcy6y6yyqr85n8-gdk-pixbuf-2.42.12-dev/lib'),
          PosixPath('/nix/store/brnpqcq8j05iil727v8bxivf4d9jaji3-libtiff-4.7.0-dev/lib'),
          PosixPath('/nix/store/lsh3hw6n2gj392n9f1p41rf13xks8dvy-libdeflate-1.23/lib'),
          PosixPath('/nix/store/7iwxmy3057hx47wfb3vnk9s2xfk5z77l-libjpeg-turbo-3.0.4-dev/lib'),
          PosixPath('/nix/store/5qgw1w0izigi42hv2gh3q5ja38qc12mz-libjpeg-turbo-3.0.4-bin/lib'),
          PosixPath('/nix/store/svwdpkr5x0r8x93x1fzhqxzsb63d8157-libjpeg-turbo-3.0.4/lib'),
          PosixPath('/nix/store/499sw848rsz413147wrqsa8y739ivh04-libwebp-1.5.0/lib'),
          PosixPath('/nix/store/21rh7z4nfgx5fpxf7gsw4kfj8xicxzal-xz-5.6.4-dev/lib'),
          PosixPath('/nix/store/41y9rj41ni0j5x3diw5cv8f9nya2rj67-xz-5.6.4-bin/lib'),
          PosixPath('/nix/store/j3rkb3rqcss7gld04innkw8rxr29drpz-xz-5.6.4/lib'),
          PosixPath('/nix/store/jzcj1ik4c6nrj98khkmd36234c7gk86p-zstd-1.5.6-dev/lib'),
          PosixPath('/nix/store/80ghgci4inc4676rdy4qn2vdswvxydxa-zstd-1.5.6-bin/lib'),
          PosixPath('/nix/store/afrpj8g7i3hvvl1841apa6a7n3viv6pf-zstd-1.5.6/lib'),
          PosixPath('/nix/store/75zx072bnasr4jd7ldn2zsqryi5sr9wb-libtiff-4.7.0-bin/lib'),
          PosixPath('/nix/store/nl0f2s5fpm77g3008i7xj3wvpjyjpi77-libtiff-4.7.0/lib'),
          PosixPath('/nix/store/pwx85z3qpqcg1y1dsgnqv61w2mkk2xnw-gdk-pixbuf-2.42.12/lib'),
          PosixPath('/nix/store/f4ibz405hh39ln366g38hr96dvb85q84-gsettings-desktop-schemas-47.1/lib'),
          PosixPath('/nix/store/cypr5jldwldgxjprp62sk7n7hqk099iy-libICE-1.1.2-dev/lib'),
          PosixPath('/nix/store/y12mnfgyr15fp4zjx4j5yilbaxr1h7bl-libICE-1.1.2/lib'),
          PosixPath('/nix/store/dsqvrw207zish1gaai8clnj0d2mam8rc-libSM-1.2.5-dev/lib'),
          PosixPath('/nix/store/zngic6ia4sfd7mjnflcjpv2qa0nlryn3-libSM-1.2.5/lib'),
          PosixPath('/nix/store/yf1n2pwsq5y2hi3k95l608r35h6isa93-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/8gqg2fp7ldqazmgcd0cv73k63j3igzs7-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/b9n5316865nhjimn08wl7vj7r6kaazc2-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/1qdi1jwq5jivs7zqkccwwk24wbmiici6-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/yhq2hnld5ircbwzhqxz33irldr3c378f-libXcursor-1.2.3-dev/lib'),
          PosixPath('/nix/store/6xc6cxassd09k64fz0qdx1qmcl1nycwv-libXcursor-1.2.3/lib'),
          PosixPath('/nix/store/0856lcrg7vysfsjvgyzp8ccykqxy57x1-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/4nwh0wirk7iifiy699sfvcdr4383y88v-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/7c5qb9zgcqgd1k4mqc2bpdj55j716cp9-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/bmfsil78m487k4y59d9j27k484nqv5vm-libXi-1.8.2/lib'),
          PosixPath('/nix/store/sbzn7p08xnd1pnx80j14ql7ghssjk30d-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/vc71fdmh5aq6nhbli31d9bsaq8608a2q-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/rznmp2sm3n8a3xvr0vyf4111fw2dkwn8-pango-1.56.1-dev/lib'),
          PosixPath('/nix/store/nfshcmab8vv7cqrnb37i2lid67p03gj8-harfbuzz-10.2.0-dev/lib'),
          PosixPath('/nix/store/vhw35fwy0qfmyvih5qa1v0r2yzvfdvr8-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/631xgpgdbjr0ywj2fqvc0rxiari3hm0d-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/33pqwy7v52hkknizv779l8gly58rkb4h-harfbuzz-10.2.0/lib'),
          PosixPath('/nix/store/6g3f8cflds6fd3f3mqcg1xdz3msmjhlv-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/zz17s9qb8xmjkjqw71km98sdqbvxgc32-libXft-2.3.8/lib'),
          PosixPath('/nix/store/6s4n9nrwrsycjb7mgpm61kgnibxdgzd9-pango-1.56.1-bin/lib'),
          PosixPath('/nix/store/j63vwq8lhj4rgix8an1bqnhlsis3qfma-pango-1.56.1/lib'),
          PosixPath('/nix/store/6zkicdhym019j3cz3rjg4m6qxqg4wyd4-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/4yhzwb09jja7wfifhh0qv9d671gf0g8c-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/86ic4w9njzblc9v9951p45zknbv9x8wy-wayland-1.23.1-dev/lib'),
          PosixPath('/nix/store/isw40z674zdwaagwzlq0cf1hqb8s5xi4-wayland-1.23.1/lib'),
          PosixPath('/nix/store/c0n51xqn4jpr64535drr4w4bd0129p9k-wayland-protocols-1.40/lib'),
          PosixPath('/nix/store/hgnz968xf2bjbayidkl4fk77x5yvbdwz-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/pv8rsy7zhmb0l0vxf0pl2jwhg6iv8k8k-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/jq6famqj3w7x4m3p39hq9ym93vb6c93d-cups-2.4.11-dev/lib'),
          PosixPath('/nix/store/cx6dnq9nhkjdssfd5vjmhbc3k4nzv2dk-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/yr1w7yzbqqj30a7qnn1yhzn2a2jb6h7h-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/zd7bm9brnlbsw10kdnpvpwgvylsg46r6-cups-2.4.11-lib/lib'),
          PosixPath('/nix/store/7pbpcnv2q818fm711q4wjri04mqj3430-cups-2.4.11/lib'),
          PosixPath('/nix/store/lfjyqlk2q4dk1idfq6lfdqijflx6khqs-gtk+3-3.24.48/lib'),
          PosixPath('/nix/store/zbafn6a281wy00lvrxfp9xiqvzpdbx4n-librsvg-2.59.2-dev/lib'),
          PosixPath('/nix/store/vza1klvvj9gh3k56h419jfsdy6536mgj-librsvg-2.59.2/lib'),
          PosixPath('/nix/store/zsc85w8i8fd0sfqr7jiglmw106sxjx6b-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/fk7fh076bdczdy81cfibwc6fmqljvfgs-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/fjk8dwvzclmrwavmbmdj4p04v4dhw6bn-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/lali9nl2xq0g5m3dbrws2nw62wanxmxp-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/9fd4gj693ab40408n7k36xbpig91i3r5-libsecret-0.21.6-dev/lib'),
          PosixPath('/nix/store/3y1wyhzy2qxwd6s8lr8l4iip6kl5wyq7-libsecret-0.21.6/lib'),
          PosixPath('/nix/store/fb4w73ncvhsfqqbn6a1v79v4hsc2nwly-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/g6n4cbkqkd7z2fx35x5llaclq5rqh8c3-libxshmfence-1.3.3-dev/lib'),
          PosixPath('/nix/store/ry55w0lb3gj89zr0vfpmzcavwdpvqrzb-libxshmfence-1.3.3/lib'),
          PosixPath('/nix/store/9ksgm5mczyzjjngsyy0b23kjh9wyzr2s-alsa-lib-1.2.13-dev/lib'),
          PosixPath('/nix/store/aqyhcksdz3ng4v0dqvzrfzncq865gwfp-alsa-lib-1.2.13/lib'),
          PosixPath('/nix/store/5psqk8j1cackb01qqwg9r0wgqs9pwp93-krb5-1.21.3-dev/lib'),
          PosixPath('/nix/store/wf5nbjqn7m899zbpv38vbpyc5jk773qa-krb5-1.21.3-lib/lib'),
          PosixPath('/nix/store/896qm3s83q143zvm8q8lx4s9lmsypqb7-krb5-1.21.3/lib'),
          PosixPath('/nix/store/awdg2pi0zip6vdnmaww824d64vlhbcbw-mesa-libgbm-24.3.4/lib'),
          PosixPath('/nix/store/virr0vc8nywlni3biacaci63xnfl8y9g-libdrm-2.4.124-dev/lib'),
          PosixPath('/nix/store/brxjcnwrz1hk6n44zb7hncafp49l4385-libdrm-2.4.124-bin/lib'),
          PosixPath('/nix/store/pjcwx10jxnp31z2hamc2nqjbpcsb1l9w-libdrm-2.4.124/lib'),
          PosixPath('/nix/store/bqy4z26ig1qxaqndgjhwf1gbp2l1k1xa-nss-3.101.2-dev/lib'),
          PosixPath('/nix/store/p5hfadv74p9jpr5cxgxbd7vv555fh9rq-nspr-4.36-dev/lib'),
          PosixPath('/nix/store/dcc829wb9ynmkjjqgxvqnkc3llxbc9a0-nspr-4.36/lib'),
          PosixPath('/nix/store/rm5957834pg02hhz0g0vvn8iqc97qh3w-nss-3.101.2/lib'),
          PosixPath('/nix/store/gs7301hjs3hadxva2hxq9fnxnprwzaq2-systemd-257.2-dev/lib'),
          PosixPath('/nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2/lib'),
          PosixPath('/nix/store/v7civjjr2mzy8x0g16a3xswnc5a0a40j-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/7kl8wc3vwnx8ln938kbmmrgr9sl7fnsn-libxkbfile-1.1.3/lib')],
 'paths': [PosixPath('/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2/lib'),
                          PosixPath('/nix/store/lqbd7m5hbvhyqs2vha2g60dxfy9mw19z-fontconfig-2.16.0-lib/lib'),
                          PosixPath('/nix/store/c68317qr5yqchrqhb4n61a95zswlb4qy-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/isw40z674zdwaagwzlq0cf1hqb8s5xi4-wayland-1.23.1/lib'),
                          PosixPath('/nix/store/3y1wyhzy2qxwd6s8lr8l4iip6kl5wyq7-libsecret-0.21.6/lib')]}
setting interpreter of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2/lib:/nix/store/lqbd7m5hbvhyqs2vha2g60dxfy9mw19z-fontconfig-2.16.0-lib/lib:/nix/store/c68317qr5yqchrqhb4n61a95zswlb4qy-libdbusmenu-glib-16.04.0/lib:/nix/store/isw40z674zdwaagwzlq0cf1hqb8s5xi4-wayland-1.23.1/lib:/nix/store/3y1wyhzy2qxwd6s8lr8l4iip6kl5wyq7-libsecret-0.21.6/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/code
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/code
    libffmpeg.so -> found: /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode
    libglib-2.0.so.0 -> found: /nix/store/w1nz8qqc1l0dk6af9s36zchba3hm04ry-glib-2.82.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/w1nz8qqc1l0dk6af9s36zchba3hm04ry-glib-2.82.4/lib
    libgio-2.0.so.0 -> found: /nix/store/w1nz8qqc1l0dk6af9s36zchba3hm04ry-glib-2.82.4/lib
    libnss3.so -> found: /nix/store/rm5957834pg02hhz0g0vvn8iqc97qh3w-nss-3.101.2/lib
    libnssutil3.so -> found: /nix/store/rm5957834pg02hhz0g0vvn8iqc97qh3w-nss-3.101.2/lib
    libsmime3.so -> found: /nix/store/rm5957834pg02hhz0g0vvn8iqc97qh3w-nss-3.101.2/lib
    libnspr4.so -> found: /nix/store/dcc829wb9ynmkjjqgxvqnkc3llxbc9a0-nspr-4.36/lib
    libdbus-1.so.3 -> found: /nix/store/0hwjxv6z4myq1s2ncj1kapbb8vzbj15p-dbus-1.14.10-lib/lib
    libatk-1.0.so.0 -> found: /nix/store/g3sa64l6qmhm94m7mvccip0mrsphs3yx-at-spi2-core-2.54.1/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/g3sa64l6qmhm94m7mvccip0mrsphs3yx-at-spi2-core-2.54.1/lib
    libgtk-3.so.0 -> found: /nix/store/lfjyqlk2q4dk1idfq6lfdqijflx6khqs-gtk+3-3.24.48/lib
    libpango-1.0.so.0 -> found: /nix/store/j63vwq8lhj4rgix8an1bqnhlsis3qfma-pango-1.56.1/lib
    libcairo.so.2 -> found: /nix/store/84hyxhqj8ly2iwlzki5yil6nsz5w4ba3-cairo-1.18.2/lib
    libX11.so.6 -> found: /nix/store/3gbmgijyy53d1cm551zxhgaglkvvv44m-libX11-1.8.11/lib
    libXcomposite.so.1 -> found: /nix/store/1qdi1jwq5jivs7zqkccwwk24wbmiici6-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/4nwh0wirk7iifiy699sfvcdr4383y88v-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/lf3xlba7qp1fjiw8n9bafx8jnlyviqj5-libXext-1.3.6/lib
    libXfixes.so.3 -> found: /nix/store/b9n5316865nhjimn08wl7vj7r6kaazc2-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/vc71fdmh5aq6nhbli31d9bsaq8608a2q-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/awdg2pi0zip6vdnmaww824d64vlhbcbw-mesa-libgbm-24.3.4/lib
    libexpat.so.1 -> found: /nix/store/y6g2bmbgdk3c36fzwpzr8bd8cypx2cvj-expat-2.6.4/lib
    libxcb.so.1 -> found: /nix/store/nnq0lx0z6ncwsdmsn1prgh1d1m3hdp5i-libxcb-1.17.0/lib
    libxkbcommon.so.0 -> found: /nix/store/i4lsq7llz17yv7yyaishh0sv53rks7kd-libxkbcommon-1.7.0/lib
    libudev.so.1 -> found: /nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2/lib
    libasound.so.2 -> found: /nix/store/aqyhcksdz3ng4v0dqvzrfzncq865gwfp-alsa-lib-1.2.13/lib
    libatspi.so.0 -> found: /nix/store/g3sa64l6qmhm94m7mvccip0mrsphs3yx-at-spi2-core-2.54.1/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2/lib:/nix/store/lqbd7m5hbvhyqs2vha2g60dxfy9mw19z-fontconfig-2.16.0-lib/lib:/nix/store/c68317qr5yqchrqhb4n61a95zswlb4qy-libdbusmenu-glib-16.04.0/lib:/nix/store/isw40z674zdwaagwzlq0cf1hqb8s5xi4-wayland-1.23.1/lib:/nix/store/3y1wyhzy2qxwd6s8lr8l4iip6kl5wyq7-libsecret-0.21.6/lib:/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode:/nix/store/w1nz8qqc1l0dk6af9s36zchba3hm04ry-glib-2.82.4/lib:/nix/store/rm5957834pg02hhz0g0vvn8iqc97qh3w-nss-3.101.2/lib:/nix/store/dcc829wb9ynmkjjqgxvqnkc3llxbc9a0-nspr-4.36/lib:/nix/store/0hwjxv6z4myq1s2ncj1kapbb8vzbj15p-dbus-1.14.10-lib/lib:/nix/store/g3sa64l6qmhm94m7mvccip0mrsphs3yx-at-spi2-core-2.54.1/lib:/nix/store/lfjyqlk2q4dk1idfq6lfdqijflx6khqs-gtk+3-3.24.48/lib:/nix/store/j63vwq8lhj4rgix8an1bqnhlsis3qfma-pango-1.56.1/lib:/nix/store/84hyxhqj8ly2iwlzki5yil6nsz5w4ba3-cairo-1.18.2/lib:/nix/store/3gbmgijyy53d1cm551zxhgaglkvvv44m-libX11-1.8.11/lib:/nix/store/1qdi1jwq5jivs7zqkccwwk24wbmiici6-libXcomposite-0.4.6/lib:/nix/store/4nwh0wirk7iifiy699sfvcdr4383y88v-libXdamage-1.1.6/lib:/nix/store/lf3xlba7qp1fjiw8n9bafx8jnlyviqj5-libXext-1.3.6/lib:/nix/store/b9n5316865nhjimn08wl7vj7r6kaazc2-libXfixes-6.0.1/lib:/nix/store/vc71fdmh5aq6nhbli31d9bsaq8608a2q-libXrandr-1.5.4/lib:/nix/store/awdg2pi0zip6vdnmaww824d64vlhbcbw-mesa-libgbm-24.3.4/lib:/nix/store/y6g2bmbgdk3c36fzwpzr8bd8cypx2cvj-expat-2.6.4/lib:/nix/store/nnq0lx0z6ncwsdmsn1prgh1d1m3hdp5i-libxcb-1.17.0/lib:/nix/store/i4lsq7llz17yv7yyaishh0sv53rks7kd-libxkbcommon-1.7.0/lib:/nix/store/aqyhcksdz3ng4v0dqvzrfzncq865gwfp-alsa-lib-1.2.13/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/3gbmgijyy53d1cm551zxhgaglkvvv44m-libX11-1.8.11/lib
    libXext.so.6 -> found: /nix/store/lf3xlba7qp1fjiw8n9bafx8jnlyviqj5-libXext-1.3.6/lib
    libxcb.so.1 -> found: /nix/store/nnq0lx0z6ncwsdmsn1prgh1d1m3hdp5i-libxcb-1.17.0/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/3gbmgijyy53d1cm551zxhgaglkvvv44m-libX11-1.8.11/lib:/nix/store/lf3xlba7qp1fjiw8n9bafx8jnlyviqj5-libXext-1.3.6/lib:/nix/store/nnq0lx0z6ncwsdmsn1prgh1d1m3hdp5i-libxcb-1.17.0/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2/lib:/nix/store/lqbd7m5hbvhyqs2vha2g60dxfy9mw19z-fontconfig-2.16.0-lib/lib:/nix/store/c68317qr5yqchrqhb4n61a95zswlb4qy-libdbusmenu-glib-16.04.0/lib:/nix/store/isw40z674zdwaagwzlq0cf1hqb8s5xi4-wayland-1.23.1/lib:/nix/store/3y1wyhzy2qxwd6s8lr8l4iip6kl5wyq7-libsecret-0.21.6/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/bin/code-tunnel
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2/lib:/nix/store/lqbd7m5hbvhyqs2vha2g60dxfy9mw19z-fontconfig-2.16.0-lib/lib:/nix/store/c68317qr5yqchrqhb4n61a95zswlb4qy-libdbusmenu-glib-16.04.0/lib:/nix/store/isw40z674zdwaagwzlq0cf1hqb8s5xi4-wayland-1.23.1/lib:/nix/store/3y1wyhzy2qxwd6s8lr8l4iip6kl5wyq7-libsecret-0.21.6/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting interpreter of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib/../lib64
setting RPATH to: /nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2/lib:/nix/store/lqbd7m5hbvhyqs2vha2g60dxfy9mw19z-fontconfig-2.16.0-lib/lib:/nix/store/c68317qr5yqchrqhb4n61a95zswlb4qy-libdbusmenu-glib-16.04.0/lib:/nix/store/isw40z674zdwaagwzlq0cf1hqb8s5xi4-wayland-1.23.1/lib:/nix/store/3y1wyhzy2qxwd6s8lr8l4iip6kl5wyq7-libsecret-0.21.6/lib:/nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib/../lib64
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@vscode/deviceid/build/Release/windows.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/3gbmgijyy53d1cm551zxhgaglkvvv44m-libX11-1.8.11/lib
    libxkbfile.so.1 -> found: /nix/store/7kl8wc3vwnx8ln938kbmmrgr9sl7fnsn-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/3gbmgijyy53d1cm551zxhgaglkvvv44m-libX11-1.8.11/lib:/nix/store/7kl8wc3vwnx8ln938kbmmrgr9sl7fnsn-libxkbfile-1.1.3/lib:/nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
searching for dependencies of /nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/h03dvda05kajz6ja7zx9lxgwzn3l0wcb-gcc-14-20241116-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
running post-build-hook '/home/runner/work/_temp/cachix-daemon-RLa0L3/post-build-hook.sh'...
post-build-hook: warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
/nix/store/sbqm74qh1xnpby27py13cy7ljmh0f8c1-vscode-1.98.0
```
