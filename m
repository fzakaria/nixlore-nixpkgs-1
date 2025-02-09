From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] melpa-packages: updated 2025-02-10 (from overlay)
Date: Sun, 09 Feb 2025 18:01:05 +0000
Message-ID: <380689.patch.eb379b525a27@nixpkgs.nixlore.dev>
In-Reply-To: <380689@nixpkgs.nixlore.dev>
References: <380689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380689/commits/eb379b525a273506488c2f68addfe88776311fb2
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 1410 +++++++++--------
 1 file changed, 734 insertions(+), 676 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index bee4e57a74a5..cd6e6924f000 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1880,11 +1880,11 @@
   "repo": "bbatsov/adoc-mode",
   "unstable": {
    "version": [
-    20240218,
-    1035
+    20250206,
+    838
    ],
-   "commit": "2c2eb8043623aa99d35aacbad2ee39188bf1bad3",
-   "sha256": "0ahvb703hgar9lm2zcikmjc5yqdg4lvw0f314isbww3479dlm5l2"
+   "commit": "20772277b8a5b8c08d49bd03043d5d4dd7a815e9",
+   "sha256": "0ln8xfvsdmr5p1axlk25gvnis2h8wh4ry74gglg02fwkrkqbs6w9"
   },
   "stable": {
    "version": [
@@ -2096,19 +2096,19 @@
   "repo": "t4ccer/agenix.el",
   "unstable": {
    "version": [
-    20240601,
-    1304
+    20250209,
+    551
    ],
-   "commit": "b9c7ad33b534d80af207949cc06c0bcd1e60fd63",
-   "sha256": "0pibky4ndm765xwz6964yihl0v5pmfdj90rnalb5zld1bfv4dv1x"
+   "commit": "36ad60f0b7f2a12b730c6f568fcfd4daf2581158",
+   "sha256": "17l6j83i2xm3agrrbmg2pwccim6y9f65b1vsripv95fyxhp6l1mm"
   },
   "stable": {
    "version": [
     1,
-    2
+    3
    ],
-   "commit": "c3afc8d109dc19bfe2f97ce47184ca748dbe4816",
-   "sha256": "0h7lk050c7arhnvv2anlgqq39r3690fw9l0n8bjk5qh38dsgwmah"
+   "commit": "36ad60f0b7f2a12b730c6f568fcfd4daf2581158",
+   "sha256": "17l6j83i2xm3agrrbmg2pwccim6y9f65b1vsripv95fyxhp6l1mm"
   }
  },
  {
@@ -3544,15 +3544,15 @@
   "repo": "emacs-ansible/emacs-ansible",
   "unstable": {
    "version": [
-    20241129,
-    309
+    20250208,
+    241
    ],
    "deps": [
     "f",
     "s"
    ],
-   "commit": "03e285bb54a687e3fd9e21026b088fdac46679a0",
-   "sha256": "0hpb8bcpyynzkc90jygp284l79vfgl5xb2hig0h5j7n5xvjcg1g9"
+   "commit": "4601ff31f56af19c71e86fcc7a2d52b7c17e8abd",
+   "sha256": "001w2fqr5sajy3wpjzqp239hfc6dlbg2hhgz51sjq3a5lmh3cq5l"
   },
   "stable": {
    "version": [
@@ -3841,11 +3841,11 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20250122,
-    624
+    20250207,
+    2227
    ],
-   "commit": "049325e7734603e3c7ba05f26016beccafefb473",
-   "sha256": "14awhjd5l3azx68v6i3kfsbn6bns3y2y89zfbk9xmg59b87755bf"
+   "commit": "ba333e7ddce49fcbb34b7ad6e37ed880a90e4f4d",
+   "sha256": "08kmf0dm420f7k81q5jj1i2p15p481z0gg01lq07w4hq1nw6a0kk"
   },
   "stable": {
    "version": [
@@ -4128,11 +4128,11 @@
   "repo": "motform/arduino-cli-mode",
   "unstable": {
    "version": [
-    20250114,
-    1011
+    20250207,
+    1753
    ],
-   "commit": "f4a26fcd9f0d4909a0f1e96db91b67a0a66bf2e5",
-   "sha256": "05irfiv32ksja0fiivlcv91j3bd2d8n1sr22lmrx099zipbf0xfp"
+   "commit": "de4721f11a82d33539f2552ce8942ed5158485c1",
+   "sha256": "1zfkr5v3d17sqp39b0dl39rmmqgjw1rv6vr0nix6mqsldc0hcl6d"
   }
  },
  {
@@ -6125,14 +6125,14 @@
   "repo": "nameiwillforget/avy-act",
   "unstable": {
    "version": [
-    20250120,
-    2336
+    20250201,
+    1311
    ],
    "deps": [
     "avy"
    ],
-   "commit": "2e646ed82ebdb62eeb3224fcb26dea03b827bdcf",
-   "sha256": "02xpjiggk4n5yzsp418n57p2bzn3g6gmnz40n35h1p6gwq4drs1f"
+   "commit": "eb3be5667b5d1ae024910faf997a12456bca6aa8",
+   "sha256": "1np3dhv3sik04p7k3qbbnmhz5hx919whxiqdj2i6shiqfmidcygy"
   }
  },
  {
@@ -11258,26 +11258,26 @@
   "repo": "kickingvegas/casual",
   "unstable": {
    "version": [
-    20250130,
-    2100
+    20250204,
+    1934
    ],
    "deps": [
     "transient"
    ],
-   "commit": "6d1ab1b23d7481fe4ebfdce3ebafb97dbb20c561",
-   "sha256": "0kpnv4mkzl03fx7h8cdrxd8qx1d99nywbn41f11zdgzvy4fr7mm0"
+   "commit": "0ba181cbef1abdd45f9504c62f71212d64113e77",
+   "sha256": "0cvz98zqmrzbyjx4azc100bpa6f0cxgwyj4ky0932kjl89h6kwh2"
   },
   "stable": {
    "version": [
     2,
     3,
-    0
+    1
    ],
    "deps": [
     "transient"
    ],
-   "commit": "6d1ab1b23d7481fe4ebfdce3ebafb97dbb20c561",
-   "sha256": "0kpnv4mkzl03fx7h8cdrxd8qx1d99nywbn41f11zdgzvy4fr7mm0"
+   "commit": "0ba181cbef1abdd45f9504c62f71212d64113e77",
+   "sha256": "0cvz98zqmrzbyjx4azc100bpa6f0cxgwyj4ky0932kjl89h6kwh2"
   }
  },
  {
@@ -11410,11 +11410,11 @@
   "repo": "catppuccin/emacs",
   "unstable": {
    "version": [
-    20241211,
-    322
+    20250204,
+    2016
    ],
-   "commit": "893981bb3d7aff4c6e41427e92dc514164fdfb59",
-   "sha256": "0d9cykz6pw1i2iil1vyz9njqabfkli4fgrk97kl4wqggdvxahlc9"
+   "commit": "8d14c1968580f9aa66a84929fc8a9daf1e1e2b90",
+   "sha256": "1vl0ws6gmm26j1f98myzkhy7m1fzyxpaspdv7f5hsilmlx7mk35h"
   },
   "stable": {
    "version": [
@@ -11899,7 +11899,7 @@
   "repo": "worr/cfn-mode",
   "unstable": {
    "version": [
-    20250119,
+    20250202,
     904
    ],
    "deps": [
@@ -11907,8 +11907,8 @@
     "s",
     "yaml-mode"
    ],
-   "commit": "b59ec41be0abc8c9c3453c00a7a936c8d6588eef",
-   "sha256": "142z3b5zp2by0w5flr097bjmjzfvz78adnzcn9akpzdgp824vcja"
+   "commit": "fb15f876722350c87bf4fc5cc26e16aa4d1bf2c7",
+   "sha256": "0pr92p7sw8lh4glawbw97dzvfq7s8jsq0ylqjmc1xl3jws6aniy4"
   },
   "stable": {
    "version": [
@@ -12172,14 +12172,14 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20250116,
-    1203
+    20250207,
+    926
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "9c896feda89a2a879de807a5bd652beec7d6a3f6",
-   "sha256": "16idd626621q4ykwwgvgc77hqy02vh7lrw8w9l5c4vn030s3cvd2"
+   "commit": "be81dd78fd1a6e7f0e50a0e7d67c0542d47783a8",
+   "sha256": "1lb6bg3wr3p3l03p3imrk8f6fp5mnvqbgd6aafb9vzfqp81xqgly"
   },
   "stable": {
    "version": [
@@ -13203,16 +13203,16 @@
   "repo": "pprevos/citar-denote",
   "unstable": {
    "version": [
-    20250127,
-    235
+    20250202,
+    854
    ],
    "deps": [
     "citar",
     "dash",
     "denote"
    ],
-   "commit": "d030a2fa25dc1ae2e0733a86791503d661ec2fe0",
-   "sha256": "08s8f68bc33kk4r1x524y3n7psizirmb8x050wjh7yn0ksn7xs13"
+   "commit": "47f1ed2fbdd6ce88e65dd5ec77e984dfa4f72d49",
+   "sha256": "1lb8gy9gf4jdq5mfbkdmv4gwg1rw6h5vk3zn4mhly9p39baq69dv"
   },
   "stable": {
    "version": [
@@ -15412,14 +15412,14 @@
   "repo": "NicholasBHubbard/comint-histories",
   "unstable": {
    "version": [
-    20250123,
-    327
+    20250204,
+    222
    ],
    "deps": [
     "f"
    ],
-   "commit": "bb5d2332299d49837ec230b9a218e056b8305b7c",
-   "sha256": "114p6jka3m55yw79k5yv6azyn0skvdj6ibza4vi87683874wkfbs"
+   "commit": "15a2e3c89814927fce0cc01ab01824b09881c652",
+   "sha256": "0vcpw674gcpn5p0swy9sgwmfn1rsi2cd7nj92y9glc8paky3p3m0"
   }
  },
  {
@@ -16313,16 +16313,16 @@
   "repo": "jcs-elpa/company-fuzzy",
   "unstable": {
    "version": [
-    20250101,
-    1006
+    20250207,
+    140
    ],
    "deps": [
     "company",
     "ht",
     "s"
    ],
-   "commit": "6b7f4bc22dff085961dc51799d0674e58eb1af0d",
-   "sha256": "06y5si2chn4h51i1wy44kq4kmbzl680gi8jx4fnmfm0pmbf9c86k"
+   "commit": "cc144309cecb9d0b913f182a7c9a85ea1089db31",
+   "sha256": "0dg6l12dg5frh6lg6jmis5rzjj7ibfhs7ar1vjyhs3z8vmz49w05"
   },
   "stable": {
    "version": [
@@ -17658,11 +17658,11 @@
   "repo": "jamescherti/compile-angel.el",
   "unstable": {
    "version": [
-    20250124,
-    302
+    20250204,
+    1654
    ],
-   "commit": "ebf66bbcd25141762351a75e8122cffa4f235e19",
-   "sha256": "0y8r2bd3ly8pl1xzkjah74wii9507mm0bc8c4j7ixzwdrbi6alb9"
+   "commit": "71f6cae711c943354dea34d35b435f84f6607129",
+   "sha256": "1vy4bhjw2f9b2s194nz4bcmlhbibfhhn7dj7n0fk53ky03xs54cn"
   },
   "stable": {
    "version": [
@@ -18142,14 +18142,14 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20250128,
-    1730
+    20250207,
+    1612
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5b0c682d7092e02a0e8e0f047370be8c61ad3b4e",
-   "sha256": "0aryd22lcg2c0fq6ir5ajmjp81rc6kdv88z2q62pv46vmfwwm61h"
+   "commit": "c74ae6149172e3429b844c22d67e02b01abea1e4",
+   "sha256": "0fxcprca5p0ld95828mw49fz90cg127yal7nbdhk2gk133k3l1fa"
   },
   "stable": {
    "version": [
@@ -18444,16 +18444,16 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250126,
-    1937
+    20250202,
+    2110
    ],
    "deps": [
     "consult",
     "markdown-mode",
     "ox-gfm"
    ],
-   "commit": "efde6c64324e763caf2f4c79c7c9e1bc3913c04f",
-   "sha256": "1zw8lmxg5irldha01q7kpv41lqypya5wbz04y8xwdjm4x8lvpr3s"
+   "commit": "f2a4498d0a5aa9e03adc406c5013f9318385e57c",
+   "sha256": "0yv22iggcvjdvpv16sqblbcp761ksn2gf78zh0x1lss03vgivfap"
   },
   "stable": {
    "version": [
@@ -18477,16 +18477,16 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250126,
-    1937
+    20250201,
+    1318
    ],
    "deps": [
     "consult",
     "consult-gh",
     "embark-consult"
    ],
-   "commit": "efde6c64324e763caf2f4c79c7c9e1bc3913c04f",
-   "sha256": "1zw8lmxg5irldha01q7kpv41lqypya5wbz04y8xwdjm4x8lvpr3s"
+   "commit": "8a5c7ea1e732b01634c5f3533f72c002135c3421",
+   "sha256": "19cby16vmq3bj6m3s4mjrl65vdwjbhxjww0s9b2dg9fsfy70dlbx"
   },
   "stable": {
    "version": [
@@ -18509,16 +18509,16 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250126,
-    1937
+    20250202,
+    1941
    ],
    "deps": [
     "consult",
     "consult-gh",
     "forge"
    ],
-   "commit": "efde6c64324e763caf2f4c79c7c9e1bc3913c04f",
-   "sha256": "1zw8lmxg5irldha01q7kpv41lqypya5wbz04y8xwdjm4x8lvpr3s"
+   "commit": "2b3d90783583ef44006aea9552314e0b5ab2e47a",
+   "sha256": "1q7n6z2rw31jszn7nq1i68c6h0qiavygf7r94izvkrpywdy65m7w"
   },
   "stable": {
    "version": [
@@ -18693,28 +18693,28 @@
   "repo": "jao/consult-notmuch",
   "unstable": {
    "version": [
-    20250106,
-    1511
+    20250205,
+    1714
    ],
    "deps": [
     "consult",
     "notmuch"
    ],
-   "commit": "f7efa07ecc87aa63a76887fffc9796329a09a685",
-   "sha256": "1ynna4nqdzb9g735vxymchm503f01i4zcxwrdszk9nrazbcx651r"
+   "commit": "17d2a4ea8c180acd4fb805dcc1b17d9c6a1a4044",
+   "sha256": "1kgi3y1lkp1jd784ncyysr5yimyq6bjpvgx9wxfca14ylb8my37a"
   },
   "stable": {
    "version": [
+    1,
     0,
-    8,
-    1
+    0
    ],
    "deps": [
     "consult",
     "notmuch"
    ],
-   "commit": "d0d4129d45ccceddaeeaa3631eb42d5dd09a758b",
-   "sha256": "0gcd69i99prnskh1na7clydqgh1y9rbzkdc6dy9zmin9hfdrw1yd"
+   "commit": "17d2a4ea8c180acd4fb805dcc1b17d9c6a1a4044",
+   "sha256": "1kgi3y1lkp1jd784ncyysr5yimyq6bjpvgx9wxfca14ylb8my37a"
   }
  },
  {
@@ -18793,26 +18793,26 @@
   "repo": "jao/consult-recoll",
   "unstable": {
    "version": [
-    20250106,
-    1724
+    20250205,
+    1712
    ],
    "deps": [
     "consult"
    ],
-   "commit": "93f37e139405368d44d7cb831d343045b63dfa96",
-   "sha256": "03znj61qwh2is07jgprkw79il72qrvk5pjd9l4p23zrcg7l05lc2"
+   "commit": "eddbc7ba70439881e4781fa73fb0fb240e02fd3b",
+   "sha256": "0w7c41fz6mm0i8annxr68icrcdmindafkvd3fnnnyw3ncm8vsygb"
   },
   "stable": {
    "version": [
+    1,
     0,
-    8,
-    1
+    0
    ],
    "deps": [
     "consult"
    ],
-   "commit": "ba68d052d9479aeaa5dda15a57a2c070df7d9bca",
-   "sha256": "02igkdhqpl3zylh5v3aw0a93krr2rzdy5kb6azvf4s461jpmwgqv"
+   "commit": "eddbc7ba70439881e4781fa73fb0fb240e02fd3b",
+   "sha256": "0w7c41fz6mm0i8annxr68icrcdmindafkvd3fnnnyw3ncm8vsygb"
   }
  },
  {
@@ -18872,15 +18872,15 @@
   "repo": "eki3z/consult-todo",
   "unstable": {
    "version": [
-    20250131,
-    1447
+    20250201,
+    1342
    ],
    "deps": [
     "consult",
     "hl-todo"
    ],
-   "commit": "f661eed4d5eac1f08db499e23a3dd15c15f0dd62",
-   "sha256": "1l1qm6zi8cas1wjqpaf2qqnrq59mrxmxr0qxyqfywl730a6yw0l3"
+   "commit": "b50df0da6243d7a91016e1b8c9a208fb167695be",
+   "sha256": "1cj25n54dglj8frfb23w576yfn7rcv149xf2anjyv7w45mfgspnn"
   },
   "stable": {
    "version": [
@@ -19103,8 +19103,8 @@
   "repo": "chep/copilot-chat.el",
   "unstable": {
    "version": [
-    20250129,
-    811
+    20250205,
+    1106
    ],
    "deps": [
     "chatgpt-shell",
@@ -19115,8 +19115,8 @@
     "shell-maker",
     "transient"
    ],
-   "commit": "b7648e2f117403f2e12e00e0232a0953799cea24",
-   "sha256": "063lhwm84p06g47c4908imy1r9myjpdx9hzxra8ycj7vigrfpwkj"
+   "commit": "a3a9f13506f6bb8105c625bbd731e6c0e741eec2",
+   "sha256": "0igjhnz9447c0x3431l1f5k142v3bqcm5wzjppbhdx7gqf9i1cs6"
   },
   "stable": {
    "version": [
@@ -20653,11 +20653,11 @@
   "repo": "crystal-lang-tools/emacs-crystal-mode",
   "unstable": {
    "version": [
-    20231205,
-    1943
+    20250203,
+    1157
    ],
-   "commit": "ea89b108fa4222df94ffb99e6e7eaec5d7aa4fea",
-   "sha256": "0h7nj0lwb90va0z1j3p2i14vggkn4j2hmnf3jknig5dfn39wwbpm"
+   "commit": "39993f821e6d7ca1da125d0ceba6218c3ca4c5b7",
+   "sha256": "09097r4l4gzasg7zcamdbmd5rgmw1piz5z9wfhmvfxp65gwv25cl"
   },
   "stable": {
    "version": [
@@ -20875,15 +20875,15 @@
   "repo": "neeasade/ct.el",
   "unstable": {
    "version": [
-    20250129,
-    153
+    20250205,
+    1258
    ],
    "deps": [
     "dash",
     "hsluv"
    ],
-   "commit": "87276ddb75663a20d629ace5e321f614583e8f71",
-   "sha256": "1iq4rvfgx83vvvmildfj76sjih3grrnm7l3qmr0gmp7cx62xfdvi"
+   "commit": "5dce87360e5a8c22e2ffde970ff4189cd7fa4138",
+   "sha256": "0czzbbnwmbpzcrf6m0wcqxj3nsc7vk5bb9x157gcwrip68g7gzyn"
   }
  },
  {
@@ -21835,8 +21835,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20241216,
-    1315
+    20250131,
+    1624
    ],
    "deps": [
     "bui",
@@ -21849,8 +21849,8 @@
     "posframe",
     "s"
    ],
-   "commit": "ffb795761273e1bdc3d0cd1ebdd43e36b7c08921",
-   "sha256": "1vzb3hhdlicy087faqlwm6r9kpmiypb9pacmyad7wk4i0q60ywdd"
+   "commit": "2a5524bef1528945311dd8557b18c53d6e95fa3d",
+   "sha256": "1xsl621bax8g4aq4m890b31f4mpsh9nywxazqxnlki52mv6a4m5d"
   },
   "stable": {
    "version": [
@@ -22387,26 +22387,26 @@
   "repo": "doublep/datetime",
   "unstable": {
    "version": [
-    20240418,
-    1601
+    20250203,
+    2047
    ],
    "deps": [
     "extmap"
    ],
-   "commit": "38f0e180ae36257d77ce9612dfca8404f39ddcfc",
-   "sha256": "114x0ldzczafil5f33g8m1clibakmy2kwmmwbs49ryn35hh60fg7"
+   "commit": "2601120d4d2857cdbad1cf8d4b84d77308920835",
+   "sha256": "0g5jplmhrm294zhwf8s3inhrqhnvlc2smhpp7qnqp926rjn48lmk"
   },
   "stable": {
    "version": [
     0,
     10,
-    1
+    2
    ],
    "deps": [
     "extmap"
    ],
-   "commit": "41d0221ee2fc7b9f9c57cf930f0011edf977a2a8",
-   "sha256": "13fvpp9aashmlv9pc12fvf540f9s36wrcfskcx2hcm6r3kv91d54"
+   "commit": "b8e5fc2b7338f26ee816a3b03322c585dbd3b686",
+   "sha256": "1cihsn81fkp0bf62358kssk77wzlk3kngz1a1bfvpp2szpvgwbc7"
   }
  },
  {
@@ -23241,15 +23241,15 @@
   "repo": "pprevos/denote-explore",
   "unstable": {
    "version": [
-    20250126,
-    525
+    20250202,
+    924
    ],
    "deps": [
     "dash",
     "denote"
    ],
-   "commit": "0fb807bd22a2cd031ef74c14904d760181749b96",
-   "sha256": "0ifpqwydjsb7cp1nmm6m73waamv407x02zbrg9ghk6g3gc70lasl"
+   "commit": "4dbc3441c9d6ae340aabc1e80ae9c86ca781d72e",
+   "sha256": "0jmldsizqiq5ldwk16j98dmyvn65wi6c37gkvljb40aj5gpbm83l"
   },
   "stable": {
    "version": [
@@ -23759,11 +23759,11 @@
   "repo": "ideasman42/emacs-diff-ansi",
   "unstable": {
    "version": [
-    20241208,
-    511
+    20250208,
+    2317
    ],
-   "commit": "13f5938a087362776dd0e883734d48c610a0b379",
-   "sha256": "052gil83w9pylf63sqq2c3984gwy8jbr8a78ipyflwyas1l3yn80"
+   "commit": "463efc61b44bb34f34e44a1cb028f5f69ac1bed4",
+   "sha256": "1sbcmpgvd1c1qvv8iq7w2mvk00ndx2dzhsmkwmcfiwk75bb17hnv"
   }
  },
  {
@@ -25428,14 +25428,14 @@
   "repo": "alexluigit/dirvish",
   "unstable": {
    "version": [
-    20250117,
-    1539
+    20250209,
+    1504
    ],
    "deps": [
     "transient"
    ],
-   "commit": "1bc2f93a9dc12a5a5a72b13fbb3ed9374a3b2ab7",
-   "sha256": "1hw9vhja8bhzb0j7qyv6r4wy1gq3km1ya4jm7mggm1lfjq0zhzmd"
+   "commit": "2eb0118681dd65836bfa7e3442f5ed152615b533",
+   "sha256": "0c207mz2naqhdcl93wjy958akv2yqlmxqripgvqlawzbaqaf5qjy"
   },
   "stable": {
    "version": [
@@ -26149,11 +26149,11 @@
   "repo": "ideasman42/emacs-doc-show-inline",
   "unstable": {
    "version": [
-    20241208,
-    505
+    20250209,
+    607
    ],
-   "commit": "cc9d6b1d0dc0776331daa2d612c17473f1ddd337",
-   "sha256": "0hswfj09mrcjnl8f3px0glpjghl49z0g37i3s2kl428xaixdnfgf"
+   "commit": "2c23259d400d618018952581a22db5bdbac4768d",
+   "sha256": "1pgqx1wykq57p3gf3j51cx17cxwj1pxv18n3qbrigi0hdqmldh8s"
   }
  },
  {
@@ -27611,11 +27611,11 @@
   "repo": "dylan-lang/dylan-emacs-support",
   "unstable": {
    "version": [
-    20241102,
-    2315
+    20250209,
+    721
    ],
-   "commit": "21e5953e2b1832f6a2c72012bd13795dc1ede52f",
-   "sha256": "01jkk7gq6pqls6yvc6j77zmnppm2qpx876s596y7vz1q1c5i2fii"
+   "commit": "8cf635979a2233e14a2a72071d44ddb47109edef",
+   "sha256": "0jghp6b8n27dw62qzqz6afrny2a5gyj7ml2r9z0cazgxx4gbz34j"
   },
   "stable": {
    "version": [
@@ -28348,14 +28348,14 @@
   "repo": "jamescherti/easysession.el",
   "unstable": {
    "version": [
-    20250131,
-    1341
+    20250207,
+    127
    ],
    "deps": [
     "f"
    ],
-   "commit": "5325fd02e391504fc6edd93152150261718f22f1",
-   "sha256": "08vxmk0c6bkkj6393pijqwzbfahwmr99p4ccgdf8lwaa2nvljb01"
+   "commit": "bf955796138c155e7ecf62acbde465c3908f1691",
+   "sha256": "038gm369i790c8qyfifs5db2cm1g8vvxglbck16bxvmwvk2w4f6v"
   },
   "stable": {
    "version": [
@@ -31165,8 +31165,8 @@
   "repo": "s-kostyaev/elisa",
   "unstable": {
    "version": [
-    20250128,
-    736
+    20250202,
+    2040
    ],
    "deps": [
     "async",
@@ -31174,14 +31174,14 @@
     "llm",
     "plz"
    ],
-   "commit": "bfd4f2a2dab054adc788d82447432e059fbd0f8c",
-   "sha256": "08qsd0h6xs1j04mfkgjgwxgq2vlyn6jqcr0h59z69cmhps417jvp"
+   "commit": "b655b59d371639d357dcabe48f1c2cd1694ee8de",
+   "sha256": "1jwv4blhf9021758g212q8cf68a4hipj8nqgad00f54dxrr4s2h5"
   },
   "stable": {
    "version": [
     1,
     1,
-    5
+    7
    ],
    "deps": [
     "async",
@@ -31189,8 +31189,8 @@
     "llm",
     "plz"
    ],
-   "commit": "bfd4f2a2dab054adc788d82447432e059fbd0f8c",
-   "sha256": "08qsd0h6xs1j04mfkgjgwxgq2vlyn6jqcr0h59z69cmhps417jvp"
+   "commit": "b655b59d371639d357dcabe48f1c2cd1694ee8de",
+   "sha256": "1jwv4blhf9021758g212q8cf68a4hipj8nqgad00f54dxrr4s2h5"
   }
  },
  {
@@ -31515,8 +31515,8 @@
   "repo": "s-kostyaev/ellama",
   "unstable": {
    "version": [
-    20250126,
-    2045
+    20250209,
+    1407
    ],
    "deps": [
     "compat",
@@ -31524,14 +31524,14 @@
     "spinner",
     "transient"
    ],
-   "commit": "77ad1e2c38fbd205407eea48a4ccb56a8a2e18e3",
-   "sha256": "0qkdhgzlwav17jn46vsd001sj1h452vf6acng2nw0295zl8hdjsm"
+   "commit": "e037bbd213a0441c1aa37a72a4c9cb7039df38ef",
+   "sha256": "01bzcd8sk26rkz3aj9v1dxp9p0wjvivvl9xxxj0hlzar79w5ayki"
   },
   "stable": {
    "version": [
     0,
     13,
-    4
+    9
    ],
    "deps": [
     "compat",
@@ -31539,8 +31539,8 @@
     "spinner",
     "transient"
    ],
-   "commit": "77ad1e2c38fbd205407eea48a4ccb56a8a2e18e3",
-   "sha256": "0qkdhgzlwav17jn46vsd001sj1h452vf6acng2nw0295zl8hdjsm"
+   "commit": "e037bbd213a0441c1aa37a72a4c9cb7039df38ef",
+   "sha256": "01bzcd8sk26rkz3aj9v1dxp9p0wjvivvl9xxxj0hlzar79w5ayki"
   }
  },
  {
@@ -32547,16 +32547,16 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20250127,
-    1315
+    20250201,
+    501
    ],
    "deps": [
     "compat",
     "consult",
     "embark"
    ],
-   "commit": "755cb49b59801ff420193cc0e3b1a7aa12bf22e3",
-   "sha256": "0n8khkgk3mnm48b9426radzmrgda0k6zcc0c0ws8yl2gpnkblkxn"
+   "commit": "d5df0eff182b014ab49328a4dbb1d69eb7faafbd",
+   "sha256": "0yirl32za3lx1spppckcdwx53hbyyrnnf8ry5wd2kx75j3nbirba"
   },
   "stable": {
    "version": [
@@ -32756,16 +32756,16 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20250120,
-    1913
+    20250204,
+    2022
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "6fe8f7a69807326255e514b024315e8d9f206a43",
-   "sha256": "09v4mhdc2zaxqlhrjz7587vglzva8lv5jv6wkbyi1if5vgj6ghrh"
+   "commit": "5e9922f2a45fc4b869bd4947540903ea15acfeb2",
+   "sha256": "004riskycjkj9c305yf0rkfkkbl95rwsxp6jpcb2ivaw5kn2ai5p"
   },
   "stable": {
    "version": [
@@ -33670,14 +33670,14 @@
  },
  {
   "ename": "epkg",
-  "commit": "a74629656e9a23133219a0bd805982f1497b35d7",
-  "sha256": "0k9gx778ladcybyspfhbbzyzas1k6cad0f9sr9chbag01cn1jj1p",
+  "commit": "822cd8b6f44d8404c7f50b547f35f84d95b4b07e",
+  "sha256": "1bm8mxc4kwmrg8g38c4fyvmf4i50ky3xdv81dlxbpvqkyw9pda47",
   "fetcher": "github",
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20250101,
-    1751
+    20250205,
+    1933
    ],
    "deps": [
     "closql",
@@ -33685,8 +33685,8 @@
     "emacsql",
     "llama"
    ],
-   "commit": "d28ce2f7d57c2f082506d25e653b68673daf33c2",
-   "sha256": "0zdlymx44jgrzm68cnh636mpdazihqiakf5m3v1c2rhvh6cb6yg6"
+   "commit": "dad7206206f9d329695b5559a601591a2037709f",
+   "sha256": "18n5w378mx863dbsg7p64n613bp36swdmjl5ff3jdfrjirx78vr6"
   },
   "stable": {
    "version": [
@@ -34403,10 +34403,10 @@
    "version": [
     27,
     2,
-    1
+    2
    ],
-   "commit": "4726e39654c7a7412f7c2f66c7eb567c978a9947",
-   "sha256": "0czalhx15g0sg5468pn7hhm2fqpcb8whd488d64vcywqddlgimfz"
+   "commit": "8a4e04e9c48d94ef1216b0426fa71ccfdd78f7d3",
+   "sha256": "0y287gvbl0zw7i2j27pp0lkcn8q408qv3fmxw669wm14q0q83yak"
   }
  },
  {
@@ -36113,20 +36113,20 @@
   "repo": "mekeor/evenok",
   "unstable": {
    "version": [
-    20250126,
-    2129
+    20250204,
+    2341
    ],
-   "commit": "591d06ab2d5bb7d145b2fbde182041a7fabd5c3a",
-   "sha256": "1cbyxb7y1s2bp9l9b1v1xa4n6xrrrrv63g8bapr36b2i9kpxjih5"
+   "commit": "473aa509a3d4135d5b2bebe978476a3d96779072",
+   "sha256": "0b58gsz32r3srbcr5jjqm2b9bhdnvfqy8xzgglvqjiy5cs489vpb"
   },
   "stable": {
    "version": [
     0,
-    11,
-    1
+    12,
+    0
    ],
-   "commit": "1cdd8f8d09473bc8fb1c5157bd3a2129883701bc",
-   "sha256": "1qnncjdd2jc65zz2slm8pjgg64nqyvc9v8p6m0zl15xhh7kdavi3"
+   "commit": "d6600fc808e54dce44d3f8eb2b4e56a60c946c90",
+   "sha256": "0q587f56i8wdaj53dx9vyd0bd00skxjsascqirx7j1fc56bcfbrh"
   }
  },
  {
@@ -36137,11 +36137,11 @@
   "repo": "beacoder/everlasting-scratch",
   "unstable": {
    "version": [
-    20240612,
-    814
+    20250206,
+    628
    ],
-   "commit": "fa1b2af29e8bb463400bbea912ab4dfaa2b0c890",
-   "sha256": "10zckrrz0mh6alrmav8lbzyz4imh7966m7524jzm2576pn6mxf04"
+   "commit": "a990e8d2261e5ac109729eb8c2c8e1947e45c8ed",
+   "sha256": "0lhyaqwxwm54rw9lvhk6vqpnz4350dx45gxc4qgm0g6qgdzn78dk"
   },
   "stable": {
    "version": [
@@ -39175,19 +39175,19 @@
   "repo": "WJCFerguson/emacs-faff-theme",
   "unstable": {
    "version": [
-    20240619,
-    1314
+    20250206,
+    1617
    ],
-   "commit": "763d524b5dd6273843256810e8531954335583bd",
-   "sha256": "117hbybdlcvgmisiagf247myww5b2q38yhi47fmlf9dqmpzfw4fz"
+   "commit": "b2e7072cd3bcfa47a55a1d45579373c988c1f8a4",
+   "sha256": "1i2qncwsd2i3zba673sa0vaqxq2mswflqwldjxxca7720yf1k6ng"
   },
   "stable": {
    "version": [
     3,
-    5
+    7
    ],
-   "commit": "763d524b5dd6273843256810e8531954335583bd",
-   "sha256": "117hbybdlcvgmisiagf247myww5b2q38yhi47fmlf9dqmpzfw4fz"
+   "commit": "1ef3ec33c7605895d1fdd4755640ce929a778c81",
+   "sha256": "12y4l4q7kmknqckcc4j6rj681271q6agnd85zv4x885pizdy49fm"
   }
  },
  {
@@ -41223,11 +41223,11 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20250109,
-    714
+    20250201,
+    759
    ],
-   "commit": "87ad201889b2055d0c4b0839d2f8b80eeccae59e",
-   "sha256": "0xv1vpyvsic51ndpqq2aqvr95hfvdwdfc22az9j8v2mdjwh3y1n7"
+   "commit": "af1e8ca7257298dd6c51ed4424c09283b4fedb7a",
+   "sha256": "1r5w7b4v4vk0b5dw07yz9mq27ngz4m55yl4a7ih7s252a9kca4dk"
   },
   "stable": {
    "version": [
@@ -46279,14 +46279,14 @@
  },
  {
   "ename": "forge",
-  "commit": "5fad9ce9c4e730fd6073d479ce0d3aca9b2f18b9",
-  "sha256": "024yjicddxjkgqwia82rvi7zfnbbwjyb0ba7slri9fjhxkgcag71",
+  "commit": "37e21947bfaa74a6e941e886b302a87fb45b3fb3",
+  "sha256": "12h6f35wbrfcy2n9p4llwlwqv5b0p5lckci0zag2ig6f69f1p4ik",
   "fetcher": "github",
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20250129,
-    2012
+    20250205,
+    1920
    ],
    "deps": [
     "closql",
@@ -46301,30 +46301,30 @@
     "transient",
     "yaml"
    ],
-   "commit": "0e1579b49fd65bd2bba34487c03cec1dd977313d",
-   "sha256": "1ywkxx9k5m6bwfsn37v1cm6qqggsw7x6y3a4sk7sf5kaa44lqivc"
+   "commit": "add7868aaf7b8538f086d3a007c412419d08ead9",
+   "sha256": "0q0w6jv5aq5fc9ii710z32961vg1rmsrr750p9gg9qvqk82csm3g"
   },
   "stable": {
    "version": [
     0,
     4,
-    6
+    7
    ],
    "deps": [
     "closql",
     "compat",
-    "dash",
     "emacsql",
     "ghub",
     "let-alist",
+    "llama",
     "magit",
     "markdown-mode",
     "seq",
     "transient",
     "yaml"
    ],
-   "commit": "0c9060626200902f7b0078a85566ef0eea8cc0b6",
-   "sha256": "0mh542c9hy401jcvammd89v9ja3zxc16k7zhfflq67x90987mwhp"
+   "commit": "33e240d360b8e3950e9c8b7024e3e763465c0c13",
+   "sha256": "1576ic28h5nanab092r2w7id66jv2wf3vw8fkhsbvm6fi4l6g4vg"
   }
  },
  {
@@ -47174,8 +47174,8 @@
   "repo": "FStarLang/fstar-mode.el",
   "unstable": {
    "version": [
-    20240312,
-    1632
+    20250201,
+    28
    ],
    "deps": [
     "company",
@@ -47185,8 +47185,8 @@
     "quick-peek",
     "yasnippet"
    ],
-   "commit": "6e5d3ea858f3c8a9d01161d9089909c2b22fdfca",
-   "sha256": "1z1mcmmrfx1nx3d3374wb7qykzdc3qh9ssgs2wz7b5vnv9cbdfn6"
+   "commit": "36ffb46259a7bb67e5bfac977aae57d52a4915de",
+   "sha256": "1f2s5nm4rr7v793fa46cqkmijb9fzn0fxn3vywj83bsva3hqsf9z"
   },
   "stable": {
    "version": [
@@ -47655,11 +47655,11 @@
   "repo": "ShiroTakeda/gams-mode",
   "unstable": {
    "version": [
-    20241024,
-    448
+    20250127,
+    1458
    ],
-   "commit": "0bbce5fd884960f7d797dbae4d2b27b0c6dc2241",
-   "sha256": "09xh3ymx7agh4vg46dkmyzhkh2ck9a464gg57r3vf4qn343jbv73"
+   "commit": "638656ed0c3a87c68d4afefe7686fa061bbcc0cf",
+   "sha256": "1kvl694h81f0dc97y9vgl8w1fspz6rivis8b6blcinnqr3622r1y"
   },
   "stable": {
    "version": [
@@ -48735,14 +48735,14 @@
  },
  {
   "ename": "ghub",
-  "commit": "5fad9ce9c4e730fd6073d479ce0d3aca9b2f18b9",
-  "sha256": "1kdgwcjzrimfn44yf98pk6jy1cr95mh91mi977yfjhwvk7dhk5gr",
+  "commit": "8ab3f3fe146ef694110eeeae9b478ca1942cefa9",
+  "sha256": "1w6a40ryg3xiq0bh5hpkvp59hmkrnzbg7acpwxia2sjwzris7v2p",
   "fetcher": "github",
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20250123,
-    1204
+    20250204,
+    1422
    ],
    "deps": [
     "compat",
@@ -48750,22 +48750,23 @@
     "llama",
     "treepy"
    ],
-   "commit": "02a83b5560114a18e7c3f79c7f3b356c11d46ee7",
-   "sha256": "1x1k3lyq63gynalx7parmz5x4qk8ls9gywwlpb1jz764kwz34nr8"
+   "commit": "077e339bd714a0b8cafcb4ce2b9ec684b0509022",
+   "sha256": "0fh6yyj0ya77sg65q8akqllvyracwgpp5cx8dr6pv5fp860c2w0d"
   },
   "stable": {
    "version": [
     4,
     2,
-    0
+    1
    ],
    "deps": [
     "compat",
     "let-alist",
+    "llama",
     "treepy"
    ],
-   "commit": "97edaf450ef74f40e6c0bd6a35ebd3fcb710ca4d",
-   "sha256": "1dlvhpwz4i2z70xh4rzkq8d1wfhbc6n0hp17kdwsy5x5d891dczi"
+   "commit": "c5003950b5efd065a20983546a12ffcd079b4a93",
+   "sha256": "05jmljhf9g191rsjkrsirjr7qkm02yfprd43dq79nbflz7z615ss"
   }
  },
  {
@@ -50332,11 +50333,11 @@
   "repo": "gleam-lang/gleam-mode",
   "unstable": {
    "version": [
-    20240819,
-    1355
+    20250209,
+    426
    ],
-   "commit": "8d2f1cf6d4b7850bb8fa66cf26b7365f0ad1e925",
-   "sha256": "0cra6mivfgzhizb1nv448jkr6js39blb74hfyckg3l2yf0fdhjxj"
+   "commit": "8656c4080dd2bb7dd6d6167953d6463d090509b0",
+   "sha256": "09649yp39qdipvkw430mcilc9lpdg1bbbjgjgr4g9w5q9ma277fj"
   }
  },
  {
@@ -52330,15 +52331,15 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20250131,
-    803
+    20250209,
+    344
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "e1c01f86e602be606915ce18440fb775f8384e77",
-   "sha256": "1sg3vn4j03h7m7djdfxkw30d1mfj4pbr5a4a3wj5as312i712dj8"
+   "commit": "2dd3e317bf4af82cddfa1d1b127c04c17589c878",
+   "sha256": "13c88f2j03fdwhyl19j9r6lvgczb31v0q0nn79vhhsxw9bp22xzh"
   },
   "stable": {
    "version": [
@@ -54227,11 +54228,11 @@
   "repo": "haskell/haskell-mode",
   "unstable": {
    "version": [
-    20250116,
-    1954
+    20250205,
+    1440
    ],
-   "commit": "4cec530008ef4054826eb1b55d6b26ae8e2807c0",
-   "sha256": "1h8sba2jyypd9g4wc84c8mmdbx2b0gcvzpxbxvjj12i427qs1fhw"
+   "commit": "495fb9688e12ed1bf945b4876f124ee38b84c039",
+   "sha256": "15yqaq6jblrj47h1fj11lmz05glgg40r5am6ynggwjipghchl817"
   },
   "stable": {
    "version": [
@@ -54546,15 +54547,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20250130,
-    1100
+    20250208,
+    1033
    ],
    "deps": [
     "helm-core",
     "wfnames"
    ],
-   "commit": "9a75f112a1b8a1853bdd01f351595d8981547d26",
-   "sha256": "12y8hal4s4i5x5jhay9xmynq56s0cqibpygv2nsj9n0388shhdp1"
+   "commit": "80d5c9e68f7ce162967f0818ea8c9abb7d24594f",
+   "sha256": "1s4svjfw1x302s0hybby4y0rspdxx92drh8l7y1zhygdzsjb7bj5"
   },
   "stable": {
    "version": [
@@ -55435,14 +55436,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20250128,
-    1528
+    20250203,
+    533
    ],
    "deps": [
     "async"
    ],
-   "commit": "474bb0cd74fa73076371f3b91f0d122c1d2d459e",
-   "sha256": "1vnwq84hil385xzswfnqb5i7ng301wmx9a37jp56bdlyyzgkahlh"
+   "commit": "23fd81de2ad895dec73b8f6a332483b64c4c6396",
+   "sha256": "1c23k43kgzavkl66bjq0l8sjpdyf29b4wh31a9dqk8dkxg99i4bs"
   },
   "stable": {
    "version": [
@@ -55569,14 +55570,14 @@
   "repo": "emacs-helm/helm-descbinds",
   "unstable": {
    "version": [
-    20240216,
-    1154
+    20250204,
+    451
    ],
    "deps": [
     "helm"
    ],
-   "commit": "ca03f02da4e54a1d0a2d5498b86e1639aa808d8c",
-   "sha256": "0rl0935pni1vi5v9wd7w19i214iiysxixcjkdvqk1plsaqnb3dag"
+   "commit": "c12bc85ef3ce342fe1c78cdd86117c05d5310789",
+   "sha256": "0dfm8a8dc3a75pizkjl6304aqx2m9yaqcjk8j0d802ad0zk31g64"
   },
   "stable": {
    "version": [
@@ -57828,16 +57829,16 @@
   "repo": "bbatsov/helm-projectile",
   "unstable": {
    "version": [
-    20250127,
-    1601
+    20250207,
+    2201
    ],
    "deps": [
     "cl-lib",
     "helm",
     "projectile"
    ],
-   "commit": "52ee6ad725d6a82adccb64849f5b7aa2c3aa769c",
-   "sha256": "0cs5wigpnqw3kn718xvkcc7f0zqdd9pijkiv46pi3c832zxa9r9w"
+   "commit": "8bfd2c58085036dd5dcdffa8283e6fcdc689a358",
+   "sha256": "08pdfkm43sqiyfsmqz0q617qrklw7qlag1lq05pipg501zh4p1k3"
   },
   "stable": {
    "version": [
@@ -59240,8 +59241,8 @@
   "repo": "Wilfred/helpful",
   "unstable": {
    "version": [
-    20240613,
-    1523
+    20250131,
+    1645
    ],
    "deps": [
     "dash",
@@ -59249,8 +59250,8 @@
     "f",
     "s"
    ],
-   "commit": "4ba24cac9fb14d5fdc32582cd947572040e82b2c",
-   "sha256": "1xhhm7avgv9iqnc9pdx8dzcx8p5xaqk81j5zp96qbv035mqkpzrx"
+   "commit": "34328c639ed7aad371a3f57209acad2a5bb66401",
+   "sha256": "127q15nnqzwa5a6rwlcg7srcrqdibs3ivzvdf7cw51sxgr11cwzb"
   },
   "stable": {
    "version": [
@@ -60799,14 +60800,14 @@
   "repo": "kaorahi/howm",
   "unstable": {
    "version": [
-    20250130,
-    1113
+    20250202,
+    1244
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "7243d124161ad312a6dd115d7b8195593c9bf24f",
-   "sha256": "1q1srqb852537l4x3acch9k8d5mgmzm35k5jy1kbhjmvmr2kmi09"
+   "commit": "83e41a06994b92598eeefe78a23ba794b5474924",
+   "sha256": "1k3nldh00z1vzjrr8x733mfj1zx6n880gzm997cgrrr10vwap6zr"
   },
   "stable": {
    "version": [
@@ -61426,11 +61427,11 @@
   "url": "https://git.savannah.gnu.org/git/hyperbole.git",
   "unstable": {
    "version": [
-    20250130,
-    1454
+    20250208,
+    2159
    ],
-   "commit": "7a7f039b696e428554babe369691f98399f5176a",
-   "sha256": "0z0yjg2gi0gh7kas6lg3qvaawjdbqqc1l5x28m73js7hyhb1pd50"
+   "commit": "c3ff71d9ce31a333470ab8d73fe13ab84ad8af66",
+   "sha256": "1b199h2j0yl6a30dyakqs97723wskxzwq2qvjnidgv2s713f63jf"
   },
   "stable": {
    "version": [
@@ -65029,19 +65030,19 @@
   "repo": "doublep/iter2",
   "unstable": {
    "version": [
-    20250110,
-    2005
+    20250209,
+    1516
    ],
-   "commit": "727cdbc0b8a3c7e59d00c7e2ddd61694110be943",
-   "sha256": "05acp6rm98jsxf5j426xd22f4p2mrwipa5wdf9pv9mbnig6l9mjg"
+   "commit": "632232b5ee627bf5d299db0b7714b3b687a0124c",
+   "sha256": "176mj7f6wng4n62p39l56ni14mapr7a58nsaczv91xpry8bk1wsx"
   },
   "stable": {
    "version": [
     2,
-    0
+    1
    ],
-   "commit": "8b3fb215d22161f303ecd6c96c0693b96bda3c4c",
-   "sha256": "17rraqidypxypmvqrh8k0ja57is178q72p6fxj3wlp7mbld1hcp3"
+   "commit": "4b5b33244a029a81679951bcf8bcda71012ed1c8",
+   "sha256": "09wypwp0fcj5m3gmh0ipkv6fqlad20iyb2g3952iz5yjdhapva9k"
   }
  },
  {
@@ -66845,14 +66846,14 @@
   "repo": "minad/jinx",
   "unstable": {
    "version": [
-    20250128,
-    707
+    20250207,
+    1401
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2144d03f7bcc3f461b4e67f913dfc0055e4ad7e2",
-   "sha256": "1cxnxwbxfq29793r6f8pvvw2mb9mj7pa7g7z5k46abplkq65ds3g"
+   "commit": "e1a5a8921e42cd4ae7cb0dba95fe968d04359ee0",
+   "sha256": "05n1354w733170wgv2m2r3516a7cax5k0k2z9gc66z16pmacwici"
   },
   "stable": {
    "version": [
@@ -68785,15 +68786,15 @@
   "repo": "ogdenwebb/emacs-kaolin-themes",
   "unstable": {
    "version": [
-    20250122,
-    1521
+    20250207,
+    1100
    ],
    "deps": [
     "autothemer",
     "cl-lib"
    ],
-   "commit": "0411236811220cad845b8f80ebe73e4a0317af05",
-   "sha256": "1f6wd5vm9p9nwa8km72g8c4g5q2cz915qxrjyjrjhgpp32pfq33d"
+   "commit": "95ef38ab680fecddd8141702b533f9a0a1577797",
+   "sha256": "0cqa704hbrfvqp1qf37w5vrpycn4ch8d0q5vvx5wgp6i4kv702fp"
   },
   "stable": {
    "version": [
@@ -69537,28 +69538,28 @@
   "repo": "khoj-ai/khoj",
   "unstable": {
    "version": [
-    20250130,
-    1948
+    20250207,
+    50
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "b111a9d6c6e1c2bf3564fe13747999ff88725b3e",
-   "sha256": "02f8pjav9gn3zipgjxw5j1ix47xm8qxw3lq4nl4g4dcndkx450a9"
+   "commit": "ff6cb80c84a690cc589d9f16c1fb9fe2ad22bf7d",
+   "sha256": "1zdfg22n8b7s6401hfr7aww5kqiiadrvplgf7qbya1s723y8vmxg"
   },
   "stable": {
    "version": [
     1,
-    35,
-    3
+    36,
+    4
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "b111a9d6c6e1c2bf3564fe13747999ff88725b3e",
-   "sha256": "02f8pjav9gn3zipgjxw5j1ix47xm8qxw3lq4nl4g4dcndkx450a9"
+   "commit": "ff6cb80c84a690cc589d9f16c1fb9fe2ad22bf7d",
+   "sha256": "1zdfg22n8b7s6401hfr7aww5kqiiadrvplgf7qbya1s723y8vmxg"
   }
  },
  {
@@ -69807,14 +69808,14 @@
   "repo": "benjaminor/kkp",
   "unstable": {
    "version": [
-    20240227,
-    1145
+    20250206,
+    2000
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ed9214329f11b095fc7bad06feb329b9f232258d",
-   "sha256": "1l9fcz0hj0z88rzamwwrslzkm8gpbpqvvghr3bpxjln8i0qgkasc"
+   "commit": "ad23d961c3a5dce83b1c9a6b4c65b48809c7af9a",
+   "sha256": "1yx2bambn4m16awndpqh0qp9hqc2mkawzc34sx07cragk1qhz8l2"
   }
  },
  {
@@ -72375,11 +72376,11 @@
   "repo": "martianh/lingva.el",
   "unstable": {
    "version": [
-    20250130,
-    1849
+    20250208,
+    753
    ],
-   "commit": "08dd55ae5c220bd2afc918ee8ef42c9387c9575c",
-   "sha256": "0q65a10f3kyyq8yk7mxj92rghdcdcacnj4bzc3hc137n654r5dfx"
+   "commit": "de11bdbd90c73106ce272e60ac030d2a9a2d5f5b",
+   "sha256": "0j534kxn00iyfvv8lghf3dzmsmhqw7svfxam4yyw3jrgbj4kjgas"
   }
  },
  {
@@ -73225,32 +73226,32 @@
  },
  {
   "ename": "llama",
-  "commit": "572e92d1737bf72a1b8d399ef847d9c34862a680",
-  "sha256": "0gw02dcpwm1v4qz123d7p1sifcjgvg1wf8zw6si91hslrskkicw0",
+  "commit": "8ab3f3fe146ef694110eeeae9b478ca1942cefa9",
+  "sha256": "1hmgmx332wcngg0lirbxzz0d7dzv64s7069w5g4xb5xw4iiaa5da",
   "fetcher": "github",
   "repo": "tarsius/llama",
   "unstable": {
    "version": [
-    20250120,
-    2046
+    20250201,
+    1300
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0b6d79826f2cdc78fd7a0dcc4e59a4baca8c025b",
-   "sha256": "1zb3iqb1nks2y9i1033x4pa0kb7nb4jqwrcrkqrsq3w612213hkd"
+   "commit": "9802c215a3eea748d9d7f81a1465850388006897",
+   "sha256": "0f2v1fw5iahlh0ypbwxfpav48h43h0zqqmicgs2hg7r251ss2j8j"
   },
   "stable": {
    "version": [
     0,
-    5,
+    6,
     0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0b6d79826f2cdc78fd7a0dcc4e59a4baca8c025b",
-   "sha256": "1zb3iqb1nks2y9i1033x4pa0kb7nb4jqwrcrkqrsq3w612213hkd"
+   "commit": "9802c215a3eea748d9d7f81a1465850388006897",
+   "sha256": "0f2v1fw5iahlh0ypbwxfpav48h43h0zqqmicgs2hg7r251ss2j8j"
   }
  },
  {
@@ -73696,16 +73697,16 @@
   "repo": "doublep/logview",
   "unstable": {
    "version": [
-    20241225,
-    1410
+    20250203,
+    1956
    ],
    "deps": [
     "compat",
     "datetime",
     "extmap"
    ],
-   "commit": "034c240c816188bf8be7441c9b0925abb92e861c",
-   "sha256": "12sh9mrpgff4sm1yr3zc2crpwiq3zrj3md0hd0mr69gdkq07xfw3"
+   "commit": "cac74558ed8f363f222d2e0d52eab5562436347a",
+   "sha256": "0kw8asfsv3pbjkzi55skibp94hrji80hxrankgnkrsl7dzq556qm"
   },
   "stable": {
    "version": [
@@ -74376,14 +74377,14 @@
   "repo": "emacs-languagetool/lsp-ltex",
   "unstable": {
    "version": [
-    20250101,
-    852
+    20250131,
+    1652
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "98435127e24719a398c41ebaf14d26928de4632a",
-   "sha256": "0jwn3869dwjw2nyfmhg6dkaz4fslwmb2k2h54gpiwzwv5a1pg03j"
+   "commit": "fc394cf8779e86e2d14c7ed209dafe225be90a6f",
+   "sha256": "1vhd9pm4445nf068g600dlnpnriq0a3ks69r5xj3wdic5l34yfvi"
   },
   "stable": {
    "version": [
@@ -74452,8 +74453,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20250129,
-    2023
+    20250203,
+    2137
    ],
    "deps": [
     "dash",
@@ -74464,8 +74465,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "9a218948a4febea66c2609654a1b89dfd0e2b7d4",
-   "sha256": "0vyphmlld3jrxzqwvwcfxwhr4ni3i0jyiqylznn2m9ivlhnni9mh"
+   "commit": "230608ad65809806481adab40ecf41d3780e7b8d",
+   "sha256": "1196swvh0z3qw1iv7jgpjmwp72nnz6q6hpsy4pjldj5bjxx1lfac"
   },
   "stable": {
    "version": [
@@ -75279,28 +75280,28 @@
   "repo": "emacsorphanage/macrostep",
   "unstable": {
    "version": [
-    20241224,
-    1752
+    20250202,
+    2205
    ],
    "deps": [
     "cl-lib",
     "compat"
    ],
-   "commit": "02967fef0bcf114ab6439fdfb06e4af571d68799",
-   "sha256": "1c4lvipi1bjn56m4m69aq7x7agqzal3x04wwvnmibpgpbjkm8wnn"
+   "commit": "d0928626b4711dcf9f8f90439d23701118724199",
+   "sha256": "08l6sg7cj5hqp7j1y9w53k3m3fmzljb2d4rvjsfq4p63lgaam2qd"
   },
   "stable": {
    "version": [
     0,
     9,
-    4
+    5
    ],
    "deps": [
     "cl-lib",
     "compat"
    ],
-   "commit": "31d4adcca4f08cfd7a45f85e691aaa7a9316b355",
-   "sha256": "0f0rjpjwzpw6hxqbh8ghr7838slf7w22z7szy68bbg3bbnrjjlai"
+   "commit": "8e8487712d150178be7297604d0f47fd036a6d8d",
+   "sha256": "1sdi8kmcvf39p1m6bahnzi3h0djg23lppb2hf1y1snihcf3ibwi9"
   }
  },
  {
@@ -75441,36 +75442,36 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20250131,
-    1314
+    20250208,
+    1839
    ],
    "deps": [
     "compat",
-    "dash",
+    "llama",
     "magit-section",
     "seq",
     "transient",
     "with-editor"
    ],
-   "commit": "c06dd3ff49b9a6ff76f56addd3ff248003a3affd",
-   "sha256": "0ackg09h7wrgzpfgrw5mhk8jcbl5bjsxwgdx477p515h8nn8qba8"
+   "commit": "085baa2ac96df90bdb2a1bedd3598df19919d731",
+   "sha256": "0w6phljp6l4fn7sa17n6jhfq8r0q03lv2xl5pqyrbdg8q373v1d7"
   },
   "stable": {
    "version": [
     4,
-    2,
+    3,
     0
    ],
    "deps": [
     "compat",
-    "dash",
+    "llama",
     "magit-section",
     "seq",
     "transient",
     "with-editor"
    ],
-   "commit": "7dfebba55bf687a25049882c2316166d968048ea",
-   "sha256": "0zmrd6xlrvlr0i1a75xwlknmyx4hvpfxaqjkl61n12gd8598ji1j"
+   "commit": "f52dfada8fa0fa6cd70886819868d84e198773a3",
+   "sha256": "1xz68154qmik4xs3ldl1gv87rb3famgd73k0174xbsr48d40ccyg"
   }
  },
  {
@@ -75568,30 +75569,28 @@
   "repo": "gekoke/magit-file-icons",
   "unstable": {
    "version": [
-    20240627,
-    1228
+    20250204,
+    811
    ],
    "deps": [
     "el-patch",
-    "magit",
     "nerd-icons"
    ],
-   "commit": "861670d448df4fba6fb993941d41953cee230a7b",
-   "sha256": "0zldfmx9vx6fnaadx0q0vmgdsarfs284ffsj0b6qmcgxsbl2z67b"
+   "commit": "85e4bc0184eb34cd2a799c3749889c6f74f80bea",
+   "sha256": "1yjm2xy00vsq2d14w4xcpriiaraav07i389vbx6g8i79bajgln25"
   },
   "stable": {
    "version": [
-    2,
+    3,
     0,
-    0
+    1
    ],
    "deps": [
     "el-patch",
-    "magit",
     "nerd-icons"
    ],
-   "commit": "861670d448df4fba6fb993941d41953cee230a7b",
-   "sha256": "0zldfmx9vx6fnaadx0q0vmgdsarfs284ffsj0b6qmcgxsbl2z67b"
+   "commit": "85e4bc0184eb34cd2a799c3749889c6f74f80bea",
+   "sha256": "1yjm2xy00vsq2d14w4xcpriiaraav07i389vbx6g8i79bajgln25"
   }
  },
  {
@@ -75796,16 +75795,16 @@
   "repo": "douo/magit-gptcommit",
   "unstable": {
    "version": [
-    20241127,
-    131
+    20250209,
+    903
    ],
    "deps": [
     "dash",
     "llm",
     "magit"
    ],
-   "commit": "dfec4f9a13af50b5506f375749f5d822ec7be71d",
-   "sha256": "0kwpi6wrdgvwamllf41k0amczw1d0m8djql9zfflzc2mgr95rfbc"
+   "commit": "2c3af41c40fb9fd849945b43f744bd788d3aa6f5",
+   "sha256": "140gcmdfkasf3rkgkal4a4j3kj1ni7b97y20bj7kja1rslcqrk48"
   }
  },
  {
@@ -76030,30 +76029,30 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20250126,
-    2059
+    20250206,
+    2317
    ],
    "deps": [
     "compat",
-    "dash",
+    "llama",
     "seq"
    ],
-   "commit": "a5962c0b916c1caf211a4f87fb85023068ab50b9",
-   "sha256": "0vyjdamws4505dwna3j60vzmc1v5b3smaykicp7hs9ksllr0j3sb"
+   "commit": "3f2a501ec8c327da166e000c5bd9dd77e139aa65",
+   "sha256": "0wjcmv075zd4z053cq1r80prmyiam9nnxvk487ydr6iy81slr6pm"
   },
   "stable": {
    "version": [
     4,
-    2,
+    3,
     0
    ],
    "deps": [
     "compat",
-    "dash",
+    "llama",
     "seq"
    ],
-   "commit": "7dfebba55bf687a25049882c2316166d968048ea",
-   "sha256": "0zmrd6xlrvlr0i1a75xwlknmyx4hvpfxaqjkl61n12gd8598ji1j"
+   "commit": "f52dfada8fa0fa6cd70886819868d84e198773a3",
+   "sha256": "1xz68154qmik4xs3ldl1gv87rb3famgd73k0174xbsr48d40ccyg"
   }
  },
  {
@@ -76822,14 +76821,14 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20250128,
-    1729
+    20250203,
+    1018
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5282d5755ad1098c1f06113bf9180fd26450b92a",
-   "sha256": "1xr24wsxp7p4r3ycb2jqfsq7vagjwmjr5i13jb9qgwcq9wxmcgp4"
+   "commit": "a527fb03b76a2bce1e360c6e73a095e06922c3f3",
+   "sha256": "0q6n426yplj6iijsfx11lnlaz4l5iddav2dxml1p2zxvc4k2njy5"
   },
   "stable": {
    "version": [
@@ -77309,30 +77308,30 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20241223,
-    1040
+    20250204,
+    1902
    ],
    "deps": [
     "persist",
     "request",
     "tp"
    ],
-   "commit": "e2443f1cd425b31228e87739d1fc5035640bba06",
-   "sha256": "0jc6fyqrc0ygd00vq9ga1d9srawm2c0f1l64xg31dbbmhq2js8li"
+   "commit": "1dfe4368488d2b0539b7626b0c105343ca92322e",
+   "sha256": "0ry329cnbmb43xdh51xjgdx3mghrvyw221884vmyrnhh8fb3wnz9"
   },
   "stable": {
    "version": [
     1,
     1,
-    8
+    9
    ],
    "deps": [
     "persist",
     "request",
     "tp"
    ],
-   "commit": "e2443f1cd425b31228e87739d1fc5035640bba06",
-   "sha256": "0jc6fyqrc0ygd00vq9ga1d9srawm2c0f1l64xg31dbbmhq2js8li"
+   "commit": "1dfe4368488d2b0539b7626b0c105343ca92322e",
+   "sha256": "0ry329cnbmb43xdh51xjgdx3mghrvyw221884vmyrnhh8fb3wnz9"
   }
  },
  {
@@ -78064,11 +78063,11 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20250129,
-    1800
+    20250201,
+    1911
    ],
-   "commit": "33414b9b1cd3207002a5b94d1300f2f4947e8126",
-   "sha256": "0bwimgrxbknl2f1q9vsdb8g35by7lfil0zqwyljcxpz6mb679zml"
+   "commit": "0314cd1bc661c8900bae5ef65d55f67a9ddc7193",
+   "sha256": "0knd02sx26cv76lci2w63fzvmvql30i052y2c15j1c9lhn7nz3pq"
   },
   "stable": {
    "version": [
@@ -78519,11 +78518,14 @@
   "repo": "org2blog/org2blog",
   "unstable": {
    "version": [
-    20250126,
-    517
+    20250207,
+    2147
    ],
-   "commit": "175244a0b7dae8211cf42c17a51c35e9236eda71",
-   "sha256": "1fdx2zhszskkfff4qzcqs2xgqdyhq62hiqdfcc7130fxvqxxqv3k"
+   "deps": [
+    "xml-rpc"
+   ],
+   "commit": "2310990794c80de8c01bba8c8a7ad5b012c0705d",
+   "sha256": "0b9h9wjazqrd0wjjf4fpwxgg9gpfcm8pab83ymmm1m9x7cdq4ps8"
   },
   "stable": {
    "version": [
@@ -78709,11 +78711,11 @@
   "repo": "daut/miasma-theme.el",
   "unstable": {
    "version": [
-    20241225,
-    1559
+    20250202,
+    950
    ],
-   "commit": "251408da3b7243035c773c5c299353ab36bd2ec0",
-   "sha256": "0pb2caf4bj1aynj8mf1cy5syw0v3bf8xjxv78krpa6h9j3zpy7nb"
+   "commit": "56eff6ff70c41ea5a86641770f917ea622dce19f",
+   "sha256": "1iiwr8ly8cn8aw0gmwk9hdcapclkcr1nskdw5ndzqci41lp1hxbz"
   },
   "stable": {
    "version": [
@@ -78953,15 +78955,15 @@
   "repo": "eki3z/mini-echo.el",
   "unstable": {
    "version": [
-    20250123,
-    1917
+    20250209,
+    1407
    ],
    "deps": [
     "dash",
     "hide-mode-line"
    ],
-   "commit": "fe1fe43b3ad616a29288c82d8d7fe189dd2eccff",
-   "sha256": "1fgh93xzf4y3fhi7nby0h1vnay78sc2hv06ai5x3j972qz5b0v5v"
+   "commit": "197260e3e7121d60aa6f6d8f86de9a921fa1230c",
+   "sha256": "0dzj538cfdgpb5ca82nnfgwg7wiyahk81nav7gh4zijqzqiixkhi"
   },
   "stable": {
    "version": [
@@ -79328,15 +79330,15 @@
   "repo": "milanglacier/minuet-ai.el",
   "unstable": {
    "version": [
-    20250128,
-    250
+    20250205,
+    1919
    ],
    "deps": [
     "dash",
     "plz"
    ],
-   "commit": "cbc9e5a2658a0161eaaab3cfd4d8de7c7f04954f",
-   "sha256": "0qvy8k2fqsfk9h05nvigbiii08kcyzx9wcc8zz7s3pzs119f995z"
+   "commit": "034317580d67f5eb3113a0d597c509ccbcc57adc",
+   "sha256": "1hlzkn5qgv9dpis5y6vdi8ncyw3yl227cr5nf5k9y6mpkrxlyycm"
   },
   "stable": {
    "version": [
@@ -80059,11 +80061,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20250127,
-    856
+    20250208,
+    958
    ],
-   "commit": "4b10426687d2b417a93ccffbe8d05b2039aa7d7c",
-   "sha256": "06cmgqfmnjcin209s5jhmw9a4h7d5v84jbfqaxbbrw34bsdhwk4k"
+   "commit": "610ae60123707c4669651b8da3308e9c54b83620",
+   "sha256": "0wv8vyjpnmdqmwhizk35x9zz624zygx77ca659rigybmaczjk3ag"
   },
   "stable": {
    "version": [
@@ -80083,11 +80085,11 @@
   "repo": "kuanyui/moe-theme.el",
   "unstable": {
    "version": [
-    20240716,
-    854
+    20250203,
+    1808
    ],
-   "commit": "4b3642157bfe9a9268310d321cfe67c8c236b5e1",
-   "sha256": "1smhp76aimy192s930d5pxpz4awbp1y0400vdzhqd5ii3q69ssb3"
+   "commit": "19a20cf08c0c72db97b8e1382a0ceba59f5f27c5",
+   "sha256": "0j07sxcb6mrdwl1w2jf117m3asvzlm8ld8bgvw82vx7lzh9aijpv"
   },
   "stable": {
    "version": [
@@ -80714,14 +80716,14 @@
   "repo": "alexispurslane/motion-selection-mode",
   "unstable": {
    "version": [
-    20250122,
-    313
+    20250204,
+    30
    ],
    "deps": [
     "god-mode"
    ],
-   "commit": "0349287a95418276d7868a8840a21eeaf8cb6a13",
-   "sha256": "1ki34nkgglgkn5x9wjil38ik3zqbl19impfbpky8y0azmbq1axry"
+   "commit": "96b8cbf18beb528f32cabdf77808b8db596f30be",
+   "sha256": "06yma18h3wlj2y5rg5kmpbrfyr7lhn7la9l8f6l467iw8smq8wn7"
   }
  },
  {
@@ -81337,11 +81339,11 @@
   "repo": "Alexander-Miller/mu4e-column-faces",
   "unstable": {
    "version": [
-    20240318,
-    2050
+    20250205,
+    2118
    ],
-   "commit": "d0387f277c1572160b3e80471252ff0305409988",
-   "sha256": "0xcbbinhh6r7larg3r3mgid1f2lf49z0hq1hy2ri3wj8zld6iyl3"
+   "commit": "b3586a9bf61f0cddd8a9f4cb214458f13d37955a",
+   "sha256": "0cvfyywygqm61j640j5nfv83dkcc5mg4zk8jrfn7176b3jvw7y4k"
   },
   "stable": {
    "version": [
@@ -83437,8 +83439,8 @@
   "repo": "ewantown/nice-org-html",
   "unstable": {
    "version": [
-    20250118,
-    656
+    20250203,
+    848
    ],
    "deps": [
     "dash",
@@ -83446,8 +83448,8 @@
     "s",
     "uuidgen"
    ],
-   "commit": "43925176313d7a2d7c7d89cbd8bc55a5bc7ad73a",
-   "sha256": "1mih36bjc923x56bnkry2s5j92fxnfwi0miz922iy6qqkd5fp2fr"
+   "commit": "8f35b640cf8335aa40ce9bb6e471e76b79192774",
+   "sha256": "1rsvl74d3amp5nsgdsjpyzrkywbaq1h6zshbs28kxxnc4da85nck"
   }
  },
  {
@@ -84442,11 +84444,11 @@
   "repo": "ashton314/nordic-night",
   "unstable": {
    "version": [
-    20241204,
-    2203
+    20250206,
+    2258
    ],
-   "commit": "bc7264f14461197919b434f7a30a319873404147",
-   "sha256": "13gy1si8jylsf45hkigvgplwi110x2jb3fpxih3jg81ili7909xy"
+   "commit": "7d37878b7e216dc28e4e00f2ecaad413c8712536",
+   "sha256": "1r2083fcxcf9mrvzxvfsm2j5cyidslvbspgj70lxf23wip5w5d7r"
   },
   "stable": {
    "version": [
@@ -88153,14 +88155,14 @@
   "repo": "abo-abo/orca",
   "unstable": {
    "version": [
-    20220828,
-    4
+    20250205,
+    1726
    ],
    "deps": [
     "zoutline"
    ],
-   "commit": "0687f416a5573f63b691d384454f5a793266ed97",
-   "sha256": "00a363vkqvryw5s7pj0kh8pqq5vvbf1pmbzz0b1z1fckwr49sv0f"
+   "commit": "c6105df2ff6cec9f7d109a4348cc16e62bb0feef",
+   "sha256": "1zl5gfdx96frla6r31iw1xwajdns86j9jccch6dhzvp0ikq3b1z9"
   }
  },
  {
@@ -88171,14 +88173,14 @@
   "repo": "oantolin/orderless",
   "unstable": {
    "version": [
-    20250101,
-    922
+    20250201,
+    2341
    ],
    "deps": [
     "compat"
    ],
-   "commit": "411051c3257d60f0492cf88065193bb443b6ca0d",
-   "sha256": "05n5h53z3siz2ks9zb3k2p070mzzi7m2shrdjyxvylyxl1nybl5n"
+   "commit": "c7cb04499d94ee1c17affb29b1cfcd2a45116c97",
+   "sha256": "1g0qf17fmpabmi7ap057fy1rinqvvb0wa7famnakinhxw96l479d"
   },
   "stable": {
    "version": [
@@ -88333,26 +88335,26 @@
   "repo": "rksm/org-ai",
   "unstable": {
    "version": [
-    20241020,
-    644
+    20250131,
+    2236
    ],
    "deps": [
     "websocket"
    ],
-   "commit": "5adfde1bc7db9026747fbfae4c154eeac4ef8e59",
-   "sha256": "1h7cmrvj64zfdxx28a4ajmbibf30ff5a680s5hvlv5lmn13isg12"
+   "commit": "5a906fd4ecc4ff4d8ad561da14346a9d8b1d17db",
+   "sha256": "0agxq903w35ci144jr378ynaxl20hri3a42xl3m8h08a50x5s87j"
   },
   "stable": {
    "version": [
     0,
     5,
-    4
+    5
    ],
    "deps": [
     "websocket"
    ],
-   "commit": "5adfde1bc7db9026747fbfae4c154eeac4ef8e59",
-   "sha256": "1h7cmrvj64zfdxx28a4ajmbibf30ff5a680s5hvlv5lmn13isg12"
+   "commit": "5a906fd4ecc4ff4d8ad561da14346a9d8b1d17db",
+   "sha256": "0agxq903w35ci144jr378ynaxl20hri3a42xl3m8h08a50x5s87j"
   }
  },
  {
@@ -90559,16 +90561,15 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20250125,
-    1539
+    20250204,
+    1618
    ],
    "deps": [
     "nerd-icons",
-    "org",
     "qrencode"
    ],
-   "commit": "8f8bdb65a32cf6fd09b7dddf2f84d96934620cf4",
-   "sha256": "181qcrhs3r21pdzvpha4dab3rzx015y8pw5h6n8ikgwcspz7mvbn"
+   "commit": "1d088d4ea6efd4ccaf6b1efaaee2bb85dd73f98f",
+   "sha256": "1l1gw3987fd2xri1byvj1jx26gksc9a5adjr71c5zkva0gl2zhlq"
   },
   "stable": {
    "version": [
@@ -91058,30 +91059,30 @@
   "repo": "meedstrom/org-node",
   "unstable": {
    "version": [
-    20250131,
-    957
+    20250203,
+    1402
    ],
    "deps": [
     "compat",
     "el-job",
     "llama"
    ],
-   "commit": "884a5e2136591e41d20ee16b4f0aea7b6918adb9",
-   "sha256": "1vkprf35nvaqy8h7msi821j7jlbn4a8fgk690ib8czy2kbpp6pir"
+   "commit": "0f58a8e584e036a97aaa023813c273b9fc83f41e",
+   "sha256": "0h2kmpki4c8c87lm3wzpl23adilfrrg9vbcv2yf4s034r4bvd949"
   },
   "stable": {
    "version": [
     1,
     9,
-    34
+    35
    ],
    "deps": [
     "compat",
     "el-job",
     "llama"
    ],
-   "commit": "884a5e2136591e41d20ee16b4f0aea7b6918adb9",
-   "sha256": "1vkprf35nvaqy8h7msi821j7jlbn4a8fgk690ib8czy2kbpp6pir"
+   "commit": "0f58a8e584e036a97aaa023813c273b9fc83f41e",
+   "sha256": "0h2kmpki4c8c87lm3wzpl23adilfrrg9vbcv2yf4s034r4bvd949"
   }
  },
  {
@@ -93735,8 +93736,8 @@
   "repo": "org2blog/org2blog",
   "unstable": {
    "version": [
-    20250126,
-    517
+    20250204,
+    1933
    ],
    "deps": [
     "htmlize",
@@ -93745,8 +93746,8 @@
     "writegood-mode",
     "xml-rpc"
    ],
-   "commit": "175244a0b7dae8211cf42c17a51c35e9236eda71",
-   "sha256": "1fdx2zhszskkfff4qzcqs2xgqdyhq62hiqdfcc7130fxvqxxqv3k"
+   "commit": "f0b4d73e0aa531f508d979ba2365880f064700f9",
+   "sha256": "136i9xrnx0xr6bpa51yjhrr28r9zmi2q22442w9cc1xahwd8b7ia"
   },
   "stable": {
    "version": [
@@ -97034,19 +97035,19 @@
   "repo": "joostkremers/parsebib",
   "unstable": {
    "version": [
-    20250116,
-    1521
+    20250208,
+    2251
    ],
-   "commit": "6843ecc22073484e0e48dbd63735b9b4ba103539",
-   "sha256": "0f3kssvyxjw75g3d5039zznbx3lr7hrcc8ma0gwd2fj0y8a63bjz"
+   "commit": "a25621930e67e267133b08698a72fa80a42edfc8",
+   "sha256": "0gh8bv6q9041q0b9spw7glj3lfvkj8yl743b4xc1y5mjj8alb466"
   },
   "stable": {
    "version": [
     6,
-    4
+    6
    ],
-   "commit": "f0e57a3606d615a54a05d82edb94058a0a6d92a9",
-   "sha256": "1mx47gkn3l7hvknksfcl9r36hhm2hlskibvbkxd31sgzhzgjaxdr"
+   "commit": "a25621930e67e267133b08698a72fa80a42edfc8",
+   "sha256": "0gh8bv6q9041q0b9spw7glj3lfvkj8yl743b4xc1y5mjj8alb466"
   }
  },
  {
@@ -98546,14 +98547,14 @@
   "repo": "emarsden/pg-el",
   "unstable": {
    "version": [
-    20250125,
-    1305
+    20250208,
+    1320
    ],
    "deps": [
     "peg"
    ],
-   "commit": "a945e203f4f2ca734ddebeaf96b0382c8770a383",
-   "sha256": "1fi6w24jhqdj114y75ncl42202d65sg3n97b5az61l74kgbx55fj"
+   "commit": "1f3cd5f9ee473c367040a2523dde0dfa852725c9",
+   "sha256": "1dq8h9b8n6s11nsdav2hlnwcppswy2ccfz18dhp2lvkd48dw469f"
   },
   "stable": {
    "version": [
@@ -98779,10 +98780,10 @@
  },
  {
   "ename": "phoenix-dark-mono-theme",
-  "commit": "87e3b036fbcc96b047bbb141345a7b51f19d6951",
-  "sha256": "15in299j170n0wxmkg3cx1zzx1n7r1ifraqqzfqhcnk8i8lmc939",
-  "fetcher": "github",
-  "repo": "j0ni/phoenix-dark-mono",
+  "commit": "c5357c53a42f30b9c9c9872c27c141c5d6d91a8d",
+  "sha256": "1ixvsjdbmk6f63zdlgjdrw2z7mjvbf96cyw62c3wqlzsa6x78d1w",
+  "fetcher": "sourcehut",
+  "repo": "mhcat/phoenix-dark-mono",
   "unstable": {
    "version": [
     20170729,
@@ -98794,10 +98795,10 @@
  },
  {
   "ename": "phoenix-dark-pink-theme",
-  "commit": "87e3b036fbcc96b047bbb141345a7b51f19d6951",
-  "sha256": "0bz6iw73d85bi12qqx6fdw3paqknrxvn0asbwjmgdcrlqrfczjlr",
-  "fetcher": "github",
-  "repo": "j0ni/phoenix-dark-pink",
+  "commit": "d98b48afa4ee2a5afbc22a226d3673d6d9641f12",
+  "sha256": "1i1p9h0ny0v1m90biiwy09qm41y35zzmv3f11j045c9qnc24bskx",
+  "fetcher": "sourcehut",
+  "repo": "mhcat/emacs-phoenix-dark-pink-theme",
   "unstable": {
    "version": [
     20190821,
@@ -99194,6 +99195,30 @@
    "sha256": "0a6jnnl74z1nr1w4qkllil4vv5k669vkjl5z6zc42b4sb5qrksw7"
   }
  },
+ {
+  "ename": "pif",
+  "commit": "20aa5104c58dd78185ce1d9efb089ff67a8ce0d6",
+  "sha256": "186dv6bdrrj7sjdnp9bp0zfcq83w86x9y983klc8zqhmy9ssry31",
+  "fetcher": "github",
+  "repo": "oliverepper/pif",
+  "unstable": {
+   "version": [
+    20250207,
+    1624
+   ],
+   "commit": "c993c1446ff3460a2f599b84ac81e9f00c4c7333",
+   "sha256": "02ywbxfg7s1hsiwi2zqvhlqd8wfhfzasb3n6gsj0rl5ix8c7gsmw"
+  },
+  "stable": {
+   "version": [
+    0,
+    0,
+    6
+   ],
+   "commit": "c993c1446ff3460a2f599b84ac81e9f00c4c7333",
+   "sha256": "02ywbxfg7s1hsiwi2zqvhlqd8wfhfzasb3n6gsj0rl5ix8c7gsmw"
+  }
+ },
  {
   "ename": "pig-mode",
   "commit": "a0d7c07d28e2f229b281201a781ebaceed6465ed",
@@ -100886,16 +100911,16 @@
   "repo": "SqrtMinusOne/pomm.el",
   "unstable": {
    "version": [
-    20240709,
-    2156
+    20250202,
+    1202
    ],
    "deps": [
     "alert",
     "seq",
     "transient"
    ],
-   "commit": "ba0b30888614a8dc932bd0ab198e08f78950c0e1",
-   "sha256": "1zd351gx3k31vmrs4g4q8fcqdwxp8zlqch40z4vhqy80alzlg88g"
+   "commit": "ee7b60c65e3d15e0fcf2169ff3ba4b43ebaa65d6",
+   "sha256": "1q8rak8gbmwbnm3r4cvd92bkdbwp5x28jk8vyw1sgpif71wizm01"
   },
   "stable": {
    "version": [
@@ -101024,28 +101049,28 @@
   "repo": "aki2o/emacs-pophint",
   "unstable": {
    "version": [
-    20240107,
-    1043
+    20250202,
+    713
    ],
    "deps": [
     "log4e",
     "yaxception"
    ],
-   "commit": "92854bb12c275980c89c9f6f33eaa36b633db6d7",
-   "sha256": "110lgic3r04q1xlw35vgmdi1ncafm8cp0a3zl5v9z3r5hmxghjv4"
+   "commit": "c37195caec62a56af77432a8bd92ac720689b5fe",
+   "sha256": "1gj3hhd6vdlzk9y60491w9y083273ajnv93n056h4f2iv9d2g10q"
   },
   "stable": {
    "version": [
     1,
-    4,
+    5,
     0
    ],
    "deps": [
     "log4e",
     "yaxception"
    ],
-   "commit": "92854bb12c275980c89c9f6f33eaa36b633db6d7",
-   "sha256": "110lgic3r04q1xlw35vgmdi1ncafm8cp0a3zl5v9z3r5hmxghjv4"
+   "commit": "c37195caec62a56af77432a8bd92ac720689b5fe",
+   "sha256": "1gj3hhd6vdlzk9y60491w9y083273ajnv93n056h4f2iv9d2g10q"
   }
  },
  {
@@ -101259,19 +101284,19 @@
   "repo": "OpenSauce04/portage-modes",
   "unstable": {
    "version": [
-    20250112,
-    1959
+    20250207,
+    1057
    ],
-   "commit": "05863001fb528ed737c3ba6b7872dbfe1646debd",
-   "sha256": "04l2kx21d6gsgpq5xf6jk3p5j51ci2lr8p77dzhgpagvpbp6lvgw"
+   "commit": "10ac263d717ec771e79fdfc1309ea822ec4ba501",
+   "sha256": "04qmdm8zdnnpq5qk0l3gn6465q1i0lhlxjrrdax2jpkf7hy9xr4m"
   },
   "stable": {
    "version": [
     0,
-    4
+    5
    ],
-   "commit": "05863001fb528ed737c3ba6b7872dbfe1646debd",
-   "sha256": "04l2kx21d6gsgpq5xf6jk3p5j51ci2lr8p77dzhgpagvpbp6lvgw"
+   "commit": "10ac263d717ec771e79fdfc1309ea822ec4ba501",
+   "sha256": "04qmdm8zdnnpq5qk0l3gn6465q1i0lhlxjrrdax2jpkf7hy9xr4m"
   }
  },
  {
@@ -101637,6 +101662,21 @@
    ],
    "commit": "9fa4ef4d1922cbd6dd37b631ea05aed0ef358178",
    "sha256": "1cm92263jqvq2lg378xqi8ikbqw98lxjpsl29sja2xg2wf6p7gml"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "ghub",
+    "magit",
+    "magit-section",
+    "markdown-mode"
+   ],
+   "commit": "9fa4ef4d1922cbd6dd37b631ea05aed0ef358178",
+   "sha256": "1cm92263jqvq2lg378xqi8ikbqw98lxjpsl29sja2xg2wf6p7gml"
   }
  },
  {
@@ -102595,11 +102635,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20250131,
-    1015
+    20250209,
+    605
    ],
-   "commit": "00ec14cadabfceea59f8124fa540058059bc3562",
-   "sha256": "005dlkk0y2q7gaf8bhqvh30m975k3wnfrln6syd3xx8q03x4rdjw"
+   "commit": "cdb22f6b588c8ffa508f6fda586ee1253c73490b",
+   "sha256": "0h38f64c2dfayjakwlj8xf86jnybclb8d9xj4v72fprssfp8vm55"
   },
   "stable": {
    "version": [
@@ -103790,11 +103830,11 @@
   "repo": "purescript-emacs/purescript-mode",
   "unstable": {
    "version": [
-    20241210,
-    1117
+    20250204,
+    1410
    ],
-   "commit": "07e4d6ecfe677d595ed3759c912c0b262d886b98",
-   "sha256": "12g1mrfs6b07n0w3w41w32p5n7j4h5k5g69nymh5zyxjn207nif0"
+   "commit": "e0de552627487e4c6613318e42d4402563362d28",
+   "sha256": "0afrcaxrj2ih822s41l6cbdzn3acfmm0ajc2j1c82cmbwbh8xga3"
   }
  },
  {
@@ -104805,11 +104845,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20240911,
-    1346
+    20250206,
+    947
    ],
-   "commit": "16affa2f0f1a3b918547d665235a24bd57d4b9b2",
-   "sha256": "19w9w7pzmsq01gzbkdcv0shdh2b44ka5ql564d23hq1ly5wk3rkd"
+   "commit": "4162b0dc8359a50ea322a4a3874150d9b16a7cb5",
+   "sha256": "1qd0lzr4iq8gnaq1ssi632bw7cfhsdp5i2br3kcgxdykd5wxqkf7"
   },
   "stable": {
    "version": [
@@ -104913,16 +104953,16 @@
   "repo": "wavexx/python-x.el",
   "unstable": {
    "version": [
-    20241230,
-    943
+    20250207,
+    2008
    ],
    "deps": [
     "cl-lib",
     "folding",
     "python"
    ],
-   "commit": "122cc32c1e4c312b0c793788aca03eb20cdebc91",
-   "sha256": "01y9ac0c2qf0x6a8qwdxbsz7a8vfkjg7pmigbj5xgh06icfisi3z"
+   "commit": "6d98ab5fb46e93aece4320b509878fd078e2ba88",
+   "sha256": "0s3gq3mp6ig65qg0i49i6ynkgwpf6gdy14c246sr6zski69n59qd"
   },
   "stable": {
    "version": [
@@ -105588,11 +105628,11 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20250125,
-    2036
+    20250205,
+    2128
    ],
-   "commit": "a3bcfd2e25bb0e79a5d33b113e12a4375d99de76",
-   "sha256": "12vkhgwbwcqwb8gkahv4mdapr4qn0y15zqcik1krcf1pqf03vdrh"
+   "commit": "d9e66c7571722101a87a86ef611056c47b791ad4",
+   "sha256": "1basymv6r8aaq858s9ffniy0zi03hlzy4j6ffipilns2hf1ylgsp"
   }
  },
  {
@@ -106328,11 +106368,11 @@
   "repo": "xenodium/ready-player",
   "unstable": {
    "version": [
-    20250130,
-    742
+    20250204,
+    2355
    ],
-   "commit": "bb0752ebb760116d1205c4b7b71d4fc4e699c252",
-   "sha256": "1v2m5mrn7drp3dvipmiswy2s4jfqdc7cpa06hklp0vj5f5ljd08y"
+   "commit": "25355ab197e8a7c63196bf672719276093adc132",
+   "sha256": "199v2yry0jhjijzkhxcfg1h5wy24mvqq8wb1nlxmd1rs3z4563m2"
   },
   "stable": {
    "version": [
@@ -109934,8 +109974,8 @@
   "repo": "emacs-rustic/rustic",
   "unstable": {
    "version": [
-    20250130,
-    1903
+    20250202,
+    336
    ],
    "deps": [
     "dash",
@@ -109949,8 +109989,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "4404bdbf77a82f4d201d9bc4cb80d2a6c4a280b5",
-   "sha256": "0v3k6plxns1zpb21k4a0af4hg3v3x5y1fl6apz0lrlzw24pk852d"
+   "commit": "31ecd5582cd8f54c736a3ee5f0b0ec1f6d128dcf",
+   "sha256": "1mw7i98fkg3mqjp5g4sik1fhpmazz9igfyq5si7b86wdranvavds"
   },
   "stable": {
    "version": [
@@ -110428,20 +110468,20 @@
   "repo": "nicolaisingh/saveplace-pdf-view",
   "unstable": {
    "version": [
-    20240816,
-    1351
+    20250207,
+    1811
    ],
-   "commit": "70e9ec40565021f4b5d51e4523f4c716183a8eef",
-   "sha256": "000xhr0f2hbdykycm7d5l1nc9knhh65dfnm307y39k236nwy4msc"
+   "commit": "79e76562bc5ef94c12837035fe504f07be8a8f25",
+   "sha256": "15799sqw8h2iasnlkcwnjdjmj9ssa9a9pvpyr6fqj0dw4g7056m5"
   },
   "stable": {
    "version": [
     1,
     0,
-    7
+    8
    ],
-   "commit": "70e9ec40565021f4b5d51e4523f4c716183a8eef",
-   "sha256": "000xhr0f2hbdykycm7d5l1nc9knhh65dfnm307y39k236nwy4msc"
+   "commit": "79e76562bc5ef94c12837035fe504f07be8a8f25",
+   "sha256": "15799sqw8h2iasnlkcwnjdjmj9ssa9a9pvpyr6fqj0dw4g7056m5"
   }
  },
  {
@@ -112901,15 +112941,15 @@
   "repo": "chenyanming/shrface",
   "unstable": {
    "version": [
-    20250131,
-    950
+    20250201,
+    903
    ],
    "deps": [
     "language-detection",
     "org"
    ],
-   "commit": "899c7a074859b1e847bebde42f4edf68d7092958",
-   "sha256": "1l2v33z5d1fb51qb5mv0mx347x5q1ssbwr5dryhvsq8ln1lq06m4"
+   "commit": "e13af9a9f165b2a68277cdb8e868f9f5070cd608",
+   "sha256": "18wxw9rzajynvlqz0wa9f473drzv3nflh326z824vlsh8xjjwzg6"
   },
   "stable": {
    "version": [
@@ -113180,14 +113220,14 @@
   "repo": "emacs-sideline/sideline",
   "unstable": {
    "version": [
-    20250101,
-    856
+    20250131,
+    2055
    ],
    "deps": [
     "ht"
    ],
-   "commit": "709095ca022dd4ea4ceeb6ab18ce9b9dbda0d6a5",
-   "sha256": "01ccmmnizi2wakkb92zp922idcfsmmcspac1shf7lxjqfbbrpr0n"
+   "commit": "06565011f7f91fb819567f0a7b9974ba2c256199",
+   "sha256": "0a8z3pzapdrm248rrczbl35ggpl517fg9y6f5x7g8g6xdr918abs"
   },
   "stable": {
    "version": [
@@ -113242,29 +113282,30 @@
   "repo": "emacs-sideline/sideline-flycheck",
   "unstable": {
    "version": [
-    20250101,
-    857
+    20250201,
+    1746
    ],
    "deps": [
     "flycheck",
     "ht",
     "sideline"
    ],
-   "commit": "bce7bbc90edc3cdeb3144a8fb8d59f5529e3391b",
-   "sha256": "0mfznzv254rdam67vsdq7nbhiq97cilccbgh14ckq5f2v10sfpil"
+   "commit": "886b0d923aeaac5e6e4cd4ab42ee6a6a18553907",
+   "sha256": "1x23any4bdgwfwd10d68cjb8ymka5z8q7wfp3mmmg7461718vrz2"
   },
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
    "deps": [
     "flycheck",
+    "ht",
     "sideline"
    ],
-   "commit": "91d7f2d43cc8abbf96bcae389553b6d722c8bad9",
-   "sha256": "1lrjrp47h2crj7df4npvwpmd53amz37z37byp13nczxcq1yzw806"
+   "commit": "886b0d923aeaac5e6e4cd4ab42ee6a6a18553907",
+   "sha256": "1x23any4bdgwfwd10d68cjb8ymka5z8q7wfp3mmmg7461718vrz2"
   }
  },
  {
@@ -113275,26 +113316,26 @@
   "repo": "emacs-sideline/sideline-flymake",
   "unstable": {
    "version": [
-    20250101,
-    857
+    20250201,
+    1749
    ],
    "deps": [
     "sideline"
    ],
-   "commit": "c3099660040fb360f4c02a74e50612aefdfe7999",
-   "sha256": "07882x0mxc95liqql873yil4s3cmv6hvf8aswxj3qq0kz0l9bv76"
+   "commit": "87459e2b083674520d7fc4ee36b6b04c990b2e4f",
+   "sha256": "0cncgf404ckcilhgzyr79wsr0bgkhklcdcd0scbnmfrn72dyzq9p"
   },
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
    "deps": [
     "sideline"
    ],
-   "commit": "97d6922b3101eb97fdca4c5516d3dc4c4ccd75a5",
-   "sha256": "11cy2yxdsjxa5np6hh6vk9rc8mfghsly1j7q28l8zz4990w2g27a"
+   "commit": "87459e2b083674520d7fc4ee36b6b04c990b2e4f",
+   "sha256": "0cncgf404ckcilhgzyr79wsr0bgkhklcdcd0scbnmfrn72dyzq9p"
   }
  },
  {
@@ -113774,11 +113815,11 @@
   "repo": "laishulu/emacs-smart-input-source",
   "unstable": {
    "version": [
-    20250120,
-    852
+    20250207,
+    1321
    ],
-   "commit": "16cde9e5c0a262933ff22e1e56d872b2cb64fa06",
-   "sha256": "1i3zqx730q442q1r6v74q1s8jpqaafllln5xba4961cpcn3nxqvx"
+   "commit": "e09728891a99a078470cc29a30a6e32f814682fe",
+   "sha256": "02r8z2dng0ian1qig5c1g5xwfa4azpkja9r5lwi4qyd9mkw5cjzy"
   }
  },
  {
@@ -114042,8 +114083,8 @@
   "repo": "emacs-slack/emacs-slack",
   "unstable": {
    "version": [
-    20250130,
-    1303
+    20250208,
+    1653
    ],
    "deps": [
     "alert",
@@ -114055,8 +114096,8 @@
     "ts",
     "websocket"
    ],
-   "commit": "292a40a194bf6580d41f2cfd200911d5793817d7",
-   "sha256": "1r32blfa18n8xmn88pc7vjv955dq63l3n9n1l24kf49whdykkw2r"
+   "commit": "d81c18a90cec42bea58c74e902cfad27900f8de6",
+   "sha256": "0qmviqv67qzfl7w8sdl3l0ds6g7fhz58vx41d2mjm6ny0qd6ksq5"
   }
  },
  {
@@ -114114,14 +114155,14 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20250126,
-    2243
+    20250203,
+    1829
    ],
    "deps": [
     "macrostep"
    ],
-   "commit": "5006caa5b44665b53431ece0baa298f2ffc521eb",
-   "sha256": "12wxaa0r8jly16ng0r76qbla3slpsw3lavv85ad48jwzwsf65ws0"
+   "commit": "95b722de9f59b2af2d2b42d38669d43230e7af69",
+   "sha256": "17lhgjygpjrlpch7shimp7yami8vb18y1zsmhg66s7gimabgxqhm"
   },
   "stable": {
    "version": [
@@ -114381,11 +114422,11 @@
   "repo": "joaotavora/sly",
   "unstable": {
    "version": [
-    20240809,
-    2119
+    20250203,
+    2040
    ],
-   "commit": "742355f7554ab6c46e5c1c9bdb89068f55359eaa",
-   "sha256": "1mxkcgh7g76mqn148zm2mhsh09whwh89wldlyfhq0d9h96zch451"
+   "commit": "c48defcf58596e035d473f3a125fdd1485593146",
+   "sha256": "0nzbsby7nliq6lfm3pqbqjrd3z51k71dck9alq3kr9mvirp2vw8q"
   },
   "stable": {
    "version": [
@@ -115408,14 +115449,14 @@
   "repo": "kyleam/snakemake-mode",
   "unstable": {
    "version": [
-    20231210,
-    2008
+    20250204,
+    207
    ],
    "deps": [
     "transient"
    ],
-   "commit": "5c47042e088d69375b6407a7eded166403d6fd81",
-   "sha256": "0spgvnsl8kpqq49flnwih3cnmdbmj45sc6czygiai4gwl6drambb"
+   "commit": "e4751a951a53c4d4610b2eb17469a21177cab6bc",
+   "sha256": "0b19bfk2d29v6ckh0sxyrrl8mzqqpmnxbs9rp58rf7ipk4rp6xwl"
   },
   "stable": {
    "version": [
@@ -115528,15 +115569,15 @@
   "repo": "SpringHan/sniem",
   "unstable": {
    "version": [
-    20250124,
-    733
+    20250204,
+    1138
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "24c5279b4dc031755fb4ad7d64dbebd476d65750",
-   "sha256": "1442hv3qvfp11hs14mhpg0xkiay9x3yqrz795g61f9lv7wpm4gna"
+   "commit": "89161d8b3c19ffba8b52411de36f28aec1e401f2",
+   "sha256": "1ip0n50ja1gky3rdqc0y7fgm9f8ihakc48y8rqbhcq439m278jpv"
   }
  },
  {
@@ -115772,11 +115813,11 @@
   "repo": "bbatsov/solarized-emacs",
   "unstable": {
    "version": [
-    20240725,
-    1617
+    20250209,
+    905
    ],
-   "commit": "80ee6b99b022b20c27ffb44fb146f5878c9b5776",
-   "sha256": "0cb12zwndvlilhfnhq0yh0ygp86xhb04fgb807a1rwf3mgzrw57n"
+   "commit": "ac09b782f26936d72f0cf1bbe1ff8d589ca49b04",
+   "sha256": "0l8pzld3pwx5p74sc7amxfii0q7wh1pgnjzljy2ls43wxd2phrd2"
   },
   "stable": {
    "version": [
@@ -115972,20 +116013,20 @@
   "repo": "djgoku/sops",
   "unstable": {
    "version": [
-    20240907,
-    1739
+    20250206,
+    1651
    ],
-   "commit": "46548b854b35983b2e9e5eb4276634dfc41abfa0",
-   "sha256": "0h2x5ngbf7pi82l5p0h6fm8jc98r3mx37rd7pj52qjyzq0x6nsqs"
+   "commit": "afeb1232b89335d77a3f4b6639ebe8a2b70fae3f",
+   "sha256": "1n49p86sfvhaig7mp17zm9mrsp14mmvgvprp1n16r6kgfx52wxzq"
   },
   "stable": {
    "version": [
     0,
     1,
-    5
+    7
    ],
-   "commit": "46548b854b35983b2e9e5eb4276634dfc41abfa0",
-   "sha256": "0h2x5ngbf7pi82l5p0h6fm8jc98r3mx37rd7pj52qjyzq0x6nsqs"
+   "commit": "afeb1232b89335d77a3f4b6639ebe8a2b70fae3f",
+   "sha256": "1n49p86sfvhaig7mp17zm9mrsp14mmvgvprp1n16r6kgfx52wxzq"
   }
  },
  {
@@ -117336,11 +117377,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20250127,
-    2243
+    20250208,
+    2126
    ],
-   "commit": "f81391ab05ae1d4ea34ef1244b36f4961d3cfe83",
-   "sha256": "1yv0gc5bh11cn8pm6yxvq1np3zrn5jarhamyg0ny8vay5wdcnjnc"
+   "commit": "53196f48d35ea745a14573ab5ee4f3725728ebdc",
+   "sha256": "1ibbv82513za7vd6cm1cynxank78yq423rygrdbycfj8c5h03q4r"
   },
   "stable": {
    "version": [
@@ -117613,8 +117654,8 @@
   "repo": "daanturo/starhugger.el",
   "unstable": {
    "version": [
-    20241223,
-    1047
+    20250204,
+    1630
    ],
    "deps": [
     "compat",
@@ -117623,13 +117664,13 @@
     "s",
     "spinner"
    ],
-   "commit": "92ecc8e99a9bfaa19bf1a7581eb1d44d565c10a5",
-   "sha256": "1b8ms769030cnhblva31bgb4rp0h6zirmwgfgx0rh8xxzp2y0p1d"
+   "commit": "46f32d4444d4cf6a8937e89538371c97eb0a65dd",
+   "sha256": "19v8gaj1msnn94kmxrrapsb1ldrwjqf7hkw9wm25mv6f9h0lxjs8"
   },
   "stable": {
    "version": [
     0,
-    5,
+    6,
     0
    ],
    "deps": [
@@ -117639,8 +117680,8 @@
     "s",
     "spinner"
    ],
-   "commit": "22eceb806947edc1ad35e10fb99bdfc65fe26ca3",
-   "sha256": "1c0xc5sbpgp4nfs4rr1zrzqpxd4jl3cjjpkp43zifahal3gm0am7"
+   "commit": "46f32d4444d4cf6a8937e89538371c97eb0a65dd",
+   "sha256": "19v8gaj1msnn94kmxrrapsb1ldrwjqf7hkw9wm25mv6f9h0lxjs8"
   }
  },
  {
@@ -117895,6 +117936,24 @@
    "sha256": "16dxjsr5nj20blww4xpd4jzgjprzzh1nwvb810ggdmp9paf4iy0g"
   }
  },
+ {
+  "ename": "stillness-mode",
+  "commit": "2527dc2b23239afe460cbad78664729117506eab",
+  "sha256": "1pfsh47wprh0dphwr68n6ywcirs52ss217j3qlp9nfdl0m7z0ini",
+  "fetcher": "github",
+  "repo": "neeasade/stillness-mode.el",
+  "unstable": {
+   "version": [
+    20250126,
+    2133
+   ],
+   "deps": [
+    "dash"
+   ],
+   "commit": "b7bdde04529126a0b4fba263efd7b4786fd24682",
+   "sha256": "0m8yslpvpgzaqj85wawqwzmvnsgdzwi1m9y6i1yndcka52pvk7kx"
+  }
+ },
  {
   "ename": "stimmung-themes",
   "commit": "ded562018552f74bcf1a346858c0a93089a4359e",
@@ -117937,15 +117996,15 @@
   "repo": "beacoder/stock-tracker",
   "unstable": {
    "version": [
-    20250128,
-    1643
+    20250206,
+    814
    ],
    "deps": [
     "async",
     "dash"
    ],
-   "commit": "94b97ee1c1dad0e7048c980e214e4f52b89bb591",
-   "sha256": "0j7zhz22hfpfpwynr21fgk1wcndldi0kb109mh1zwm3fhavykc95"
+   "commit": "51963a654a1199ec23f0938c247b1411fee85c6f",
+   "sha256": "12aipdqhx2pfgas0c3m4i1z0p45vrrld4c6ahnx9qgp4nig9b2bh"
   },
   "stable": {
    "version": [
@@ -120040,25 +120099,25 @@
   "repo": "lucius-martius/tab-line-nerd-icons",
   "unstable": {
    "version": [
-    20241125,
-    1048
+    20250208,
+    1059
    ],
    "deps": [
     "nerd-icons"
    ],
-   "commit": "7a49880f3ae39a8709d6887b26ec84ba2b92360c",
-   "sha256": "0iwxiixdhc5j4gx6mqplav4jcik1kvc0dnai84vdxiii7222zfq7"
+   "commit": "902a7bef60c64b58da9c6af028a0cb89f70b7684",
+   "sha256": "1pc6i9hyy1pnzf873fqvdr0akcalni1ms5ddwdnwag3d0d5ay2lq"
   },
   "stable": {
    "version": [
     0,
-    1
+    2
    ],
    "deps": [
     "nerd-icons"
    ],
-   "commit": "7a49880f3ae39a8709d6887b26ec84ba2b92360c",
-   "sha256": "0iwxiixdhc5j4gx6mqplav4jcik1kvc0dnai84vdxiii7222zfq7"
+   "commit": "902a7bef60c64b58da9c6af028a0cb89f70b7684",
+   "sha256": "1pc6i9hyy1pnzf873fqvdr0akcalni1ms5ddwdnwag3d0d5ay2lq"
   }
  },
  {
@@ -120621,15 +120680,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20250124,
-    1508
+    20250203,
+    1232
    ],
    "deps": [
     "transient",
     "visual-fill-column"
    ],
-   "commit": "d724ded7b83b52af1b9ab1ea34ca208c5e71b7bd",
-   "sha256": "1q325gf99v82qhz0gp3dvsdcn4vj8bn8crnxmmhlz4339k1pllag"
+   "commit": "85ad1717de4a47ebeb293e836e5a89e901b55dbd",
+   "sha256": "099a9269fb9p4hj9v8lqgij9cnc2zr0ayzxws4bh3w82qz5hvi22"
   },
   "stable": {
    "version": [
@@ -121490,15 +121549,15 @@
   "repo": "johannes-mueller/test-cockpit.el",
   "unstable": {
    "version": [
-    20240604,
-    1943
+    20250208,
+    2126
    ],
    "deps": [
     "projectile",
     "toml"
    ],
-   "commit": "068d3a393cebdc871236b8d1e45e06f997e2b0d0",
-   "sha256": "1dhnvymy00f2h039v1cp4fq8fxhybswwsx4qnpvdjilf1lbcvxiw"
+   "commit": "56e52623ed302d307a2aa6b0ee9e828297cb20e6",
+   "sha256": "0wbnf4bh739za194709m51f98l5cwn1352021q6f3nv6km5y0if9"
   }
  },
  {
@@ -121962,21 +122021,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20250127,
-    754
+    20250130,
+    2231
    ],
-   "commit": "889b195802c131ddd0bd2f36f83e10f86978997d",
-   "sha256": "0gzsglrbng6s9is6rfj3h4ykn64sa91g1m81pffp953hcjkch8qy"
+   "commit": "0b1692802fd3a95daad427b3aced684837fdb3bd",
+   "sha256": "1s7p8iqgn05j4xh67pdbajf57sb37g2fvj6n9xsqs3h5hlfh2zfp"
   },
   "stable": {
    "version": [
     2025,
-    1,
-    27,
+    2,
+    3,
     0
    ],
-   "commit": "889b195802c131ddd0bd2f36f83e10f86978997d",
-   "sha256": "0gzsglrbng6s9is6rfj3h4ykn64sa91g1m81pffp953hcjkch8qy"
+   "commit": "0b1692802fd3a95daad427b3aced684837fdb3bd",
+   "sha256": "1s7p8iqgn05j4xh67pdbajf57sb37g2fvj6n9xsqs3h5hlfh2zfp"
   }
  },
  {
@@ -123242,25 +123301,25 @@
   "repo": "martianh/tp.el",
   "unstable": {
    "version": [
-    20250103,
-    1428
+    20250206,
+    812
    ],
    "deps": [
     "transient"
    ],
-   "commit": "32f4e7492aa041afff8190d06edbf0343c4bf6a7",
-   "sha256": "1q8pw5lxjl1ahr24dy7shvn03fck8wsdkffgra7xwqsa5vsl1lib"
+   "commit": "cce2dfe0ec2b5c070cb13a7bdf95695eeb6e3caf",
+   "sha256": "1hv0j4dzwamhm2gp5123j415mq13347v5lsbxlrksha5nw9h7kds"
   },
   "stable": {
    "version": [
     0,
-    6
+    7
    ],
    "deps": [
     "transient"
    ],
-   "commit": "df6490d86f24fff22f5ea4f7d887fc60caed1163",
-   "sha256": "14vdn5syv7jghxvqlih9gvh82755r5gd8yxskq8bv6wkm4b0y0cs"
+   "commit": "cce2dfe0ec2b5c070cb13a7bdf95695eeb6e3caf",
+   "sha256": "1hv0j4dzwamhm2gp5123j415mq13347v5lsbxlrksha5nw9h7kds"
   }
  },
  {
@@ -123447,11 +123506,11 @@
   "repo": "fosskers/transducers.el",
   "unstable": {
    "version": [
-    20250113,
-    1054
+    20250205,
+    1149
    ],
-   "commit": "18f61af19d9187bebe4d4cbd95ed855618a81668",
-   "sha256": "00kb7fq1ljms0mwr1m0kq9dy7f6hah5g7x57f93fnhaf769bsc2j"
+   "commit": "7019f7e4d26afbb601f660ed959eb88257f23f6d",
+   "sha256": "13pz16w06rnjj939x2my0pvqqjcprywg35hcbnj1ggzry7q5673s"
   },
   "stable": {
    "version": [
@@ -123508,28 +123567,28 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20250131,
-    1332
+    20250205,
+    2244
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "f6c249c7f68deec44ed63d18e35aa112b0b294be",
-   "sha256": "1fcaa503sxn97q3mh4mwpakz36yab5gskm89fj5fgx3wwfbkb2q7"
+   "commit": "32a7e256aab281bada5db8569e0871c8c3ad2115",
+   "sha256": "01704zjh94km5nhc60kcgy22hwb1g74llb5kdqjwsz7q1nrad8h7"
   },
   "stable": {
    "version": [
     0,
     8,
-    3
+    4
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "000ff15942878aa1108abaa020da86ada675fea9",
-   "sha256": "137h1m67dyrnb9l3lm90xfwsl56ih8rc0vahw38fm6ny87sl64sd"
+   "commit": "e5cb1fd7e8d35e264313436f47972acae0819764",
+   "sha256": "01g6r5pmprkg75n23zr27nml7dg0ncsrwgbpfnjf0snhjwb4cbhx"
   }
  },
  {
@@ -123603,21 +123662,21 @@
  },
  {
   "ename": "transient-posframe",
-  "commit": "616910997097f08d49004809cac3d995dcfe4bdc",
-  "sha256": "1dgcv51ychr575ckykwbz9cvnh6q9li4j11gg0mkqdd0x3srxfsf",
+  "commit": "7bc2b8493e890e272c3e5a2a06b181fd32e16d24",
+  "sha256": "1dww5786ai3spkrjsq47k2yc02m61i476g7qaa4c4y8d2hkhk8kb",
   "fetcher": "github",
-  "repo": "yanghaoxie/transient-posframe",
+  "repo": "emacsorphanage/transient-posframe",
   "unstable": {
    "version": [
-    20210102,
-    130
+    20241212,
+    940
    ],
    "deps": [
     "posframe",
     "transient"
    ],
-   "commit": "5f0874ac3ce6f50968ed5e088d6538a07bdfd11f",
-   "sha256": "01h7v323xpra2npgc2inyjqjfaz3kkaqk2dlh5li2gzi9gvkzs7g"
+   "commit": "1eb4ed61ad9f0272a887e05f00708f85f2d9efc5",
+   "sha256": "0bmcnnp43gsdhdcil3ny4sr4a4110gidssc80r0d162qhvf6kil3"
   }
  },
  {
@@ -123984,26 +124043,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20250127,
-    444
+    20250206,
+    19
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "0b91637e22182f2102903ca7203909f1a0d16d3d",
-   "sha256": "1fv91sd9amy2q176q78kmlmjkfs14v67plgv6g0nnjxa1dhjmz7h"
+   "commit": "2ff446b4b813543b7a90015808d38f362f039b10",
+   "sha256": "0dnm1iph0ysa797npc9flinyh7vc55lqgv7k5k2gsn3bibm85blc"
   },
   "stable": {
    "version": [
     0,
     12,
-    249
+    255
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "0b91637e22182f2102903ca7203909f1a0d16d3d",
-   "sha256": "1fv91sd9amy2q176q78kmlmjkfs14v67plgv6g0nnjxa1dhjmz7h"
+   "commit": "2ff446b4b813543b7a90015808d38f362f039b10",
+   "sha256": "0dnm1iph0ysa797npc9flinyh7vc55lqgv7k5k2gsn3bibm85blc"
   }
  },
  {
@@ -125135,14 +125194,14 @@
   "repo": "deadblackclover/twtxt-el",
   "unstable": {
    "version": [
-    20250127,
-    1521
+    20250208,
+    1103
    ],
    "deps": [
     "request"
    ],
-   "commit": "61285bbce14b82a587737db1eefd3439dc83eb65",
-   "sha256": "0dsiyw7rggjy7w29wxlgsnbdz3ishk40is7jf6vmjwwfbr0z9ch4"
+   "commit": "401f8c8371855396a530dbe98ac7f0adf58fe40c",
+   "sha256": "0ci3zynrhpibxlvyzsbyjcg2mync0h3f6811wamz2b2m0q9fxb8x"
   }
  },
  {
@@ -126162,14 +126221,14 @@
   "repo": "tbanel/uniline",
   "unstable": {
    "version": [
-    20250129,
-    750
+    20250207,
+    810
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "3dd0f62e98a79f3d45670adc5369cb47812b09ff",
-   "sha256": "1fi12la3im819ig1fnhx8ckzdivm1f04apik17hd4aj56x427m73"
+   "commit": "a5781dc09035faf81e404578f8834d3ee11af0e5",
+   "sha256": "0r83nwf23kd4ash4pyy65x1pcmb53c464r891nwmfa52lg0br29h"
   }
  },
  {
@@ -127926,14 +127985,14 @@
   "repo": "minad/vertico",
   "unstable": {
    "version": [
-    20250128,
-    1729
+    20250203,
+    1055
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5679dfd6aa05fb38773cf5551aef1b657b73ac78",
-   "sha256": "1cqcxw5cjf0r7npdx69h78xn374j0r8r6bz4a2ybpk9bdzj2m9bm"
+   "commit": "e69ef62ffa4bc42dd42437881c251ecdcae0e0c5",
+   "sha256": "1s0m38nxrlgcmr4nd02p33hi6bf60jswmysvlv1q5vvpygq4j84z"
   },
   "stable": {
    "version": [
@@ -128561,8 +128620,7 @@
  },
  {
   "ename": "vlf",
-  "commit": "9116b11eb513dd9e1dc9542d274dd60f183b24c4",
-  "sha256": "1ipkv5kmda0l39xwbf7ns9p0mx3kb781mxsm9vmbkhr5x577s2j8",
+  "error": "No recipe info",
   "fetcher": "github",
   "repo": "m00natic/vlfi",
   "unstable": {
@@ -128974,8 +129032,8 @@
   "repo": "d12frosted/vulpea",
   "unstable": {
    "version": [
-    20250123,
-    1936
+    20250207,
+    1910
    ],
    "deps": [
     "dash",
@@ -128983,8 +129041,8 @@
     "org-roam",
     "s"
    ],
-   "commit": "70b99251321e2c8b4dc04409e06a8a68875357e8",
-   "sha256": "07f726m2qbwn7yh1q0p3qj3r4vjrah82wc5dblxw8mfrsl7yc6l9"
+   "commit": "15d5451cd51a88cc4241391466ad4a6d5eb61951",
+   "sha256": "1npgw0akgj2liga8ii9xxfb9gv9zfvwj8zf8saih3bpaw4bginj7"
   },
   "stable": {
    "version": [
@@ -132815,20 +132873,20 @@
   "repo": "zkry/yaml.el",
   "unstable": {
    "version": [
-    20241129,
-    2114
+    20250208,
+    1534
    ],
-   "commit": "cd3edfc02cb12514426c00e07160b87bd8340f4a",
-   "sha256": "1018s84pdvr8s4dg1g827w0ss78fbs5xj41vglnm5p9np29gfafz"
+   "commit": "09e46d563f1f3ff948852e08360c7d3c76e2acba",
+   "sha256": "131g2nv18fjcqgc9v17b0a7zyw2m6ydbhj6riahihd340bci2s6w"
   },
   "stable": {
    "version": [
-    0,
-    5,
-    5
+    1,
+    2,
+    0
    ],
-   "commit": "70c4fcead97e9bd6594e418c922ae769818f4245",
-   "sha256": "0qq9jr1ihk1b5wfvppyvb8c2pq2gma9wysggd22iln4nqz2mjc81"
+   "commit": "09e46d563f1f3ff948852e08360c7d3c76e2acba",
+   "sha256": "131g2nv18fjcqgc9v17b0a7zyw2m6ydbhj6riahihd340bci2s6w"
   }
  },
  {
@@ -132941,11 +132999,11 @@
   "repo": "mbj4668/yang-mode",
   "unstable": {
    "version": [
-    20190507,
-    724
+    20250202,
+    1003
    ],
-   "commit": "4b4ab4d4a79d37d6c31c6ea7cccbc425e0b1eded",
-   "sha256": "0sqp8vwlymwl2dp6bh1gf8725j1fd9sqj4qfgva09rmkq8fdivfm"
+   "commit": "b7a4c1734a60f70d80d5752ae058232df0b18336",
+   "sha256": "17y5378w7i7sn3r8wp2dfllncmsbq53ah5nkjrjjcbrlk8k2qxqz"
   },
   "stable": {
    "version": [
@@ -134887,14 +134945,14 @@
   "repo": "fourier/ztree",
   "unstable": {
    "version": [
-    20210415,
-    1947
+    20250209,
+    109
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "f05677f9696e573c8c607e8876fb4a0cccbc491f",
-   "sha256": "1kav7xiarm0dgvgxf49qqcy2jp388b51x3qb92dyd3i73n6bk09j"
+   "commit": "a13ea87e2845644211b8f5912b5cb3dfa8627630",
+   "sha256": "1ldd8nij22v6zi3d8idsv85c33vzb230r6lx0hmjhqy0lqn2dgq3"
   }
  },
  {
