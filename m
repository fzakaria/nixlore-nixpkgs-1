From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nerdfonts: 3.0.2 -> 3.1.0
Date: Tue, 21 Nov 2023 15:28:01 +0000
Message-ID: <268984.patch.68b95da59bec@nixpkgs.nixlore.dev>
In-Reply-To: <268984@nixpkgs.nixlore.dev>
References: <268984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268984/commits/68b95da59bec73918993d20cc17a76b0e2dceabe
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerdfonts/shas.nix    | 120 ++++++++++++++------------
 pkgs/data/fonts/nerdfonts/version.nix |   2 +-
 2 files changed, 65 insertions(+), 57 deletions(-)

diff --git a/pkgs/data/fonts/nerdfonts/shas.nix b/pkgs/data/fonts/nerdfonts/shas.nix
index 11084b9025af..57ee6eb26fc1 100644
--- a/pkgs/data/fonts/nerdfonts/shas.nix
+++ b/pkgs/data/fonts/nerdfonts/shas.nix
@@ -1,58 +1,66 @@
 {
-  "3270" = "00cmrlx30jz3gd9c1cjw3ddhr82ngzwn1brwcr8l7fahxb7gvq7z";
-  "Agave" = "0gnr12b5ah1xadm53fj5x0532kx8g6v5wc82c391d18h2azbllbm";
-  "AnonymousPro" = "0lqmghnj33jfv8rn1cyvq50j27kc19n5lfjr2adwsy2qixk499p9";
-  "Arimo" = "07v7m5m9vijdwwm0d63j67ciy2nlpkfy18s6q2d555n6yfs2yyb4";
-  "AurulentSansMono" = "1ndrs7bl0lxfahnrv91y0vsbvs0p3ah56drsvz5r3qw7sr4ffr09";
-  "BigBlueTerminal" = "0mms77748yc9qlzank48qqdc4as41zfkhbspv2scklz0n76v1f74";
-  "BitstreamVeraSansMono" = "0wkg8r6bryv4q320hrc3x2c78n1jp44s99hmbwjjplzh1g0j5x49";
-  "CascadiaCode" = "0bmzji880wbc3c4krw47kzf8mzb9abvv6wjybhynd1rjf31i27fj";
-  "CodeNewRoman" = "0w5plvvwxxzmlz0ylah5an4j0mlbj292nqvfgj5v9p5kbw68qgrl";
-  "ComicShannsMono" = "1ybxyn85ygm4ipg371b204mi6x7303yqriysiggb5bsfas2ymq6m";
-  "Cousine" = "0bkwf3h6wy9n3ii9ii4s16951w65vz54yyrdwxngcmrwapcii9y5";
-  "DaddyTimeMono" = "1w5n170l63hfxh1xclw3jpf8amj60br6py4yx12yhqanp2zg0shj";
-  "DejaVuSansMono" = "1j22f5jnpmyli686r67c4c07g07ac78aq9wg8hy1vwblxfzdvq9f";
-  "DroidSansMono" = "13r1sglgwf05swnbn0mha2gpdqammzlg0p6h7c33af1vr7n8cnca";
-  "EnvyCodeR" = "1y03cb0kq548nm8qh4jh8yw2zpx6ahl0y8561c429p5f16707qxl";
-  "FantasqueSansMono" = "1k0p6gvas6mgwq0bbvpwbn3mm6yaaapgjqgk30fvpq9zvn4a26bf";
-  "FiraCode" = "14vbb3w6il32kd8my75vvv786azm7sxmdpba9np0qjx4rs8xdhbn";
-  "FiraMono" = "1iiz5cnhrb67793ww6pj5y5x9s1a5nlk9kqwbv92kxmbqakarlcb";
-  "Go-Mono" = "0zdxyid1kw2prszhj69pqyrba6ywsxwb0ynnmwvqnc99bp0lx7pw";
-  "Gohu" = "0bx4mayqm5rqgd5p3xqpwrqn7338yjcsa9a1vi2qx4gycbp94qh5";
-  "Hack" = "1p8l53k6fzjbx7sjl05bq7xxnxmn7026sdgmyxqx4crmy18qxywk";
-  "Hasklig" = "1fvzhfjd0xqmkc4wl3dpdigdq5ni2gz2x9ip7fmfz5y9ipnbyf36";
-  "HeavyData" = "0w3zxdr9dmfk4k1m9n0fzn18kfgzq97bxf7i9xqfqikh3r1bpzjw";
-  "Hermit" = "1cmhf1xinspa3fqx95h2z3qlbv2p90zba4chg9mpv46vz3dmmkki";
-  "iA-Writer" = "10spld7a70phczw60chg7y21m8afz8vdrc9jklkrh045fhskqbh6";
-  "IBMPlexMono" = "050a44156320yjb14l6ycfg2z7isk0qb57ds5s6ixla6hr0z4g4h";
-  "Inconsolata" = "02rar6g3zbbpxxxz37v7d5qzafn59bhp04iv3wk16kqxy0havgx5";
-  "InconsolataGo" = "0nx6j3v2fvhdw3ygmz65zwlj6zwrkpmf59wfxirpzkcqqsdh4zwl";
-  "InconsolataLGC" = "00s2051fz3k6jnsfmnlqnd2cghr9sj2pddi5gpid1i5x006rig7a";
-  "IntelOneMono" = "02cynzrpn93b1kmi21p60lhdai6rppmm3m1f872kvf08damc1660";
-  "Iosevka" = "1byrmfbsqi06fsy958364jy694dnm7a7pcjsv64w6mwfsi5vjn1r";
-  "IosevkaTerm" = "1k65jfa0c7c6pvns7vfcxcfc3i1qcr6wg16qafbp9zggabbvl7aa";
-  "JetBrainsMono" = "0mbzvfl36a6mgb2dnjf8n3kkm28sz0xhv7s5lww141wpgj5jb4a9";
-  "Lekton" = "0xnqdjr8hawcn1na07f06bxqlvrxbv0n4mmgnivl0clib0nna566";
-  "LiberationMono" = "1mh0h85nqlh78xngy6wz354a33nk0gghic18pf0a38h3ryssb44c";
-  "Lilex" = "032gymxaijinbsbbyr0jhqdyr5vhvs83208cirdwx4yjgir32bj9";
-  "Meslo" = "0awd09634biwjxxzzh4r3a5w2n0y0bybc2yh98yplw096n5k4nyv";
-  "Monofur" = "1z49di4zn8yxpwgs876n30mjisjir9gax08vs1i8sll4kdms5znw";
-  "Monoid" = "09ynmda4chlv69aipp33h3h5c3imbqqmh1iwnggvim36ga1h49lm";
-  "Mononoki" = "15pkg8s18xxwkp7qhvnd473f854n4m9340kvgs2r7y5xgzagcmrf";
-  "MPlus" = "0kj3kjhi4v9w2izsgx6sfn0g8xi6p5qmsgbpip9nff7n2qlfg02s";
-  "NerdFontsSymbolsOnly" = "1yschcw29kbddin7cvbc19wchwyarg0p8sy4265j306kafcakzgd";
-  "Noto" = "0sdzd1r8wjl980vq19q6067m54fnrhkdj46q9zi27s9nnffcxwdr";
-  "OpenDyslexic" = "19fsq8z06iz89a12kks3j51vn9r0fzq51wl14284g0ffbf4ylzk8";
-  "Overpass" = "0qc66qqjshlxb9i28j48ii3wcaiy8dq8zdx9zvp6a3wbj13r9wa4";
-  "ProFont" = "18743axd1rcpyk92a4hq3ymxz143601h8zi466d2j1x1vxhk852f";
-  "ProggyClean" = "17l9c02zfh8ilgyrd91jzibmmpw44qagbvzr9s1dacllkg0d4sbj";
-  "RobotoMono" = "05z6ccnrhrn51yip6d37jjyilp8i2mr1afnxl4kam21kgkcmz3bv";
-  "ShareTechMono" = "15j2dfnikq5jfcvfgmrpnycbb3mfj6mq8q3dqnimba5hpdlrd95a";
-  "SourceCodePro" = "0qzqwaiig2988159byirz5wnn2qj9qprmlbjrr4ybckis12ipkp2";
-  "SpaceMono" = "08ys3zl33fnlclcai9d8w3iadvrdnp2z14rz0bjk78syzy4nqj3p";
-  "Terminus" = "1jj5xbf9mr772wn5l1qbal5hn6cixwin5qhswa8f9zr36vlh86ss";
-  "Tinos" = "0w9w3f4vrvcm59nhzvj0wchx6cdqk8akb77ghwc70pwd35s2xd3j";
-  "Ubuntu" = "02k4x2gvbbqsmxmjrf9x9pwwja7xhxs9bi4ryp6w8x2mml82yf2h";
-  "UbuntuMono" = "0vw41mkiqy6yv929zabs6nhms9x0nzrkvmpirvvmnzj7f70gy73p";
-  "VictorMono" = "006a8p809w6337395lkghlz26qslhcglhg383ic2gxgvng2vcyp0";
+  "0xProto" = "17wf2pxc9p8kknnq8l16igixnn3rvrl7r3i1s3pryhp125p4prph";
+  "3270" = "1n463v5bbw87wy779kxpn2ppcinkx83wl00dbxw6g3fnbj4jvxv4";
+  "Agave" = "1y61qqs6wq27wrhmdsj0nj6q64lvzh33lp1lrd3f7mg7624rx0aa";
+  "AnonymousPro" = "1qls56lx199zglpsp3sy97v0ndaa2vwpaz505ld3ibxvp7ffj1zi";
+  "Arimo" = "0s3m7y35fmi87yjqqwa7wa8ym7hfhq5d0aca9f6bq613zl0a6pzp";
+  "AurulentSansMono" = "14s02lsmqs5ppjrp8w3crnm9gzgqbzmrahf2n7a74wv4ly8s5kri";
+  "BigBlueTerminal" = "1xq6s87plik8s2wrw7pqkpw04ga4ajvnsb1k712hahbsvlgdy4x7";
+  "BitstreamVeraSansMono" = "14lbq1nrhc64bh1p9vkdgrzqz8pz00bfxahmk8qmnf6dy6kbpx3i";
+  "CascadiaCode" = "1qjarr7rw2m05mkgwxib66h8d8siykvy9ahiiwvv4i60a458pp04";
+  "CascadiaMono" = "1i3ymlqqk1bl75kxkmcy1jll9kmjh2m65yl36vgkk8i9ywwakpp4";
+  "CodeNewRoman" = "1zxyxp6q2xir5hvha4r7i559994y5mz4vrvlkbnv3ap66r6al888";
+  "ComicShannsMono" = "1r65bah7yiyddcrain6ls7snwmyp93dnqhh891i7df13xxmchi1k";
+  "CommitMono" = "080n9nvl2rx08q9mwvxw4cghz48pxixpivdbsgfqp2g2m05r68q6";
+  "Cousine" = "0f82i345hjq5fs42imfsapjz9q25jcfqsd39jrr4mmn24iqyr3b3";
+  "D2Coding" = "1w5arars9a96n2gb469w0xdgpq59ww7mham3sqsn1rzb0d7ybbs5";
+  "DaddyTimeMono" = "18ia0xkvna2n0agh2dysma8jq08dnl2bmdyvg9r719n6hlg19135";
+  "DejaVuSansMono" = "0mca7qa9phbaw7mskg40rr0mv1clnvwamvz6pcp7lg570mrh4ljl";
+  "DroidSansMono" = "1ifgwfwxykld9bc4krn98pgsanza8wvakbi6jwdm820zdxcrxa0p";
+  "EnvyCodeR" = "10ws1rx926rjs629aa8j34z26v9n7lsr30758mhg132360hpg9wv";
+  "FantasqueSansMono" = "1jh87i3ambg1bad83hgvmak032i4bdxqrikrigdljizlr3z7wakw";
+  "FiraCode" = "03lwhk4dz4wkv48sg35zd459qcdyr78cmfa1zynx73dkwn25bf23";
+  "FiraMono" = "02n1drlx366h88rj6a0khm6ckvjcaqk2sd4b6brm8qqj8af1zx1n";
+  "GeistMono" = "02cb69zqxi91r1qwbrqnjwbn1qmb2hdbdjqmwzkncnywlakap14f";
+  "Go-Mono" = "1hrhafd1ia1nbgayi6y6n9ypi17h4yiikh0cl9h9w0kfsnnxqgcw";
+  "Gohu" = "009gn6bm2335x6x7gfjf62a8caqd4sdca9rfp6rgj9xnl4fyj8jd";
+  "Hack" = "1kzizpbxk039rj2jkyqxi5i4c1ncb5yp4rcsamr4in0l3hkcdkkd";
+  "Hasklig" = "107qk0dgwh4hjm3b9725spifrrad2bp60li99sa8r6jqm7iva994";
+  "HeavyData" = "09zq47ssm3sygp02mgq9hcsp0gkn62chik88j21aajazx059a8r1";
+  "Hermit" = "0pxha0i3kxa8rgipc9hbrg15k4mhg5fbz86s0b6lg9fzlji99mqw";
+  "iA-Writer" = "0vz62qramnw34324chj3rskhx66k7pfg8hpk4rysp3s8agxkz2jg";
+  "IBMPlexMono" = "132qm25ypngmxg7c1mkdlavhh5bp4hjnr4lr5f5k97v0j0ya7h0n";
+  "Inconsolata" = "1fbm7w5lpawif4rzz3dsa6bzv1w6j5qykki0b2qknqd34gg86m4m";
+  "InconsolataGo" = "156k44jbzzfa36l4pyjmdpymi5dk3ch45xr1240b6l78rs1cf922";
+  "InconsolataLGC" = "0md14j3n5im63hx6zpf7fbxrk2p9zzzbs9ibcn30qznhnfmlqqan";
+  "IntelOneMono" = "195izhzm37dh9smhmvikabwgs212jq7z8fc5azyb6x7ljg89iav3";
+  "Iosevka" = "1qlmr3p9qhfi639fdjwpkvf485h6x50achy1yi45nfifv768rk5a";
+  "IosevkaTerm" = "0w31hagkcwg8cgbkq7lwy32hn1ab1gkmjicpf4hp26qjcja5nl8i";
+  "IosevkaTermSlab" = "1m6zvx5w5axg0ci4mbasrwp535fycc14axnmz0mfwy4304g0mrkv";
+  "JetBrainsMono" = "0c2kwg7klf23y42qv149dn3c27vp0717jaxc6az1avvigk0s4hs0";
+  "Lekton" = "1vb7gcy64k8bc6681vkdif84xmnmv93mknwzf3v5whzg5bpzna8d";
+  "LiberationMono" = "0yk7axa0lx7iq2aw8964i9yhjiaf5hjap6nqpqwm31hj8vm1xyxy";
+  "Lilex" = "0x7mi1pqm99snwkr0crmmj29dz3vxcbw9j4ylfd0midsih2nfddr";
+  "MartianMono" = "0kyd993kawqfzmm1psdlcdczr2jvsvhrv11yy3xdf0z2csx3p00q";
+  "Meslo" = "1g488qpbg6lddj7r4zkbzal3vayjp3jqwm7ainc2lrcx233lb1ih";
+  "Monaspace" = "13z9rppgwdpvf5rp2k1jkfsjrckkgxz0xvc6rj5ag8dglb6vbd47";
+  "Monofur" = "1by2iqc01p0v5naarahxigjkh156g1q6q172slqcwhhkngxbvhzj";
+  "Monoid" = "02g8y3vzfjqcliyz7r248ra6y0bvcdngbpks1ibycxv3pdpdysvg";
+  "Mononoki" = "1m1swkyy0rh7a3r2vafc0id8dkq8vy6ivx4nd8z13f7sn44yixw1";
+  "MPlus" = "0sb361i7ki90zr8z21r43ascsnqg3q18vvhzalc3ifhcbghxzc89";
+  "NerdFontsSymbolsOnly" = "14k96vs7kcb1kybyx18l0y5sn5dszf4bbw2qr1y4fadlsim6lpbh";
+  "Noto" = "1qpck8wzjy0yf41hl4rkvv17kj9zbphvw5bczvnfgv356k3pyk4s";
+  "OpenDyslexic" = "15lg1w5905hrxyf729y7kpxm7rwicaxj4wnan8ynarfblpralzk9";
+  "Overpass" = "13bdpbpnsbxqxv42jib4jqb4s6k2pww7a3l78b1mhpls65661bya";
+  "ProFont" = "1n1fg8bpqdibhzimjcrwy7c4wwrssrl2nwi3a0wawjk95kgqvs5f";
+  "ProggyClean" = "0f2na4vpv34wbjcn9agxh8482gcixxdn5gfdr57fqid9s24dkcyz";
+  "RobotoMono" = "1cqnfplb99jbqxfsrbrxjqnzg1cf6z7m8jd0davld1aa64b7yxd3";
+  "ShareTechMono" = "095wgj2rhgipxmdr3jgjal7likkxy0xn0i56329gp8i6r1n05m0z";
+  "SourceCodePro" = "1yfx444r3rj54i2j2ckqn5zajjg7q27177qdixh4yr5xr57si9gn";
+  "SpaceMono" = "1xdmyy95nlzv9mjvda8xflpdp1j6igzz5c15y0nlirdl6grzh5rd";
+  "Terminus" = "146x2lz80axr6h5irp912id9d0cc47d3fwv52855vzfvylbc2hjf";
+  "Tinos" = "0mqq4bsfmzl2pv6lch5zj0dgr7f754dkm6vhi8dyc7pkpwl8qmpf";
+  "Ubuntu" = "083f5xhz568sn8mf41dx94ifq5ri8fk9d3xk9rvllix2ibncwcrr";
+  "UbuntuMono" = "0j1vmqc82nlc9340hnqqgip0rs00fk0sl8skpvpr047vfn21cmgl";
+  "VictorMono" = "1b4md48p7d4w5hv1zsmzi8zmdc9x80sx4bsww2jg21him8qs22fh";
 }
diff --git a/pkgs/data/fonts/nerdfonts/version.nix b/pkgs/data/fonts/nerdfonts/version.nix
index 1b137dcca25b..e6c3369aa914 100644
--- a/pkgs/data/fonts/nerdfonts/version.nix
+++ b/pkgs/data/fonts/nerdfonts/version.nix
@@ -1 +1 @@
-"3.0.2"
+"3.1.0"
