From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.87.2 -> 1.88.0
Date: Fri, 05 Apr 2024 00:29:59 +0000
Message-ID: <301684.c2038501500@nixpkgs.nixlore.dev>
In-Reply-To: <301684@nixpkgs.nixlore.dev>
References: <301684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301684#issuecomment-2038501500
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/25n9sbh95v64qayjy0na18x3fmr3swx7-VSCode_1.88.0_linux-x64.tar.gz.drv
  /nix/store/8n1nwvx5knj5i68mi7jcz4yxqgihx9z3-code-url-handler.desktop.drv
  /nix/store/yvr10yfpjkd1q765ci4jncdcdki5f4kk-code.desktop.drv
  /nix/store/4bf95kszjv9fn1hy17b6ifczm18il8q0-vscode-1.88.0.drv
these 193 paths will be fetched (100.98 MiB download, 561.49 MiB unpacked):
  /nix/store/q36mkn80xlclfgb3ac3xhr41cq6qcppm-alsa-lib-1.2.11
  /nix/store/n1ipj0ymgyd5blk8y19adra67gpc58sw-alsa-lib-1.2.11-dev
  /nix/store/mhbk654fr1faxd18z8hmacap0vb9gmmj-alsa-topology-conf-1.2.5.1
  /nix/store/29405a971if15908r1m5kyn7max6324r-alsa-ucm-conf-1.2.11
  /nix/store/k6w1cjkpmpsmw39rqncw7vwyzdrykd8v-at-spi2-core-2.50.2
  /nix/store/qwyb3rpa682bjhmbvqwl776733sg4n2y-at-spi2-core-2.50.2-dev
  /nix/store/0i8hhak73jnlilfgfsh1wh0fd53pb0r9-audit-3.1.2
  /nix/store/f6y9129l5bv6i58aah4ikk9khm8xbiji-auto-patchelf-hook
  /nix/store/6chnxa02a953jvblbyyyfa8kfd2zp5l5-avahi-0.8
  /nix/store/li6hvanskij8agwk8vcjlwisvbjpyi0c-binutils-wrapper-2.41
  /nix/store/i2kf619g02j5p3cd4yh93ilr2d24i4m8-bzip2-1.0.8-dev
  /nix/store/6z5l4qs7jqfcx3sdjlwscf8apfxc7srw-cairo-1.18.0
  /nix/store/y66wf2widknj05vg13lcmipdsl9xzlk0-cairo-1.18.0-dev
  /nix/store/sk3dl3wh5a8819yblbfkk88l5f628k40-cracklib-2.9.11
  /nix/store/nhrknspgqhm6r91p7jdq94lfm09h6adx-cryptsetup-2.7.0
  /nix/store/n2bjjysvzw9vpbijx3a1n3fzh0jqvq25-cups-2.4.7
  /nix/store/bbni8mhs4qm9v5ijfbv6nfas8vg567hx-cups-2.4.7-dev
  /nix/store/h2s1xi1hi743dmjmqg0yj61mrnr60wvy-cups-2.4.7-lib
  /nix/store/nskl23zfhkphfiq756kac9fhfq7rv4cl-db-4.8.30
  /nix/store/97vmhshyk6k22zyn31jzzcsrrrk83g6h-dbus-1.14.10
  /nix/store/40p483s8gvk9z6rvii9957b732wndzkd-dbus-1.14.10-dev
  /nix/store/qdah6gc69156iqaaji3hk2ryfckg5k9y-dbus-1.14.10-lib
  /nix/store/4w42z3xzhsr0zxqy9w3mag42n73n1xwz-dconf-0.40.0-lib
  /nix/store/m9wlk8gkrjpjlwza8nnk1jg90ah18zvl-dejavu-fonts-minimal-2.37
  /nix/store/gq0aywn06q2w4ga71m73sqcsfhwl6mbb-desktop-file-utils-0.27
  /nix/store/vbbzviv58w19cf50n8vm4fr197qpf2id-dns-root-data-2023-11-27
  /nix/store/7vqpnszn87r7izcql6g27pyp42mx6i19-electron-asar-3.2.4
  /nix/store/kdiphw3is2i5hkvs3fwp7c5r5iiizpq5-elfutils-0.191
  /nix/store/ja7w6g3dqgszp4gbyv81005bxpas2chv-expand-response-params
  /nix/store/yl786b3zw96sa5fwr7lkd0lyjhvn0zqn-expat-2.6.2-dev
  /nix/store/7ijnx6r67pslvyawhmpiam4arpncf6vc-fontconfig-2.15.0
  /nix/store/4zhs3h7sd8jn1w1yfzyjqzisxrcn8lyf-fontconfig-2.15.0-bin
  /nix/store/cjsvyimzvhzrmkz7v05wj5jzg1f4gq2i-fontconfig-2.15.0-dev
  /nix/store/bnnabzr870rqri4bbhrd1h6rxdbyic70-fontconfig-2.15.0-lib
  /nix/store/bwz8fn0nkgnc932q63qx7nacd78ylsll-freetype-2.13.2
  /nix/store/8kwwg4zrlvj3kyxpf0p55b05a3h0lr09-freetype-2.13.2-dev
  /nix/store/qihy3qvk033lvsrb4j1bhq6sljjy0phi-fribidi-1.0.13
  /nix/store/q1z8qhf4gazrf4a1mdhczyn9kj3rccx1-fribidi-1.0.13-dev
  /nix/store/9wl0rx7wn7chgicphfqn1r2dms7rvdbg-gdk-pixbuf-2.42.10
  /nix/store/fbz0bx2sixjn963jqkjjphdcrm3ig268-gdk-pixbuf-2.42.10-dev
  /nix/store/q6jyzkl2f1capj5yc0rq65i0zfm9b82k-glib-2.78.4
  /nix/store/hdq5dn9h6miifdsjvdmrcgbzqwiad62v-glib-2.78.4-bin
  /nix/store/z1xzvmw2bzzk3x403zab39lq0r2sxbkw-glib-2.78.4-dev
  /nix/store/4ldmrq8by8sndh445x75507564gz7xm9-glibc-iconv-2.39
  /nix/store/876lq8ad582h6lb118ay9bql66z8jgia-gmp-with-cxx-6.3.0
  /nix/store/vyfa79pccinnfgz3ggrlp1m4hjpvrvz5-gmp-with-cxx-6.3.0-dev
  /nix/store/8qy3kmyzyqnplqbfil13pbq50dnkrydp-gnupg-2.4.5
  /nix/store/dd8fg7jpbbgx53k3fnssr6yhsbn01lhr-gnutls-3.8.4
  /nix/store/yngr12ly47y8c01f706brn8y7y09s9q7-gobject-introspection-1.78.1
  /nix/store/sdc4gjhjxj1qqngkacfz102s4nqmwg1m-graphite2-1.3.14
  /nix/store/prpdq8v8hvzwy93d9i20nkaq1qasg547-graphite2-1.3.14-dev
  /nix/store/glky0wjlb1jc81awd8ddajr4fay1w27w-gsettings-desktop-schemas-45.0
  /nix/store/207cqakykajjglbs6mwrprijwkanhnzz-gtk+3-3.24.41
  /nix/store/9s298pi4pw2njvp8jhx3wqmcf8rkchh1-gtk+3-3.24.41-dev
  /nix/store/gq09qzwrnbqqldazwfcqsa9mq7lsbxii-harfbuzz-8.3.0
  /nix/store/86flfz614gqln2znq398351jkbx93cd4-harfbuzz-8.3.0-dev
  /nix/store/6fn21gqdwqd9pgym8zz6kgwx2crs90z9-hwdata-0.380
  /nix/store/qwnmd1a9zxfjqgkhv3jyyf86r9jm4gsq-icu4c-73.2
  /nix/store/8mbdbf42v0hn72yrsk16z4mkyg7kn87m-icu4c-73.2-dev
  /nix/store/p6a17i2crn6pfk0cbmd3kmlnk0f0qjgf-iptables-1.8.10
  /nix/store/w2xlvabc4vjln8fw0anwyarbjqrw6bls-iso-codes-4.16.0
  /nix/store/64vnv5yasvpx5lphxgwdkim7fnqcqpim-json-c-0.17
  /nix/store/973nj9j5hlf4nyhiabv5h1byni9i7y3l-json-glib-1.8.0
  /nix/store/zgfgckr3hq9ap2rxnlbxk5ccmbwbwr95-lerc-4.0.0
  /nix/store/lbzynp5cixq6plirnww65qlb6blf44x9-libGL-1.7.0
  /nix/store/n6y0apdsfnj8xwb6wv752slh5bng14s1-libGL-1.7.0-dev
  /nix/store/va47490a14gsk28bbk4i3dgyqqvx81vi-libICE-1.1.1
  /nix/store/hqa36pjcdfjm88mwrvzcka4kc906acf6-libICE-1.1.1-dev
  /nix/store/9i9m1v2ji082mf1pzy36a4x6fq0cy06y-libSM-1.2.4
  /nix/store/axz4ckv434pd37ai8l6nww6x9dkwlchv-libSM-1.2.4-dev
  /nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7
  /nix/store/1h1337d98nwp7776wk8nyvkq9cdh5gah-libX11-1.8.7-dev
  /nix/store/x3f8llna521nbh5ds34pim5w6zzy6vi3-libXScrnSaver-1.2.4
  /nix/store/lwnwpi6kp6j7a5g94blg7i4zjrdp1hiz-libXau-1.0.11
  /nix/store/n73hxr1f0vdn2p1l5x5d95hi144fad9c-libXau-1.0.11-dev
  /nix/store/yrdbwgx9yiwf719sra4zr6i60gi76d99-libXcomposite-0.4.6
  /nix/store/iph8d6z6sa5987mrq89s7ln7g3lc0qd8-libXcomposite-0.4.6-dev
  /nix/store/zi7m3bb1g5bcgh6xvx03g006913lajh0-libXcursor-1.2.2
  /nix/store/7kd5y1jpsipj0cqvl54phi0cvkqkjr9i-libXcursor-1.2.2-dev
  /nix/store/ycdy2h33jl5f0a4aibz93bbah75sspmy-libXdamage-1.1.6
  /nix/store/mrzi5dhf76qz0m4kdrcsa86qpr4ipj1v-libXdamage-1.1.6-dev
  /nix/store/p5jzsmmdwwx36xbccpdvrsr9c45v0lqa-libXdmcp-1.1.4
  /nix/store/dfb57qcr05fxcq163bpayvdi51528g57-libXext-1.3.6
  /nix/store/d9w0q9a4mavflx0xl1820wfs9q6hxld3-libXext-1.3.6-dev
  /nix/store/2mvg7wcbj1r439savvj9s7523r104bdi-libXfixes-6.0.1
  /nix/store/fr31iazmb97j4lr77sbi3rb5hsbswzzq-libXfixes-6.0.1-dev
  /nix/store/19nsdfy3njjag4ff8rpj9kzh37w4wk5x-libXft-2.3.8
  /nix/store/0q1p4k8w4291z32n0m2ydq44d0girv4i-libXft-2.3.8-dev
  /nix/store/3lkcpd71p99bfd6mxq231sdglk3i33qi-libXi-1.8.1
  /nix/store/rg4gpdyzvr7v9psvjrq9rd7v34bf042c-libXi-1.8.1-dev
  /nix/store/3qpybcahizmibp39s8y1zqnay264gkyh-libXinerama-1.1.5
  /nix/store/9laip3m5k8291q51lcxyiiivi2f9pi7n-libXinerama-1.1.5-dev
  /nix/store/cm7dihnixzjh1nyg7s4lrzq57mz1acad-libXrandr-1.5.4
  /nix/store/ccf58yf4hga49gjvbqbkkhwyn2f10abz-libXrandr-1.5.4-dev
  /nix/store/xj8l3gy72b7irh76cj1cl0gm3b4xsipr-libXrender-0.9.11
  /nix/store/b5xg48id93xsnx3ssrv2fwacakhwdsln-libXrender-0.9.11-dev
  /nix/store/jkk691f3dhxsq6j0ap0djyilsa8mm6jq-libXtst-1.2.4
  /nix/store/gl9z6ha7rkkd4lj75vx2kkvb48q6wjn3-libXxf86vm-1.1.5
  /nix/store/c00rb3yzgwpk7rqd89mv9c0v1n4fa07z-libXxf86vm-1.1.5-dev
  /nix/store/98l574asrjjnw0by1van3j4m814lzapi-libapparmor-3.1.7
  /nix/store/xlp2804qibh44lbwkmy0cx4iq0h06zdz-libargon2-20190702
  /nix/store/0s3jzd0d3zqqp0zswkbb8sch1s61wqdw-libassuan-2.5.7
  /nix/store/6rl4sxs29wir0x0bcpa29mpj277k3ycq-libbpf-1.3.0
  /nix/store/wblqrq318cphhhm96wpmwrnjzri2njrq-libcbor-0.11.0
  /nix/store/x28p8gjl4vz4q6d11dkimbibpkbddv55-libdaemon-0.14
  /nix/store/nm3kql4n53nly7wqm2dxrbjb40b7z4gz-libdatrie-2019-12-20-lib
  /nix/store/kg80a8q1pdapsmiylvrr5sik9kf7w5rz-libdbusmenu-glib-16.04.0
  /nix/store/wj1nw4637h13mxsm5k6l5qrh52vq82d9-libdeflate-1.19
  /nix/store/ixi9ca45786dq510fk6h7crmi9259qcd-libdrm-2.4.120
  /nix/store/scp3gynipkdzc8qnhk88ks307hzahm6v-libdrm-2.4.120-bin
  /nix/store/njw23bh48h17f4mxb1zywv1gn89brz6r-libdrm-2.4.120-dev
  /nix/store/21hjkmhj76j6kx3ni7x446blv3kb1jn1-libepoxy-1.5.10
  /nix/store/jlqg0qc06nas4qcpqn8w9nnkgsvrxjxp-libevent-2.1.12
  /nix/store/g3m9mvzid3x524il0c3g44l23848ar5j-libffi-3.4.6-dev
  /nix/store/ck2z9aa0kj8spg64axsgnb9d33h459aa-libfido2-1.14.0
  /nix/store/pvp8dfxwkvw0ycyppzx6cagv8h322fpm-libgcrypt-1.10.3
  /nix/store/gs8gcd6i6pl4nvrfw08vz2a0rk07331a-libglvnd-1.7.0
  /nix/store/w39vmhs53w6ai3ybiv1yzsvrsriyx9mq-libglvnd-1.7.0-dev
  /nix/store/qsbnl8gyim4dcg2g82g9lnxigl5bc0ii-libgpg-error-1.48
  /nix/store/0fifc87mrf2scp3p69iqv5ggq17vdg1d-libjpeg-turbo-3.0.2
  /nix/store/fkfqrw1lljznpjdc7hc0l22aq8z69v4k-libjpeg-turbo-3.0.2-bin
  /nix/store/31i0j43d8xcqriz5915vxsm26qawygzb-libjpeg-turbo-3.0.2-dev
  /nix/store/qah814hnziqy967k92kk53h62m7b1sd7-libmicrohttpd-0.9.77
  /nix/store/wm6v2wzc2vsrfa7aljrvvq54j45nsdjh-libmnl-1.0.5
  /nix/store/8bkrvpi3mhjxcfg55pp97xsdpjfjhwzk-libnetfilter_conntrack-1.0.9
  /nix/store/mvc2ivqavawm6b25s95nfzavq5hpm6xh-libnfnetlink-1.0.2
  /nix/store/c5781ysx89pzhy5amq2fa6k8hcmaac0p-libnftnl-1.2.6
  /nix/store/5f940j5sjd4fsbn60rczan31j8f0hnkm-libnl-3.8.0
  /nix/store/rl9wp2byr6kp2x9wg855p88zsxy3gak1-libpaper-1.1.29
  /nix/store/byp8vcsfdsm4c84xwqgzahpyvwjy4500-libpcap-1.10.4
  /nix/store/gq4rv0qcmlnar01krqql6v8d9nhk4hw1-libpciaccess-0.18
  /nix/store/a0krny4xmj3xqc5pbnh1zlwznnsljbw4-libpng-apng-1.6.43
  /nix/store/ic5wzcpy0mbj7qpxg05j8zdihh3yc986-libpng-apng-1.6.43-dev
  /nix/store/5wlrccw3b38f0vri5msqshrgcbp5b6lz-libpwquality-1.4.5-lib
  /nix/store/hmq99fd2lmf3p378rf948bqkghradgl6-librsvg-2.57.92
  /nix/store/pf32h9lmagr7rpjvp996ln833nbmani0-librsvg-2.57.92-dev
  /nix/store/5yszwxpnskpnx1fygndpcbh8sln26xgy-libsecret-0.21.4
  /nix/store/akz155p4aa56ai942ll9hhyhvkrkyav0-libsecret-0.21.4-dev
  /nix/store/hmf4nmykf657qi7i0mra1jsfc7myy6m8-libselinux-3.6
  /nix/store/qdkzi7319hifhmkg004i3sis237i24c1-libsoup-2.74.3
  /nix/store/4j9if04jpxv6wva9llfgbzlvaw53vw2y-libsoup-3.4.4
  /nix/store/jz8g7x4zndlkbfhdk4ww1ch1y9yy1y2d-libtasn1-4.19.0
  /nix/store/13famkhxh2p4zmr03sc81izr9km788xf-libthai-0.1.29
  /nix/store/qiy89110hpiws5z4l9ma49b447yv4jc8-libtiff-4.6.0
  /nix/store/fvishda18x3424wcrxn08iv6g0ajavry-libtiff-4.6.0-bin
  /nix/store/0rj33s3j57rzb6nyyji42gfk8p55lvy9-libtiff-4.6.0-dev
  /nix/store/2zcppqvkn0larqfkcvgb10qljvrqyhyd-libusb-1.0.27
  /nix/store/7adddmw71dr09z1ghhnlm1p48h45hykl-libuv-1.48.0
  /nix/store/hzhvy0s7xbf2bk2gl8v4z9wmwkhaywb8-libuv-1.48.0-dev
  /nix/store/hqvkggqxqslgy2ahp1zswgh7im2kl5im-libxcb-1.16
  /nix/store/7rx4yhjj886kvhzwrg9qggvjxax5q12y-libxcb-1.16-dev
  /nix/store/lgd89akyy4q51hf7cml73avxixy4qgan-libxkbcommon-1.5.0
  /nix/store/62mngwn3xjh1a3q2dvp46yr4rqh6qv8h-libxkbfile-1.1.3
  /nix/store/s260mf2gxgp1nqjw3rs4ybs945mgb3lh-libxkbfile-1.1.3-dev
  /nix/store/zmpw448943piz8vdav28j8dqfy54xwjc-libxshmfence-1.3.2
  /nix/store/chk10nr7lnd55jprx6mqfgy7kc9nmz5f-libxshmfence-1.3.2-dev
  /nix/store/k491acz8rcfhrpivv0rg6q83a14zss2j-linux-pam-1.6.0
  /nix/store/bsspnbz22bfmwqkwihwrqbaxzcm4hhwc-lvm2-2.03.23-lib
  /nix/store/bhfs2c58cvgfmr5lh2j3p5032sy0bg11-mesa-24.0.3
  /nix/store/jhxwa57l6cvs6xp0yl7yhr4ryp05v61z-mesa-24.0.3-dev
  /nix/store/y8xz4w3pi18jw3j8m329827afrwipd24-nettle-3.9.1
  /nix/store/frchj7ynjnj5rwbhhdkwig25lz41y854-nodejs-20.11.1
  /nix/store/i42z83980qw60asdpj2153yd5imqq4lk-npth-1.7
  /nix/store/jk2d5wzlmv08r7lc781s723vdz1ajr8l-nspr-4.35
  /nix/store/kncmv1qa2fzvxqzbz39fp1mka6z73cin-nspr-4.35-dev
  /nix/store/4rxsdvbm74awmrxvyviym3gxl79i9sli-nss-3.90.2
  /nix/store/5y1x5qxclxf2p16gpf4c92jrx61hr783-nss-3.90.2-dev
  /nix/store/wahv257iln3dx7igc5wfshf9234hp5q5-p11-kit-0.25.3
  /nix/store/w7iaprz99m5y0qx54lxwsrirgjgd02ha-pango-1.51.2
  /nix/store/cfjwvbdm6njcp8rlq8h2wcyi4gmivmkl-pango-1.51.2-bin
  /nix/store/m1kx60ln0zyg4nywl8yrpl6zy0g10srl-pango-1.51.2-dev
  /nix/store/3688g4092rcl5r3qzdqgn7d7q2brn5f2-pcsclite-2.0.3-lib
  /nix/store/73lsxaii5sk9zgm7g53mca4a65a9i5xh-pixman-0.43.4
  /nix/store/n7vid2xx7h3arpabsif5jzz3cnsg207n-python3-3.11.8-env
  /nix/store/6a6c58f04183pmnq795lpvn35fdyiaxx-python3.11-pyelftools-0.30
  /nix/store/a59bp2dyvdknp0dq4cxsnzk3h0l66nsb-qrencode-4.1.1
  /nix/store/jm4dzsc9rp6l3wvf0wmh6nj8xfh23mg5-ripgrep-14.1.0
  /nix/store/gby2m7ldr6liwi5yxkn3ch1nil42zq68-shared-mime-info-2.4
  /nix/store/4npvfi1zh3igsgglxqzwg0w7m2h7sr9b-systemd-255.4
  /nix/store/piw1ssc82xhh4dzj9vclmivm82dzs6hi-systemd-255.4-dev
  /nix/store/1birlqjpkhsadz9zxa1in8z1apz7l1x4-systemd-minimal-libs-255.4
  /nix/store/180hmzh77vhw22fawjqpq9i26dlj3zjh-tpm2-tss-4.0.1
  /nix/store/xxvdjzv0i8mahnmf1b1p1krkryn6aw4k-tracker-3.6.0
  /nix/store/w9l9xi7yypwqf97bipm2s74yav1vx1qc-unbound-1.19.2-lib
  /nix/store/ln17rjrvivr9b9306lc8r42mxvq9isyq-unzip-6.0
  /nix/store/blw10rx1cayp2n2pkmyihpipifzgj2xq-wayland-1.22.0
  /nix/store/7py1a0f0c93igyzkg63i22pfrqg92ccs-wayland-1.22.0-bin
  /nix/store/80w55fw51p8qf0bx9ly6sil4n25fppwq-wayland-1.22.0-dev
  /nix/store/14428m87cq985rdqwfzijfsdzbpgl80j-wayland-protocols-1.34
  /nix/store/xf75vg7wcj5947j0g3qc7z8yscsjl73i-wrap-gapps-hook
  /nix/store/z5v0qw0pq6pf39q99anmzrvwcl94p1ww-xkeyboard-config-2.41
  /nix/store/6pclsikg99ddpz9sw4fys897n637wq7l-xorgproto-2023.2
  /nix/store/9zghvnkj49dnz9bdfa81b3h4kyarvzrp-xz-5.4.6-dev
