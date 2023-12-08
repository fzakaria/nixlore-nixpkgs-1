From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.84.2 -> 1.85.0
Date: Fri, 08 Dec 2023 00:26:37 +0000
Message-ID: <272799.c1846312011@nixpkgs.nixlore.dev>
In-Reply-To: <272799@nixpkgs.nixlore.dev>
References: <272799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272799#issuecomment-1846312011
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/asmaih3dlxfbax0d35ir5zpxkf1nwmky-VSCode_1.85.0_linux-x64.tar.gz.drv
  /nix/store/p71snxx869wcbll4z9ylzfi7lcph3wzd-code-url-handler.desktop.drv
  /nix/store/pf4lngsmc1gy1vdxbsl9wimzfbslfi25-code.desktop.drv
  /nix/store/c9wa04qbqx2vff8m9xf7hd2pddk3idbf-vscode-1.85.0.drv
these 210 paths will be fetched (97.32 MiB download, 551.41 MiB unpacked):
  /nix/store/4gassvc0bjajf1kzjrllp599z6acx2zn-alsa-lib-1.2.9
  /nix/store/9r6rcvcvbpajmacpxs749gcixchaz3mb-alsa-lib-1.2.9-dev
  /nix/store/h9c4254vhmk11wsz6cyr2czxhgxyng5h-alsa-topology-conf-1.2.5.1
  /nix/store/c0pz2vpiaidi2xkp5vjpg2f6cnl5l62p-alsa-ucm-conf-1.2.10
  /nix/store/j97rlsr33l98y0n2124ynb14nrgh575m-at-spi2-core-2.50.0
  /nix/store/m8lgxa0vxzg4ma8b1h5nalsz93cd89a5-at-spi2-core-2.50.0-dev
  /nix/store/h0icj8s2a2pr2rq332i2s14lmjrncf7l-audit-3.1.2
  /nix/store/6g2wjd92vbs0qq55k6blkrnhbah3qz8w-auto-patchelf-hook
  /nix/store/rwacip6csy94zpilarj4dy5yb419hbzq-avahi-0.8
  /nix/store/v3p0rlln4cv1hkp506jsn3f1jg3p52n7-binutils-wrapper-2.40
  /nix/store/xkdlrvnwfdjvr1l1k718gr9knfs1s5dz-bzip2-1.0.8-dev
  /nix/store/b6b71vq4ahf6habxzk8ajkizq0f3hiln-cairo-1.18.0
  /nix/store/qm4w9jdpw01p9sim0lin2lfhnqlnhx6a-cairo-1.18.0-dev
  /nix/store/v5plgdq0csp1hdgx9qralyihwvjiippq-cryptsetup-2.6.1
  /nix/store/0wrkbqdwb0zdlcvl7ayg17426w11lvj2-cups-2.4.7
  /nix/store/dpipkxaaax2326qxzc9y6x89imb87nrz-cups-2.4.7-dev
  /nix/store/jdxpwcaa34ab95i6qnxvp2jsn0szg8ac-cups-2.4.7-lib
  /nix/store/avi8g7r3qc5s5inyv636i9z6mlwxajrm-curl-8.4.0
  /nix/store/r6g5jcjw7p4wrnnw15gcipsa1q9r95ll-curl-8.4.0-bin
  /nix/store/p2vp1196x78vhwsa9rzghrsqv2xsg3ly-curl-8.4.0-dev
  /nix/store/mpaxv71phawafcym73ysknl4m2mjgd1r-curl-8.4.0-man
  /nix/store/m4ikf53wndjg3dcwsnvicagn16kal1fy-db-4.8.30
  /nix/store/m9bp68sxl8pi3gxhplfg8cgmld9c2lc0-dbus-1.14.10
  /nix/store/1rlpin7rda1rjk257l5bs44g2i8q4mlq-dbus-1.14.10-dev
  /nix/store/091k3fjpqfiwpm8pyqlficq87jk2iwqj-dbus-1.14.10-lib
  /nix/store/bhynrw9xbvgwhs0xc61wm7c5iwhbph4j-dconf-0.40.0-lib
  /nix/store/h1ywfapvs6jhz2zsq9yy6cyc9mky55ch-dejavu-fonts-minimal-2.37
  /nix/store/pns1dcrgk68d497x0b8yzabb64yivpmd-desktop-file-utils-0.26
  /nix/store/6i92ym8sskws8gxnq24y0m58dxrg1i74-die-hook
  /nix/store/cx5hr3lcvplalqfqhawp4ishrn7ischx-dns-root-data-2019-01-11
  /nix/store/ppqrfzjl256vihnvzzhsc2lmz3jfa2nk-electron-asar-3.2.4
  /nix/store/3f2sdbc2lsapj5i0qvdd31d0chycc2ya-elfutils-0.190
  /nix/store/zkmj8vhwkizsxjx0r8n4wwgway4kzw7x-expand-response-params
  /nix/store/ggl2as1zmbpahqypfvzg5xdafmmnf86a-expat-2.5.0-dev
  /nix/store/khwbzx494a72myxkf0f1k9fvhg0cfmnj-fontconfig-2.14.2
  /nix/store/iz4i4zj4bz7p71zs8lqcwi5v090xsdc2-fontconfig-2.14.2-bin
  /nix/store/c1c01acym5xczc8jl14rspp862vbv3mz-fontconfig-2.14.2-dev
  /nix/store/lyqbl6rrnzkzza2rx7jkmq5jffyf1w90-fontconfig-2.14.2-lib
  /nix/store/zsrrg9qbwkb121gk62irzp590g5jib3j-freetype-2.13.2
  /nix/store/4q1b6baa364dx88s3h5dz4np2a0zsnrl-freetype-2.13.2-dev
  /nix/store/51hks3w250wwfq5y9j80nf6lw6zxkr8a-fribidi-1.0.13
  /nix/store/66whjz9vvda7fi3v179mfxrcrhc46xlx-fribidi-1.0.13-dev
  /nix/store/97iq7h7hap878b2xc5dqfcp89nmnawcb-gdk-pixbuf-2.42.10
  /nix/store/j951is5lyy6v17kq57iqzlihlwnn986j-gdk-pixbuf-2.42.10-dev
  /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1
  /nix/store/m42y05yfzrlf41i22rznw015gxrina43-glib-2.78.1-bin
  /nix/store/ybmdzvab1s6hfkfj4hm848pgdxzlc36g-glib-2.78.1-dev
  /nix/store/w9mn7nhrd36xrsa8pn141ad0azkkhbxa-glibc-iconv-2.38
  /nix/store/s3s7gv33p88kzbgki2bprg2a1nc7jnf8-gmp-with-cxx-6.3.0
  /nix/store/a2z28087msy5sbp6shxc8ch4p84wpr5y-gmp-with-cxx-6.3.0-dev
  /nix/store/j0ljmgj3p2sdx4wj9fgsl4c69yjrw9fx-gnupg-2.4.1
  /nix/store/pycw7c33qj0p8zfi9lnn64yvcf9fgjnp-gnutls-3.8.1
  /nix/store/nn49jyipqjh8r45ipazvp9nnln011nh3-gobject-introspection-1.78.1
  /nix/store/l0zdl1j9gc4w9j5b5k725m8fhlvmx7cb-graphite2-1.3.14
  /nix/store/59mi7r05jai1fiv1nj11ihy65qj8wdn7-graphite2-1.3.14-dev
  /nix/store/82zya9x49jsi9ajbl2n4g29pd3ql80gc-gsettings-desktop-schemas-45.0
  /nix/store/5pzqljy5fy7rsbrxicrqdlz3hvb25jhr-gtk+3-3.24.38
  /nix/store/gxfkkfkhm5frp12jjci5d10bnv219jg6-gtk+3-3.24.38-dev
  /nix/store/wwlvdg9lfaxrfwn68wx42gycxxc06a5g-harfbuzz-7.3.0
  /nix/store/5qlry8s28q321mgak217l655byddnwqh-harfbuzz-7.3.0-dev
  /nix/store/ma932p4904pmr84f8ip9mhpgzcbwc9dm-hwdata-0.376
  /nix/store/2gjifw9iylbkiv56jyvfi2ybyc0ivibi-icu4c-73.2
  /nix/store/cs1hycx3bnfyvxkq8jv5xr0pv5d7ksj7-icu4c-73.2-dev
  /nix/store/qnbwgvwprl13cw44p9sizyvlq7gr20z7-iptables-1.8.10
  /nix/store/995f4fc2wd42djas74c3j4zq7k2gvyyj-iso-codes-4.15.0
  /nix/store/ckar4xc6s65rmdzmrfcskqznwrhc9q29-json-c-0.16
  /nix/store/ldr5zbsd2dzijds52yiinvlvhzfw51bn-json-glib-1.8.0
  /nix/store/a39i17gd56l2s41j66djwz2r9yr905ja-libGL-1.7.0
  /nix/store/cdls7sisr0al50aylb27bsxbp7k2c4hx-libGL-1.7.0-dev
  /nix/store/iymn7zvpybavjjg4zwf99542ibacw5rn-libICE-1.1.1
  /nix/store/02q7jcw9jh7r1vb1nw1far9i8kkwh71w-libICE-1.1.1-dev
  /nix/store/8msjapcrzdzjhvd17baaj8a0q3kxhsbi-libSM-1.2.4
  /nix/store/vaypcy1vcrlpwszxw2kdpq3p06600lh1-libSM-1.2.4-dev
  /nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7
  /nix/store/vj8zbmb5fzz9i5vs9nn904k7x8f21y8w-libX11-1.8.7-dev
  /nix/store/7wf28sqrzldhvmpr7bqj2g3jhjl3d9vk-libXScrnSaver-1.2.4
  /nix/store/kwjc7cgrip6smiq2xlsr7yrl3rgklwvs-libXau-1.0.11
  /nix/store/j9h1f17fq40p3z7h32mm79cn0mmvdw2z-libXau-1.0.11-dev
  /nix/store/cjnbh4rssmd9w5id62q79xv2w751ihca-libXcomposite-0.4.6
  /nix/store/gdmmnrir72d9ayj8cmh38hgj9s9bzq01-libXcomposite-0.4.6-dev
  /nix/store/70iyy9bchq62rl5wv9qhcpqpwnd3hysx-libXcursor-1.2.1
  /nix/store/mp4gvqr9jp7336d064b3fkaqrh33fkn8-libXcursor-1.2.1-dev
  /nix/store/clkckfxr24l34jj4ffb07isfc1v3lpn9-libXdamage-1.1.6
  /nix/store/n0ycahm6p87fl7h0lgfkr8xlhs1476nc-libXdamage-1.1.6-dev
  /nix/store/9xzikv6bazynffp7428g8hh89acz555v-libXdmcp-1.1.4
  /nix/store/qyyw5j9xn5mnjlv5f469h12clp4wdj7b-libXext-1.3.5
  /nix/store/4lp1czib3pls9jfxpliyq57972wcz4fs-libXext-1.3.5-dev
  /nix/store/k702cjsmaaxs1qfyxp0jydbcz1hq21aj-libXfixes-6.0.1
  /nix/store/l6yr6cwpa00a3q6sikzy97z8m5cgxjh9-libXfixes-6.0.1-dev
  /nix/store/jz4gqzx91dbd9iradbm5r2dil1ip7pdy-libXft-2.3.8
  /nix/store/6j0l4v1yg76d341xn2c2yhh9wns30xyw-libXft-2.3.8-dev
  /nix/store/r49dd7lhwcbszkndp327sk4p4l1zbdv1-libXi-1.8.1
  /nix/store/hc4ra9ysrs54bjg2kg6b1ndxf42hw537-libXi-1.8.1-dev
  /nix/store/hz1wk4b8xk1ra2dbrg5y9an2klh8plvq-libXinerama-1.1.5
  /nix/store/q0fxqx0xbp3i19q1qmvr4k7389w1vzy3-libXinerama-1.1.5-dev
  /nix/store/z1ain3k4hk3hklq1pvnsgimff5gx8204-libXrandr-1.5.4
  /nix/store/9hl5fgi5c2vwmynj4gkn1xn3b2b7g5h9-libXrandr-1.5.4-dev
  /nix/store/l2gsmsw408463p7bnxmwjlkf551sglkj-libXrender-0.9.11
  /nix/store/7cqygan2568h6aisf9dnchs01spdkn4d-libXrender-0.9.11-dev
  /nix/store/78q6fxprnxnhvmv13s6qbvnq3q45m9g3-libXtst-1.2.4
  /nix/store/dd2rrzbshpprw9w9sz6am60hvck2w2gp-libXxf86vm-1.1.5
  /nix/store/ilw8c31ycxaql2h25qszlpyj1xq49mjn-libXxf86vm-1.1.5-dev
  /nix/store/qz3l9yl08gazkl0yy5hsjy84dqcl2qqx-libapparmor-3.1.6
  /nix/store/jm1p5p48d6x6cl2c268g3dm0cxwa208p-libargon2-20190702
  /nix/store/4cjkx8v3z93v0l98hiwrv7960xshg9qb-libassuan-2.5.6
  /nix/store/z9153vd68y8lzmf6pligrisp3963zpxl-libbpf-1.2.2
  /nix/store/f1x52m67pgzdm4kwndvi0yx8pbdkqs8n-libcbor-unstable-2023-01-29
  /nix/store/9vf4x0bgkh3xj0sl2gv7m2ljkv3b9yny-libdaemon-0.14
  /nix/store/2dfq8gfvim2j48a36ywg7b84raxksxj2-libdatrie-2019-12-20-lib
  /nix/store/kvrg6nqhdxk010g06bb03ck5cjvvpxjx-libdbusmenu-glib-16.04.0
  /nix/store/9b574szb98l1k3vgjjdqxnbs4104wcvf-libdeflate-1.19
  /nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117
  /nix/store/626czg4kg8hfka309snknbm0dnj2ygpj-libdrm-2.4.117-bin
  /nix/store/d9x9cfy7w1dphrd21kd9wjb1aqn3yanq-libdrm-2.4.117-dev
  /nix/store/mhi5y1dkicqh0gihmwfi0mw0chzk0vn7-libelf-0.8.13
  /nix/store/np6y4bxb0id9xcl9n3qrkggcal27x4bq-libepoxy-1.5.10
  /nix/store/h72wbvjy0ijg1df58p50biv84j18823q-libevent-2.1.12
  /nix/store/k5jb8kvkazl81bnm390n4z7fks970sk2-libffi-3.4.4-dev
  /nix/store/aibfh89sdjsn003p65ksr1703r7a5r13-libfido2-1.13.0
  /nix/store/1whrfrfzjbbjl7hfdh34qhbzlckhpalc-libgcrypt-1.10.2
  /nix/store/yw48bqgswppkcrx303ybgbn6r2nqbda1-libglvnd-1.7.0
  /nix/store/3z7yfv80rxjs2vhc9jw6d79nanp1l4dq-libglvnd-1.7.0-dev
  /nix/store/7b2iijic7casyjcr799iqn5i7q8ax72f-libgpg-error-1.47
  /nix/store/aimbh23d6q145h6j0y6bycyxapapvc7h-libjpeg-turbo-2.1.5.1
  /nix/store/f1v3kr3cdla5cagvfpahkng0vj6ggsfn-libjpeg-turbo-2.1.5.1-bin
  /nix/store/nqasgarlp4ji11gbx5lchgkzzj2ski7p-libjpeg-turbo-2.1.5.1-dev
  /nix/store/sfhmd9vl28z98bvk38zhnnv9hlf081k6-libkrb5-1.20.2
  /nix/store/h8p2xsdgzn1dwnfd5w01xskdyiznw1c5-libkrb5-1.20.2-dev
  /nix/store/l1r7s1szv2gh7xrhjsqna0qnddp3syv8-libmicrohttpd-0.9.71
  /nix/store/aqmgny7rs6zyni27v3pxrqmpajdmdj1n-libmnl-1.0.5
  /nix/store/xq5alk31bmx5gy5xlb56jbgkx0ac9f81-libnetfilter_conntrack-1.0.9
  /nix/store/vwfzrh56pghvnmal8gmlxgyigndx6k9h-libnfnetlink-1.0.2
  /nix/store/gifh4b7pqhkr3mn552r4jl9hj4yk7vn9-libnftnl-1.2.6
  /nix/store/whd27ii6xl42nfzxgh6lx7iknmdfwdx7-libnl-3.7.0
  /nix/store/rbhi8gcw406g4mi61x6kcj0xxabl7rs8-libpaper-1.1.28
  /nix/store/bzidh53vs7h7p1r8j73blir9xpi2650h-libpcap-1.10.4
  /nix/store/k9kd5viy0l2pck1sds4r86naals48yzx-libpciaccess-0.17
  /nix/store/v8jrcx5r8j74wkb6q3qfv73aizl8vl3z-libpng-apng-1.6.40
  /nix/store/j239iqdfsmz527i28pqw9b48dq31kimv-libpng-apng-1.6.40-dev
  /nix/store/cjqp2z299zirkqy0vakjvw9z0cysyiik-libpsl-0.21.2
  /nix/store/6kdk0rn09jjashhcb7yknklsc03dyycm-librsvg-2.57.0
  /nix/store/pv2knl4xg57rriah0zjmdm3917xx0fq7-librsvg-2.57.0-dev
  /nix/store/bcnxbczadf7h2whn74rzrga5rny2zz42-libsecret-0.21.1
  /nix/store/xf1wmldgf631wk4j8nm0s8w8yw0j979q-libsecret-0.21.1-dev
  /nix/store/y5n56gpdwajgs8q87409xl76542db56f-libselinux-3.3
  /nix/store/6ixndzd7b96xg06nakapn9hv19n7d1hw-libsoup-2.74.3
  /nix/store/c672hg16x2ypg1lmga9bqi2akpf0vvwd-libsoup-3.4.4
  /nix/store/yf4hxm7nnqn2v3pyzlvbvyn52ca6vlh3-libssh2-1.11.0
  /nix/store/kx2zvc9szkzg4q9v654dbbkqrbgariw1-libssh2-1.11.0-dev
  /nix/store/jbdicrrzljvl9qnzp3rdzjbr94g6mnl7-libtasn1-4.19.0
  /nix/store/7056l05jgksy4l9y2anifdg8p9q7vf85-libthai-0.1.29
  /nix/store/alyn0y2gv56w53rfr39q13d9fk1kmn5a-libtiff-4.6.0
  /nix/store/ywgvyraw441m30s1vx7vc1rss9sfaia8-libtiff-4.6.0-bin
  /nix/store/c8qwg7xf9r4iyhn5hgi7w6acp925lv2p-libtiff-4.6.0-dev
  /nix/store/l5rikw17zv01gx6gc90dvxpja5ciy1r0-libusb-1.0.26
  /nix/store/lsp8kyfkyi35shk51alffb4vsll7030q-libuv-1.46.0
  /nix/store/rd7kpk1xnjsk46njh3s80wyr5wj9h8zm-libuv-1.46.0-dev
  /nix/store/mdxa9k44xzha1bwwdr3wrbxs4ncb03sq-libxcb-1.16
  /nix/store/kqhlcmgr3cbg8b8wvisdcxq34l2y0814-libxcb-1.16-dev
  /nix/store/z50cdic3kw9c0qnjyxwcx8qvv22xlgci-libxkbcommon-1.5.0
  /nix/store/yk0ijgr02qmva28p0vcnhq1ajq8pjmag-libxkbfile-1.1.2
  /nix/store/3p4cs3a57b46l0hha3wbk1y1lsy6ywj6-libxkbfile-1.1.2-dev
  /nix/store/w3579wscsxh4vmbnxjzj12z790hb41r2-libxshmfence-1.3.2
  /nix/store/rzyv7m81y5ijbzjf344qwiqxslqj5l8x-libxshmfence-1.3.2-dev
  /nix/store/nhbab2wcqcz5sds4c2ki89lyqsfpiscs-linux-pam-1.5.2
  /nix/store/mykmagiqmd7ffhas3ygkmf5gs6qr70fs-lvm2-2.03.22-lib
  /nix/store/jx13fvl7jsicnjvbqykqz7vzp9zy9vz7-make-shell-wrapper-hook
  /nix/store/fp5d6vbgqrqpmr6sqk58jvqzfnrwp0dj-mesa-23.1.9
  /nix/store/p08f0gxrasmx2scri247v0m0gl7pl1wk-mesa-23.1.9-dev
  /nix/store/4mi0jrp8vsii6bqd5n1dzijq7a0vb094-mirrors-list
  /nix/store/iz7vlhvsr1lll8lzwd36ffwkzccgqkjc-nettle-3.9.1
  /nix/store/k389mg10jqf8vd0rqlxzwzig7llgxmbq-nghttp2-1.57.0
  /nix/store/lvkh1xj9jqq88xf33hwp39ka54sicay8-nghttp2-1.57.0-dev
  /nix/store/r2agn14b0hb48a3p905g70ap1hr3mwhp-nghttp2-1.57.0-lib
  /nix/store/4bgg8j8275adawqbc5rkm4fv48dgg2i3-nodejs-18.18.2
  /nix/store/14vj8gyjlp6nd6y54qqkic1ab3l9hf74-npth-1.6
  /nix/store/7ywyb423l3wwyh1j10zkb2lg3ipvwv7d-nspr-4.35
  /nix/store/5dnsz0dmzwzirq52vx5swkw4nmalsv3z-nspr-4.35-dev
  /nix/store/ndmhdsc8x5j8yyhwjdyllf6nfxri2qgy-nss-3.90
  /nix/store/yjr2cfh444j1h9gqlvy1lkiqlh3mp208-nss-3.90-dev
  /nix/store/nn6s67d3vps88a8mg41d36k55gsfkfbi-openssl-3.0.12
  /nix/store/w86v44w18c9a20h0p2nfnf8qn89z7d7r-openssl-3.0.12-bin
  /nix/store/q6vn2fcklzif0cv1iwnlxly8k20990p3-openssl-3.0.12-dev
  /nix/store/si33zdsm96gkis24qiwzr6gsjzzb48rb-p11-kit-0.25.0
  /nix/store/wrgbpgq3gn2z38ba3mzx2iz67d87mll3-pango-1.51.0
  /nix/store/7r7gdacmskgmzhgfy9vc84ap64l5738z-pango-1.51.0-bin
  /nix/store/2jm5k3i1zrvl1j48pnpj8gycjm90c6qy-pango-1.51.0-dev
  /nix/store/kkcxvcj27x2lr1wkb6fnxlj3ssdx7vsm-pcre-8.45
  /nix/store/diyp0ah9bwcxc65nw3a6ljmrd7hi61bc-pcsclite-1.9.5
  /nix/store/rzn5flsdacqg65frd7wljq9wdk3n2yln-pixman-0.42.2
  /nix/store/rb7layvv60wwyfxp7mz2ci09xq9ijdn9-publicsuffix-list-unstable-2023-02-16
  /nix/store/7074ri09qk6xxwhr80vc4hpla13csa9k-python3-3.11.6-env
  /nix/store/7g0i3czlhwqlblngly7asm5ivbkvhrg1-python3.11-pyelftools-0.29
  /nix/store/ycib0dhs2v7y3f4a7m08aa83wyavipzd-ripgrep-14.0.3
  /nix/store/5qv53mcdjir23y39bymjc81s4ghhfvc0-shared-mime-info-2.3
  /nix/store/7m5h0x27pxshl91v2wywfv209ajjrrm4-systemd-254.3
  /nix/store/5z29m0n0146dclqvwwx8qi50p603mv1d-systemd-254.3-dev
  /nix/store/aglgni7yskphxmpdkc8yvah61drjfkqk-systemd-minimal-libs-254.3
  /nix/store/w79p1mydic8k71c97vf7zfm3dbxfrany-tpm2-tss-4.0.1
  /nix/store/d5lqlss4dglw45001yx8n1vi1817dgxc-tracker-3.6.0
  /nix/store/y37fpsmfmcqvb12bydq2h4rw8s8i4wkd-unbound-1.18.0-lib
  /nix/store/504g56hb9vmy2jwa8c4p1xcldy5vcr77-unzip-6.0
  /nix/store/nrkv4q1gpi8qfvrj06ip5lg72rpqq3jb-wayland-1.22.0
  /nix/store/rxzinwqgfhgqhx4vjdvbd2mryh97rfhk-wayland-1.22.0-bin
  /nix/store/zv6a1gqsrmrvjhlspid45skyijqwmzgv-wayland-1.22.0-dev
  /nix/store/q7gmwlqn4l5ncm3z56nf6jck3rz6pbji-wayland-protocols-1.32
  /nix/store/y1vnlfx2r3749p1r8mjz7gdbqwsi7pd1-wrap-gapps-hook
  /nix/store/w4m1s9q2hlisl2bbhxmlwmci1m7nxzdr-xkeyboard-config-2.40
  /nix/store/nzw7krhdm0ijbfmskvqrzw9nabqygv18-xorgproto-2023.2
  /nix/store/hr92l0zm6nss4qplkb3sx1vn73zifhy9-xz-5.4.4-dev
