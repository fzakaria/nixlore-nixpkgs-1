From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nerdfonts: 3.1.0 -> 3.1.1
Date: Tue, 21 Nov 2023 15:28:02 +0000
Message-ID: <268984.patch.47fb5cf0f922@nixpkgs.nixlore.dev>
In-Reply-To: <268984@nixpkgs.nixlore.dev>
References: <268984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268984/commits/47fb5cf0f9220970b912c9b3a43e446c0874d952
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerdfonts/shas.nix    | 128 +++++++++++++-------------
 pkgs/data/fonts/nerdfonts/version.nix |   2 +-
 2 files changed, 65 insertions(+), 65 deletions(-)

diff --git a/pkgs/data/fonts/nerdfonts/shas.nix b/pkgs/data/fonts/nerdfonts/shas.nix
index 57ee6eb26fc1..5a1210237630 100644
--- a/pkgs/data/fonts/nerdfonts/shas.nix
+++ b/pkgs/data/fonts/nerdfonts/shas.nix
@@ -1,66 +1,66 @@
 {
-  "0xProto" = "17wf2pxc9p8kknnq8l16igixnn3rvrl7r3i1s3pryhp125p4prph";
-  "3270" = "1n463v5bbw87wy779kxpn2ppcinkx83wl00dbxw6g3fnbj4jvxv4";
-  "Agave" = "1y61qqs6wq27wrhmdsj0nj6q64lvzh33lp1lrd3f7mg7624rx0aa";
-  "AnonymousPro" = "1qls56lx199zglpsp3sy97v0ndaa2vwpaz505ld3ibxvp7ffj1zi";
-  "Arimo" = "0s3m7y35fmi87yjqqwa7wa8ym7hfhq5d0aca9f6bq613zl0a6pzp";
-  "AurulentSansMono" = "14s02lsmqs5ppjrp8w3crnm9gzgqbzmrahf2n7a74wv4ly8s5kri";
-  "BigBlueTerminal" = "1xq6s87plik8s2wrw7pqkpw04ga4ajvnsb1k712hahbsvlgdy4x7";
-  "BitstreamVeraSansMono" = "14lbq1nrhc64bh1p9vkdgrzqz8pz00bfxahmk8qmnf6dy6kbpx3i";
-  "CascadiaCode" = "1qjarr7rw2m05mkgwxib66h8d8siykvy9ahiiwvv4i60a458pp04";
-  "CascadiaMono" = "1i3ymlqqk1bl75kxkmcy1jll9kmjh2m65yl36vgkk8i9ywwakpp4";
-  "CodeNewRoman" = "1zxyxp6q2xir5hvha4r7i559994y5mz4vrvlkbnv3ap66r6al888";
-  "ComicShannsMono" = "1r65bah7yiyddcrain6ls7snwmyp93dnqhh891i7df13xxmchi1k";
-  "CommitMono" = "080n9nvl2rx08q9mwvxw4cghz48pxixpivdbsgfqp2g2m05r68q6";
-  "Cousine" = "0f82i345hjq5fs42imfsapjz9q25jcfqsd39jrr4mmn24iqyr3b3";
-  "D2Coding" = "1w5arars9a96n2gb469w0xdgpq59ww7mham3sqsn1rzb0d7ybbs5";
-  "DaddyTimeMono" = "18ia0xkvna2n0agh2dysma8jq08dnl2bmdyvg9r719n6hlg19135";
-  "DejaVuSansMono" = "0mca7qa9phbaw7mskg40rr0mv1clnvwamvz6pcp7lg570mrh4ljl";
-  "DroidSansMono" = "1ifgwfwxykld9bc4krn98pgsanza8wvakbi6jwdm820zdxcrxa0p";
-  "EnvyCodeR" = "10ws1rx926rjs629aa8j34z26v9n7lsr30758mhg132360hpg9wv";
-  "FantasqueSansMono" = "1jh87i3ambg1bad83hgvmak032i4bdxqrikrigdljizlr3z7wakw";
-  "FiraCode" = "03lwhk4dz4wkv48sg35zd459qcdyr78cmfa1zynx73dkwn25bf23";
-  "FiraMono" = "02n1drlx366h88rj6a0khm6ckvjcaqk2sd4b6brm8qqj8af1zx1n";
-  "GeistMono" = "02cb69zqxi91r1qwbrqnjwbn1qmb2hdbdjqmwzkncnywlakap14f";
-  "Go-Mono" = "1hrhafd1ia1nbgayi6y6n9ypi17h4yiikh0cl9h9w0kfsnnxqgcw";
-  "Gohu" = "009gn6bm2335x6x7gfjf62a8caqd4sdca9rfp6rgj9xnl4fyj8jd";
-  "Hack" = "1kzizpbxk039rj2jkyqxi5i4c1ncb5yp4rcsamr4in0l3hkcdkkd";
-  "Hasklig" = "107qk0dgwh4hjm3b9725spifrrad2bp60li99sa8r6jqm7iva994";
-  "HeavyData" = "09zq47ssm3sygp02mgq9hcsp0gkn62chik88j21aajazx059a8r1";
-  "Hermit" = "0pxha0i3kxa8rgipc9hbrg15k4mhg5fbz86s0b6lg9fzlji99mqw";
-  "iA-Writer" = "0vz62qramnw34324chj3rskhx66k7pfg8hpk4rysp3s8agxkz2jg";
-  "IBMPlexMono" = "132qm25ypngmxg7c1mkdlavhh5bp4hjnr4lr5f5k97v0j0ya7h0n";
-  "Inconsolata" = "1fbm7w5lpawif4rzz3dsa6bzv1w6j5qykki0b2qknqd34gg86m4m";
-  "InconsolataGo" = "156k44jbzzfa36l4pyjmdpymi5dk3ch45xr1240b6l78rs1cf922";
-  "InconsolataLGC" = "0md14j3n5im63hx6zpf7fbxrk2p9zzzbs9ibcn30qznhnfmlqqan";
-  "IntelOneMono" = "195izhzm37dh9smhmvikabwgs212jq7z8fc5azyb6x7ljg89iav3";
-  "Iosevka" = "1qlmr3p9qhfi639fdjwpkvf485h6x50achy1yi45nfifv768rk5a";
-  "IosevkaTerm" = "0w31hagkcwg8cgbkq7lwy32hn1ab1gkmjicpf4hp26qjcja5nl8i";
-  "IosevkaTermSlab" = "1m6zvx5w5axg0ci4mbasrwp535fycc14axnmz0mfwy4304g0mrkv";
-  "JetBrainsMono" = "0c2kwg7klf23y42qv149dn3c27vp0717jaxc6az1avvigk0s4hs0";
-  "Lekton" = "1vb7gcy64k8bc6681vkdif84xmnmv93mknwzf3v5whzg5bpzna8d";
-  "LiberationMono" = "0yk7axa0lx7iq2aw8964i9yhjiaf5hjap6nqpqwm31hj8vm1xyxy";
-  "Lilex" = "0x7mi1pqm99snwkr0crmmj29dz3vxcbw9j4ylfd0midsih2nfddr";
-  "MartianMono" = "0kyd993kawqfzmm1psdlcdczr2jvsvhrv11yy3xdf0z2csx3p00q";
-  "Meslo" = "1g488qpbg6lddj7r4zkbzal3vayjp3jqwm7ainc2lrcx233lb1ih";
-  "Monaspace" = "13z9rppgwdpvf5rp2k1jkfsjrckkgxz0xvc6rj5ag8dglb6vbd47";
-  "Monofur" = "1by2iqc01p0v5naarahxigjkh156g1q6q172slqcwhhkngxbvhzj";
-  "Monoid" = "02g8y3vzfjqcliyz7r248ra6y0bvcdngbpks1ibycxv3pdpdysvg";
-  "Mononoki" = "1m1swkyy0rh7a3r2vafc0id8dkq8vy6ivx4nd8z13f7sn44yixw1";
-  "MPlus" = "0sb361i7ki90zr8z21r43ascsnqg3q18vvhzalc3ifhcbghxzc89";
-  "NerdFontsSymbolsOnly" = "14k96vs7kcb1kybyx18l0y5sn5dszf4bbw2qr1y4fadlsim6lpbh";
-  "Noto" = "1qpck8wzjy0yf41hl4rkvv17kj9zbphvw5bczvnfgv356k3pyk4s";
-  "OpenDyslexic" = "15lg1w5905hrxyf729y7kpxm7rwicaxj4wnan8ynarfblpralzk9";
-  "Overpass" = "13bdpbpnsbxqxv42jib4jqb4s6k2pww7a3l78b1mhpls65661bya";
-  "ProFont" = "1n1fg8bpqdibhzimjcrwy7c4wwrssrl2nwi3a0wawjk95kgqvs5f";
-  "ProggyClean" = "0f2na4vpv34wbjcn9agxh8482gcixxdn5gfdr57fqid9s24dkcyz";
-  "RobotoMono" = "1cqnfplb99jbqxfsrbrxjqnzg1cf6z7m8jd0davld1aa64b7yxd3";
-  "ShareTechMono" = "095wgj2rhgipxmdr3jgjal7likkxy0xn0i56329gp8i6r1n05m0z";
-  "SourceCodePro" = "1yfx444r3rj54i2j2ckqn5zajjg7q27177qdixh4yr5xr57si9gn";
-  "SpaceMono" = "1xdmyy95nlzv9mjvda8xflpdp1j6igzz5c15y0nlirdl6grzh5rd";
-  "Terminus" = "146x2lz80axr6h5irp912id9d0cc47d3fwv52855vzfvylbc2hjf";
-  "Tinos" = "0mqq4bsfmzl2pv6lch5zj0dgr7f754dkm6vhi8dyc7pkpwl8qmpf";
-  "Ubuntu" = "083f5xhz568sn8mf41dx94ifq5ri8fk9d3xk9rvllix2ibncwcrr";
-  "UbuntuMono" = "0j1vmqc82nlc9340hnqqgip0rs00fk0sl8skpvpr047vfn21cmgl";
-  "VictorMono" = "1b4md48p7d4w5hv1zsmzi8zmdc9x80sx4bsww2jg21him8qs22fh";
+  "0xProto" = "0a05a5pzqrncijngdn39v4dckq54sip1sclyyazfwgz5lyazwsac";
+  "3270" = "0fdfwgjn2gx1a3pakyqlbq2yijrs7i8z7zcgb59qy7dfn1ddc1wc";
+  "Agave" = "1akiinz10nmwqffdms3367hizbnk2y2d545ypz94hfvp3b5kpagr";
+  "AnonymousPro" = "1nkg8wxcw0fvshvbphaqq3hwsi14lj5adh93nklg7y9zvqyyg63m";
+  "Arimo" = "04dfmy16jvrm0n4y2fwad9d3ijwibb3rhm8b0gxyfx30ipm7ar67";
+  "AurulentSansMono" = "0h7n1dxim6623s7b6nww72g28qfbdafakzpzmkdv0nywa0k0z6bw";
+  "BigBlueTerminal" = "1y5i2bkcszi48ajman2gm4vsqxdh03hf0l66bdzaihfxbxx7wsc1";
+  "BitstreamVeraSansMono" = "0y8b9ckq9im3mnzz66zk8alkgf450hy9a2gwb1zvb1s93kc8jmfb";
+  "CascadiaCode" = "1x5y55s6nc7k7lnrwv547a3vaf65q099mj17qindki27vylp4pvg";
+  "CascadiaMono" = "1168l2lvb5wi4wy2hplm8mxzwvk4k0si4sgabpamxn7qwynxg875";
+  "CodeNewRoman" = "1bj6jf9h0975f5syxibgw1vbw5hf1yh7lz118s6nmfdnjd3gkgxh";
+  "ComicShannsMono" = "1c32nhk02aiiz8cwws1rhvikyb27i5jbigy9k20n6zcj5v1n2b4f";
+  "CommitMono" = "00anj74dzjbf2b51r52qcw28jbvpd3v9p9gnws5c1bhjc4p0a3h0";
+  "Cousine" = "1apa96haqyi1ya7w5n7bvmy80gwqvawc9pnwcw19z1j8vmlxziya";
+  "D2Coding" = "12caqhh15glw4spmgf2l9xfwhab8mjrjdpcx0rf9zyd4fhn6rdj2";
+  "DaddyTimeMono" = "145nhbp5b83s5n2nqnmijnwl7g7ddpn6mzkqfip33ywsvvd5zrsy";
+  "DejaVuSansMono" = "1bxmylj3lg8w56maxp0z2zqfi4rwggabvcgkn6n4wzm2bm6l13dg";
+  "DroidSansMono" = "02cxbklawvvywbyh0b82mh4wvnbnl3b17lxy5hfhjarzzfm6zqf7";
+  "EnvyCodeR" = "0zy4mydpi0yvp15vd4yk5389pgxj2m2cx1pa3c749r81wrmc7b82";
+  "FantasqueSansMono" = "1nrs1vn8n7pm7fhvirxq77581ck2c1z8cj4454az2x3scglc6qb3";
+  "FiraCode" = "1brqps4j1n57l4y25m38mjcsxhl1jdhiwf5dgi482zbfi89yx5l7";
+  "FiraMono" = "0gf2vd9zz33hjkm2l1nyk458j561x7mva6p2nc3ja92156q99ci2";
+  "GeistMono" = "09ch98xwdj4qwcmkhb10fm6xjg0038q2gnrllyjnyd3jyph4klh1";
+  "Go-Mono" = "03946zrsdvb7mbbc6l5ar292jdpf9k77jvdjgh2vgml1ibxg91q5";
+  "Gohu" = "1qm97n6w8msw2s6gbmch7m5j1q50karrj9m2mp79ifhv808j7k4g";
+  "Hack" = "05ls81d15lgscc163451da5wxyj3ckr06kiml5fa31nvzsr0r0hd";
+  "Hasklig" = "117236vqcf2j70irb5a36n509swssmv2310c43b1ffxx5m4ysq0n";
+  "HeavyData" = "1mm0qj8pk8da7ffzh6sxlgis188k25k6r11vwa9albmsqb99qnp3";
+  "Hermit" = "157xyw1hdwhsr20dsp71kpm7kgv63ag0xdhyinkmcdfc0nmr14p1";
+  "iA-Writer" = "1gc1nv13bh91c2hq64acvmdyn314n61l465j0dzl6r3wzqcc0civ";
+  "IBMPlexMono" = "0a67c2imml0r888s9sfjsw0dvm14anw70j98aq00hx637xs8j5ka";
+  "Inconsolata" = "0vj68n1l8baxgyhm5dblqq74gns8gc7g41kh9j6dxq1xg9p9v5bg";
+  "InconsolataGo" = "0pqv0jj7kg9q3iw0acv59ip6ccgdwypk0qjniyqxbr786rpl2wvx";
+  "InconsolataLGC" = "13xi6s8v5rymw827hm89wiaf9gbnysmria7wqjv94c43yxx95xwm";
+  "IntelOneMono" = "07z4gk8jb2s0i8g7dza88gadb2hl3af71cl3pdkkz31ihjs19x21";
+  "Iosevka" = "00579ljkpry71iwihj9ncmx36hgnxy6hasgbk0wnxc9qizxx6ya1";
+  "IosevkaTerm" = "00qjllymd94cdj0jpcydn2xqylvfaga81lw5rjpl1in1jpwmnmad";
+  "IosevkaTermSlab" = "0vf4gha5v069ck0y7aq501c443vr7gnn5qrbacgjhs9lmdamx2ap";
+  "JetBrainsMono" = "1f8xi8kgyik59ahjm3pcrb2s02c9a9i6kwf5b4651zpjmjy5l8lj";
+  "Lekton" = "0fzmrfwhxykgr4m274v5pza7n6ayk52dprfx1vrjflcqmm3h4k8h";
+  "LiberationMono" = "1gfim5av892rcxwg0jdfa8an5k6sd683fkhf46ydi5sydw59bdp1";
+  "Lilex" = "0n4h968gv24szrpqkllypgpxwzf0bf7kvm6v5jfcgdcfvswkqm2w";
+  "MartianMono" = "1bbrcjkgvga4wnbh0hbx64ldc8plcl7zkyh4d7hja85nhh5z377f";
+  "Meslo" = "165mkzl3lfg01cmx1pngbjynrskwgdvh74ir4jjbp9im3xp9nbfh";
+  "Monaspace" = "0xp859zn2agj8mya1mxprlhlawb9k7r0x6dzl6isilf7n444wjq0";
+  "Monofur" = "1g0kbazkap4f4kiidc68b3za2kls9mj0qxwrvlrlgwdjlcri9n6n";
+  "Monoid" = "0faxfb0nb6j1zcsdic0xkgvi7g6n41jnx4m0rcyd5c8xparalg1v";
+  "Mononoki" = "10zs46vyffr4z84ay1rw2w9bl5yi85sapiwa3bqp2wkvh68as418";
+  "MPlus" = "1r5l09pk2dw3lq9y7ffg5qnblwv02mabj6w41vcp1w5yzp9agqrj";
+  "NerdFontsSymbolsOnly" = "0v3x4aiia098zbpb0pabi6srzmlxcdcwky7nf7mha8g47c6xdwnz";
+  "Noto" = "00byck8xwmr4fkj4ah6sbifvl8lwsclgqj96ygqci6pn9rwgrc3i";
+  "OpenDyslexic" = "0fan7yn3wadq6gsa69nz92m0ibzwhfp1b57jgh96ifq1k2prrlrp";
+  "Overpass" = "0inij9mi1v375yykxf1sy5jh5hgp6p6n7szzwwshbv37xsispqnq";
+  "ProFont" = "0l8diqylagjj6q0gqmfrz0vh1jzag2pwm4i7czy843bzgv04p9ci";
+  "ProggyClean" = "1wsb7xz5wx9rni0n01vyhj6a1x0r7fd733fbd3ynmykcqz4v7kfv";
+  "RobotoMono" = "1jsqhfahn0fmdk3m40x0fipfm8bmwyg7w0bi3cjbqrzvg7m1f197";
+  "ShareTechMono" = "12x08z717w13agcf4xbwgzmi9qqzycr3rrc4wyykm2cnrpldhss4";
+  "SourceCodePro" = "0fmxjgjxg4r956svry7ngxlxs7sp7arlbyaynm9dvxqpw46jylhk";
+  "SpaceMono" = "1imgcrv0000l1hd8hynas5d1x3mr7nq2xhc8drlqhcgcd4hxil2f";
+  "Terminus" = "0k1lm09rs0kih0fhrmmw87261pyl6c1s3507qs8hzbx75hsmzy2a";
+  "Tinos" = "11p0a9np9lknxmsddiwqlsw72rbwmc1hagahh37gah95gx5sxgyz";
+  "Ubuntu" = "0xm0qqphsaq9mr6a4lip2bnls687wxzh6hjljyvjrfdjam9d5q3m";
+  "UbuntuMono" = "0slcb7yd9imk2l4jkg2k1gr05xp0a6jb6gv2bzab2igkv737s62b";
+  "VictorMono" = "1yhj87vwwap8wr88bdmpgfb4s6qmszvczj2rg10rjkgsn4c0q6d2";
 }
diff --git a/pkgs/data/fonts/nerdfonts/version.nix b/pkgs/data/fonts/nerdfonts/version.nix
index e6c3369aa914..b6d7788c7fae 100644
--- a/pkgs/data/fonts/nerdfonts/version.nix
+++ b/pkgs/data/fonts/nerdfonts/version.nix
@@ -1 +1 @@
-"3.1.0"
+"3.1.1"