copying path '/nix/store/m9wlk8gkrjpjlwza8nnk1jg90ah18zvl-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/6pclsikg99ddpz9sw4fys897n637wq7l-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mhbk654fr1faxd18z8hmacap0vb9gmmj-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/29405a971if15908r1m5kyn7max6324r-alsa-ucm-conf-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/0i8hhak73jnlilfgfsh1wh0fd53pb0r9-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/glky0wjlb1jc81awd8ddajr4fay1w27w-gsettings-desktop-schemas-45.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nskl23zfhkphfiq756kac9fhfq7rv4cl-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/vbbzviv58w19cf50n8vm4fr197qpf2id-dns-root-data-2023-11-27' from 'https://cache.nixos.org'...
copying path '/nix/store/blw10rx1cayp2n2pkmyihpipifzgj2xq-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ln17rjrvivr9b9306lc8r42mxvq9isyq-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jm4dzsc9rp6l3wvf0wmh6nj8xfh23mg5-ripgrep-14.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w2xlvabc4vjln8fw0anwyarbjqrw6bls-iso-codes-4.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kdiphw3is2i5hkvs3fwp7c5r5iiizpq5-elfutils-0.191' from 'https://cache.nixos.org'...
copying path '/nix/store/ja7w6g3dqgszp4gbyv81005bxpas2chv-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/14428m87cq985rdqwfzijfsdzbpgl80j-wayland-protocols-1.34' from 'https://cache.nixos.org'...
copying path '/nix/store/98l574asrjjnw0by1van3j4m814lzapi-libapparmor-3.1.7' from 'https://cache.nixos.org'...
building '/nix/store/25n9sbh95v64qayjy0na18x3fmr3swx7-VSCode_1.88.0_linux-x64.tar.gz.drv'...
copying path '/nix/store/qihy3qvk033lvsrb4j1bhq6sljjy0phi-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/sk3dl3wh5a8819yblbfkk88l5f628k40-cracklib-2.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/yl786b3zw96sa5fwr7lkd0lyjhvn0zqn-expat-2.6.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7ijnx6r67pslvyawhmpiam4arpncf6vc-fontconfig-2.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i2kf619g02j5p3cd4yh93ilr2d24i4m8-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/li6hvanskij8agwk8vcjlwisvbjpyi0c-binutils-wrapper-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/4ldmrq8by8sndh445x75507564gz7xm9-glibc-iconv-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/sdc4gjhjxj1qqngkacfz102s4nqmwg1m-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/64vnv5yasvpx5lphxgwdkim7fnqcqpim-json-c-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/qwnmd1a9zxfjqgkhv3jyyf86r9jm4gsq-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/6fn21gqdwqd9pgym8zz6kgwx2crs90z9-hwdata-0.380' from 'https://cache.nixos.org'...
copying path '/nix/store/876lq8ad582h6lb118ay9bql66z8jgia-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zgfgckr3hq9ap2rxnlbxk5ccmbwbwr95-lerc-4.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/q36mkn80xlclfgb3ac3xhr41cq6qcppm-alsa-lib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/va47490a14gsk28bbk4i3dgyqqvx81vi-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lwnwpi6kp6j7a5g94blg7i4zjrdp1hiz-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/p5jzsmmdwwx36xbccpdvrsr9c45v0lqa-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/q1z8qhf4gazrf4a1mdhczyn9kj3rccx1-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xlp2804qibh44lbwkmy0cx4iq0h06zdz-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/6rl4sxs29wir0x0bcpa29mpj277k3ycq-libbpf-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wblqrq318cphhhm96wpmwrnjzri2njrq-libcbor-0.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/x28p8gjl4vz4q6d11dkimbibpkbddv55-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/prpdq8v8hvzwy93d9i20nkaq1qasg547-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hqa36pjcdfjm88mwrvzcka4kc906acf6-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9i9m1v2ji082mf1pzy36a4x6fq0cy06y-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/n73hxr1f0vdn2p1l5x5d95hi144fad9c-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nm3kql4n53nly7wqm2dxrbjb40b7z4gz-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/vyfa79pccinnfgz3ggrlp1m4hjpvrvz5-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wj1nw4637h13mxsm5k6l5qrh52vq82d9-libdeflate-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/n1ipj0ymgyd5blk8y19adra67gpc58sw-alsa-lib-1.2.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jlqg0qc06nas4qcpqn8w9nnkgsvrxjxp-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/g3m9mvzid3x524il0c3g44l23848ar5j-libffi-3.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qsbnl8gyim4dcg2g82g9lnxigl5bc0ii-libgpg-error-1.48' from 'https://cache.nixos.org'...
copying path '/nix/store/0fifc87mrf2scp3p69iqv5ggq17vdg1d-libjpeg-turbo-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/wm6v2wzc2vsrfa7aljrvvq54j45nsdjh-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/mvc2ivqavawm6b25s95nfzavq5hpm6xh-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/rl9wp2byr6kp2x9wg855p88zsxy3gak1-libpaper-1.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/5f940j5sjd4fsbn60rczan31j8f0hnkm-libnl-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/axz4ckv434pd37ai8l6nww6x9dkwlchv-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a0krny4xmj3xqc5pbnh1zlwznnsljbw4-libpng-apng-1.6.43' from 'https://cache.nixos.org'...
copying path '/nix/store/hmf4nmykf657qi7i0mra1jsfc7myy6m8-libselinux-3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/jz8g7x4zndlkbfhdk4ww1ch1y9yy1y2d-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/13famkhxh2p4zmr03sc81izr9km788xf-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/gq4rv0qcmlnar01krqql6v8d9nhk4hw1-libpciaccess-0.18' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.88.0/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/7adddmw71dr09z1ghhnlm1p48h45hykl-libuv-1.48.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hqvkggqxqslgy2ahp1zswgh7im2kl5im-libxcb-1.16' from 'https://cache.nixos.org'...
100   163  100   163    0     0   1290      0 --:--:-- --:--:-- --:--:--  1293
copying path '/nix/store/zmpw448943piz8vdav28j8dqfy54xwjc-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/k491acz8rcfhrpivv0rg6q83a14zss2j-linux-pam-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c5781ysx89pzhy5amq2fa6k8hcmaac0p-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/8bkrvpi3mhjxcfg55pp97xsdpjfjhwzk-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/y8xz4w3pi18jw3j8m329827afrwipd24-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/0s3jzd0d3zqqp0zswkbb8sch1s61wqdw-libassuan-2.5.7' from 'https://cache.nixos.org'...
copying path '/nix/store/pvp8dfxwkvw0ycyppzx6cagv8h322fpm-libgcrypt-1.10.3' from 'https://cache.nixos.org'...
copying path '/nix/store/fkfqrw1lljznpjdc7hc0l22aq8z69v4k-libjpeg-turbo-3.0.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/byp8vcsfdsm4c84xwqgzahpyvwjy4500-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/qiy89110hpiws5z4l9ma49b447yv4jc8-libtiff-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bwz8fn0nkgnc932q63qx7nacd78ylsll-freetype-2.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ixi9ca45786dq510fk6h7crmi9259qcd-libdrm-2.4.120' from 'https://cache.nixos.org'...
copying path '/nix/store/ic5wzcpy0mbj7qpxg05j8zdihh3yc986-libpng-apng-1.6.43-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/q6jyzkl2f1capj5yc0rq65i0zfm9b82k-glib-2.78.4' from 'https://cache.nixos.org'...
copying path '/nix/store/i42z83980qw60asdpj2153yd5imqq4lk-npth-1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/chk10nr7lnd55jprx6mqfgy7kc9nmz5f-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hzhvy0s7xbf2bk2gl8v4z9wmwkhaywb8-libuv-1.48.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/31i0j43d8xcqriz5915vxsm26qawygzb-libjpeg-turbo-3.0.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wahv257iln3dx7igc5wfshf9234hp5q5-p11-kit-0.25.3' from 'https://cache.nixos.org'...
copying path '/nix/store/jk2d5wzlmv08r7lc781s723vdz1ajr8l-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/3688g4092rcl5r3qzdqgn7d7q2brn5f2-pcsclite-2.0.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/73lsxaii5sk9zgm7g53mca4a65a9i5xh-pixman-0.43.4' from 'https://cache.nixos.org'...
copying path '/nix/store/a59bp2dyvdknp0dq4cxsnzk3h0l66nsb-qrencode-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6a6c58f04183pmnq795lpvn35fdyiaxx-python3.11-pyelftools-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/scp3gynipkdzc8qnhk88ks307hzahm6v-libdrm-2.4.120-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/fvishda18x3424wcrxn08iv6g0ajavry-libtiff-4.6.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/p6a17i2crn6pfk0cbmd3kmlnk0f0qjgf-iptables-1.8.10' from 'https://cache.nixos.org'...
copying path '/nix/store/8qy3kmyzyqnplqbfil13pbq50dnkrydp-gnupg-2.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/bnnabzr870rqri4bbhrd1h6rxdbyic70-fontconfig-2.15.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/5wlrccw3b38f0vri5msqshrgcbp5b6lz-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/8kwwg4zrlvj3kyxpf0p55b05a3h0lr09-freetype-2.13.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7rx4yhjj886kvhzwrg9qggvjxax5q12y-libxcb-1.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/njw23bh48h17f4mxb1zywv1gn89brz6r-libdrm-2.4.120-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/180hmzh77vhw22fawjqpq9i26dlj3zjh-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1birlqjpkhsadz9zxa1in8z1apz7l1x4-systemd-minimal-libs-255.4' from 'https://cache.nixos.org'...
copying path '/nix/store/kncmv1qa2fzvxqzbz39fp1mka6z73cin-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bhfs2c58cvgfmr5lh2j3p5032sy0bg11-mesa-24.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/4zhs3h7sd8jn1w1yfzyjqzisxrcn8lyf-fontconfig-2.15.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/8mbdbf42v0hn72yrsk16z4mkyg7kn87m-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9zghvnkj49dnz9bdfa81b3h4kyarvzrp-xz-5.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w9l9xi7yypwqf97bipm2s74yav1vx1qc-unbound-1.19.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/z5v0qw0pq6pf39q99anmzrvwcl94p1ww-xkeyboard-config-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/7py1a0f0c93igyzkg63i22pfrqg92ccs-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/cjsvyimzvhzrmkz7v05wj5jzg1f4gq2i-fontconfig-2.15.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/80w55fw51p8qf0bx9ly6sil4n25fppwq-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0rj33s3j57rzb6nyyji42gfk8p55lvy9-libtiff-4.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n7vid2xx7h3arpabsif5jzz3cnsg207n-python3-3.11.8-env' from 'https://cache.nixos.org'...
copying path '/nix/store/2zcppqvkn0larqfkcvgb10qljvrqyhyd-libusb-1.0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/ck2z9aa0kj8spg64axsgnb9d33h459aa-libfido2-1.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bsspnbz22bfmwqkwihwrqbaxzcm4hhwc-lvm2-2.03.23-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/yrdbwgx9yiwf719sra4zr6i60gi76d99-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/1h1337d98nwp7776wk8nyvkq9cdh5gah-libX11-1.8.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/62mngwn3xjh1a3q2dvp46yr4rqh6qv8h-libxkbfile-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/dfb57qcr05fxcq163bpayvdi51528g57-libXext-1.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/2mvg7wcbj1r439savvj9s7523r104bdi-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xj8l3gy72b7irh76cj1cl0gm3b4xsipr-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/qdah6gc69156iqaaji3hk2ryfckg5k9y-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/19nsdfy3njjag4ff8rpj9kzh37w4wk5x-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/ycdy2h33jl5f0a4aibz93bbah75sspmy-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/zi7m3bb1g5bcgh6xvx03g006913lajh0-libXcursor-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/f6y9129l5bv6i58aah4ikk9khm8xbiji-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/b5xg48id93xsnx3ssrv2fwacakhwdsln-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fr31iazmb97j4lr77sbi3rb5hsbswzzq-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
100  136M  100  136M    0     0   136M      0 --:--:-- --:--:-- --:--:--  165M
copying path '/nix/store/x3f8llna521nbh5ds34pim5w6zzy6vi3-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/d9w0q9a4mavflx0xl1820wfs9q6hxld3-libXext-1.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3lkcpd71p99bfd6mxq231sdglk3i33qi-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3qpybcahizmibp39s8y1zqnay264gkyh-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/cm7dihnixzjh1nyg7s4lrzq57mz1acad-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/gl9z6ha7rkkd4lj75vx2kkvb48q6wjn3-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/gs8gcd6i6pl4nvrfw08vz2a0rk07331a-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6chnxa02a953jvblbyyyfa8kfd2zp5l5-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/6z5l4qs7jqfcx3sdjlwscf8apfxc7srw-cairo-1.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nhrknspgqhm6r91p7jdq94lfm09h6adx-cryptsetup-2.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/97vmhshyk6k22zyn31jzzcsrrrk83g6h-dbus-1.14.10' from 'https://cache.nixos.org'...
copying path '/nix/store/4w42z3xzhsr0zxqy9w3mag42n73n1xwz-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/gq0aywn06q2w4ga71m73sqcsfhwl6mbb-desktop-file-utils-0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/9wl0rx7wn7chgicphfqn1r2dms7rvdbg-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/hdq5dn9h6miifdsjvdmrcgbzqwiad62v-glib-2.78.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/dd8fg7jpbbgx53k3fnssr6yhsbn01lhr-gnutls-3.8.4' from 'https://cache.nixos.org'...
copying path '/nix/store/gq09qzwrnbqqldazwfcqsa9mq7lsbxii-harfbuzz-8.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/973nj9j5hlf4nyhiabv5h1byni9i7y3l-json-glib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/iph8d6z6sa5987mrq89s7ln7g3lc0qd8-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mrzi5dhf76qz0m4kdrcsa86qpr4ipj1v-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7kd5y1jpsipj0cqvl54phi0cvkqkjr9i-libXcursor-1.2.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0q1p4k8w4291z32n0m2ydq44d0girv4i-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rg4gpdyzvr7v9psvjrq9rd7v34bf042c-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
building '/nix/store/8n1nwvx5knj5i68mi7jcz4yxqgihx9z3-code-url-handler.desktop.drv'...
building '/nix/store/yvr10yfpjkd1q765ci4jncdcdki5f4kk-code.desktop.drv'...
copying path '/nix/store/9laip3m5k8291q51lcxyiiivi2f9pi7n-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jkk691f3dhxsq6j0ap0djyilsa8mm6jq-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ccf58yf4hga49gjvbqbkkhwyn2f10abz-libXrandr-1.5.4-dev' from 'https://cache.nixos.org'...
/nix/store/0l0bwcixgiabjsvddrdyzzn5vgydv2g6-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/z1xzvmw2bzzk3x403zab39lq0r2sxbkw-glib-2.78.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c00rb3yzgwpk7rqd89mv9c0v1n4fa07z-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/40p483s8gvk9z6rvii9957b732wndzkd-dbus-1.14.10-dev' from 'https://cache.nixos.org'...
/nix/store/pa3h5hshcp6ir62sf46zhm9wb4i3w0ld-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/lbzynp5cixq6plirnww65qlb6blf44x9-libGL-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kg80a8q1pdapsmiylvrr5sik9kf7w5rz-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w39vmhs53w6ai3ybiv1yzsvrsriyx9mq-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qdkzi7319hifhmkg004i3sis237i24c1-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/4j9if04jpxv6wva9llfgbzlvaw53vw2y-libsoup-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/lgd89akyy4q51hf7cml73avxixy4qgan-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5yszwxpnskpnx1fygndpcbh8sln26xgy-libsecret-0.21.4' from 'https://cache.nixos.org'...
copying path '/nix/store/s260mf2gxgp1nqjw3rs4ybs945mgb3lh-libxkbfile-1.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yngr12ly47y8c01f706brn8y7y09s9q7-gobject-introspection-1.78.1' from 'https://cache.nixos.org'...
copying path '/nix/store/frchj7ynjnj5rwbhhdkwig25lz41y854-nodejs-20.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jhxwa57l6cvs6xp0yl7yhr4ryp05v61z-mesa-24.0.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4rxsdvbm74awmrxvyviym3gxl79i9sli-nss-3.90.2' from 'https://cache.nixos.org'...
copying path '/nix/store/21hjkmhj76j6kx3ni7x446blv3kb1jn1-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/gby2m7ldr6liwi5yxkn3ch1nil42zq68-shared-mime-info-2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/h2s1xi1hi743dmjmqg0yj61mrnr60wvy-cups-2.4.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/qah814hnziqy967k92kk53h62m7b1sd7-libmicrohttpd-0.9.77' from 'https://cache.nixos.org'...
copying path '/nix/store/86flfz614gqln2znq398351jkbx93cd4-harfbuzz-8.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w7iaprz99m5y0qx54lxwsrirgjgd02ha-pango-1.51.2' from 'https://cache.nixos.org'...
copying path '/nix/store/n6y0apdsfnj8xwb6wv752slh5bng14s1-libGL-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xxvdjzv0i8mahnmf1b1p1krkryn6aw4k-tracker-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4npvfi1zh3igsgglxqzwg0w7m2h7sr9b-systemd-255.4' from 'https://cache.nixos.org'...
copying path '/nix/store/y66wf2widknj05vg13lcmipdsl9xzlk0-cairo-1.18.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fbz0bx2sixjn963jqkjjphdcrm3ig268-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/akz155p4aa56ai942ll9hhyhvkrkyav0-libsecret-0.21.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5y1x5qxclxf2p16gpf4c92jrx61hr783-nss-3.90.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n2bjjysvzw9vpbijx3a1n3fzh0jqvq25-cups-2.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/cfjwvbdm6njcp8rlq8h2wcyi4gmivmkl-pango-1.51.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hmq99fd2lmf3p378rf948bqkghradgl6-librsvg-2.57.92' from 'https://cache.nixos.org'...
copying path '/nix/store/m1kx60ln0zyg4nywl8yrpl6zy0g10srl-pango-1.51.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bbni8mhs4qm9v5ijfbv6nfas8vg567hx-cups-2.4.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pf32h9lmagr7rpjvp996ln833nbmani0-librsvg-2.57.92-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k6w1cjkpmpsmw39rqncw7vwyzdrykd8v-at-spi2-core-2.50.2' from 'https://cache.nixos.org'...
copying path '/nix/store/piw1ssc82xhh4dzj9vclmivm82dzs6hi-systemd-255.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qwyb3rpa682bjhmbvqwl776733sg4n2y-at-spi2-core-2.50.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/207cqakykajjglbs6mwrprijwkanhnzz-gtk+3-3.24.41' from 'https://cache.nixos.org'...
copying path '/nix/store/9s298pi4pw2njvp8jhx3wqmcf8rkchh1-gtk+3-3.24.41-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xf75vg7wcj5947j0g3qc7z8yscsjl73i-wrap-gapps-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/7vqpnszn87r7izcql6g27pyp42mx6i19-electron-asar-3.2.4' from 'https://cache.nixos.org'...
building '/nix/store/4bf95kszjv9fn1hy17b6ifczm18il8q0-vscode-1.88.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/r3vpr94m7ja17chl9nqcbxrchyvpkc2g-VSCode_1.88.0_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1712150767 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/bin/code-tunnel
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/chrome-sandbox
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/libvulkan.so.1
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/libEGL.so
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/code
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/libGLESv2.so
shrinking /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/libffmpeg.so
checking for references to /build/ in /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0...
patching script interpreter paths in /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/ln17rjrvivr9b9306lc8r42mxvq9isyq-unzip-6.0/lib'),
          PosixPath('/nix/store/f6y9129l5bv6i58aah4ikk9khm8xbiji-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/li6hvanskij8agwk8vcjlwisvbjpyi0c-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/7vqpnszn87r7izcql6g27pyp42mx6i19-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/xf75vg7wcj5947j0g3qc7z8yscsjl73i-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/5vp1akv51nisf9p0b9lmf1cm4w6k8313-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/r5sxdrshpkkd6z44j67nkxncbfcspx8a-die-hook/lib'),
          PosixPath('/nix/store/9s298pi4pw2njvp8jhx3wqmcf8rkchh1-gtk+3-3.24.41-dev/lib'),
          PosixPath('/nix/store/qwyb3rpa682bjhmbvqwl776733sg4n2y-at-spi2-core-2.50.2-dev/lib'),
          PosixPath('/nix/store/40p483s8gvk9z6rvii9957b732wndzkd-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/yl786b3zw96sa5fwr7lkd0lyjhvn0zqn-expat-2.6.2-dev/lib'),
          PosixPath('/nix/store/vcxkk3l25hlix62aivl2prfhpczrvymp-expat-2.6.2/lib'),
          PosixPath('/nix/store/qdah6gc69156iqaaji3hk2ryfckg5k9y-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/97vmhshyk6k22zyn31jzzcsrrrk83g6h-dbus-1.14.10/lib'),
          PosixPath('/nix/store/z1xzvmw2bzzk3x403zab39lq0r2sxbkw-glib-2.78.4-dev/lib'),
          PosixPath('/nix/store/znghzib6sz0pnpq5b6k2rl3r7wdcjvjw-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/zph9xw0drmq3rl2ik5slg0n2frw9lw5m-zlib-1.3.1/lib'),
          PosixPath('/nix/store/g3m9mvzid3x524il0c3g44l23848ar5j-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/f8ipgi6l1n1c0wr1r5aj40phnd6fkmv8-libffi-3.4.6/lib'),
          PosixPath('/nix/store/qjb0xvlkzdbrxxasmajw93phx3wh8vq6-gettext-0.21.1/lib'),
          PosixPath('/nix/store/4ldmrq8by8sndh445x75507564gz7xm9-glibc-iconv-2.39/lib'),
          PosixPath('/nix/store/hdq5dn9h6miifdsjvdmrcgbzqwiad62v-glib-2.78.4-bin/lib'),
          PosixPath('/nix/store/q6jyzkl2f1capj5yc0rq65i0zfm9b82k-glib-2.78.4/lib'),
          PosixPath('/nix/store/k6w1cjkpmpsmw39rqncw7vwyzdrykd8v-at-spi2-core-2.50.2/lib'),
          PosixPath('/nix/store/y66wf2widknj05vg13lcmipdsl9xzlk0-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/cjsvyimzvhzrmkz7v05wj5jzg1f4gq2i-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/8kwwg4zrlvj3kyxpf0p55b05a3h0lr09-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/i2kf619g02j5p3cd4yh93ilr2d24i4m8-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/3bdjxil2cz8dkd6l5sf4qalla762m99d-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/qalpwiwbrqfn9nynp7qm8sif2rqzcpxd-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/fbkrax280ivbrr85q8a96fygr6abi610-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/s279kslfwqlnx79df9ygj9f758x3skda-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/1jkcwwkl65zv2nin2r7xqpjcb9g80mfm-brotli-1.1.0/lib'),
          PosixPath('/nix/store/ic5wzcpy0mbj7qpxg05j8zdihh3yc986-libpng-apng-1.6.43-dev/lib'),
          PosixPath('/nix/store/a0krny4xmj3xqc5pbnh1zlwznnsljbw4-libpng-apng-1.6.43/lib'),
          PosixPath('/nix/store/bwz8fn0nkgnc932q63qx7nacd78ylsll-freetype-2.13.2/lib'),
          PosixPath('/nix/store/4zhs3h7sd8jn1w1yfzyjqzisxrcn8lyf-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/bnnabzr870rqri4bbhrd1h6rxdbyic70-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/73lsxaii5sk9zgm7g53mca4a65a9i5xh-pixman-0.43.4/lib'),
          PosixPath('/nix/store/d9w0q9a4mavflx0xl1820wfs9q6hxld3-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/6pclsikg99ddpz9sw4fys897n637wq7l-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/n73hxr1f0vdn2p1l5x5d95hi144fad9c-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/lwnwpi6kp6j7a5g94blg7i4zjrdp1hiz-libXau-1.0.11/lib'),
          PosixPath('/nix/store/dfb57qcr05fxcq163bpayvdi51528g57-libXext-1.3.6/lib'),
          PosixPath('/nix/store/b5xg48id93xsnx3ssrv2fwacakhwdsln-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/1h1337d98nwp7776wk8nyvkq9cdh5gah-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/7rx4yhjj886kvhzwrg9qggvjxax5q12y-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/hqvkggqxqslgy2ahp1zswgh7im2kl5im-libxcb-1.16/lib'),
          PosixPath('/nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7/lib'),
          PosixPath('/nix/store/xj8l3gy72b7irh76cj1cl0gm3b4xsipr-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/6z5l4qs7jqfcx3sdjlwscf8apfxc7srw-cairo-1.18.0/lib'),
          PosixPath('/nix/store/q1z8qhf4gazrf4a1mdhczyn9kj3rccx1-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/qihy3qvk033lvsrb4j1bhq6sljjy0phi-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/fbz0bx2sixjn963jqkjjphdcrm3ig268-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/0rj33s3j57rzb6nyyji42gfk8p55lvy9-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/wj1nw4637h13mxsm5k6l5qrh52vq82d9-libdeflate-1.19/lib'),
          PosixPath('/nix/store/31i0j43d8xcqriz5915vxsm26qawygzb-libjpeg-turbo-3.0.2-dev/lib'),
          PosixPath('/nix/store/fkfqrw1lljznpjdc7hc0l22aq8z69v4k-libjpeg-turbo-3.0.2-bin/lib'),
          PosixPath('/nix/store/0fifc87mrf2scp3p69iqv5ggq17vdg1d-libjpeg-turbo-3.0.2/lib'),
          PosixPath('/nix/store/9zghvnkj49dnz9bdfa81b3h4kyarvzrp-xz-5.4.6-dev/lib'),
          PosixPath('/nix/store/jdg5lv2j7d765h8pn73qz72lilxrcb5x-xz-5.4.6-bin/lib'),
          PosixPath('/nix/store/g1blmfb2qsy6wk811vr04hzw90c0asgy-xz-5.4.6/lib'),
          PosixPath('/nix/store/fvishda18x3424wcrxn08iv6g0ajavry-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/qiy89110hpiws5z4l9ma49b447yv4jc8-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/9wl0rx7wn7chgicphfqn1r2dms7rvdbg-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/glky0wjlb1jc81awd8ddajr4fay1w27w-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/hqa36pjcdfjm88mwrvzcka4kc906acf6-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/va47490a14gsk28bbk4i3dgyqqvx81vi-libICE-1.1.1/lib'),
          PosixPath('/nix/store/axz4ckv434pd37ai8l6nww6x9dkwlchv-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/9i9m1v2ji082mf1pzy36a4x6fq0cy06y-libSM-1.2.4/lib'),
          PosixPath('/nix/store/iph8d6z6sa5987mrq89s7ln7g3lc0qd8-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/fr31iazmb97j4lr77sbi3rb5hsbswzzq-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/2mvg7wcbj1r439savvj9s7523r104bdi-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/yrdbwgx9yiwf719sra4zr6i60gi76d99-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/7kd5y1jpsipj0cqvl54phi0cvkqkjr9i-libXcursor-1.2.2-dev/lib'),
          PosixPath('/nix/store/zi7m3bb1g5bcgh6xvx03g006913lajh0-libXcursor-1.2.2/lib'),
          PosixPath('/nix/store/mrzi5dhf76qz0m4kdrcsa86qpr4ipj1v-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/ycdy2h33jl5f0a4aibz93bbah75sspmy-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/rg4gpdyzvr7v9psvjrq9rd7v34bf042c-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/3lkcpd71p99bfd6mxq231sdglk3i33qi-libXi-1.8.1/lib'),
          PosixPath('/nix/store/ccf58yf4hga49gjvbqbkkhwyn2f10abz-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/cm7dihnixzjh1nyg7s4lrzq57mz1acad-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/m1kx60ln0zyg4nywl8yrpl6zy0g10srl-pango-1.51.2-dev/lib'),
          PosixPath('/nix/store/86flfz614gqln2znq398351jkbx93cd4-harfbuzz-8.3.0-dev/lib'),
          PosixPath('/nix/store/prpdq8v8hvzwy93d9i20nkaq1qasg547-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/sdc4gjhjxj1qqngkacfz102s4nqmwg1m-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/gq09qzwrnbqqldazwfcqsa9mq7lsbxii-harfbuzz-8.3.0/lib'),
          PosixPath('/nix/store/0q1p4k8w4291z32n0m2ydq44d0girv4i-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/19nsdfy3njjag4ff8rpj9kzh37w4wk5x-libXft-2.3.8/lib'),
          PosixPath('/nix/store/cfjwvbdm6njcp8rlq8h2wcyi4gmivmkl-pango-1.51.2-bin/lib'),
          PosixPath('/nix/store/w7iaprz99m5y0qx54lxwsrirgjgd02ha-pango-1.51.2/lib'),
          PosixPath('/nix/store/n6y0apdsfnj8xwb6wv752slh5bng14s1-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/lbzynp5cixq6plirnww65qlb6blf44x9-libGL-1.7.0/lib'),
          PosixPath('/nix/store/gs8gcd6i6pl4nvrfw08vz2a0rk07331a-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/w39vmhs53w6ai3ybiv1yzsvrsriyx9mq-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/80w55fw51p8qf0bx9ly6sil4n25fppwq-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/7py1a0f0c93igyzkg63i22pfrqg92ccs-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/blw10rx1cayp2n2pkmyihpipifzgj2xq-wayland-1.22.0/lib'),
          PosixPath('/nix/store/14428m87cq985rdqwfzijfsdzbpgl80j-wayland-protocols-1.34/lib'),
          PosixPath('/nix/store/9laip3m5k8291q51lcxyiiivi2f9pi7n-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/3qpybcahizmibp39s8y1zqnay264gkyh-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/bbni8mhs4qm9v5ijfbv6nfas8vg567hx-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/vyfa79pccinnfgz3ggrlp1m4hjpvrvz5-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/876lq8ad582h6lb118ay9bql66z8jgia-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/h2s1xi1hi743dmjmqg0yj61mrnr60wvy-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/n2bjjysvzw9vpbijx3a1n3fzh0jqvq25-cups-2.4.7/lib'),
          PosixPath('/nix/store/207cqakykajjglbs6mwrprijwkanhnzz-gtk+3-3.24.41/lib'),
          PosixPath('/nix/store/pf32h9lmagr7rpjvp996ln833nbmani0-librsvg-2.57.92-dev/lib'),
          PosixPath('/nix/store/hmq99fd2lmf3p378rf948bqkghradgl6-librsvg-2.57.92/lib'),
          PosixPath('/nix/store/43n2dxi419b1jgv2bq1xg7y6n8k66xpb-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/9la7flpks9z89djvmmblzzs4fqvhwgzg-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/jsjfmx7r6cpyixxsg7bjl5cy3y8hw7k7-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/4w42z3xzhsr0zxqy9w3mag42n73n1xwz-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/akz155p4aa56ai942ll9hhyhvkrkyav0-libsecret-0.21.4-dev/lib'),
          PosixPath('/nix/store/5yszwxpnskpnx1fygndpcbh8sln26xgy-libsecret-0.21.4/lib'),
          PosixPath('/nix/store/x3f8llna521nbh5ds34pim5w6zzy6vi3-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/chk10nr7lnd55jprx6mqfgy7kc9nmz5f-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/zmpw448943piz8vdav28j8dqfy54xwjc-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/n1ipj0ymgyd5blk8y19adra67gpc58sw-alsa-lib-1.2.11-dev/lib'),
          PosixPath('/nix/store/q36mkn80xlclfgb3ac3xhr41cq6qcppm-alsa-lib-1.2.11/lib'),
          PosixPath('/nix/store/wb4q4g5fi2q7zdl09x5bmzrc27j4jqzv-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/jhxwa57l6cvs6xp0yl7yhr4ryp05v61z-mesa-24.0.3-dev/lib'),
          PosixPath('/nix/store/c00rb3yzgwpk7rqd89mv9c0v1n4fa07z-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/gl9z6ha7rkkd4lj75vx2kkvb48q6wjn3-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/njw23bh48h17f4mxb1zywv1gn89brz6r-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/scp3gynipkdzc8qnhk88ks307hzahm6v-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/ixi9ca45786dq510fk6h7crmi9259qcd-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/bhfs2c58cvgfmr5lh2j3p5032sy0bg11-mesa-24.0.3/lib'),
          PosixPath('/nix/store/5y1x5qxclxf2p16gpf4c92jrx61hr783-nss-3.90.2-dev/lib'),
          PosixPath('/nix/store/kncmv1qa2fzvxqzbz39fp1mka6z73cin-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/jk2d5wzlmv08r7lc781s723vdz1ajr8l-nspr-4.35/lib'),
          PosixPath('/nix/store/4rxsdvbm74awmrxvyviym3gxl79i9sli-nss-3.90.2/lib'),
          PosixPath('/nix/store/piw1ssc82xhh4dzj9vclmivm82dzs6hi-systemd-255.4-dev/lib'),
          PosixPath('/nix/store/4npvfi1zh3igsgglxqzwg0w7m2h7sr9b-systemd-255.4/lib'),
          PosixPath('/nix/store/s260mf2gxgp1nqjw3rs4ybs945mgb3lh-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/62mngwn3xjh1a3q2dvp46yr4rqh6qv8h-libxkbfile-1.1.3/lib'),
          PosixPath('/nix/store/ln17rjrvivr9b9306lc8r42mxvq9isyq-unzip-6.0/lib'),
          PosixPath('/nix/store/f6y9129l5bv6i58aah4ikk9khm8xbiji-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/li6hvanskij8agwk8vcjlwisvbjpyi0c-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/7vqpnszn87r7izcql6g27pyp42mx6i19-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/xf75vg7wcj5947j0g3qc7z8yscsjl73i-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/5vp1akv51nisf9p0b9lmf1cm4w6k8313-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/r5sxdrshpkkd6z44j67nkxncbfcspx8a-die-hook/lib'),
          PosixPath('/nix/store/9s298pi4pw2njvp8jhx3wqmcf8rkchh1-gtk+3-3.24.41-dev/lib'),
          PosixPath('/nix/store/qwyb3rpa682bjhmbvqwl776733sg4n2y-at-spi2-core-2.50.2-dev/lib'),
          PosixPath('/nix/store/40p483s8gvk9z6rvii9957b732wndzkd-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/yl786b3zw96sa5fwr7lkd0lyjhvn0zqn-expat-2.6.2-dev/lib'),
          PosixPath('/nix/store/vcxkk3l25hlix62aivl2prfhpczrvymp-expat-2.6.2/lib'),
          PosixPath('/nix/store/qdah6gc69156iqaaji3hk2ryfckg5k9y-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/97vmhshyk6k22zyn31jzzcsrrrk83g6h-dbus-1.14.10/lib'),
          PosixPath('/nix/store/z1xzvmw2bzzk3x403zab39lq0r2sxbkw-glib-2.78.4-dev/lib'),
          PosixPath('/nix/store/znghzib6sz0pnpq5b6k2rl3r7wdcjvjw-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/zph9xw0drmq3rl2ik5slg0n2frw9lw5m-zlib-1.3.1/lib'),
          PosixPath('/nix/store/g3m9mvzid3x524il0c3g44l23848ar5j-libffi-3.4.6-dev/lib'),
          PosixPath('/nix/store/f8ipgi6l1n1c0wr1r5aj40phnd6fkmv8-libffi-3.4.6/lib'),
          PosixPath('/nix/store/qjb0xvlkzdbrxxasmajw93phx3wh8vq6-gettext-0.21.1/lib'),
          PosixPath('/nix/store/4ldmrq8by8sndh445x75507564gz7xm9-glibc-iconv-2.39/lib'),
          PosixPath('/nix/store/hdq5dn9h6miifdsjvdmrcgbzqwiad62v-glib-2.78.4-bin/lib'),
          PosixPath('/nix/store/q6jyzkl2f1capj5yc0rq65i0zfm9b82k-glib-2.78.4/lib'),
          PosixPath('/nix/store/k6w1cjkpmpsmw39rqncw7vwyzdrykd8v-at-spi2-core-2.50.2/lib'),
          PosixPath('/nix/store/y66wf2widknj05vg13lcmipdsl9xzlk0-cairo-1.18.0-dev/lib'),
          PosixPath('/nix/store/cjsvyimzvhzrmkz7v05wj5jzg1f4gq2i-fontconfig-2.15.0-dev/lib'),
          PosixPath('/nix/store/8kwwg4zrlvj3kyxpf0p55b05a3h0lr09-freetype-2.13.2-dev/lib'),
          PosixPath('/nix/store/i2kf619g02j5p3cd4yh93ilr2d24i4m8-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/3bdjxil2cz8dkd6l5sf4qalla762m99d-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/qalpwiwbrqfn9nynp7qm8sif2rqzcpxd-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/fbkrax280ivbrr85q8a96fygr6abi610-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/s279kslfwqlnx79df9ygj9f758x3skda-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/1jkcwwkl65zv2nin2r7xqpjcb9g80mfm-brotli-1.1.0/lib'),
          PosixPath('/nix/store/ic5wzcpy0mbj7qpxg05j8zdihh3yc986-libpng-apng-1.6.43-dev/lib'),
          PosixPath('/nix/store/a0krny4xmj3xqc5pbnh1zlwznnsljbw4-libpng-apng-1.6.43/lib'),
          PosixPath('/nix/store/bwz8fn0nkgnc932q63qx7nacd78ylsll-freetype-2.13.2/lib'),
          PosixPath('/nix/store/4zhs3h7sd8jn1w1yfzyjqzisxrcn8lyf-fontconfig-2.15.0-bin/lib'),
          PosixPath('/nix/store/bnnabzr870rqri4bbhrd1h6rxdbyic70-fontconfig-2.15.0-lib/lib'),
          PosixPath('/nix/store/73lsxaii5sk9zgm7g53mca4a65a9i5xh-pixman-0.43.4/lib'),
          PosixPath('/nix/store/d9w0q9a4mavflx0xl1820wfs9q6hxld3-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/6pclsikg99ddpz9sw4fys897n637wq7l-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/n73hxr1f0vdn2p1l5x5d95hi144fad9c-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/lwnwpi6kp6j7a5g94blg7i4zjrdp1hiz-libXau-1.0.11/lib'),
          PosixPath('/nix/store/dfb57qcr05fxcq163bpayvdi51528g57-libXext-1.3.6/lib'),
          PosixPath('/nix/store/b5xg48id93xsnx3ssrv2fwacakhwdsln-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/1h1337d98nwp7776wk8nyvkq9cdh5gah-libX11-1.8.7-dev/lib'),
          PosixPath('/nix/store/7rx4yhjj886kvhzwrg9qggvjxax5q12y-libxcb-1.16-dev/lib'),
          PosixPath('/nix/store/hqvkggqxqslgy2ahp1zswgh7im2kl5im-libxcb-1.16/lib'),
          PosixPath('/nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7/lib'),
          PosixPath('/nix/store/xj8l3gy72b7irh76cj1cl0gm3b4xsipr-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/6z5l4qs7jqfcx3sdjlwscf8apfxc7srw-cairo-1.18.0/lib'),
          PosixPath('/nix/store/q1z8qhf4gazrf4a1mdhczyn9kj3rccx1-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/qihy3qvk033lvsrb4j1bhq6sljjy0phi-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/fbz0bx2sixjn963jqkjjphdcrm3ig268-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/0rj33s3j57rzb6nyyji42gfk8p55lvy9-libtiff-4.6.0-dev/lib'),
          PosixPath('/nix/store/wj1nw4637h13mxsm5k6l5qrh52vq82d9-libdeflate-1.19/lib'),
          PosixPath('/nix/store/31i0j43d8xcqriz5915vxsm26qawygzb-libjpeg-turbo-3.0.2-dev/lib'),
          PosixPath('/nix/store/fkfqrw1lljznpjdc7hc0l22aq8z69v4k-libjpeg-turbo-3.0.2-bin/lib'),
          PosixPath('/nix/store/0fifc87mrf2scp3p69iqv5ggq17vdg1d-libjpeg-turbo-3.0.2/lib'),
          PosixPath('/nix/store/9zghvnkj49dnz9bdfa81b3h4kyarvzrp-xz-5.4.6-dev/lib'),
          PosixPath('/nix/store/jdg5lv2j7d765h8pn73qz72lilxrcb5x-xz-5.4.6-bin/lib'),
          PosixPath('/nix/store/g1blmfb2qsy6wk811vr04hzw90c0asgy-xz-5.4.6/lib'),
          PosixPath('/nix/store/fvishda18x3424wcrxn08iv6g0ajavry-libtiff-4.6.0-bin/lib'),
          PosixPath('/nix/store/qiy89110hpiws5z4l9ma49b447yv4jc8-libtiff-4.6.0/lib'),
          PosixPath('/nix/store/9wl0rx7wn7chgicphfqn1r2dms7rvdbg-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/glky0wjlb1jc81awd8ddajr4fay1w27w-gsettings-desktop-schemas-45.0/lib'),
          PosixPath('/nix/store/hqa36pjcdfjm88mwrvzcka4kc906acf6-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/va47490a14gsk28bbk4i3dgyqqvx81vi-libICE-1.1.1/lib'),
          PosixPath('/nix/store/axz4ckv434pd37ai8l6nww6x9dkwlchv-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/9i9m1v2ji082mf1pzy36a4x6fq0cy06y-libSM-1.2.4/lib'),
          PosixPath('/nix/store/iph8d6z6sa5987mrq89s7ln7g3lc0qd8-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/fr31iazmb97j4lr77sbi3rb5hsbswzzq-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/2mvg7wcbj1r439savvj9s7523r104bdi-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/yrdbwgx9yiwf719sra4zr6i60gi76d99-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/7kd5y1jpsipj0cqvl54phi0cvkqkjr9i-libXcursor-1.2.2-dev/lib'),
          PosixPath('/nix/store/zi7m3bb1g5bcgh6xvx03g006913lajh0-libXcursor-1.2.2/lib'),
          PosixPath('/nix/store/mrzi5dhf76qz0m4kdrcsa86qpr4ipj1v-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/ycdy2h33jl5f0a4aibz93bbah75sspmy-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/rg4gpdyzvr7v9psvjrq9rd7v34bf042c-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/3lkcpd71p99bfd6mxq231sdglk3i33qi-libXi-1.8.1/lib'),
          PosixPath('/nix/store/ccf58yf4hga49gjvbqbkkhwyn2f10abz-libXrandr-1.5.4-dev/lib'),
          PosixPath('/nix/store/cm7dihnixzjh1nyg7s4lrzq57mz1acad-libXrandr-1.5.4/lib'),
          PosixPath('/nix/store/m1kx60ln0zyg4nywl8yrpl6zy0g10srl-pango-1.51.2-dev/lib'),
          PosixPath('/nix/store/86flfz614gqln2znq398351jkbx93cd4-harfbuzz-8.3.0-dev/lib'),
          PosixPath('/nix/store/prpdq8v8hvzwy93d9i20nkaq1qasg547-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/sdc4gjhjxj1qqngkacfz102s4nqmwg1m-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/gq09qzwrnbqqldazwfcqsa9mq7lsbxii-harfbuzz-8.3.0/lib'),
          PosixPath('/nix/store/0q1p4k8w4291z32n0m2ydq44d0girv4i-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/19nsdfy3njjag4ff8rpj9kzh37w4wk5x-libXft-2.3.8/lib'),
          PosixPath('/nix/store/cfjwvbdm6njcp8rlq8h2wcyi4gmivmkl-pango-1.51.2-bin/lib'),
          PosixPath('/nix/store/w7iaprz99m5y0qx54lxwsrirgjgd02ha-pango-1.51.2/lib'),
          PosixPath('/nix/store/n6y0apdsfnj8xwb6wv752slh5bng14s1-libGL-1.7.0-dev/lib'),
          PosixPath('/nix/store/lbzynp5cixq6plirnww65qlb6blf44x9-libGL-1.7.0/lib'),
          PosixPath('/nix/store/gs8gcd6i6pl4nvrfw08vz2a0rk07331a-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/w39vmhs53w6ai3ybiv1yzsvrsriyx9mq-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/80w55fw51p8qf0bx9ly6sil4n25fppwq-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/7py1a0f0c93igyzkg63i22pfrqg92ccs-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/blw10rx1cayp2n2pkmyihpipifzgj2xq-wayland-1.22.0/lib'),
          PosixPath('/nix/store/14428m87cq985rdqwfzijfsdzbpgl80j-wayland-protocols-1.34/lib'),
          PosixPath('/nix/store/9laip3m5k8291q51lcxyiiivi2f9pi7n-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/3qpybcahizmibp39s8y1zqnay264gkyh-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/bbni8mhs4qm9v5ijfbv6nfas8vg567hx-cups-2.4.7-dev/lib'),
          PosixPath('/nix/store/vyfa79pccinnfgz3ggrlp1m4hjpvrvz5-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/876lq8ad582h6lb118ay9bql66z8jgia-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/h2s1xi1hi743dmjmqg0yj61mrnr60wvy-cups-2.4.7-lib/lib'),
          PosixPath('/nix/store/n2bjjysvzw9vpbijx3a1n3fzh0jqvq25-cups-2.4.7/lib'),
          PosixPath('/nix/store/207cqakykajjglbs6mwrprijwkanhnzz-gtk+3-3.24.41/lib'),
          PosixPath('/nix/store/pf32h9lmagr7rpjvp996ln833nbmani0-librsvg-2.57.92-dev/lib'),
          PosixPath('/nix/store/hmq99fd2lmf3p378rf948bqkghradgl6-librsvg-2.57.92/lib'),
          PosixPath('/nix/store/43n2dxi419b1jgv2bq1xg7y6n8k66xpb-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/9la7flpks9z89djvmmblzzs4fqvhwgzg-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/jsjfmx7r6cpyixxsg7bjl5cy3y8hw7k7-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/4w42z3xzhsr0zxqy9w3mag42n73n1xwz-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/akz155p4aa56ai942ll9hhyhvkrkyav0-libsecret-0.21.4-dev/lib'),
          PosixPath('/nix/store/5yszwxpnskpnx1fygndpcbh8sln26xgy-libsecret-0.21.4/lib'),
          PosixPath('/nix/store/x3f8llna521nbh5ds34pim5w6zzy6vi3-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/chk10nr7lnd55jprx6mqfgy7kc9nmz5f-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/zmpw448943piz8vdav28j8dqfy54xwjc-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/n1ipj0ymgyd5blk8y19adra67gpc58sw-alsa-lib-1.2.11-dev/lib'),
          PosixPath('/nix/store/q36mkn80xlclfgb3ac3xhr41cq6qcppm-alsa-lib-1.2.11/lib'),
          PosixPath('/nix/store/wb4q4g5fi2q7zdl09x5bmzrc27j4jqzv-libkrb5-1.21.2-dev/lib'),
          PosixPath('/nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib'),
          PosixPath('/nix/store/jhxwa57l6cvs6xp0yl7yhr4ryp05v61z-mesa-24.0.3-dev/lib'),
          PosixPath('/nix/store/c00rb3yzgwpk7rqd89mv9c0v1n4fa07z-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/gl9z6ha7rkkd4lj75vx2kkvb48q6wjn3-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/njw23bh48h17f4mxb1zywv1gn89brz6r-libdrm-2.4.120-dev/lib'),
          PosixPath('/nix/store/scp3gynipkdzc8qnhk88ks307hzahm6v-libdrm-2.4.120-bin/lib'),
          PosixPath('/nix/store/ixi9ca45786dq510fk6h7crmi9259qcd-libdrm-2.4.120/lib'),
          PosixPath('/nix/store/bhfs2c58cvgfmr5lh2j3p5032sy0bg11-mesa-24.0.3/lib'),
          PosixPath('/nix/store/5y1x5qxclxf2p16gpf4c92jrx61hr783-nss-3.90.2-dev/lib'),
          PosixPath('/nix/store/kncmv1qa2fzvxqzbz39fp1mka6z73cin-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/jk2d5wzlmv08r7lc781s723vdz1ajr8l-nspr-4.35/lib'),
          PosixPath('/nix/store/4rxsdvbm74awmrxvyviym3gxl79i9sli-nss-3.90.2/lib'),
          PosixPath('/nix/store/piw1ssc82xhh4dzj9vclmivm82dzs6hi-systemd-255.4-dev/lib'),
          PosixPath('/nix/store/4npvfi1zh3igsgglxqzwg0w7m2h7sr9b-systemd-255.4/lib'),
          PosixPath('/nix/store/s260mf2gxgp1nqjw3rs4ybs945mgb3lh-libxkbfile-1.1.3-dev/lib'),
          PosixPath('/nix/store/62mngwn3xjh1a3q2dvp46yr4rqh6qv8h-libxkbfile-1.1.3/lib')],
 'paths': [PosixPath('/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/4npvfi1zh3igsgglxqzwg0w7m2h7sr9b-systemd-255.4/lib'),
                          PosixPath('/nix/store/bnnabzr870rqri4bbhrd1h6rxdbyic70-fontconfig-2.15.0-lib/lib'),
                          PosixPath('/nix/store/kg80a8q1pdapsmiylvrr5sik9kf7w5rz-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/blw10rx1cayp2n2pkmyihpipifzgj2xq-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/5yszwxpnskpnx1fygndpcbh8sln26xgy-libsecret-0.21.4/lib')]}