copying path '/nix/store/h1ywfapvs6jhz2zsq9yy6cyc9mky55ch-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/nzw7krhdm0ijbfmskvqrzw9nabqygv18-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/h9c4254vhmk11wsz6cyr2czxhgxyng5h-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/h0icj8s2a2pr2rq332i2s14lmjrncf7l-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/c0pz2vpiaidi2xkp5vjpg2f6cnl5l62p-alsa-ucm-conf-1.2.10' from 'https://cache.nixos.org'...
copying path '/nix/store/6i92ym8sskws8gxnq24y0m58dxrg1i74-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/82zya9x49jsi9ajbl2n4g29pd3ql80gc-gsettings-desktop-schemas-45.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ycib0dhs2v7y3f4a7m08aa83wyavipzd-ripgrep-14.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/504g56hb9vmy2jwa8c4p1xcldy5vcr77-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nrkv4q1gpi8qfvrj06ip5lg72rpqq3jb-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/m4ikf53wndjg3dcwsnvicagn16kal1fy-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/q7gmwlqn4l5ncm3z56nf6jck3rz6pbji-wayland-protocols-1.32' from 'https://cache.nixos.org'...
copying path '/nix/store/3f2sdbc2lsapj5i0qvdd31d0chycc2ya-elfutils-0.190' from 'https://cache.nixos.org'...
copying path '/nix/store/cx5hr3lcvplalqfqhawp4ishrn7ischx-dns-root-data-2019-01-11' from 'https://cache.nixos.org'...
copying path '/nix/store/zkmj8vhwkizsxjx0r8n4wwgway4kzw7x-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/995f4fc2wd42djas74c3j4zq7k2gvyyj-iso-codes-4.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xkdlrvnwfdjvr1l1k718gr9knfs1s5dz-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mpaxv71phawafcym73ysknl4m2mjgd1r-curl-8.4.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/ggl2as1zmbpahqypfvzg5xdafmmnf86a-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/khwbzx494a72myxkf0f1k9fvhg0cfmnj-fontconfig-2.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/51hks3w250wwfq5y9j80nf6lw6zxkr8a-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/v3p0rlln4cv1hkp506jsn3f1jg3p52n7-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/w9mn7nhrd36xrsa8pn141ad0azkkhbxa-glibc-iconv-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/s3s7gv33p88kzbgki2bprg2a1nc7jnf8-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l0zdl1j9gc4w9j5b5k725m8fhlvmx7cb-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/ma932p4904pmr84f8ip9mhpgzcbwc9dm-hwdata-0.376' from 'https://cache.nixos.org'...
copying path '/nix/store/2gjifw9iylbkiv56jyvfi2ybyc0ivibi-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ckar4xc6s65rmdzmrfcskqznwrhc9q29-json-c-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/4gassvc0bjajf1kzjrllp599z6acx2zn-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/iymn7zvpybavjjg4zwf99542ibacw5rn-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kwjc7cgrip6smiq2xlsr7yrl3rgklwvs-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/66whjz9vvda7fi3v179mfxrcrhc46xlx-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9xzikv6bazynffp7428g8hh89acz555v-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/qz3l9yl08gazkl0yy5hsjy84dqcl2qqx-libapparmor-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/jm1p5p48d6x6cl2c268g3dm0cxwa208p-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/z9153vd68y8lzmf6pligrisp3963zpxl-libbpf-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/a2z28087msy5sbp6shxc8ch4p84wpr5y-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/59mi7r05jai1fiv1nj11ihy65qj8wdn7-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f1x52m67pgzdm4kwndvi0yx8pbdkqs8n-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/9vf4x0bgkh3xj0sl2gv7m2ljkv3b9yny-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/2dfq8gfvim2j48a36ywg7b84raxksxj2-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/9b574szb98l1k3vgjjdqxnbs4104wcvf-libdeflate-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/02q7jcw9jh7r1vb1nw1far9i8kkwh71w-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8msjapcrzdzjhvd17baaj8a0q3kxhsbi-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/j9h1f17fq40p3z7h32mm79cn0mmvdw2z-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h72wbvjy0ijg1df58p50biv84j18823q-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/mhi5y1dkicqh0gihmwfi0mw0chzk0vn7-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/9r6rcvcvbpajmacpxs749gcixchaz3mb-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k5jb8kvkazl81bnm390n4z7fks970sk2-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7b2iijic7casyjcr799iqn5i7q8ax72f-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/aqmgny7rs6zyni27v3pxrqmpajdmdj1n-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/aimbh23d6q145h6j0y6bycyxapapvc7h-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/sfhmd9vl28z98bvk38zhnnv9hlf081k6-libkrb5-1.20.2' from 'https://cache.nixos.org'...
copying path '/nix/store/vwfzrh56pghvnmal8gmlxgyigndx6k9h-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/whd27ii6xl42nfzxgh6lx7iknmdfwdx7-libnl-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rbhi8gcw406g4mi61x6kcj0xxabl7rs8-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/k9kd5viy0l2pck1sds4r86naals48yzx-libpciaccess-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/jbdicrrzljvl9qnzp3rdzjbr94g6mnl7-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v8jrcx5r8j74wkb6q3qfv73aizl8vl3z-libpng-apng-1.6.40' from 'https://cache.nixos.org'...
copying path '/nix/store/vaypcy1vcrlpwszxw2kdpq3p06600lh1-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7056l05jgksy4l9y2anifdg8p9q7vf85-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/lsp8kyfkyi35shk51alffb4vsll7030q-libuv-1.46.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mdxa9k44xzha1bwwdr3wrbxs4ncb03sq-libxcb-1.16' from 'https://cache.nixos.org'...
copying path '/nix/store/nhbab2wcqcz5sds4c2ki89lyqsfpiscs-linux-pam-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/w3579wscsxh4vmbnxjzj12z790hb41r2-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xq5alk31bmx5gy5xlb56jbgkx0ac9f81-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/jx13fvl7jsicnjvbqykqz7vzp9zy9vz7-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/gifh4b7pqhkr3mn552r4jl9hj4yk7vn9-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117' from 'https://cache.nixos.org'...
copying path '/nix/store/k389mg10jqf8vd0rqlxzwzig7llgxmbq-nghttp2-1.57.0' from 'https://cache.nixos.org'...
copying path '/nix/store/iz7vlhvsr1lll8lzwd36ffwkzccgqkjc-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4mi0jrp8vsii6bqd5n1dzijq7a0vb094-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/rzyv7m81y5ijbzjf344qwiqxslqj5l8x-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j239iqdfsmz527i28pqw9b48dq31kimv-libpng-apng-1.6.40-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zsrrg9qbwkb121gk62irzp590g5jib3j-freetype-2.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/rd7kpk1xnjsk46njh3s80wyr5wj9h8zm-libuv-1.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r2agn14b0hb48a3p905g70ap1hr3mwhp-nghttp2-1.57.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/7ywyb423l3wwyh1j10zkb2lg3ipvwv7d-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/nn6s67d3vps88a8mg41d36k55gsfkfbi-openssl-3.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/14vj8gyjlp6nd6y54qqkic1ab3l9hf74-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/f1v3kr3cdla5cagvfpahkng0vj6ggsfn-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/alyn0y2gv56w53rfr39q13d9fk1kmn5a-libtiff-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4cjkx8v3z93v0l98hiwrv7960xshg9qb-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/bzidh53vs7h7p1r8j73blir9xpi2650h-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/si33zdsm96gkis24qiwzr6gsjzzb48rb-p11-kit-0.25.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kkcxvcj27x2lr1wkb6fnxlj3ssdx7vsm-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/lvkh1xj9jqq88xf33hwp39ka54sicay8-nghttp2-1.57.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1whrfrfzjbbjl7hfdh34qhbzlckhpalc-libgcrypt-1.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/diyp0ah9bwcxc65nw3a6ljmrd7hi61bc-pcsclite-1.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/626czg4kg8hfka309snknbm0dnj2ygpj-libdrm-2.4.117-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/nqasgarlp4ji11gbx5lchgkzzj2ski7p-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/rzn5flsdacqg65frd7wljq9wdk3n2yln-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/kqhlcmgr3cbg8b8wvisdcxq34l2y0814-libxcb-1.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ywgvyraw441m30s1vx7vc1rss9sfaia8-libtiff-4.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5dnsz0dmzwzirq52vx5swkw4nmalsv3z-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fp5d6vbgqrqpmr6sqk58jvqzfnrwp0dj-mesa-23.1.9' from 'https://cache.nixos.org'...
copying path '/nix/store/7g0i3czlhwqlblngly7asm5ivbkvhrg1-python3.11-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/rb7layvv60wwyfxp7mz2ci09xq9ijdn9-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/y5n56gpdwajgs8q87409xl76542db56f-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/h8p2xsdgzn1dwnfd5w01xskdyiznw1c5-libkrb5-1.20.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lyqbl6rrnzkzza2rx7jkmq5jffyf1w90-fontconfig-2.14.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/4q1b6baa364dx88s3h5dz4np2a0zsnrl-freetype-2.13.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qnbwgvwprl13cw44p9sizyvlq7gr20z7-iptables-1.8.10' from 'https://cache.nixos.org'...
copying path '/nix/store/d9x9cfy7w1dphrd21kd9wjb1aqn3yanq-libdrm-2.4.117-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cjqp2z299zirkqy0vakjvw9z0cysyiik-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/aglgni7yskphxmpdkc8yvah61drjfkqk-systemd-minimal-libs-254.3' from 'https://cache.nixos.org'...
copying path '/nix/store/w79p1mydic8k71c97vf7zfm3dbxfrany-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/y37fpsmfmcqvb12bydq2h4rw8s8i4wkd-unbound-1.18.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/rxzinwqgfhgqhx4vjdvbd2mryh97rfhk-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/j0ljmgj3p2sdx4wj9fgsl4c69yjrw9fx-gnupg-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/zv6a1gqsrmrvjhlspid45skyijqwmzgv-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/iz4i4zj4bz7p71zs8lqcwi5v090xsdc2-fontconfig-2.14.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/w4m1s9q2hlisl2bbhxmlwmci1m7nxzdr-xkeyboard-config-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/cs1hycx3bnfyvxkq8jv5xr0pv5d7ksj7-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hr92l0zm6nss4qplkb3sx1vn73zifhy9-xz-5.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7074ri09qk6xxwhr80vc4hpla13csa9k-python3-3.11.6-env' from 'https://cache.nixos.org'...
copying path '/nix/store/c1c01acym5xczc8jl14rspp862vbv3mz-fontconfig-2.14.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/aibfh89sdjsn003p65ksr1703r7a5r13-libfido2-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mykmagiqmd7ffhas3ygkmf5gs6qr70fs-lvm2-2.03.22-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/vj8zbmb5fzz9i5vs9nn904k7x8f21y8w-libX11-1.8.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l5rikw17zv01gx6gc90dvxpja5ciy1r0-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/091k3fjpqfiwpm8pyqlficq87jk2iwqj-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/cjnbh4rssmd9w5id62q79xv2w751ihca-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/qyyw5j9xn5mnjlv5f469h12clp4wdj7b-libXext-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/pycw7c33qj0p8zfi9lnn64yvcf9fgjnp-gnutls-3.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k702cjsmaaxs1qfyxp0jydbcz1hq21aj-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l2gsmsw408463p7bnxmwjlkf551sglkj-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/yf4hxm7nnqn2v3pyzlvbvyn52ca6vlh3-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ndmhdsc8x5j8yyhwjdyllf6nfxri2qgy-nss-3.90' from 'https://cache.nixos.org'...
copying path '/nix/store/4bgg8j8275adawqbc5rkm4fv48dgg2i3-nodejs-18.18.2' from 'https://cache.nixos.org'...
copying path '/nix/store/c8qwg7xf9r4iyhn5hgi7w6acp925lv2p-libtiff-4.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yk0ijgr02qmva28p0vcnhq1ajq8pjmag-libxkbfile-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/z50cdic3kw9c0qnjyxwcx8qvv22xlgci-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/clkckfxr24l34jj4ffb07isfc1v3lpn9-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/6g2wjd92vbs0qq55k6blkrnhbah3qz8w-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/7wf28sqrzldhvmpr7bqj2g3jhjl3d9vk-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/avi8g7r3qc5s5inyv636i9z6mlwxajrm-curl-8.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4lp1czib3pls9jfxpliyq57972wcz4fs-libXext-1.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/70iyy9bchq62rl5wv9qhcpqpwnd3hysx-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jz4gqzx91dbd9iradbm5r2dil1ip7pdy-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/l6yr6cwpa00a3q6sikzy97z8m5cgxjh9-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r49dd7lhwcbszkndp327sk4p4l1zbdv1-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hz1wk4b8xk1ra2dbrg5y9an2klh8plvq-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/m9bp68sxl8pi3gxhplfg8cgmld9c2lc0-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/v5plgdq0csp1hdgx9qralyihwvjiippq-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/z1ain3k4hk3hklq1pvnsgimff5gx8204-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/7cqygan2568h6aisf9dnchs01spdkn4d-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dd2rrzbshpprw9w9sz6am60hvck2w2gp-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/yw48bqgswppkcrx303ybgbn6r2nqbda1-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l1r7s1szv2gh7xrhjsqna0qnddp3syv8-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/3p4cs3a57b46l0hha3wbk1y1lsy6ywj6-libxkbfile-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rwacip6csy94zpilarj4dy5yb419hbzq-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/b6b71vq4ahf6habxzk8ajkizq0f3hiln-cairo-1.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/r6g5jcjw7p4wrnnw15gcipsa1q9r95ll-curl-8.4.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/bhynrw9xbvgwhs0xc61wm7c5iwhbph4j-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/pns1dcrgk68d497x0b8yzabb64yivpmd-desktop-file-utils-0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/97iq7h7hap878b2xc5dqfcp89nmnawcb-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/m42y05yfzrlf41i22rznw015gxrina43-glib-2.78.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/wwlvdg9lfaxrfwn68wx42gycxxc06a5g-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1rlpin7rda1rjk257l5bs44g2i8q4mlq-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ldr5zbsd2dzijds52yiinvlvhzfw51bn-json-glib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gdmmnrir72d9ayj8cmh38hgj9s9bzq01-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mp4gvqr9jp7336d064b3fkaqrh33fkn8-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n0ycahm6p87fl7h0lgfkr8xlhs1476nc-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6j0l4v1yg76d341xn2c2yhh9wns30xyw-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hc4ra9ysrs54bjg2kg6b1ndxf42hw537-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jdxpwcaa34ab95i6qnxvp2jsn0szg8ac-cups-2.4.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/a39i17gd56l2s41j66djwz2r9yr905ja-libGL-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/q0fxqx0xbp3i19q1qmvr4k7389w1vzy3-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9hl5fgi5c2vwmynj4gkn1xn3b2b7g5h9-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
building '/nix/store/p71snxx869wcbll4z9ylzfi7lcph3wzd-code-url-handler.desktop.drv'...
building '/nix/store/pf4lngsmc1gy1vdxbsl9wimzfbslfi25-code.desktop.drv'...
/nix/store/0izjmwpcxqrplqd0xr2y2n3grxz2wv8l-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/q4h6sav6yw61q61hhajixs5w27j1hgj2-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/78q6fxprnxnhvmv13s6qbvnq3q45m9g3-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ybmdzvab1s6hfkfj4hm848pgdxzlc36g-glib-2.78.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bcnxbczadf7h2whn74rzrga5rny2zz42-libsecret-0.21.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3z7yfv80rxjs2vhc9jw6d79nanp1l4dq-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ilw8c31ycxaql2h25qszlpyj1xq49mjn-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6ixndzd7b96xg06nakapn9hv19n7d1hw-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/nn49jyipqjh8r45ipazvp9nnln011nh3-gobject-introspection-1.78.1' from 'https://cache.nixos.org'...
copying path '/nix/store/w86v44w18c9a20h0p2nfnf8qn89z7d7r-openssl-3.0.12-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5qv53mcdjir23y39bymjc81s4ghhfvc0-shared-mime-info-2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/c672hg16x2ypg1lmga9bqi2akpf0vvwd-libsoup-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/np6y4bxb0id9xcl9n3qrkggcal27x4bq-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/yjr2cfh444j1h9gqlvy1lkiqlh3mp208-nss-3.90-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7m5h0x27pxshl91v2wywfv209ajjrrm4-systemd-254.3' from 'https://cache.nixos.org'...
copying path '/nix/store/p08f0gxrasmx2scri247v0m0gl7pl1wk-mesa-23.1.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kvrg6nqhdxk010g06bb03ck5cjvvpxjx-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/q6vn2fcklzif0cv1iwnlxly8k20990p3-openssl-3.0.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cdls7sisr0al50aylb27bsxbp7k2c4hx-libGL-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5qlry8s28q321mgak217l655byddnwqh-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wrgbpgq3gn2z38ba3mzx2iz67d87mll3-pango-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/d5lqlss4dglw45001yx8n1vi1817dgxc-tracker-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0wrkbqdwb0zdlcvl7ayg17426w11lvj2-cups-2.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/qm4w9jdpw01p9sim0lin2lfhnqlnhx6a-cairo-1.18.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j951is5lyy6v17kq57iqzlihlwnn986j-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xf1wmldgf631wk4j8nm0s8w8yw0j979q-libsecret-0.21.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ppqrfzjl256vihnvzzhsc2lmz3jfa2nk-electron-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/6kdk0rn09jjashhcb7yknklsc03dyycm-librsvg-2.57.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7r7gdacmskgmzhgfy9vc84ap64l5738z-pango-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/kx2zvc9szkzg4q9v654dbbkqrbgariw1-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j97rlsr33l98y0n2124ynb14nrgh575m-at-spi2-core-2.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5z29m0n0146dclqvwwx8qi50p603mv1d-systemd-254.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dpipkxaaax2326qxzc9y6x89imb87nrz-cups-2.4.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p2vp1196x78vhwsa9rzghrsqv2xsg3ly-curl-8.4.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2jm5k3i1zrvl1j48pnpj8gycjm90c6qy-pango-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pv2knl4xg57rriah0zjmdm3917xx0fq7-librsvg-2.57.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m8lgxa0vxzg4ma8b1h5nalsz93cd89a5-at-spi2-core-2.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5pzqljy5fy7rsbrxicrqdlz3hvb25jhr-gtk+3-3.24.38' from 'https://cache.nixos.org'...
building '/nix/store/asmaih3dlxfbax0d35ir5zpxkf1nwmky-VSCode_1.85.0_linux-x64.tar.gz.drv'...