setting interpreter of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/4npvfi1zh3igsgglxqzwg0w7m2h7sr9b-systemd-255.4/lib:/nix/store/bnnabzr870rqri4bbhrd1h6rxdbyic70-fontconfig-2.15.0-lib/lib:/nix/store/kg80a8q1pdapsmiylvrr5sik9kf7w5rz-libdbusmenu-glib-16.04.0/lib:/nix/store/blw10rx1cayp2n2pkmyihpipifzgj2xq-wayland-1.22.0/lib:/nix/store/5yszwxpnskpnx1fygndpcbh8sln26xgy-libsecret-0.21.4/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/4npvfi1zh3igsgglxqzwg0w7m2h7sr9b-systemd-255.4/lib:/nix/store/bnnabzr870rqri4bbhrd1h6rxdbyic70-fontconfig-2.15.0-lib/lib:/nix/store/kg80a8q1pdapsmiylvrr5sik9kf7w5rz-libdbusmenu-glib-16.04.0/lib:/nix/store/blw10rx1cayp2n2pkmyihpipifzgj2xq-wayland-1.22.0/lib:/nix/store/5yszwxpnskpnx1fygndpcbh8sln26xgy-libsecret-0.21.4/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/code
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/code
    libffmpeg.so -> found: /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/q6jyzkl2f1capj5yc0rq65i0zfm9b82k-glib-2.78.4/lib
    libglib-2.0.so.0 -> found: /nix/store/q6jyzkl2f1capj5yc0rq65i0zfm9b82k-glib-2.78.4/lib
    libgio-2.0.so.0 -> found: /nix/store/q6jyzkl2f1capj5yc0rq65i0zfm9b82k-glib-2.78.4/lib
    libnss3.so -> found: /nix/store/4rxsdvbm74awmrxvyviym3gxl79i9sli-nss-3.90.2/lib
    libnssutil3.so -> found: /nix/store/4rxsdvbm74awmrxvyviym3gxl79i9sli-nss-3.90.2/lib
    libsmime3.so -> found: /nix/store/4rxsdvbm74awmrxvyviym3gxl79i9sli-nss-3.90.2/lib
    libnspr4.so -> found: /nix/store/jk2d5wzlmv08r7lc781s723vdz1ajr8l-nspr-4.35/lib
    libdbus-1.so.3 -> found: /nix/store/qdah6gc69156iqaaji3hk2ryfckg5k9y-dbus-1.14.10-lib/lib
    libatk-1.0.so.0 -> found: /nix/store/k6w1cjkpmpsmw39rqncw7vwyzdrykd8v-at-spi2-core-2.50.2/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/k6w1cjkpmpsmw39rqncw7vwyzdrykd8v-at-spi2-core-2.50.2/lib
    libdrm.so.2 -> found: /nix/store/ixi9ca45786dq510fk6h7crmi9259qcd-libdrm-2.4.120/lib
    libgtk-3.so.0 -> found: /nix/store/207cqakykajjglbs6mwrprijwkanhnzz-gtk+3-3.24.41/lib
    libpango-1.0.so.0 -> found: /nix/store/w7iaprz99m5y0qx54lxwsrirgjgd02ha-pango-1.51.2/lib
    libcairo.so.2 -> found: /nix/store/6z5l4qs7jqfcx3sdjlwscf8apfxc7srw-cairo-1.18.0/lib
    libX11.so.6 -> found: /nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7/lib
    libXcomposite.so.1 -> found: /nix/store/yrdbwgx9yiwf719sra4zr6i60gi76d99-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/ycdy2h33jl5f0a4aibz93bbah75sspmy-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/dfb57qcr05fxcq163bpayvdi51528g57-libXext-1.3.6/lib
    libXfixes.so.3 -> found: /nix/store/2mvg7wcbj1r439savvj9s7523r104bdi-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/cm7dihnixzjh1nyg7s4lrzq57mz1acad-libXrandr-1.5.4/lib
    libgbm.so.1 -> found: /nix/store/bhfs2c58cvgfmr5lh2j3p5032sy0bg11-mesa-24.0.3/lib
    libexpat.so.1 -> found: /nix/store/vcxkk3l25hlix62aivl2prfhpczrvymp-expat-2.6.2/lib
    libxcb.so.1 -> found: /nix/store/hqvkggqxqslgy2ahp1zswgh7im2kl5im-libxcb-1.16/lib
    libxkbcommon.so.0 -> found: /nix/store/lgd89akyy4q51hf7cml73avxixy4qgan-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/q36mkn80xlclfgb3ac3xhr41cq6qcppm-alsa-lib-1.2.11/lib
    libatspi.so.0 -> found: /nix/store/k6w1cjkpmpsmw39rqncw7vwyzdrykd8v-at-spi2-core-2.50.2/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/4npvfi1zh3igsgglxqzwg0w7m2h7sr9b-systemd-255.4/lib:/nix/store/bnnabzr870rqri4bbhrd1h6rxdbyic70-fontconfig-2.15.0-lib/lib:/nix/store/kg80a8q1pdapsmiylvrr5sik9kf7w5rz-libdbusmenu-glib-16.04.0/lib:/nix/store/blw10rx1cayp2n2pkmyihpipifzgj2xq-wayland-1.22.0/lib:/nix/store/5yszwxpnskpnx1fygndpcbh8sln26xgy-libsecret-0.21.4/lib:/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode:/nix/store/q6jyzkl2f1capj5yc0rq65i0zfm9b82k-glib-2.78.4/lib:/nix/store/4rxsdvbm74awmrxvyviym3gxl79i9sli-nss-3.90.2/lib:/nix/store/jk2d5wzlmv08r7lc781s723vdz1ajr8l-nspr-4.35/lib:/nix/store/qdah6gc69156iqaaji3hk2ryfckg5k9y-dbus-1.14.10-lib/lib:/nix/store/k6w1cjkpmpsmw39rqncw7vwyzdrykd8v-at-spi2-core-2.50.2/lib:/nix/store/ixi9ca45786dq510fk6h7crmi9259qcd-libdrm-2.4.120/lib:/nix/store/207cqakykajjglbs6mwrprijwkanhnzz-gtk+3-3.24.41/lib:/nix/store/w7iaprz99m5y0qx54lxwsrirgjgd02ha-pango-1.51.2/lib:/nix/store/6z5l4qs7jqfcx3sdjlwscf8apfxc7srw-cairo-1.18.0/lib:/nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7/lib:/nix/store/yrdbwgx9yiwf719sra4zr6i60gi76d99-libXcomposite-0.4.6/lib:/nix/store/ycdy2h33jl5f0a4aibz93bbah75sspmy-libXdamage-1.1.6/lib:/nix/store/dfb57qcr05fxcq163bpayvdi51528g57-libXext-1.3.6/lib:/nix/store/2mvg7wcbj1r439savvj9s7523r104bdi-libXfixes-6.0.1/lib:/nix/store/cm7dihnixzjh1nyg7s4lrzq57mz1acad-libXrandr-1.5.4/lib:/nix/store/bhfs2c58cvgfmr5lh2j3p5032sy0bg11-mesa-24.0.3/lib:/nix/store/vcxkk3l25hlix62aivl2prfhpczrvymp-expat-2.6.2/lib:/nix/store/hqvkggqxqslgy2ahp1zswgh7im2kl5im-libxcb-1.16/lib:/nix/store/lgd89akyy4q51hf7cml73avxixy4qgan-libxkbcommon-1.5.0/lib:/nix/store/q36mkn80xlclfgb3ac3xhr41cq6qcppm-alsa-lib-1.2.11/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7/lib
    libXext.so.6 -> found: /nix/store/dfb57qcr05fxcq163bpayvdi51528g57-libXext-1.3.6/lib
    libxcb.so.1 -> found: /nix/store/hqvkggqxqslgy2ahp1zswgh7im2kl5im-libxcb-1.16/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7/lib:/nix/store/dfb57qcr05fxcq163bpayvdi51528g57-libXext-1.3.6/lib:/nix/store/hqvkggqxqslgy2ahp1zswgh7im2kl5im-libxcb-1.16/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/zph9xw0drmq3rl2ik5slg0n2frw9lw5m-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/4npvfi1zh3igsgglxqzwg0w7m2h7sr9b-systemd-255.4/lib:/nix/store/bnnabzr870rqri4bbhrd1h6rxdbyic70-fontconfig-2.15.0-lib/lib:/nix/store/kg80a8q1pdapsmiylvrr5sik9kf7w5rz-libdbusmenu-glib-16.04.0/lib:/nix/store/blw10rx1cayp2n2pkmyihpipifzgj2xq-wayland-1.22.0/lib:/nix/store/5yszwxpnskpnx1fygndpcbh8sln26xgy-libsecret-0.21.4/lib:/nix/store/zph9xw0drmq3rl2ik5slg0n2frw9lw5m-zlib-1.3.1/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/62mngwn3xjh1a3q2dvp46yr4rqh6qv8h-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7/lib:/nix/store/62mngwn3xjh1a3q2dvp46yr4rqh6qv8h-libxkbfile-1.1.3/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/zph9xw0drmq3rl2ik5slg0n2frw9lw5m-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/4npvfi1zh3igsgglxqzwg0w7m2h7sr9b-systemd-255.4/lib:/nix/store/bnnabzr870rqri4bbhrd1h6rxdbyic70-fontconfig-2.15.0-lib/lib:/nix/store/kg80a8q1pdapsmiylvrr5sik9kf7w5rz-libdbusmenu-glib-16.04.0/lib:/nix/store/blw10rx1cayp2n2pkmyihpipifzgj2xq-wayland-1.22.0/lib:/nix/store/5yszwxpnskpnx1fygndpcbh8sln26xgy-libsecret-0.21.4/lib:/nix/store/zph9xw0drmq3rl2ik5slg0n2frw9lw5m-zlib-1.3.1/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7/lib
    libxkbfile.so.1 -> found: /nix/store/62mngwn3xjh1a3q2dvp46yr4rqh6qv8h-libxkbfile-1.1.3/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/qmy3imvwp6l129avxifnczw4p3fkdz0j-libX11-1.8.7/lib:/nix/store/62mngwn3xjh1a3q2dvp46yr4rqh6qv8h-libxkbfile-1.1.3/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib
    libgssapi_krb5.so.2 -> found: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/zph9xw0drmq3rl2ik5slg0n2frw9lw5m-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib/../lib64
setting RPATH to: /nix/store/4npvfi1zh3igsgglxqzwg0w7m2h7sr9b-systemd-255.4/lib:/nix/store/bnnabzr870rqri4bbhrd1h6rxdbyic70-fontconfig-2.15.0-lib/lib:/nix/store/kg80a8q1pdapsmiylvrr5sik9kf7w5rz-libdbusmenu-glib-16.04.0/lib:/nix/store/blw10rx1cayp2n2pkmyihpipifzgj2xq-wayland-1.22.0/lib:/nix/store/5yszwxpnskpnx1fygndpcbh8sln26xgy-libsecret-0.21.4/lib:/nix/store/zph9xw0drmq3rl2ik5slg0n2frw9lw5m-zlib-1.3.1/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib/../lib64
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/r7zpwgv7y4b6p5ijj6ay7ik43hgvmsbb-vscode-1.88.0
```