trying https://update.code.visualstudio.com/1.85.0/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   134  100   134    0     0   1609      0 --:--:-- --:--:-- --:--:--  1595
100  128M  100  128M    0     0   154M      0 --:--:-- --:--:-- --:--:--  154M
copying path '/nix/store/gxfkkfkhm5frp12jjci5d10bnv219jg6-gtk+3-3.24.38-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/y1vnlfx2r3749p1r8mjz7gdbqwsi7pd1-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/c9wa04qbqx2vff8m9xf7hd2pddk3idbf-vscode-1.85.0.drv'...
unpacking sources
unpacking source archive /nix/store/1r3r5flrjklplv6sm6s1d2lm58j9izip-VSCode_1.85.0_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1701901635 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/libGLESv2.so
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/libEGL.so
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/libffmpeg.so
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/chrome-sandbox
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/bin/code-tunnel
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/libvulkan.so.1
shrinking /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/code
checking for references to /build/ in /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0...
patching script interpreter paths in /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/sh"
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash"
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/sh"
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/sh"
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/sh"
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/sh"
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/sh"
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/sh"
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash"
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash"
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/sh"
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/504g56hb9vmy2jwa8c4p1xcldy5vcr77-unzip-6.0/lib'),
          PosixPath('/nix/store/6g2wjd92vbs0qq55k6blkrnhbah3qz8w-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/v3p0rlln4cv1hkp506jsn3f1jg3p52n7-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/ppqrfzjl256vihnvzzhsc2lmz3jfa2nk-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/y1vnlfx2r3749p1r8mjz7gdbqwsi7pd1-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/jx13fvl7jsicnjvbqykqz7vzp9zy9vz7-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/6i92ym8sskws8gxnq24y0m58dxrg1i74-die-hook/lib'),
          PosixPath('/nix/store/gxfkkfkhm5frp12jjci5d10bnv219jg6-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/m8lgxa0vxzg4ma8b1h5nalsz93cd89a5-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/1rlpin7rda1rjk257l5bs44g2i8q4mlq-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/ggl2as1zmbpahqypfvzg5xdafmmnf86a-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/7bj4kp0yf0camdasb88z4k4gy0dgm0ak-expat-2.5.0/lib'),
          PosixPath('/nix/store/091k3fjpqfiwpm8pyqlficq87jk2iwqj-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/m9bp68sxl8pi3gxhplfg8cgmld9c2lc0-dbus-1.14.10/lib'),
          PosixPath('/nix/store/ybmdzvab1s6hfkfj4hm848pgdxzlc36g-glib-2.78.1-dev/lib'),
          PosixPath('/nix/store/9a4ivnm2hwggi6qjg0gcpk05f5hsw5r5-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/8xgb8phqmfn9h971q7dg369h647i1aa0-zlib-1.3/lib'),
          PosixPath('/nix/store/k5jb8kvkazl81bnm390n4z7fks970sk2-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/9kd4bc8fpclpvf1vdwlbila71svyb6w1-libffi-3.4.4/lib'),
          PosixPath('/nix/store/wxjk2v5vjxmpm7lkiy0mk9xcqcrhp007-gettext-0.21.1/lib'),
          PosixPath('/nix/store/w9mn7nhrd36xrsa8pn141ad0azkkhbxa-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/m42y05yfzrlf41i22rznw015gxrina43-glib-2.78.1-bin/lib'),
          PosixPath('/nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib'),
          PosixPath('/nix/store/j97rlsr33l98y0n2124ynb14nrgh575m-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/qm4w9jdpw01p9sim0lin2lfhnqlnhx6a-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/c1c01acym5xczc8jl14rspp862vbv3mz-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/4q1b6baa364dx88s3h5dz4np2a0zsnrl-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/xkdlrvnwfdjvr1l1k718gr9knfs1s5dz-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/ik7jardq92dxw3fnz3vmlcgi9c8dwwdq-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/155qsyx1mv11fsi48nz4dlc0vh1a3drx-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/mz8v2i7iq2w1b3r5zjxz0i4k2iggviwl-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/qmaqgf4cj8mkfc98d6pd3ardz092f146-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/811x5ncd30pf8ll89xq02jbnh4883220-brotli-1.1.0/lib'),
          PosixPath('/nix/store/j239iqdfsmz527i28pqw9b48dq31kimv-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/v8jrcx5r8j74wkb6q3qfv73aizl8vl3z-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/zsrrg9qbwkb121gk62irzp590g5jib3j-freetype-2.13.2/lib'),
          PosixPath('/nix/store/iz4i4zj4bz7p71zs8lqcwi5v090xsdc2-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/lyqbl6rrnzkzza2rx7jkmq5jffyf1w90-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/rzn5flsdacqg65frd7wljq9wdk3n2yln-pixman-0.42.2/lib'),
          PosixPath('/nix/store/4lp1czib3pls9jfxpliyq57972wcz4fs-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/nzw7krhdm0ijbfmskvqrzw9nabqygv18-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/j9h1f17fq40p3z7h32mm79cn0mmvdw2z-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/kwjc7cgrip6smiq2xlsr7yrl3rgklwvs-libXau-1.0.11/lib'),
          PosixPath('/nix/store/qyyw5j9xn5mnjlv5f469h12clp4wdj7b-libXext-1.3.5/lib'),
          PosixPath('/nix/store/7cqygan2568h6aisf9dnchs01spdkn4d-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/vj8zbmb5fzz9i5vs9nn904k7x8f21y8w-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/kqhlcmgr3cbg8b8wvisdcxq34l2y0814-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/mdxa9k44xzha1bwwdr3wrbxs4ncb03sq-libxcb-1.16/lib'),
          PosixPath('/nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib'),
          PosixPath('/nix/store/l2gsmsw408463p7bnxmwjlkf551sglkj-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/b6b71vq4ahf6habxzk8ajkizq0f3hiln-cairo-1.18.0/lib'),
          PosixPath('/nix/store/66whjz9vvda7fi3v179mfxrcrhc46xlx-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/51hks3w250wwfq5y9j80nf6lw6zxkr8a-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/j951is5lyy6v17kq57iqzlihlwnn986j-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/c8qwg7xf9r4iyhn5hgi7w6acp925lv2p-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/9b574szb98l1k3vgjjdqxnbs4104wcvf-libdeflate-1.19/lib'),
          PosixPath('/nix/store/nqasgarlp4ji11gbx5lchgkzzj2ski7p-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/f1v3kr3cdla5cagvfpahkng0vj6ggsfn-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/aimbh23d6q145h6j0y6bycyxapapvc7h-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/hr92l0zm6nss4qplkb3sx1vn73zifhy9-xz-5.4.4-dev/lib'),
          PosixPath('/nix/store/76z4cjs7jj45ixk12yy6k5z2q2djk2jb-xz-5.4.4-bin/lib'),
          PosixPath('/nix/store/wzqs107xkwdxls33skg2ma9rl7j1i68f-xz-5.4.4/lib'),
          PosixPath('/nix/store/ywgvyraw441m30s1vx7vc1rss9sfaia8-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/alyn0y2gv56w53rfr39q13d9fk1kmn5a-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/97iq7h7hap878b2xc5dqfcp89nmnawcb-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/82zya9x49jsi9ajbl2n4g29pd3ql80gc-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/02q7jcw9jh7r1vb1nw1far9i8kkwh71w-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/iymn7zvpybavjjg4zwf99542ibacw5rn-libICE-1.1.1/lib'),
          PosixPath('/nix/store/vaypcy1vcrlpwszxw2kdpq3p06600lh1-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/8msjapcrzdzjhvd17baaj8a0q3kxhsbi-libSM-1.2.4/lib'),
          PosixPath('/nix/store/gdmmnrir72d9ayj8cmh38hgj9s9bzq01-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/l6yr6cwpa00a3q6sikzy97z8m5cgxjh9-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/k702cjsmaaxs1qfyxp0jydbcz1hq21aj-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/cjnbh4rssmd9w5id62q79xv2w751ihca-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/mp4gvqr9jp7336d064b3fkaqrh33fkn8-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/70iyy9bchq62rl5wv9qhcpqpwnd3hysx-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/n0ycahm6p87fl7h0lgfkr8xlhs1476nc-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/clkckfxr24l34jj4ffb07isfc1v3lpn9-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/hc4ra9ysrs54bjg2kg6b1ndxf42hw537-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/r49dd7lhwcbszkndp327sk4p4l1zbdv1-libXi-1.8.1/lib'),
          PosixPath('/nix/store/9hl5fgi5c2vwmynj4gkn1xn3b2b7g5h9-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/z1ain3k4hk3hklq1pvnsgimff5gx8204-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/2jm5k3i1zrvl1j48pnpj8gycjm90c6qy-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/5qlry8s28q321mgak217l655byddnwqh-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/59mi7r05jai1fiv1nj11ihy65qj8wdn7-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/l0zdl1j9gc4w9j5b5k725m8fhlvmx7cb-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/wwlvdg9lfaxrfwn68wx42gycxxc06a5g-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/6j0l4v1yg76d341xn2c2yhh9wns30xyw-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/jz4gqzx91dbd9iradbm5r2dil1ip7pdy-libXft-2.3.8/lib'),
          PosixPath('/nix/store/7r7gdacmskgmzhgfy9vc84ap64l5738z-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/wrgbpgq3gn2z38ba3mzx2iz67d87mll3-pango-1.51.0/lib'),
          PosixPath('/nix/store/cdls7sisr0al50aylb27bsxbp7k2c4hx-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/a39i17gd56l2s41j66djwz2r9yr905ja-libGL-1.7.0/lib'),
          PosixPath('/nix/store/yw48bqgswppkcrx303ybgbn6r2nqbda1-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/3z7yfv80rxjs2vhc9jw6d79nanp1l4dq-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/zv6a1gqsrmrvjhlspid45skyijqwmzgv-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/rxzinwqgfhgqhx4vjdvbd2mryh97rfhk-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/nrkv4q1gpi8qfvrj06ip5lg72rpqq3jb-wayland-1.22.0/lib'),
          PosixPath('/nix/store/q7gmwlqn4l5ncm3z56nf6jck3rz6pbji-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/q0fxqx0xbp3i19q1qmvr4k7389w1vzy3-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/hz1wk4b8xk1ra2dbrg5y9an2klh8plvq-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/dpipkxaaax2326qxzc9y6x89imb87nrz-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/a2z28087msy5sbp6shxc8ch4p84wpr5y-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/s3s7gv33p88kzbgki2bprg2a1nc7jnf8-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/jdxpwcaa34ab95i6qnxvp2jsn0szg8ac-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/0wrkbqdwb0zdlcvl7ayg17426w11lvj2-cups-2.4.7/lib'),
          PosixPath('/nix/store/5pzqljy5fy7rsbrxicrqdlz3hvb25jhr-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/pv2knl4xg57rriah0zjmdm3917xx0fq7-librsvg-2.57.0-dev/lib'),
          PosixPath('/nix/store/6kdk0rn09jjashhcb7yknklsc03dyycm-librsvg-2.57.0/lib'),
          PosixPath('/nix/store/85jldj870vzcl72yz03labc93bwvqayx-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/9vk5fqaik9zx14zpfxipg7lxkdk8c5g9-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/1alqjnr40dsk7cl15l5sn5y2zdxidc1v-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/bhynrw9xbvgwhs0xc61wm7c5iwhbph4j-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/xf1wmldgf631wk4j8nm0s8w8yw0j979q-libsecret-0.21.1-dev/lib'),
          PosixPath('/nix/store/bcnxbczadf7h2whn74rzrga5rny2zz42-libsecret-0.21.1/lib'),
          PosixPath('/nix/store/7wf28sqrzldhvmpr7bqj2g3jhjl3d9vk-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/rzyv7m81y5ijbzjf344qwiqxslqj5l8x-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/w3579wscsxh4vmbnxjzj12z790hb41r2-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/9r6rcvcvbpajmacpxs749gcixchaz3mb-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/4gassvc0bjajf1kzjrllp599z6acx2zn-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/zxk3x3ixryxixwyljz1sipxzqhg7cvvy-libkrb5-1.20.2-dev/lib'),
          PosixPath('/nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib'),
          PosixPath('/nix/store/p08f0gxrasmx2scri247v0m0gl7pl1wk-mesa-23.1.9-dev/lib'),
          PosixPath('/nix/store/ilw8c31ycxaql2h25qszlpyj1xq49mjn-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/dd2rrzbshpprw9w9sz6am60hvck2w2gp-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/d9x9cfy7w1dphrd21kd9wjb1aqn3yanq-libdrm-2.4.117-dev/lib'),
          PosixPath('/nix/store/626czg4kg8hfka309snknbm0dnj2ygpj-libdrm-2.4.117-bin/lib'),
          PosixPath('/nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117/lib'),
          PosixPath('/nix/store/fp5d6vbgqrqpmr6sqk58jvqzfnrwp0dj-mesa-23.1.9/lib'),
          PosixPath('/nix/store/yjr2cfh444j1h9gqlvy1lkiqlh3mp208-nss-3.90-dev/lib'),
          PosixPath('/nix/store/5dnsz0dmzwzirq52vx5swkw4nmalsv3z-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/7ywyb423l3wwyh1j10zkb2lg3ipvwv7d-nspr-4.35/lib'),
          PosixPath('/nix/store/ndmhdsc8x5j8yyhwjdyllf6nfxri2qgy-nss-3.90/lib'),
          PosixPath('/nix/store/5z29m0n0146dclqvwwx8qi50p603mv1d-systemd-254.3-dev/lib'),
          PosixPath('/nix/store/7m5h0x27pxshl91v2wywfv209ajjrrm4-systemd-254.3/lib'),
          PosixPath('/nix/store/3p4cs3a57b46l0hha3wbk1y1lsy6ywj6-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/yk0ijgr02qmva28p0vcnhq1ajq8pjmag-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/504g56hb9vmy2jwa8c4p1xcldy5vcr77-unzip-6.0/lib'),
          PosixPath('/nix/store/6g2wjd92vbs0qq55k6blkrnhbah3qz8w-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/v3p0rlln4cv1hkp506jsn3f1jg3p52n7-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/ppqrfzjl256vihnvzzhsc2lmz3jfa2nk-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/y1vnlfx2r3749p1r8mjz7gdbqwsi7pd1-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/jx13fvl7jsicnjvbqykqz7vzp9zy9vz7-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/6i92ym8sskws8gxnq24y0m58dxrg1i74-die-hook/lib'),
          PosixPath('/nix/store/gxfkkfkhm5frp12jjci5d10bnv219jg6-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/m8lgxa0vxzg4ma8b1h5nalsz93cd89a5-at-spi2-core-2.50.0-dev/lib'),
          PosixPath('/nix/store/1rlpin7rda1rjk257l5bs44g2i8q4mlq-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/ggl2as1zmbpahqypfvzg5xdafmmnf86a-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/7bj4kp0yf0camdasb88z4k4gy0dgm0ak-expat-2.5.0/lib'),
          PosixPath('/nix/store/091k3fjpqfiwpm8pyqlficq87jk2iwqj-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/m9bp68sxl8pi3gxhplfg8cgmld9c2lc0-dbus-1.14.10/lib'),
          PosixPath('/nix/store/ybmdzvab1s6hfkfj4hm848pgdxzlc36g-glib-2.78.1-dev/lib'),
          PosixPath('/nix/store/9a4ivnm2hwggi6qjg0gcpk05f5hsw5r5-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/8xgb8phqmfn9h971q7dg369h647i1aa0-zlib-1.3/lib'),
          PosixPath('/nix/store/k5jb8kvkazl81bnm390n4z7fks970sk2-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/9kd4bc8fpclpvf1vdwlbila71svyb6w1-libffi-3.4.4/lib'),
          PosixPath('/nix/store/wxjk2v5vjxmpm7lkiy0mk9xcqcrhp007-gettext-0.21.1/lib'),
          PosixPath('/nix/store/w9mn7nhrd36xrsa8pn141ad0azkkhbxa-glibc-iconv-2.38/lib'),
          PosixPath('/nix/store/m42y05yfzrlf41i22rznw015gxrina43-glib-2.78.1-bin/lib'),
          PosixPath('/nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib'),
          PosixPath('/nix/store/j97rlsr33l98y0n2124ynb14nrgh575m-at-spi2-core-2.50.0/lib'),
          PosixPath('/nix/store/qm4w9jdpw01p9sim0lin2lfhnqlnhx6a-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/c1c01acym5xczc8jl14rspp862vbv3mz-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/4q1b6baa364dx88s3h5dz4np2a0zsnrl-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/xkdlrvnwfdjvr1l1k718gr9knfs1s5dz-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/ik7jardq92dxw3fnz3vmlcgi9c8dwwdq-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/155qsyx1mv11fsi48nz4dlc0vh1a3drx-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/mz8v2i7iq2w1b3r5zjxz0i4k2iggviwl-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/qmaqgf4cj8mkfc98d6pd3ardz092f146-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/811x5ncd30pf8ll89xq02jbnh4883220-brotli-1.1.0/lib'),
          PosixPath('/nix/store/j239iqdfsmz527i28pqw9b48dq31kimv-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/v8jrcx5r8j74wkb6q3qfv73aizl8vl3z-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/zsrrg9qbwkb121gk62irzp590g5jib3j-freetype-2.13.2/lib'),
          PosixPath('/nix/store/iz4i4zj4bz7p71zs8lqcwi5v090xsdc2-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/lyqbl6rrnzkzza2rx7jkmq5jffyf1w90-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/rzn5flsdacqg65frd7wljq9wdk3n2yln-pixman-0.42.2/lib'),
          PosixPath('/nix/store/4lp1czib3pls9jfxpliyq57972wcz4fs-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/nzw7krhdm0ijbfmskvqrzw9nabqygv18-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/j9h1f17fq40p3z7h32mm79cn0mmvdw2z-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/kwjc7cgrip6smiq2xlsr7yrl3rgklwvs-libXau-1.0.11/lib'),
          PosixPath('/nix/store/qyyw5j9xn5mnjlv5f469h12clp4wdj7b-libXext-1.3.5/lib'),
          PosixPath('/nix/store/7cqygan2568h6aisf9dnchs01spdkn4d-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/vj8zbmb5fzz9i5vs9nn904k7x8f21y8w-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/kqhlcmgr3cbg8b8wvisdcxq34l2y0814-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/mdxa9k44xzha1bwwdr3wrbxs4ncb03sq-libxcb-1.16/lib'),
          PosixPath('/nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib'),
          PosixPath('/nix/store/l2gsmsw408463p7bnxmwjlkf551sglkj-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/b6b71vq4ahf6habxzk8ajkizq0f3hiln-cairo-1.18.0/lib'),
          PosixPath('/nix/store/66whjz9vvda7fi3v179mfxrcrhc46xlx-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/51hks3w250wwfq5y9j80nf6lw6zxkr8a-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/j951is5lyy6v17kq57iqzlihlwnn986j-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/c8qwg7xf9r4iyhn5hgi7w6acp925lv2p-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/9b574szb98l1k3vgjjdqxnbs4104wcvf-libdeflate-1.19/lib'),
          PosixPath('/nix/store/nqasgarlp4ji11gbx5lchgkzzj2ski7p-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/f1v3kr3cdla5cagvfpahkng0vj6ggsfn-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/aimbh23d6q145h6j0y6bycyxapapvc7h-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/hr92l0zm6nss4qplkb3sx1vn73zifhy9-xz-5.4.4-dev/lib'),
          PosixPath('/nix/store/76z4cjs7jj45ixk12yy6k5z2q2djk2jb-xz-5.4.4-bin/lib'),
          PosixPath('/nix/store/wzqs107xkwdxls33skg2ma9rl7j1i68f-xz-5.4.4/lib'),
          PosixPath('/nix/store/ywgvyraw441m30s1vx7vc1rss9sfaia8-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/alyn0y2gv56w53rfr39q13d9fk1kmn5a-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/97iq7h7hap878b2xc5dqfcp89nmnawcb-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/82zya9x49jsi9ajbl2n4g29pd3ql80gc-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/02q7jcw9jh7r1vb1nw1far9i8kkwh71w-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/iymn7zvpybavjjg4zwf99542ibacw5rn-libICE-1.1.1/lib'),
          PosixPath('/nix/store/vaypcy1vcrlpwszxw2kdpq3p06600lh1-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/8msjapcrzdzjhvd17baaj8a0q3kxhsbi-libSM-1.2.4/lib'),
          PosixPath('/nix/store/gdmmnrir72d9ayj8cmh38hgj9s9bzq01-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/l6yr6cwpa00a3q6sikzy97z8m5cgxjh9-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/k702cjsmaaxs1qfyxp0jydbcz1hq21aj-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/cjnbh4rssmd9w5id62q79xv2w751ihca-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/mp4gvqr9jp7336d064b3fkaqrh33fkn8-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/70iyy9bchq62rl5wv9qhcpqpwnd3hysx-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/n0ycahm6p87fl7h0lgfkr8xlhs1476nc-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/clkckfxr24l34jj4ffb07isfc1v3lpn9-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/hc4ra9ysrs54bjg2kg6b1ndxf42hw537-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/r49dd7lhwcbszkndp327sk4p4l1zbdv1-libXi-1.8.1/lib'),
          PosixPath('/nix/store/9hl5fgi5c2vwmynj4gkn1xn3b2b7g5h9-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/z1ain3k4hk3hklq1pvnsgimff5gx8204-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/2jm5k3i1zrvl1j48pnpj8gycjm90c6qy-pango-1.51.0-dev/lib'),
          PosixPath('/nix/store/5qlry8s28q321mgak217l655byddnwqh-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/59mi7r05jai1fiv1nj11ihy65qj8wdn7-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/l0zdl1j9gc4w9j5b5k725m8fhlvmx7cb-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/wwlvdg9lfaxrfwn68wx42gycxxc06a5g-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/6j0l4v1yg76d341xn2c2yhh9wns30xyw-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/jz4gqzx91dbd9iradbm5r2dil1ip7pdy-libXft-2.3.8/lib'),
          PosixPath('/nix/store/7r7gdacmskgmzhgfy9vc84ap64l5738z-pango-1.51.0-bin/lib'),
          PosixPath('/nix/store/wrgbpgq3gn2z38ba3mzx2iz67d87mll3-pango-1.51.0/lib'),
          PosixPath('/nix/store/cdls7sisr0al50aylb27bsxbp7k2c4hx-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/a39i17gd56l2s41j66djwz2r9yr905ja-libGL-1.7.0/lib'),
          PosixPath('/nix/store/yw48bqgswppkcrx303ybgbn6r2nqbda1-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/3z7yfv80rxjs2vhc9jw6d79nanp1l4dq-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/zv6a1gqsrmrvjhlspid45skyijqwmzgv-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/rxzinwqgfhgqhx4vjdvbd2mryh97rfhk-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/nrkv4q1gpi8qfvrj06ip5lg72rpqq3jb-wayland-1.22.0/lib'),
          PosixPath('/nix/store/q7gmwlqn4l5ncm3z56nf6jck3rz6pbji-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/q0fxqx0xbp3i19q1qmvr4k7389w1vzy3-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/hz1wk4b8xk1ra2dbrg5y9an2klh8plvq-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/dpipkxaaax2326qxzc9y6x89imb87nrz-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/a2z28087msy5sbp6shxc8ch4p84wpr5y-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/s3s7gv33p88kzbgki2bprg2a1nc7jnf8-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/jdxpwcaa34ab95i6qnxvp2jsn0szg8ac-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/0wrkbqdwb0zdlcvl7ayg17426w11lvj2-cups-2.4.7/lib'),
          PosixPath('/nix/store/5pzqljy5fy7rsbrxicrqdlz3hvb25jhr-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/pv2knl4xg57rriah0zjmdm3917xx0fq7-librsvg-2.57.0-dev/lib'),
          PosixPath('/nix/store/6kdk0rn09jjashhcb7yknklsc03dyycm-librsvg-2.57.0/lib'),
          PosixPath('/nix/store/85jldj870vzcl72yz03labc93bwvqayx-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/9vk5fqaik9zx14zpfxipg7lxkdk8c5g9-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/1alqjnr40dsk7cl15l5sn5y2zdxidc1v-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/bhynrw9xbvgwhs0xc61wm7c5iwhbph4j-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/xf1wmldgf631wk4j8nm0s8w8yw0j979q-libsecret-0.21.1-dev/lib'),
          PosixPath('/nix/store/bcnxbczadf7h2whn74rzrga5rny2zz42-libsecret-0.21.1/lib'),
          PosixPath('/nix/store/7wf28sqrzldhvmpr7bqj2g3jhjl3d9vk-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/rzyv7m81y5ijbzjf344qwiqxslqj5l8x-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/w3579wscsxh4vmbnxjzj12z790hb41r2-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/9r6rcvcvbpajmacpxs749gcixchaz3mb-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/4gassvc0bjajf1kzjrllp599z6acx2zn-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/zxk3x3ixryxixwyljz1sipxzqhg7cvvy-libkrb5-1.20.2-dev/lib'),
          PosixPath('/nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib'),
          PosixPath('/nix/store/p08f0gxrasmx2scri247v0m0gl7pl1wk-mesa-23.1.9-dev/lib'),
          PosixPath('/nix/store/ilw8c31ycxaql2h25qszlpyj1xq49mjn-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/dd2rrzbshpprw9w9sz6am60hvck2w2gp-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/d9x9cfy7w1dphrd21kd9wjb1aqn3yanq-libdrm-2.4.117-dev/lib'),
          PosixPath('/nix/store/626czg4kg8hfka309snknbm0dnj2ygpj-libdrm-2.4.117-bin/lib'),
          PosixPath('/nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117/lib'),
          PosixPath('/nix/store/fp5d6vbgqrqpmr6sqk58jvqzfnrwp0dj-mesa-23.1.9/lib'),
          PosixPath('/nix/store/yjr2cfh444j1h9gqlvy1lkiqlh3mp208-nss-3.90-dev/lib'),
          PosixPath('/nix/store/5dnsz0dmzwzirq52vx5swkw4nmalsv3z-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/7ywyb423l3wwyh1j10zkb2lg3ipvwv7d-nspr-4.35/lib'),
          PosixPath('/nix/store/ndmhdsc8x5j8yyhwjdyllf6nfxri2qgy-nss-3.90/lib'),
          PosixPath('/nix/store/5z29m0n0146dclqvwwx8qi50p603mv1d-systemd-254.3-dev/lib'),
          PosixPath('/nix/store/7m5h0x27pxshl91v2wywfv209ajjrrm4-systemd-254.3/lib'),
          PosixPath('/nix/store/3p4cs3a57b46l0hha3wbk1y1lsy6ywj6-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/yk0ijgr02qmva28p0vcnhq1ajq8pjmag-libxkbfile-1.1.2/lib')],
 'paths': [PosixPath('/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/7m5h0x27pxshl91v2wywfv209ajjrrm4-systemd-254.3/lib'),
                          PosixPath('/nix/store/lyqbl6rrnzkzza2rx7jkmq5jffyf1w90-fontconfig-2.14.2-lib/lib'),
                          PosixPath('/nix/store/kvrg6nqhdxk010g06bb03ck5cjvvpxjx-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/nrkv4q1gpi8qfvrj06ip5lg72rpqq3jb-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/bcnxbczadf7h2whn74rzrga5rny2zz42-libsecret-0.21.1/lib')]}
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib
    libXext.so.6 -> found: /nix/store/qyyw5j9xn5mnjlv5f469h12clp4wdj7b-libXext-1.3.5/lib
    libxcb.so.1 -> found: /nix/store/mdxa9k44xzha1bwwdr3wrbxs4ncb03sq-libxcb-1.16/lib
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib:/nix/store/qyyw5j9xn5mnjlv5f469h12clp4wdj7b-libXext-1.3.5/lib:/nix/store/mdxa9k44xzha1bwwdr3wrbxs4ncb03sq-libxcb-1.16/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7m5h0x27pxshl91v2wywfv209ajjrrm4-systemd-254.3/lib:/nix/store/lyqbl6rrnzkzza2rx7jkmq5jffyf1w90-fontconfig-2.14.2-lib/lib:/nix/store/kvrg6nqhdxk010g06bb03ck5cjvvpxjx-libdbusmenu-glib-16.04.0/lib:/nix/store/nrkv4q1gpi8qfvrj06ip5lg72rpqq3jb-wayland-1.22.0/lib:/nix/store/bcnxbczadf7h2whn74rzrga5rny2zz42-libsecret-0.21.1/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/7m5h0x27pxshl91v2wywfv209ajjrrm4-systemd-254.3/lib:/nix/store/lyqbl6rrnzkzza2rx7jkmq5jffyf1w90-fontconfig-2.14.2-lib/lib:/nix/store/kvrg6nqhdxk010g06bb03ck5cjvvpxjx-libdbusmenu-glib-16.04.0/lib:/nix/store/nrkv4q1gpi8qfvrj06ip5lg72rpqq3jb-wayland-1.22.0/lib:/nix/store/bcnxbczadf7h2whn74rzrga5rny2zz42-libsecret-0.21.1/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/code
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/code
    libffmpeg.so -> found: /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib
    libglib-2.0.so.0 -> found: /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib
    libgio-2.0.so.0 -> found: /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib
    libnss3.so -> found: /nix/store/ndmhdsc8x5j8yyhwjdyllf6nfxri2qgy-nss-3.90/lib
    libnssutil3.so -> found: /nix/store/ndmhdsc8x5j8yyhwjdyllf6nfxri2qgy-nss-3.90/lib
    libsmime3.so -> found: /nix/store/ndmhdsc8x5j8yyhwjdyllf6nfxri2qgy-nss-3.90/lib
    libnspr4.so -> found: /nix/store/7ywyb423l3wwyh1j10zkb2lg3ipvwv7d-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/j97rlsr33l98y0n2124ynb14nrgh575m-at-spi2-core-2.50.0/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/j97rlsr33l98y0n2124ynb14nrgh575m-at-spi2-core-2.50.0/lib
    libdbus-1.so.3 -> found: /nix/store/091k3fjpqfiwpm8pyqlficq87jk2iwqj-dbus-1.14.10-lib/lib
    libdrm.so.2 -> found: /nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117/lib
    libgtk-3.so.0 -> found: /nix/store/5pzqljy5fy7rsbrxicrqdlz3hvb25jhr-gtk+3-3.24.38/lib
    libpango-1.0.so.0 -> found: /nix/store/wrgbpgq3gn2z38ba3mzx2iz67d87mll3-pango-1.51.0/lib
    libcairo.so.2 -> found: /nix/store/b6b71vq4ahf6habxzk8ajkizq0f3hiln-cairo-1.18.0/lib
    libX11.so.6 -> found: /nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib
    libXcomposite.so.1 -> found: /nix/store/cjnbh4rssmd9w5id62q79xv2w751ihca-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/clkckfxr24l34jj4ffb07isfc1v3lpn9-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/qyyw5j9xn5mnjlv5f469h12clp4wdj7b-libXext-1.3.5/lib
    libXfixes.so.3 -> found: /nix/store/k702cjsmaaxs1qfyxp0jydbcz1hq21aj-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/z1ain3k4hk3hklq1pvnsgimff5gx8204-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/fp5d6vbgqrqpmr6sqk58jvqzfnrwp0dj-mesa-23.1.9/lib
    libexpat.so.1 -> found: /nix/store/7bj4kp0yf0camdasb88z4k4gy0dgm0ak-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/mdxa9k44xzha1bwwdr3wrbxs4ncb03sq-libxcb-1.16/lib
    libxkbcommon.so.0 -> found: /nix/store/z50cdic3kw9c0qnjyxwcx8qvv22xlgci-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/4gassvc0bjajf1kzjrllp599z6acx2zn-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/j97rlsr33l98y0n2124ynb14nrgh575m-at-spi2-core-2.50.0/lib
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7m5h0x27pxshl91v2wywfv209ajjrrm4-systemd-254.3/lib:/nix/store/lyqbl6rrnzkzza2rx7jkmq5jffyf1w90-fontconfig-2.14.2-lib/lib:/nix/store/kvrg6nqhdxk010g06bb03ck5cjvvpxjx-libdbusmenu-glib-16.04.0/lib:/nix/store/nrkv4q1gpi8qfvrj06ip5lg72rpqq3jb-wayland-1.22.0/lib:/nix/store/bcnxbczadf7h2whn74rzrga5rny2zz42-libsecret-0.21.1/lib:/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode:/nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib:/nix/store/ndmhdsc8x5j8yyhwjdyllf6nfxri2qgy-nss-3.90/lib:/nix/store/7ywyb423l3wwyh1j10zkb2lg3ipvwv7d-nspr-4.35/lib:/nix/store/j97rlsr33l98y0n2124ynb14nrgh575m-at-spi2-core-2.50.0/lib:/nix/store/091k3fjpqfiwpm8pyqlficq87jk2iwqj-dbus-1.14.10-lib/lib:/nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117/lib:/nix/store/5pzqljy5fy7rsbrxicrqdlz3hvb25jhr-gtk+3-3.24.38/lib:/nix/store/wrgbpgq3gn2z38ba3mzx2iz67d87mll3-pango-1.51.0/lib:/nix/store/b6b71vq4ahf6habxzk8ajkizq0f3hiln-cairo-1.18.0/lib:/nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib:/nix/store/cjnbh4rssmd9w5id62q79xv2w751ihca-libXcomposite-0.4.6/lib:/nix/store/clkckfxr24l34jj4ffb07isfc1v3lpn9-libXdamage-1.1.6/lib:/nix/store/qyyw5j9xn5mnjlv5f469h12clp4wdj7b-libXext-1.3.5/lib:/nix/store/k702cjsmaaxs1qfyxp0jydbcz1hq21aj-libXfixes-6.0.1/lib:/nix/store/z1ain3k4hk3hklq1pvnsgimff5gx8204-libXrandr-1.5.4/lib:/nix/store/fp5d6vbgqrqpmr6sqk58jvqzfnrwp0dj-mesa-23.1.9/lib:/nix/store/7bj4kp0yf0camdasb88z4k4gy0dgm0ak-expat-2.5.0/lib:/nix/store/mdxa9k44xzha1bwwdr3wrbxs4ncb03sq-libxcb-1.16/lib:/nix/store/z50cdic3kw9c0qnjyxwcx8qvv22xlgci-libxkbcommon-1.5.0/lib:/nix/store/4gassvc0bjajf1kzjrllp599z6acx2zn-alsa-lib-1.2.9/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/yk0ijgr02qmva28p0vcnhq1ajq8pjmag-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib:/nix/store/yk0ijgr02qmva28p0vcnhq1ajq8pjmag-libxkbfile-1.1.2/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/8xgb8phqmfn9h971q7dg369h647i1aa0-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/myw67gkgayf3s2mniij7zwd79lxy8v0k-gcc-12.3.0-lib/lib/../lib64
setting RPATH to: /nix/store/7m5h0x27pxshl91v2wywfv209ajjrrm4-systemd-254.3/lib:/nix/store/lyqbl6rrnzkzza2rx7jkmq5jffyf1w90-fontconfig-2.14.2-lib/lib:/nix/store/kvrg6nqhdxk010g06bb03ck5cjvvpxjx-libdbusmenu-glib-16.04.0/lib:/nix/store/nrkv4q1gpi8qfvrj06ip5lg72rpqq3jb-wayland-1.22.0/lib:/nix/store/bcnxbczadf7h2whn74rzrga5rny2zz42-libsecret-0.21.1/lib:/nix/store/8xgb8phqmfn9h971q7dg369h647i1aa0-zlib-1.3/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib:/nix/store/myw67gkgayf3s2mniij7zwd79lxy8v0k-gcc-12.3.0-lib/lib/../lib64
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/yk0ijgr02qmva28p0vcnhq1ajq8pjmag-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib:/nix/store/yk0ijgr02qmva28p0vcnhq1ajq8pjmag-libxkbfile-1.1.2/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7d2qkskb5yg9p5lgvspapw15dkc3y3zx-libkrb5-1.20.2/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/8xgb8phqmfn9h971q7dg369h647i1aa0-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/myw67gkgayf3s2mniij7zwd79lxy8v0k-gcc-12.3.0-lib/lib/../lib64
setting RPATH to: /nix/store/7m5h0x27pxshl91v2wywfv209ajjrrm4-systemd-254.3/lib:/nix/store/lyqbl6rrnzkzza2rx7jkmq5jffyf1w90-fontconfig-2.14.2-lib/lib:/nix/store/kvrg6nqhdxk010g06bb03ck5cjvvpxjx-libdbusmenu-glib-16.04.0/lib:/nix/store/nrkv4q1gpi8qfvrj06ip5lg72rpqq3jb-wayland-1.22.0/lib:/nix/store/bcnxbczadf7h2whn74rzrga5rny2zz42-libsecret-0.21.1/lib:/nix/store/8xgb8phqmfn9h971q7dg369h647i1aa0-zlib-1.3/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib:/nix/store/myw67gkgayf3s2mniij7zwd79lxy8v0k-gcc-12.3.0-lib/lib/../lib64
setting interpreter of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/8xgb8phqmfn9h971q7dg369h647i1aa0-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/7m5h0x27pxshl91v2wywfv209ajjrrm4-systemd-254.3/lib:/nix/store/lyqbl6rrnzkzza2rx7jkmq5jffyf1w90-fontconfig-2.14.2-lib/lib:/nix/store/kvrg6nqhdxk010g06bb03ck5cjvvpxjx-libdbusmenu-glib-16.04.0/lib:/nix/store/nrkv4q1gpi8qfvrj06ip5lg72rpqq3jb-wayland-1.22.0/lib:/nix/store/bcnxbczadf7h2whn74rzrga5rny2zz42-libsecret-0.21.1/lib:/nix/store/8xgb8phqmfn9h971q7dg369h647i1aa0-zlib-1.3/lib:/nix/store/7vq9zymw7zk2i0k1i4nfkl6hmlx3gxji-gcc-12.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/wmiygs8g7c509wmrq247iab9l0lj49vq-vscode-1.85.0
```
