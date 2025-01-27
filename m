From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] melpa-packages: updated 2025-01-27 (from overlay)
Date: Mon, 27 Jan 2025 09:04:31 +0000
Message-ID: <377253.patch.88160ed7e1dd@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/88160ed7e1ddde9d735e52ee4f09f8fdedb9b37d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 3425 +++++++++--------
 1 file changed, 1864 insertions(+), 1561 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 05d82f1ebf3a..3a40548c5ed0 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1702,6 +1702,30 @@
    "sha256": "0k7ksh1d7cx5x64fbjakhxz3ab35m33sxf1dzmgymvw0xzdp9hs8"
   }
  },
+ {
+  "ename": "acton-mode",
+  "commit": "c3370b9fad4199e5c5c3e48f0606af2fd9744c82",
+  "sha256": "0zs1139gz99i664a480daqqn4vch2dznr7anbp1q0pcmixnxzk4c",
+  "fetcher": "github",
+  "repo": "actonlang/acton-mode",
+  "unstable": {
+   "version": [
+    20250113,
+    1059
+   ],
+   "commit": "5a1a8509fb84dad4f8a02da47519ed7399c26d7f",
+   "sha256": "1fsri4lk94nn508r349byyswyimzyy32br1iz2qzjdzqgmf502jf"
+  },
+  "stable": {
+   "version": [
+    0,
+    4,
+    3
+   ],
+   "commit": "5a1a8509fb84dad4f8a02da47519ed7399c26d7f",
+   "sha256": "1fsri4lk94nn508r349byyswyimzyy32br1iz2qzjdzqgmf502jf"
+  }
+ },
  {
   "ename": "ada-ts-mode",
   "commit": "f67bb3c6a2c0572e50e9f6460894e0e5bb732cd5",
@@ -1710,11 +1734,11 @@
   "repo": "brownts/ada-ts-mode",
   "unstable": {
    "version": [
-    20240915,
-    1446
+    20250111,
+    1616
    ],
-   "commit": "99bfa648f5a1a8d935a0540264e0c6b989a3b2b0",
-   "sha256": "0499iir8yl5im7rdgr7xrbwvsfsqzx1zg15d21kfc4mzib3w2v0n"
+   "commit": "cf8699bbdf62b2647828105b792de144bf05c8da",
+   "sha256": "0hd5wdp6f7r55k649wvxv4lfvlmxm4ypig7g98a1b9mka4g2w703"
   }
  },
  {
@@ -1927,14 +1951,14 @@
   "repo": "minad/affe",
   "unstable": {
    "version": [
-    20250101,
-    910
+    20250110,
+    2348
    ],
    "deps": [
     "consult"
    ],
-   "commit": "a9ed2407f2edf1421b2ca55946dfba190f39b034",
-   "sha256": "1xy8n73vkk19wh8yxzkg8mvs5z5h0979i002n43gnz5vsd58apx6"
+   "commit": "649daaa9087446d14f11af9d52268cfb930e4a08",
+   "sha256": "1larjf7wiybx5k3klzg8swg71g7zs5d8w8s7zh0fhszj2kp1l6zs"
   },
   "stable": {
    "version": [
@@ -2357,11 +2381,11 @@
   "repo": "wlemuel/alarm-clock",
   "unstable": {
    "version": [
-    20240114,
-    344
+    20250123,
+    556
    ],
-   "commit": "f924d0e75eb7ce29055bdc1a1e644bb1dcabda09",
-   "sha256": "1bw9n7gc44aamy0vfivracpncalxrcxl3whgcsmq0iajbnpx0j12"
+   "commit": "8a805d365aa38be32041c4e968bb624d3bb1b54b",
+   "sha256": "1y9zgpbs6v7xwhx19sq9phka9b2i8skqy5n4798yq8wbji09a5bx"
   },
   "stable": {
    "version": [
@@ -2836,17 +2860,17 @@
  },
  {
   "ename": "alsamixer",
-  "commit": "61a07f01ee94173fa59716d30b14a34ec967578e",
-  "sha256": "1kil28lpxaqnwgyw2h69dmx78q5lpn5k0l6y0fwyz2n6vayxw4yj",
-  "fetcher": "github",
-  "repo": "remvee/alsamixer-el",
+  "commit": "495ec7dbb6dd0ff38cc1eedd334aff8122f12e11",
+  "sha256": "08l1q9ab6kfahqzwmsfrmn6pjqn8yf7diyml7a6dqxdf69rq5hwj",
+  "fetcher": "codeberg",
+  "repo": "rwv/alsamixer-el",
   "unstable": {
    "version": [
-    20191002,
-    1133
+    20250106,
+    1025
    ],
-   "commit": "1bdb99e433acd38685f05408562746cfbf2bc820",
-   "sha256": "0c40vycphv5nf374rp8pnzvi50vlmgab3wrdq92hyprjw76gwxhk"
+   "commit": "5f5a1f26637ca1b2a8ac964fc86a59522e3f778e",
+   "sha256": "1h06qiwgjbbhh76x7v8r0nzd5mcs9jjkx0vggw39jl5lbyc955mp"
   },
   "stable": {
    "version": [
@@ -3176,17 +3200,17 @@
  },
  {
   "ename": "android-mode",
-  "commit": "77633aa340803a433570327943fbe31b396f4355",
-  "sha256": "1nqrvq411yg4b9xb5cvc7ai7lfalwc2rfhclzprvymc4vxh6k4cc",
-  "fetcher": "github",
-  "repo": "remvee/android-mode",
+  "commit": "72989a502fff5bc489a9b741f271d4a56b72e23e",
+  "sha256": "0ic5qqap7j6115yvdk0vc5dl44jcnggwvzvvpcvfb5ak91f87nh5",
+  "fetcher": "codeberg",
+  "repo": "rwv/android-mode",
   "unstable": {
    "version": [
-    20190903,
-    811
+    20250106,
+    1022
    ],
-   "commit": "d5332e339a1f5e30559a53feffb8442ca79265d6",
-   "sha256": "10jhnxmxcjv9jpnsz2hrfb3rdl8306m8j30aclhvrvh4gcy1vwck"
+   "commit": "67f7c0d7d37605efc7f055b76d731556861c3eb9",
+   "sha256": "1sldpal2rgqhdrz7964x7nsgp0wqqh49gccx6bljyplsyk16zwlc"
   },
   "stable": {
    "version": [
@@ -3283,11 +3307,11 @@
   "repo": "anki-editor/anki-editor",
   "unstable": {
    "version": [
-    20250101,
-    945
+    20250118,
+    856
    ],
-   "commit": "75367008d43d5c120341b3511c4a098b7abd5cbc",
-   "sha256": "0w7bahnxx8d2g157shmg3a05yi6yy5kx25f1nhxbc31mkk01b9r8"
+   "commit": "65b64b3c492aabae1289fff63120187b535a30ab",
+   "sha256": "1fgccmk1p91za13mahiz1fh6bb1b1shxhpm9zyrjmg7x73ihhjcn"
   }
  },
  {
@@ -3817,11 +3841,11 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20241113,
-    351
+    20250122,
+    624
    ],
-   "commit": "543f6d651d11322f26665f017f051fbcfc21ceb0",
-   "sha256": "0pw16nh2pbb33fkwk2wmr73x6z405w2acsjfli77j2j9vg4nxh52"
+   "commit": "049325e7734603e3c7ba05f26016beccafefb473",
+   "sha256": "14awhjd5l3azx68v6i3kfsbn6bns3y2y89zfbk9xmg59b87755bf"
   },
   "stable": {
    "version": [
@@ -4104,11 +4128,11 @@
   "repo": "motform/arduino-cli-mode",
   "unstable": {
    "version": [
-    20240613,
-    640
+    20250114,
+    1011
    ],
-   "commit": "3265507b5fe4173b3f452a9519c3d09a777f35fb",
-   "sha256": "1xsd0y5m59701gz1xcy0n95c80ggz5q2rf0m4dbbncp2pcmwmnl1"
+   "commit": "f4a26fcd9f0d4909a0f1e96db91b67a0a66bf2e5",
+   "sha256": "05irfiv32ksja0fiivlcv91j3bd2d8n1sr22lmrx099zipbf0xfp"
   }
  },
  {
@@ -5496,11 +5520,11 @@
   "repo": "mina86/auto-dim-other-buffers.el",
   "unstable": {
    "version": [
-    20241219,
-    1845
+    20250116,
+    1402
    ],
-   "commit": "ef869515118acf41ec37c30f9fe1bcd4243a5f65",
-   "sha256": "1ghzcrrhl2ymz8c9xkydvcx1q4kqdfiy28zj4kz42w9pssa9jsd2"
+   "commit": "d8591d048f97478e75c71830fb6d7c009351c73d",
+   "sha256": "0ipx6gpgbap5jxkvhxxifllhcjyap552835jz26h9w3ppa4q1hig"
   }
  },
  {
@@ -6093,6 +6117,24 @@
    "sha256": "09qdni1s74i5pv8741szl5g4ynj8fxn0x65qmwa9rmfkbimnc0fs"
   }
  },
+ {
+  "ename": "avy-act",
+  "commit": "b93be7815442e11a9b8176c4a068a46c3ac72002",
+  "sha256": "1xd72lqmlyli94qkrbs64mzwd48id6m571b4vm0sqz4sbbyhs2j8",
+  "fetcher": "gitlab",
+  "repo": "nameiwillforget/avy-act",
+  "unstable": {
+   "version": [
+    20250120,
+    2336
+   ],
+   "deps": [
+    "avy"
+   ],
+   "commit": "2e646ed82ebdb62eeb3224fcb26dea03b827bdcf",
+   "sha256": "02xpjiggk4n5yzsp418n57p2bzn3g6gmnz40n35h1p6gwq4drs1f"
+  }
+ },
  {
   "ename": "avy-embark-collect",
   "commit": "81c3fffff154360fd4fecb34b1b7ce362bf4eb41",
@@ -8045,32 +8087,32 @@
  },
  {
   "ename": "binky",
-  "commit": "4e4f21a42809d6f8ab4eec7479a2cfffc3d9cf32",
-  "sha256": "1vac13hnwczqx9cx1xm8j7nzy9x5jfp7f9kz3pkairagrf7dm3yb",
+  "commit": "3b0fd7ee4e58efb4c57187d0fa889f2e526fedcc",
+  "sha256": "0j0cdh5v5mf9nwnzncwrr1wswnyiwa5sdcpqarhd8sfpn9w727a7",
   "fetcher": "github",
-  "repo": "liuyinz/binky.el",
+  "repo": "eki3z/binky.el",
   "unstable": {
    "version": [
-    20241029,
-    355
+    20250123,
+    1928
    ],
    "deps": [
     "dash"
    ],
-   "commit": "8841382a2b0925aca6644a2a0f1b87244b3e63c1",
-   "sha256": "15sl9dn5m59pprpqxbjc2kxa3rnk5kgi1rxzf8c3pdwvx5ll3fh0"
+   "commit": "29f2492366ced8ff13802faf4a1c6df5e0c9cb07",
+   "sha256": "16qvz52lqrv3gv9fvnm8hfxghlnim7gf05y7l0i3zwgcmc2nhk3n"
   },
   "stable": {
    "version": [
     2,
-    1,
+    2,
     0
    ],
    "deps": [
     "dash"
    ],
-   "commit": "f2fe74321f87dfe46421a7a7aaaec30b7f831059",
-   "sha256": "17h4jypfhlc7wbw3k7mr8l9hz3f5ji77xxi80i6p7mj5613j26fc"
+   "commit": "29f2492366ced8ff13802faf4a1c6df5e0c9cb07",
+   "sha256": "16qvz52lqrv3gv9fvnm8hfxghlnim7gf05y7l0i3zwgcmc2nhk3n"
   }
  },
  {
@@ -9188,25 +9230,25 @@
   "url": "https://bitbucket.org/MikeWoolley/brf-mode",
   "unstable": {
    "version": [
-    20241226,
-    2107
+    20250114,
+    1134
    ],
    "deps": [
     "fringe-helper"
    ],
-   "commit": "78ce2179d0bce9a63fe2a7f3f8a7687d427f5bae",
-   "sha256": "088cpq5kppw1kba8hhbqqmj45bgcmcj3y9h47vzs1cgiclhgkgfl"
+   "commit": "a6ea410920b19f1ec39aa270ee25591747654944",
+   "sha256": "1qlg8x70wfc5n4m1z1126280682ckgw613nplcslc6n4m8g2zkn1"
   },
   "stable": {
    "version": [
     2,
-    1
+    2
    ],
    "deps": [
     "fringe-helper"
    ],
-   "commit": "78ce2179d0bce9a63fe2a7f3f8a7687d427f5bae",
-   "sha256": "088cpq5kppw1kba8hhbqqmj45bgcmcj3y9h47vzs1cgiclhgkgfl"
+   "commit": "a6ea410920b19f1ec39aa270ee25591747654944",
+   "sha256": "1qlg8x70wfc5n4m1z1126280682ckgw613nplcslc6n4m8g2zkn1"
   }
  },
  {
@@ -9549,15 +9591,15 @@
   "repo": "plandes/buffer-manage",
   "unstable": {
    "version": [
-    20211122,
-    1957
+    20241019,
+    1748
    ],
    "deps": [
     "choice-program",
     "dash"
    ],
-   "commit": "819bbfd9ae2f028361f484bc3b60d751623a2df5",
-   "sha256": "0g79xcq0jf8p1cpsz3fifjpyaidkr0b2zm8sf11n8li4hfqmr10d"
+   "commit": "3d338b1e64f256ccb70adf81de4c04bcda7eb8d8",
+   "sha256": "122nwyakicv72jxwrrjcg5j2arlhqqzlislfsy48920jjz47ngk0"
   },
   "stable": {
    "version": [
@@ -9613,7 +9655,7 @@
  },
  {
   "ename": "buffer-ring",
-  "commit": "f6a145814144e6386efa9f96b43cf81d59a1091f",
+  "commit": "2a0b163f41d7ee70c5a69f974cd86079f1f4a906",
   "sha256": "0ch8pgiq1d90d06zxa5xvkvy18nwxlp7mfaymd6ldq20vgks07x9",
   "fetcher": "github",
   "repo": "countvajhula/buffer-ring",
@@ -9683,11 +9725,11 @@
   "repo": "jamescherti/buffer-terminator.el",
   "unstable": {
    "version": [
-    20241217,
-    519
+    20250121,
+    2019
    ],
-   "commit": "9afade5c176e6fceee37fa034b550f5dc6cdb8cc",
-   "sha256": "0mgvc94y97bw8swsc4gszk9la3bxzqkpizvkpgwjmfvkvk7lf0l3"
+   "commit": "418178cf2578287e424a7d37d59d62b4f4fb8414",
+   "sha256": "12vz3vrbrnvw90lv471872yqhcwrk8h02d139slgz23rd8dm2xxg"
   },
   "stable": {
    "version": [
@@ -10749,16 +10791,16 @@
   "repo": "beacoder/call-graph",
   "unstable": {
    "version": [
-    20241209,
-    435
+    20250106,
+    1659
    ],
    "deps": [
     "beacon",
     "ivy",
     "tree-mode"
    ],
-   "commit": "e6f02568d1095d01f3bc7f788f39c3901c448e69",
-   "sha256": "0qyx2089rqpr55w06vjg3dkdf8qby9qhmkhwm57inxfp40apb4fc"
+   "commit": "20dd4de35197d4d9d618615f4d13b31d4b5345fe",
+   "sha256": "0nsi6h0clbq7allvk8kyw8h1myhzi42lk9hn3gq40nw62v04y0rk"
   },
   "stable": {
    "version": [
@@ -10887,14 +10929,14 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20250103,
-    1744
+    20250116,
+    1230
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d981e8f9460f6434e60812780ed81eda54940a97",
-   "sha256": "11ghzcszh2bla4amnmqz7y5isw3ici8fqln327mmdzn97mm45h2z"
+   "commit": "cf0553114f51d8970837423f1b2da4f0980cb1e1",
+   "sha256": "0za1v6a68g4xkd3bacl02x90xzrnbic3k0gp809m1prh67286ksj"
   },
   "stable": {
    "version": [
@@ -10962,55 +11004,6 @@
    "sha256": "04pld093g14dq139ghbvk67xs1fam729m8az4mkyp3f369gwz3y0"
   }
  },
- {
-  "ename": "cardano-tx",
-  "commit": "7979d0bfcd5a7492b5943355615b0cfcf767ce08",
-  "sha256": "1lbxkvcsmffppk5ryxhwjdwm60k45a3yjysragh1n0bpyvkqgj1l",
-  "fetcher": "github",
-  "repo": "Titan-C/cardano.el",
-  "unstable": {
-   "version": [
-    20230606,
-    1150
-   ],
-   "deps": [
-    "bech32",
-    "cbor",
-    "emacsql",
-    "emacsql-sqlite",
-    "f",
-    "helm",
-    "readable-numbers",
-    "yaml",
-    "yaml-mode",
-    "yasnippet"
-   ],
-   "commit": "cf85424b305e8f89debb756dc67eebc84639f711",
-   "sha256": "09649ahqjp8kgi89s93qfqz3f27sf28qdmd8nyramz1yppklfia2"
-  }
- },
- {
-  "ename": "cardano-wallet",
-  "commit": "7a53b6e81d08b4671b0e8ba9e552d33621e5cbc9",
-  "sha256": "1x74gc7n3dw0ixsgz23v10rwhfxkchx29q6vd5lw4b3f9326l466",
-  "fetcher": "github",
-  "repo": "Titan-C/cardano.el",
-  "unstable": {
-   "version": [
-    20230606,
-    1150
-   ],
-   "deps": [
-    "cardano-tx",
-    "dash",
-    "readable-numbers",
-    "yaml",
-    "yaml-mode"
-   ],
-   "commit": "cf85424b305e8f89debb756dc67eebc84639f711",
-   "sha256": "09649ahqjp8kgi89s93qfqz3f27sf28qdmd8nyramz1yppklfia2"
-  }
- },
  {
   "ename": "cargo",
   "commit": "e997b356b009b3d2ab467fe49b79d728a8cfe24b",
@@ -11049,20 +11042,20 @@
   "repo": "ayrat555/cargo-mode",
   "unstable": {
    "version": [
-    20241121,
-    638
+    20250106,
+    718
    ],
-   "commit": "1b97dec6fc5f8ff3a531f8d6dd33fbcc4ae1ba27",
-   "sha256": "08031wl8jz0b1rh14v6d9x5igc2nccazwqdxlp20vnmv2sqj05p7"
+   "commit": "944323be2fec761555dc2952fe18b7c71f1c5d9a",
+   "sha256": "1ilnh7ab9zscd1ivfk925xcaih8r6bj42fkl3xi27c6ppgy7g9ky"
   },
   "stable": {
    "version": [
     0,
     0,
-    7
+    8
    ],
-   "commit": "1b97dec6fc5f8ff3a531f8d6dd33fbcc4ae1ba27",
-   "sha256": "08031wl8jz0b1rh14v6d9x5igc2nccazwqdxlp20vnmv2sqj05p7"
+   "commit": "944323be2fec761555dc2952fe18b7c71f1c5d9a",
+   "sha256": "1ilnh7ab9zscd1ivfk925xcaih8r6bj42fkl3xi27c6ppgy7g9ky"
   }
  },
  {
@@ -11264,26 +11257,26 @@
   "repo": "kickingvegas/casual",
   "unstable": {
    "version": [
-    20241220,
-    2331
+    20250106,
+    2354
    ],
    "deps": [
     "transient"
    ],
-   "commit": "66771bf3b1b947a8586d38ba72e689c7f09c438b",
-   "sha256": "0m1kdr1qyr0cr3mwhihkr6p20rvmlb17y1xrgmfv361cihxqgfmx"
+   "commit": "2d1cfd6fe4b16393770a7826026b48948eccb02a",
+   "sha256": "0x4iskd95a7hqxjm5bnvnkqdd2fg2g9cwxgxxg40jhv7na05g8h4"
   },
   "stable": {
    "version": [
     2,
     2,
-    7
+    8
    ],
    "deps": [
     "transient"
    ],
-   "commit": "66771bf3b1b947a8586d38ba72e689c7f09c438b",
-   "sha256": "0m1kdr1qyr0cr3mwhihkr6p20rvmlb17y1xrgmfv361cihxqgfmx"
+   "commit": "2d1cfd6fe4b16393770a7826026b48948eccb02a",
+   "sha256": "0x4iskd95a7hqxjm5bnvnkqdd2fg2g9cwxgxxg40jhv7na05g8h4"
   }
  },
  {
@@ -11905,7 +11898,7 @@
   "repo": "worr/cfn-mode",
   "unstable": {
    "version": [
-    20241208,
+    20250119,
     904
    ],
    "deps": [
@@ -11913,8 +11906,8 @@
     "s",
     "yaml-mode"
    ],
-   "commit": "0457130319e6d41a28812f293199516378302e0a",
-   "sha256": "1mlyiwlzy49dm6dmrzq9zm2wv88xfx1qsq8b2jwl4df9bd4cmjvn"
+   "commit": "b59ec41be0abc8c9c3453c00a7a936c8d6588eef",
+   "sha256": "142z3b5zp2by0w5flr097bjmjzfvz78adnzcn9akpzdgp824vcja"
   },
   "stable": {
    "version": [
@@ -11939,15 +11932,15 @@
   "repo": "plandes/cframe",
   "unstable": {
    "version": [
-    20241109,
-    1403
+    20250126,
+    1800
    ],
    "deps": [
     "buffer-manage",
     "dash"
    ],
-   "commit": "b5259f8e5f7e8788ab412224933d8f12f0d2ccc0",
-   "sha256": "0d50n0yl8qhkyjwkw28g9wpr69zfc8ca4wj1aj4xvhcqkxxqs227"
+   "commit": "c968e4d9fd6079e60ae90531dac4647a66d7d2b7",
+   "sha256": "1z32z52n10k391krysyq0ds5dffldg31z2d9h2f63lcmwrdyyn1w"
   },
   "stable": {
    "version": [
@@ -12178,26 +12171,26 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20250104,
-    1646
+    20250116,
+    1203
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "8e4e440f1cca3d5ad49d8f90d8ab83617e263247",
-   "sha256": "19acs847kx40drqsc0mn0zc529r8s0h9aaxikhhcc27vz75417f5"
+   "commit": "9c896feda89a2a879de807a5bd652beec7d6a3f6",
+   "sha256": "16idd626621q4ykwwgvgc77hqy02vh7lrw8w9l5c4vn030s3cvd2"
   },
   "stable": {
    "version": [
     2,
-    11,
-    4
+    12,
+    2
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "054a5635113cce301717afba6e9aadfb3a2f094f",
-   "sha256": "10418cy189k8avqi61spybkig4ddilx1csz61995yz20pms8kp4z"
+   "commit": "99db92a3ba19872280249321198c2f6eb1af3e73",
+   "sha256": "1wvfqgzhhqq2n0nvx5cqbn74bh79pzxmhlss4fxdx487y86rs8w7"
   }
  },
  {
@@ -12208,15 +12201,15 @@
   "repo": "kimim/chatu",
   "unstable": {
    "version": [
-    20250102,
-    1213
+    20250114,
+    505
    ],
    "deps": [
     "org",
     "plantuml-mode"
    ],
-   "commit": "e1420dc4bb63294ece93bf805424c6b5fafa0295",
-   "sha256": "09b4mkag96096xr71v3zq3ib7j7db1hfkbbgzyfchgmd8dsvj18z"
+   "commit": "607ab3d96c948e37f27f6268ce6f5266188566d3",
+   "sha256": "0pdzqvs7w295nlsyd1d50q8kwflbzccvmkyx2abwkqyasbanf00m"
   }
  },
  {
@@ -12587,25 +12580,25 @@
   "repo": "plandes/choice-program",
   "unstable": {
    "version": [
-    20230805,
-    1641
+    20250113,
+    429
    ],
    "deps": [
     "dash"
    ],
-   "commit": "90df8d118c20d5d05ee97daf81012dc39759be92",
-   "sha256": "0vjff8vym4c9j6ddpivgsg23463k6k7ay8wa2harmib2bbrzqk75"
+   "commit": "09e5bf8fa73c22bc23b1afec35da6410d8b167bd",
+   "sha256": "0r295srslbk0nbbnhwg2l9lnpag7g19g63hgsrjac0qxyg9hli0g"
   },
   "stable": {
    "version": [
     0,
-    14
+    15
    ],
    "deps": [
     "dash"
    ],
-   "commit": "90df8d118c20d5d05ee97daf81012dc39759be92",
-   "sha256": "0vjff8vym4c9j6ddpivgsg23463k6k7ay8wa2harmib2bbrzqk75"
+   "commit": "09e5bf8fa73c22bc23b1afec35da6410d8b167bd",
+   "sha256": "0r295srslbk0nbbnhwg2l9lnpag7g19g63hgsrjac0qxyg9hli0g"
   }
  },
  {
@@ -12863,8 +12856,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20250103,
-    1026
+    20250116,
+    1758
    ],
    "deps": [
     "clojure-mode",
@@ -12875,8 +12868,8 @@
     "spinner",
     "transient"
    ],
-   "commit": "be8b2e5c0da96c17f2ca0d8127f7f2e120ee2829",
-   "sha256": "0cmqqak4908d4p1d9lgibb2p3baznhzqps0sb9klmm115rji13d0"
+   "commit": "c0e7f2526d7b5ed67c723c4fbf3ce5391f4f5123",
+   "sha256": "1rcgs8r5vyli0040s2sj1qg28fcmlhxhyv90yskgnjyfpzs1qann"
   },
   "stable": {
    "version": [
@@ -13097,14 +13090,14 @@
   "repo": "emacs-circe/circe",
   "unstable": {
    "version": [
-    20241101,
-    1641
+    20250110,
+    2210
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "0346f3f64383d88bb3ea49a492fcb80334a55cc4",
-   "sha256": "0m8fyd3g0xhd9ihzdd8mb82fl3difz2061xbslfahcgpxa49d6f4"
+   "commit": "892f176c052d010eb66a104497e426b8ea883dc2",
+   "sha256": "1gz4l74jyx1bz2l9kxgf4dnv3lyngixic2vw3mxc278s9g2jai9f"
   },
   "stable": {
    "version": [
@@ -13175,16 +13168,16 @@
   "repo": "emacs-citar/citar",
   "unstable": {
    "version": [
-    20241027,
-    1331
+    20250113,
+    1556
    ],
    "deps": [
     "citeproc",
     "org",
     "parsebib"
    ],
-   "commit": "46bc177f53147a387407b1578ca38a3e96ad49a3",
-   "sha256": "0alzz664l1c062zzk3vzwnqxd1sd5l85lycqyyid6ipk1x5k0r7y"
+   "commit": "ce5e9644ed02cc1ed4a905e0436a1be8f8ccab57",
+   "sha256": "1ap840f2pv3h6jg9f2bxvg9f3nysf1dvghawzsrhjp1syg3ilara"
   },
   "stable": {
    "version": [
@@ -13209,16 +13202,16 @@
   "repo": "pprevos/citar-denote",
   "unstable": {
    "version": [
-    20241223,
-    844
+    20250127,
+    235
    ],
    "deps": [
     "citar",
     "dash",
     "denote"
    ],
-   "commit": "66fd7a87d715631625d470bc0f9104178f39cef6",
-   "sha256": "1kn8pl0wi1s8s1n8a98jcy6i3rv9czk8s08jlh1sxdyim2szj39j"
+   "commit": "d030a2fa25dc1ae2e0733a86791503d661ec2fe0",
+   "sha256": "08s8f68bc33kk4r1x524y3n7psizirmb8x050wjh7yn0ksn7xs13"
   },
   "stable": {
    "version": [
@@ -14394,28 +14387,28 @@
   "repo": "magit/closql",
   "unstable": {
    "version": [
-    20241201,
-    1553
+    20250126,
+    1747
    ],
    "deps": [
     "compat",
     "emacsql"
    ],
-   "commit": "b1522c4bcb3a30eba0b49513c6d61dd7817baf1a",
-   "sha256": "17i5gni6hw8lvg0660c0hldr0xbrdry4hmx9n5i4pry3wwnhzngr"
+   "commit": "d925b8c9c1c724b49d7af7806b7ec1d71209d6e3",
+   "sha256": "1x5nwbmwvgl96f7grhh60472m0d6jiykls0f52c1ff03b2dhplax"
   },
   "stable": {
    "version": [
     2,
-    1,
+    2,
     0
    ],
    "deps": [
     "compat",
     "emacsql"
    ],
-   "commit": "b1522c4bcb3a30eba0b49513c6d61dd7817baf1a",
-   "sha256": "17i5gni6hw8lvg0660c0hldr0xbrdry4hmx9n5i4pry3wwnhzngr"
+   "commit": "d925b8c9c1c724b49d7af7806b7ec1d71209d6e3",
+   "sha256": "1x5nwbmwvgl96f7grhh60472m0d6jiykls0f52c1ff03b2dhplax"
   }
  },
  {
@@ -14588,20 +14581,20 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20241219,
-    1518
+    20250114,
+    1444
    ],
-   "commit": "41abd532b64f178017ed4ffdbdb5af42d9056a8d",
-   "sha256": "1manw6lvfq5ik7h6lxw9g62i38fhdxr3srgzgfmwvd4hssikmw31"
+   "commit": "72e27a48566e4b3becefc1a16aeba550c32c4128",
+   "sha256": "027g3i2dvbss7q46kya9r653bnxj46lraf7ikc7j6wxyw7m8jkmh"
   },
   "stable": {
    "version": [
     3,
     31,
-    3
+    5
    ],
-   "commit": "41abd532b64f178017ed4ffdbdb5af42d9056a8d",
-   "sha256": "1manw6lvfq5ik7h6lxw9g62i38fhdxr3srgzgfmwvd4hssikmw31"
+   "commit": "9fe70fd76412f41ab2bec24ba42b081b48691961",
+   "sha256": "08zbwcc39jcgl99na8118vvj4728yaq453nmbx8agbf09h71f4na"
   }
  },
  {
@@ -14998,26 +14991,26 @@
  },
  {
   "ename": "coercion",
-  "commit": "71f9f41c54e88107a6340fceb19d40b777543dda",
-  "sha256": "1fx4grkbyycpxflhkhspwsyjplf5wlsrpyd6kz7xyxb83fmx80s9",
+  "commit": "3b0fd7ee4e58efb4c57187d0fa889f2e526fedcc",
+  "sha256": "18q3yxign587i5w3l5gq7cdlxyfm8cy1lnbbc7qk3ai9i2nwmcgg",
   "fetcher": "github",
-  "repo": "liuyinz/coercion.el",
+  "repo": "eki3z/coercion.el",
   "unstable": {
    "version": [
-    20241029,
-    401
+    20250123,
+    1931
    ],
-   "commit": "62da6ca2d18cb627de48f5b590309001c69864a8",
-   "sha256": "18skc9j48hrgiqm747r13vk0901p5wqgamczb36h3ap14psa387g"
+   "commit": "aa50f6c51a2363f7827e614c3e533152619dd050",
+   "sha256": "0mwnqfvakiri33fn8g1wykyrav05xbn8snjnnkmxnkn6ibqlqws5"
   },
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
-   "commit": "72c65d4586a31c8b8e8915efcd675f3d7326a212",
-   "sha256": "0hmh4wqxm0nhcqp2dd336mg0kmpfj8kzgd17j9fkv0n36kry35cw"
+   "commit": "aa50f6c51a2363f7827e614c3e533152619dd050",
+   "sha256": "0mwnqfvakiri33fn8g1wykyrav05xbn8snjnnkmxnkn6ibqlqws5"
   }
  },
  {
@@ -15410,6 +15403,24 @@
    "sha256": "1f0155fyvh1m20ahl6wqask4qx6jp3lfwxj894cda9j4y8gnr5iq"
   }
  },
+ {
+  "ename": "comint-histories",
+  "commit": "0402a9b9a24a0431b01873ebe6c3e50748221133",
+  "sha256": "0qbsgmmcxnrfivp3799lqzhbh3wz31knf15hz8ifrr1mn3wbgqdj",
+  "fetcher": "github",
+  "repo": "NicholasBHubbard/comint-histories",
+  "unstable": {
+   "version": [
+    20250123,
+    327
+   ],
+   "deps": [
+    "f"
+   ],
+   "commit": "bb5d2332299d49837ec230b9a218e056b8305b7c",
+   "sha256": "114p6jka3m55yw79k5yv6azyn0skvdj6ibza4vi87683874wkfbs"
+  }
+ },
  {
   "ename": "comint-hyperlink",
   "commit": "3c3bc7c897bfc5fafcda33d9837e6f3ff4da3692",
@@ -15716,11 +15727,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20250105,
-    445
+    20250114,
+    2109
    ],
-   "commit": "6b4f28562c0f68e1a93d11ed4e9c08d828de22aa",
-   "sha256": "0gy9glm6b9cqyw2924g9dcfpba70z808azav9n95mi361m0088mp"
+   "commit": "9a81d0cca268d35d5e18d7d4e2277a9e57887dd8",
+   "sha256": "1lilh252wv2fq11y5jav6i8lss76isj63vsgm3i4lsz841lgz3qw"
   },
   "stable": {
    "version": [
@@ -17646,20 +17657,20 @@
   "repo": "jamescherti/compile-angel.el",
   "unstable": {
    "version": [
-    20241226,
-    250
+    20250124,
+    302
    ],
-   "commit": "ad9ca5af17dd18e73017b9bcedb3cabce5618e21",
-   "sha256": "07fgm3mkw1s4h02jcl2ms0wf5x1fi4v1lh6wv3imsnw8bghhyqnw"
+   "commit": "ebf66bbcd25141762351a75e8122cffa4f235e19",
+   "sha256": "0y8r2bd3ly8pl1xzkjah74wii9507mm0bc8c4j7ixzwdrbi6alb9"
   },
   "stable": {
    "version": [
     1,
     0,
-    4
+    5
    ],
-   "commit": "67a12504ebf2cc43a6846a3e05b6e5c2e179db2f",
-   "sha256": "1kyrcpd5q938byc83f5a100jb4igzxgpj82f7ql39alzhibzskcn"
+   "commit": "84023838fa67621197ab7ad9a0842887d1e9e323",
+   "sha256": "0fzcr75i8jklwfgqlp3s2mfbizr6ajibhyfjq73pza6w2dw9ggcj"
   }
  },
  {
@@ -18130,14 +18141,14 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20250105,
-    39
+    20250121,
+    1423
    ],
    "deps": [
     "compat"
    ],
-   "commit": "036a13ccd4fdd8bafb20ad6d4baa2622520f1cb8",
-   "sha256": "1w9bbz9cgq7862vy904wdzkr0d3wa9fxymskpd9cv6aabm0bjy9k"
+   "commit": "31b5c191f9869aa26bedf35991635e03539a1270",
+   "sha256": "0v54bpnhh2bj8l4xaz9zfdzsbf9glmkdqg7qrr7mrlpaq9s5giix"
   },
   "stable": {
    "version": [
@@ -18268,15 +18279,15 @@
   "repo": "ravi/consult-dash",
   "unstable": {
    "version": [
-    20230529,
-    1419
+    20250114,
+    1511
    ],
    "deps": [
     "consult",
     "dash-docs"
    ],
-   "commit": "af9f26393583e4b5eb5f29fa4d7e72bf1a46d5f9",
-   "sha256": "08jba6q9lm0ayrd8wm454h12yjaqajbz54n015a3s4p2jv7yqh1g"
+   "commit": "edb57bf8cdbef422b88667fadc83e1bb046957a6",
+   "sha256": "1ayf82avrw2h3kkypbg69zw2ghhvmlamk7g050w6xq2p4dxws0li"
   }
  },
  {
@@ -18317,16 +18328,16 @@
   "repo": "mohkale/consult-eglot",
   "unstable": {
    "version": [
-    20250101,
-    2155
+    20250110,
+    1808
    ],
    "deps": [
     "consult",
     "eglot",
     "project"
    ],
-   "commit": "3ef13f931c6c6b3b2d086ff4c387ab7a05378370",
-   "sha256": "0y3n161kfa4a791jh70n6k1s6vyv55lr3ly8zz2zww5gxkx8m137"
+   "commit": "2bc816be057a2ece99d4bf014ade14ae7d758b07",
+   "sha256": "020k7yrf4c0zw9gpyq2mn421dm3c7ccfzqw1dpl20k8xqsabjm52"
   },
   "stable": {
    "version": [
@@ -18432,29 +18443,29 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20241227,
-    123
+    20250126,
+    1937
    ],
    "deps": [
     "consult",
     "markdown-mode",
     "ox-gfm"
    ],
-   "commit": "28f472574b05647ffdff1d265e28b91250404241",
-   "sha256": "10fpmc05mwzgcwk3yxc0bx4704inz9d2li0n1gxjb27g696ijjbp"
+   "commit": "efde6c64324e763caf2f4c79c7c9e1bc3913c04f",
+   "sha256": "1zw8lmxg5irldha01q7kpv41lqypya5wbz04y8xwdjm4x8lvpr3s"
   },
   "stable": {
    "version": [
     2,
-    0
+    2
    ],
    "deps": [
     "consult",
     "markdown-mode",
     "ox-gfm"
    ],
-   "commit": "1acaf7b2a5fe8a8be19f83f5b20bb2bc377d1fc8",
-   "sha256": "09s9ph7xk7xrqrs6rw8md4q3pl6b4iw0114krshkyf79rgjgsvzl"
+   "commit": "987b6705f6a7e866afc18974b0eae4d20b3b1004",
+   "sha256": "19gfgs3xc9dlf9zsdvjsf7am16gp38rw812l0z035fny3avbpxzw"
   }
  },
  {
@@ -18465,27 +18476,28 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20241224,
-    2130
+    20250126,
+    1937
    ],
    "deps": [
+    "consult",
     "consult-gh",
     "embark-consult"
    ],
-   "commit": "7197855a46c6e37098257d05a168555a41ffaa51",
-   "sha256": "0a4s8ijxbk1x79fm0hyvsrkr3i45b7vxq2wb9j9pa2rjbq0zr44r"
+   "commit": "efde6c64324e763caf2f4c79c7c9e1bc3913c04f",
+   "sha256": "1zw8lmxg5irldha01q7kpv41lqypya5wbz04y8xwdjm4x8lvpr3s"
   },
   "stable": {
    "version": [
     2,
-    0
+    2
    ],
    "deps": [
     "consult-gh",
     "embark-consult"
    ],
-   "commit": "1acaf7b2a5fe8a8be19f83f5b20bb2bc377d1fc8",
-   "sha256": "09s9ph7xk7xrqrs6rw8md4q3pl6b4iw0114krshkyf79rgjgsvzl"
+   "commit": "987b6705f6a7e866afc18974b0eae4d20b3b1004",
+   "sha256": "19gfgs3xc9dlf9zsdvjsf7am16gp38rw812l0z035fny3avbpxzw"
   }
  },
  {
@@ -18496,29 +18508,29 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20241219,
-    507
+    20250126,
+    1937
    ],
    "deps": [
     "consult",
     "consult-gh",
     "forge"
    ],
-   "commit": "1acaf7b2a5fe8a8be19f83f5b20bb2bc377d1fc8",
-   "sha256": "09s9ph7xk7xrqrs6rw8md4q3pl6b4iw0114krshkyf79rgjgsvzl"
+   "commit": "efde6c64324e763caf2f4c79c7c9e1bc3913c04f",
+   "sha256": "1zw8lmxg5irldha01q7kpv41lqypya5wbz04y8xwdjm4x8lvpr3s"
   },
   "stable": {
    "version": [
     2,
-    0
+    2
    ],
    "deps": [
     "consult",
     "consult-gh",
     "forge"
    ],
-   "commit": "1acaf7b2a5fe8a8be19f83f5b20bb2bc377d1fc8",
-   "sha256": "09s9ph7xk7xrqrs6rw8md4q3pl6b4iw0114krshkyf79rgjgsvzl"
+   "commit": "987b6705f6a7e866afc18974b0eae4d20b3b1004",
+   "sha256": "19gfgs3xc9dlf9zsdvjsf7am16gp38rw812l0z035fny3avbpxzw"
   }
  },
  {
@@ -18559,14 +18571,14 @@
   "repo": "ghosty141/consult-git-log-grep",
   "unstable": {
    "version": [
-    20230204,
-    1753
+    20250116,
+    1919
    ],
    "deps": [
     "consult"
    ],
-   "commit": "30dfcad5745a6b9882d94fec75d38c345a1eff89",
-   "sha256": "144sz49k1jqbfmyg76pmmi9j5c77pfzn6mxamkl5vkvxqcs8z3ai"
+   "commit": "2dbedc0efc90c8a0311c9f2244596fe1ee3eddd4",
+   "sha256": "02d3pvri15lff7v51sgnsg5mlc6pcf1mwn9l085qy8mksviykyl9"
   }
  },
  {
@@ -18627,20 +18639,20 @@
   "repo": "gagbo/consult-lsp",
   "unstable": {
    "version": [
-    20240507,
-    2105
+    20250121,
+    707
    ],
    "deps": [
     "consult",
     "f",
     "lsp-mode"
    ],
-   "commit": "68583913168bf66fd4d542b2517a2dcab19c447c",
-   "sha256": "1g3z2f5j2qvzlszn9f4qnbiggn9scaydkgifx2a4pc0ak4zs1m2s"
+   "commit": "aef321d03907ca6926b0cf20ca85f672c4744000",
+   "sha256": "1rai69yfcild5qxrl1rsz7jpviy89yysk38vwbj32fh3mr26hv90"
   },
   "stable": {
    "version": [
-    1,
+    2,
     1
    ],
    "deps": [
@@ -18648,8 +18660,8 @@
     "f",
     "lsp-mode"
    ],
-   "commit": "c2ec2c509396780b6180473411764ac93b27d64f",
-   "sha256": "0bnq8jahcyjsai1y4ngdq08y77m1hn78h3p48czr7sg907nr42yh"
+   "commit": "fb8ca4e91487d4f4bd15df55863d04e4cbf71f1c",
+   "sha256": "1y0dgpgvw90phqi44dyijnnz3z0rys4bkmbnrkkx2fbd3pyvqs1i"
   }
  },
  {
@@ -18680,15 +18692,15 @@
   "repo": "jao/consult-notmuch",
   "unstable": {
    "version": [
-    20240127,
-    406
+    20250106,
+    1511
    ],
    "deps": [
     "consult",
     "notmuch"
    ],
-   "commit": "d8022e2ddc67ed4e89cc6f5bbe664fdb04e1e815",
-   "sha256": "1gricpdzcw61gzw49dmgryi8y9rwh727273pszxpv1i4b25h3sy1"
+   "commit": "f7efa07ecc87aa63a76887fffc9796329a09a685",
+   "sha256": "1ynna4nqdzb9g735vxymchm503f01i4zcxwrdszk9nrazbcx651r"
   },
   "stable": {
    "version": [
@@ -18780,14 +18792,14 @@
   "repo": "jao/consult-recoll",
   "unstable": {
    "version": [
-    20241119,
-    1807
+    20250106,
+    1724
    ],
    "deps": [
     "consult"
    ],
-   "commit": "c81d40c70b73a7351d7a4591b14f222682b7a084",
-   "sha256": "07ihnmh1jk42cmkrvhb8y2nn6mwba35q9jx640ypal7msc13cs5a"
+   "commit": "93f37e139405368d44d7cb831d343045b63dfa96",
+   "sha256": "03znj61qwh2is07jgprkw79il72qrvk5pjd9l4p23zrcg7l05lc2"
   },
   "stable": {
    "version": [
@@ -18853,34 +18865,34 @@
  },
  {
   "ename": "consult-todo",
-  "commit": "8445e8dae6f552ea479e2f64961a8e776104570e",
-  "sha256": "1izplpc6mmn0r9yrfngmwnhprq7lpwdg2dabhlj4170y5xp9y03i",
+  "commit": "3b0fd7ee4e58efb4c57187d0fa889f2e526fedcc",
+  "sha256": "0pk3w8i2i4cjbl3dh4i0yqprjrffwxrjj7rnbj9dpjn3z9q5v2zj",
   "fetcher": "github",
-  "repo": "liuyinz/consult-todo",
+  "repo": "eki3z/consult-todo",
   "unstable": {
    "version": [
-    20241029,
-    409
+    20250123,
+    1915
    ],
    "deps": [
     "consult",
     "hl-todo"
    ],
-   "commit": "bd67bca32a69bf09f137cacb01c0310da9e76575",
-   "sha256": "1xmvwwr4wpp6kq2l3rmn4axprxl32s700jy28swg94l3px3ah9la"
+   "commit": "0d962bd5115ae312505df7f63c9cb82a225245ca",
+   "sha256": "17dhi20jm636xpm9xj14mn3y60vak98aaqavhcpcsnxlyzlgxqvp"
   },
   "stable": {
    "version": [
     0,
-    4,
-    1
+    5,
+    0
    ],
    "deps": [
     "consult",
     "hl-todo"
    ],
-   "commit": "84f3c9876a285f733d75053076a97cc30f7d8eb9",
-   "sha256": "0v336l9dary68i910yvpk9c24b9vrc1cx615hiv9dz8zi1khz8rr"
+   "commit": "0d962bd5115ae312505df7f63c9cb82a225245ca",
+   "sha256": "17dhi20jm636xpm9xj14mn3y60vak98aaqavhcpcsnxlyzlgxqvp"
   }
  },
  {
@@ -19045,36 +19057,6 @@
    "sha256": "0y6a0fcz6ic5ai5jibyd740mclzx88x3l6wp2vs8rw6qs15cr7xf"
   }
  },
- {
-  "ename": "conventional-changelog",
-  "commit": "edbcd5c7d573bb4cb83260cd312144e707bfe897",
-  "sha256": "0bwyla7v8jvdm1xysg25fv0srpsn5wpi4dzqv6gz22z6rz4l3mp5",
-  "fetcher": "github",
-  "repo": "liuyinz/emacs-conventional-changelog",
-  "unstable": {
-   "version": [
-    20230902,
-    815
-   ],
-   "deps": [
-    "transient"
-   ],
-   "commit": "97778186ff529a487d7fb0fc20d199d26ef70f5c",
-   "sha256": "07734wkr745gwlsp6q0hm3kz5vxsm5fw8q96xfa5lffw1ck1ab9b"
-  },
-  "stable": {
-   "version": [
-    1,
-    1,
-    0
-   ],
-   "deps": [
-    "transient"
-   ],
-   "commit": "9db9dcfdff2ff8cf6a88e938646cb26ce0f61774",
-   "sha256": "1qm6v88mz6bxz0yg2yw5xfiz5jjnz3i9vwaa3irnywzs6prw7pa4"
-  }
- },
  {
   "ename": "cool-mode",
   "commit": "2e18a3bb58344b5b4b295f52402464b09b99d706",
@@ -19098,8 +19080,8 @@
   "repo": "copilot-emacs/copilot.el",
   "unstable": {
    "version": [
-    20241228,
-    436
+    20250105,
+    1949
    ],
    "deps": [
     "dash",
@@ -19108,8 +19090,8 @@
     "jsonrpc",
     "s"
    ],
-   "commit": "c5dfa99f05878db5e6a6a378dc7ed09f11e803d4",
-   "sha256": "1w07i3wyp3b49asjbw83h86sri9f7hj92fs3g0jv0sxv0pq38chp"
+   "commit": "be6c274562e150e4acf5253968d1b434c40d368b",
+   "sha256": "1m9ramdjdph2girqa6jssapmd6y4qr5fnqrvjns85k7b3z74b2a1"
   }
  },
  {
@@ -19120,8 +19102,8 @@
   "repo": "chep/copilot-chat.el",
   "unstable": {
    "version": [
-    20250104,
-    40
+    20250124,
+    2300
    ],
    "deps": [
     "chatgpt-shell",
@@ -19129,8 +19111,8 @@
     "markdown-mode",
     "request"
    ],
-   "commit": "bad6e96ffbd6553dc3901151b203220e5d2bdd4c",
-   "sha256": "1qzbnnm13fr8n6bvps5q1xdq55kalw4fgdaqbi5mq802afbr0zi3"
+   "commit": "45d1ff3efee1cf35c40f5bcf5ae49ee3ad3beb37",
+   "sha256": "05ccwkv9f58mxanj1k1jdj94cm6p3sv9s02ym79nbaqr0riv89pm"
   },
   "stable": {
    "version": [
@@ -19297,14 +19279,14 @@
   "repo": "minad/corfu",
   "unstable": {
    "version": [
-    20250103,
-    2029
+    20250120,
+    1855
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ec846c6aa373931508cc078b49a3a8ba8265c453",
-   "sha256": "0zgki3a3vc1lzx777ppf9b6pk71xkbjjjrh2x3by49zpq9za9p2h"
+   "commit": "a401b6a3a645705b4767d938a2efa02183ba96f4",
+   "sha256": "1v9sv5wpb1lxwgpqv6w059k5sjpcxsp8zd6k0vvr9zang2744vd3"
   },
   "stable": {
    "version": [
@@ -19474,15 +19456,15 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20240520,
-    1323
+    20250109,
+    1116
    ],
    "deps": [
     "ivy",
     "swiper"
    ],
-   "commit": "8133016ab1b37da233e6daaab471e40abf0f7ba9",
-   "sha256": "0yswdy8yxqs2vpmrskrl6lx7y6m891x5y09gk01kr9ww7zy7wklc"
+   "commit": "2c3f20a4dcdde0942dd6901c503936a74246f546",
+   "sha256": "05k3h16sqxk3a3knpk2vk549m8828l68x03ww7hvgiwljy284h5a"
   },
   "stable": {
    "version": [
@@ -20125,16 +20107,16 @@
   "repo": "AdamNiederer/cov",
   "unstable": {
    "version": [
-    20231007,
-    254
+    20250126,
+    2333
    ],
    "deps": [
     "elquery",
     "f",
     "s"
    ],
-   "commit": "42bf07c6ab51ceb45753c798bcbc3327a9230ed5",
-   "sha256": "1jwkwfyc1mxlywjhdb0322ihq2igjsy9k03wpwk0zbnmj4zdip0r"
+   "commit": "7a3599e42d4fe943b912701e04beffcf2ec812d2",
+   "sha256": "0yc681wxhwiclka2asdirhdwvn4pwhv8shwdayxxgh3jp18jzhcm"
   }
  },
  {
@@ -20368,11 +20350,11 @@
   "repo": "WammKD/Emacs-CRC",
   "unstable": {
    "version": [
-    20241215,
-    15
+    20250113,
+    556
    ],
-   "commit": "527d3b336ccca95abb39b274a566b7c92a66a476",
-   "sha256": "0h85niqgl6jvjsh0qm7wgjly1qd5g6nbpnms8inwwfw761js6kkr"
+   "commit": "0947fdc098d8f110910d4d9066b873d440bc78af",
+   "sha256": "0ydfvi29m3815cngk7m6abqlml7zrvqr3yr7178ql3hgmpb04dzy"
   },
   "stable": {
    "version": [
@@ -20380,8 +20362,8 @@
     1,
     2
    ],
-   "commit": "527d3b336ccca95abb39b274a566b7c92a66a476",
-   "sha256": "0h85niqgl6jvjsh0qm7wgjly1qd5g6nbpnms8inwwfw761js6kkr"
+   "commit": "0947fdc098d8f110910d4d9066b873d440bc78af",
+   "sha256": "0ydfvi29m3815cngk7m6abqlml7zrvqr3yr7178ql3hgmpb04dzy"
   }
  },
  {
@@ -22224,11 +22206,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20250101,
-    845
+    20250110,
+    2013
    ],
-   "commit": "c9f8230f6b7992b7b40c3bb9abc36cc03b6a423d",
-   "sha256": "1jd8nhl84xzx2ij50q5pg094fdkdb27qwjn3x1kvwks68vw9vk2i"
+   "commit": "7b7846689845078cb5604508c5075e28e2160efe",
+   "sha256": "1pm3sgf52s7sb0kz4g72nssr8dl3q1ppwbkiiwlqd3b3vj5y2zjp"
   },
   "stable": {
    "version": [
@@ -22688,11 +22670,11 @@
   "url": "https://salsa.debian.org/emacsen-team/debian-el.git",
   "unstable": {
    "version": [
-    20250103,
-    2349
+    20250108,
+    2119
    ],
-   "commit": "3e7afbae0513a237220b64b08f378b1f78eb460b",
-   "sha256": "0q9i4gbvl4g3fcs6ncfk0xfdj4v4zy4xqgwjlx1x4k6kx0m4k5a7"
+   "commit": "3f7c2b582eb65b47bea081f3c74ae70833c5af7e",
+   "sha256": "020d9w7nw7fzdpmhijlgp0j4jg9ydll08fkx7n7kllsl01vzvvyi"
   },
   "stable": {
    "version": [
@@ -23255,15 +23237,15 @@
   "repo": "pprevos/denote-explore",
   "unstable": {
    "version": [
-    20250105,
-    308
+    20250126,
+    525
    ],
    "deps": [
     "dash",
     "denote"
    ],
-   "commit": "d2c1f94b6560d802755b010fcd4438068ddaa12f",
-   "sha256": "0773691jxyv039y407c8dppkky41b3icacavddcv9m8v481763b7"
+   "commit": "0fb807bd22a2cd031ef74c14904d760181749b96",
+   "sha256": "0ifpqwydjsb7cp1nmm6m73waamv407x02zbrg9ghk6g3gc70lasl"
   },
   "stable": {
    "version": [
@@ -23573,14 +23555,14 @@
   "repo": "psibi/dhall-mode",
   "unstable": {
    "version": [
-    20230228,
-    1005
+    20250105,
+    1418
    ],
    "deps": [
     "reformatter"
    ],
-   "commit": "87ab69fe765d87b3bb1604a306a8c44d6887681d",
-   "sha256": "1h55bcn0csy7xacl6lqhr3vfva208rszjn15gsfq0pbwhx4n6zhx"
+   "commit": "fca383a9c4622c1d9a39dc977572b34c7fa0b719",
+   "sha256": "12i3spjw5a74n7rfsnd93wvf496j3pp45rk85nxyij5vr1nxn3g7"
   }
  },
  {
@@ -23658,14 +23640,14 @@
   "repo": "minad/dicom",
   "unstable": {
    "version": [
-    20250101,
-    915
+    20250114,
+    1926
    ],
    "deps": [
     "compat"
    ],
-   "commit": "9100999aa85a12828d73dc9b43f49af4929fc86d",
-   "sha256": "0dkdckyp73pizcfxj8qvc55wanz3q41qg5x550sb1san6b4jnsm3"
+   "commit": "3315d0c6444b15440c1b6ee0ac542c8392ccd909",
+   "sha256": "00h338yjivfzqms6zk567rqz55v15i2ad6knmsnaiwq9wwnq0dx7"
   },
   "stable": {
    "version": [
@@ -23926,16 +23908,16 @@
   "repo": "pkryger/difftastic.el",
   "unstable": {
    "version": [
-    20250104,
-    1325
+    20250109,
+    923
    ],
    "deps": [
     "compat",
     "magit",
     "transient"
    ],
-   "commit": "cfb5336ea97224d36883b2d6c05599094de94b77",
-   "sha256": "01av46zbwhfgr6xxim8r8x47llc63lwr66l8msfflvgxdw67zlz0"
+   "commit": "ffa3a0ac75ed2533f4814bf7bbd3ec022c6f1eaa",
+   "sha256": "0q56834wh5vxnclj7ywc5p4vg11gp6l2x5lvc176p9q149s98950"
   }
  },
  {
@@ -23969,20 +23951,20 @@
   "repo": "retroj/digistar-mode",
   "unstable": {
    "version": [
-    20241229,
-    2007
+    20250114,
+    2244
    ],
-   "commit": "4c1ebcf22007ecc9e5b236864514b8b31c4b2576",
-   "sha256": "0kgc5mvf6k35q8j8ic0rzwydwgmn3xizv4nklv6m23jg8q66xjy3"
+   "commit": "40a12b714d7efd9c396415795ae1fe0a2b12dc71",
+   "sha256": "1qbkhyvr99yy7ccnlnngg04w3z0il7aqzvqwjhw3vny6xh6jy11b"
   },
   "stable": {
    "version": [
     0,
     9,
-    15
+    17
    ],
-   "commit": "4c1ebcf22007ecc9e5b236864514b8b31c4b2576",
-   "sha256": "0kgc5mvf6k35q8j8ic0rzwydwgmn3xizv4nklv6m23jg8q66xjy3"
+   "commit": "fe3f90116c00e3c2f5d17b84c292d418b44dde6e",
+   "sha256": "0jl934fa0ihsd1in6nl9h7lq32240zabyvnaff00zlmr37x1ypzj"
   }
  },
  {
@@ -24273,11 +24255,11 @@
   "repo": "jamescherti/dir-config.el",
   "unstable": {
    "version": [
-    20241203,
-    322
+    20250121,
+    2019
    ],
-   "commit": "37cca7dae727c9c15f9bfd0fa6be17dd903fe1ef",
-   "sha256": "1ffblq9d8ksp8pyxlpaqz70kg5j2yb8bgrvn08vcwn7bm4ska7g8"
+   "commit": "97f127fd2dfb36c854e9455ccc5dc7b953286409",
+   "sha256": "0nin03z7s61aq1yf7rjd9637f2ys02q6f3640m26p0srska95yzg"
   },
   "stable": {
    "version": [
@@ -24762,11 +24744,11 @@
   "repo": "thomp/dired-launch",
   "unstable": {
    "version": [
-    20240809,
-    1910
+    20250124,
+    1924
    ],
-   "commit": "31066f860735325a284c12a2f79c51a640d13556",
-   "sha256": "0y4gl6krwbr5g8ac6qfxygd8h9wqx0cw51np5nga3zwnh9z8x766"
+   "commit": "ecd47728e8a1145d2904a592a7daf55fdf89c8dd",
+   "sha256": "0rip38syr4ggb4q60ayn6gkn5bfsvmmbl94c39a52zijgr0n6hga"
   }
  },
  {
@@ -25442,14 +25424,14 @@
   "repo": "alexluigit/dirvish",
   "unstable": {
    "version": [
-    20250101,
-    2121
+    20250117,
+    1539
    ],
    "deps": [
     "transient"
    ],
-   "commit": "2682932fb407f233712fe39cf5028163586be0f1",
-   "sha256": "0655prr87mc9llas2far3sqlq71b569a75gi1xf6x4iakh9dc1j2"
+   "commit": "1bc2f93a9dc12a5a5a72b13fbb3ed9374a3b2ab7",
+   "sha256": "1hw9vhja8bhzb0j7qyv6r4wy1gq3km1ya4jm7mggm1lfjq0zhzmd"
   },
   "stable": {
    "version": [
@@ -26215,8 +26197,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20241223,
-    1023
+    20250109,
+    810
    ],
    "deps": [
     "aio",
@@ -26225,8 +26207,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "813c00410b40917cbfe7e8227ebd4fd60a027937",
-   "sha256": "0hki17wl3pwr0wnkdjw0kp2ga3sb0p29a66bm524zgnaplgladbl"
+   "commit": "46b597a711492e1c19d1260951f39372450278f5",
+   "sha256": "04szzbb59dzab2sz0kcc2i7gllv6ydcskp07fnh0sshsczm35dlf"
   },
   "stable": {
    "version": [
@@ -26669,14 +26651,14 @@
   "repo": "doomemacs/themes",
   "unstable": {
    "version": [
-    20241120,
-    157
+    20250112,
+    1812
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "3c03f525d5c0ac0859f31231778f97e10a705e0d",
-   "sha256": "0mw0lvl3a3fz2xrh2cy7d48kzjgsf545m9lknab566wp2f7mg4ng"
+   "commit": "e506a8724156da3b1e62cb8136265e9705549d04",
+   "sha256": "1nq535423ap74qad58q06s3hhngqq763j8rvawv1iz837fym9s07"
   },
   "stable": {
    "version": [
@@ -26896,14 +26878,14 @@
   "url": "https://salsa.debian.org/emacsen-team/dpkg-dev-el.git",
   "unstable": {
    "version": [
-    20241026,
-    627
+    20250108,
+    2201
    ],
    "deps": [
     "debian-el"
    ],
-   "commit": "719c1dbea93f4b524937d280f18871981714a012",
-   "sha256": "1q28dhdx6bc4sr6qrg6in8a21np1bwi3b4adl3d9yrdv65b1dxzx"
+   "commit": "f2708f117cf69ff4c42858448b1101a27b5cb2a3",
+   "sha256": "0n9g3sf7qnj9ixj7p0vsh9km2a2y7hhj49cz85vra3sg9b092bvn"
   },
   "stable": {
    "version": [
@@ -27266,19 +27248,19 @@
   "repo": "jscheid/dtrt-indent",
   "unstable": {
    "version": [
-    20240714,
-    543
+    20250126,
+    2126
    ],
-   "commit": "a8aa356684804c52f26602d4e315f1306c6f3e59",
-   "sha256": "1bbgpljx6cqbcx9j35k1rid8bb2cydpkcssbh126pic53ng83iln"
+   "commit": "61b856e1732d81585c23f0196f37b6723ffb9cec",
+   "sha256": "0jjdqlhv97i6xj6dcp50hqgwgl760iqxp7mnp96ivvqzqc7sq9am"
   },
   "stable": {
    "version": [
     1,
-    18
+    20
    ],
-   "commit": "339755e4fb5245862737babf7f2c1e3bae1c129c",
-   "sha256": "1sw0wabk68ixqip7kmkdvhw9rxz266cj8rs4hz3zlbcf7q6pjq6r"
+   "commit": "c78948c9b966823cd486bdf5a49880159c9c1bf1",
+   "sha256": "0x5bvxn37ki9a71bsv5fhr979yszspclnpcssqlxy1an0snkzmzq"
   }
  },
  {
@@ -27426,10 +27408,10 @@
    "version": [
     3,
     17,
-    1
+    2
    ],
-   "commit": "12010a06d8ec7cdcf8a1f63b242e9626e1bd620f",
-   "sha256": "0z7vzkarwj5r6fg0fapniawjpyh8lzi4q3brg75f95n7dl8vcl7f"
+   "commit": "fedec664a6ba500f94ba4558112f52d5719bed4d",
+   "sha256": "08ayi5z171qwny40a2kjm4qmxa7zc39fj7cnjll4s5ji4zy3ps31"
   }
  },
  {
@@ -27478,20 +27460,20 @@
  },
  {
   "ename": "duplexer",
-  "commit": "e234c8611281688c25cb954b14ec9af1a32f203a",
-  "sha256": "0qs94wliv9z8szgwh040mlk0g9lj2crqdfgjh4pi614h5kcisnjg",
+  "commit": "3b0fd7ee4e58efb4c57187d0fa889f2e526fedcc",
+  "sha256": "0qx99a4f2i6ss31bcidgy4bfckvjkcjwgim609k2wglccqkgn4a4",
   "fetcher": "github",
-  "repo": "liuyinz/duplexer.el",
+  "repo": "eki3z/duplexer.el",
   "unstable": {
    "version": [
-    20241029,
-    356
+    20250123,
+    1844
    ],
    "deps": [
     "dash"
    ],
-   "commit": "e46b9414de3913f7fbfa9b0e8b2a33f6bbf57cb5",
-   "sha256": "013y7j5np0hybwxna9q9hgg2cf267qrcy0iivaa6p31vpk0zqiq7"
+   "commit": "242b0bf47192164835a26ae5c553e689dd1b2974",
+   "sha256": "1vdbidcqyh7azx2lqhhqfj2nf6qy7hxg1grzng424brw80v5ikv1"
   },
   "stable": {
    "version": [
@@ -27787,14 +27769,26 @@
   "repo": "Lindydancer/e2ansi",
   "unstable": {
    "version": [
-    20190517,
-    1902
+    20250120,
+    2241
+   ],
+   "deps": [
+    "face-explorer"
+   ],
+   "commit": "53c9c2aff5bf66864446a02a75e2e431aaef59d5",
+   "sha256": "10143qpqkhl1qig1nwrl70byfyrc2kg211hq66wa9jn9jl8lcikx"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
    ],
    "deps": [
     "face-explorer"
    ],
-   "commit": "6e1bb4e4e27885d1786db08b091cfa13b184fb54",
-   "sha256": "1rbbwz8a6gqyxkkh5fapzlbnny816yzqj4170fzrswhib610mcvz"
+   "commit": "53c9c2aff5bf66864446a02a75e2e431aaef59d5",
+   "sha256": "10143qpqkhl1qig1nwrl70byfyrc2kg211hq66wa9jn9jl8lcikx"
   }
  },
  {
@@ -28084,20 +28078,20 @@
   "repo": "emacs-eask/eask",
   "unstable": {
    "version": [
-    20250101,
-    836
+    20250115,
+    408
    ],
-   "commit": "25f7f00ad4d73aacca027d6e1ba6070b8b2019b0",
-   "sha256": "1i6pck66l45x0p04kayjrsvi0516z730wb68cpshyfrbc409narx"
+   "commit": "5eb3a891475fc035cf07b05a466ebd4a5edf1e39",
+   "sha256": "05jbzzhrmzagfv5ka7y7v3bm3j3pdaixm0fyrp6rz1a46zlfnc2v"
   },
   "stable": {
    "version": [
     0,
     10,
-    2
+    3
    ],
-   "commit": "1f8ca182fbd857598200d5a324c3913d610e7339",
-   "sha256": "19vkfn9h8yhsb533w4njq8f8w59krjybpganr4xc5kargydvmh4p"
+   "commit": "25f7f00ad4d73aacca027d6e1ba6070b8b2019b0",
+   "sha256": "1i6pck66l45x0p04kayjrsvi0516z730wb68cpshyfrbc409narx"
   }
  },
  {
@@ -28203,30 +28197,30 @@
   "repo": "masasam/emacs-easy-hugo",
   "unstable": {
    "version": [
-    20240129,
-    1534
+    20250106,
+    1158
    ],
    "deps": [
     "popup",
     "request",
     "transient"
    ],
-   "commit": "ecae28ef6bd70f3b7492592008bfa8776d81d2e7",
-   "sha256": "1712dnzdpfm8b217vjp76mkmlvcpc8ml6db116c4g4yb9531bish"
+   "commit": "b5a6d76d7ed653fd6ddaecf2a58045400e82e6a7",
+   "sha256": "10d5flqwr7v3fh3s31dap874ahjly0l9x4q2jylxg87q7fnsdxd6"
   },
   "stable": {
    "version": [
     3,
     10,
-    60
+    61
    ],
    "deps": [
     "popup",
     "request",
     "transient"
    ],
-   "commit": "ecae28ef6bd70f3b7492592008bfa8776d81d2e7",
-   "sha256": "1712dnzdpfm8b217vjp76mkmlvcpc8ml6db116c4g4yb9531bish"
+   "commit": "b5a6d76d7ed653fd6ddaecf2a58045400e82e6a7",
+   "sha256": "10d5flqwr7v3fh3s31dap874ahjly0l9x4q2jylxg87q7fnsdxd6"
   }
  },
  {
@@ -28350,26 +28344,26 @@
   "repo": "jamescherti/easysession.el",
   "unstable": {
    "version": [
-    20241118,
-    1601
+    20250124,
+    1920
    ],
    "deps": [
     "f"
    ],
-   "commit": "157f2d2130280720190198f74b850e228348ffaa",
-   "sha256": "0h4801v9fspqhd920c19nv6kdsl6lja51ymkr7az9jgnc3vxbjs4"
+   "commit": "c2c4fe4da6d11ce8945e20b8d93feb112c05d551",
+   "sha256": "0qwqbfsccmlrywq0lhwv4vl6x7mnyyl8071s8975ip6rv76zyw0b"
   },
   "stable": {
    "version": [
     1,
     1,
-    1
+    2
    ],
    "deps": [
     "f"
    ],
-   "commit": "f45896a6d29966c7a9f63f0a4c603245c1609877",
-   "sha256": "1rcav779l4xbml9157cqrj4fkxan19q2lpj8wg0cj6gmvw536agv"
+   "commit": "c2c4fe4da6d11ce8945e20b8d93feb112c05d551",
+   "sha256": "0qwqbfsccmlrywq0lhwv4vl6x7mnyyl8071s8975ip6rv76zyw0b"
   }
  },
  {
@@ -28445,27 +28439,28 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20241205,
-    1040
+    20250122,
+    1155
    ],
    "deps": [
     "compat",
     "parsebib"
    ],
-   "commit": "5c68941d6580e5eb9b30ab5ed59a2f02581ec810",
-   "sha256": "19hsrkqk5ydhpfr91j87yp9s7lskkkggj65mq9awxslxm5w44awr"
+   "commit": "afe85e3d048ec602ededc24d241b4d8bd459ea99",
+   "sha256": "0b2ybyjnw8ig7vjw4x7c1dsvj7d56b7a8nmli7nbsp5ncz6w7jpp"
   },
   "stable": {
    "version": [
     2,
-    48
+    49,
+    1
    ],
    "deps": [
     "compat",
     "parsebib"
    ],
-   "commit": "0b5a6b71d723225f19720425fea8229dc77310c2",
-   "sha256": "11rm51lx5nz2drhjb4nm5ls57gz9rqf9wm51qp9r03rlvrr6v85c"
+   "commit": "afe85e3d048ec602ededc24d241b4d8bd459ea99",
+   "sha256": "0b2ybyjnw8ig7vjw4x7c1dsvj7d56b7a8nmli7nbsp5ncz6w7jpp"
   }
  },
  {
@@ -29652,20 +29647,20 @@
   "url": "https://forge.tedomum.net/hjuvi/eide.git",
   "unstable": {
    "version": [
-    20250104,
-    2056
+    20250106,
+    2030
    ],
-   "commit": "1ce9aeb3f535843d15cf90d3f5fb07ada3d347a4",
-   "sha256": "0wp4g4agnnrjbjdzwa7da5qmsa79pk8z1zrrz18aix2sbm32w34q"
+   "commit": "0e41fa0315b2e499dd0947cdda05d9a2e1aa2203",
+   "sha256": "0pjp51di1jv7ziq4sf0q526jjjizvrd8xw5qlzjd2pz7gsz754rc"
   },
   "stable": {
    "version": [
     2,
     3,
-    2
+    3
    ],
-   "commit": "7e163774a6a7e1e9f93e7045d3d239e35c424933",
-   "sha256": "0z0c2k0grap483zzkzhiaii3w9p4dgcpnzvmmywclflvylvzhqv5"
+   "commit": "0e41fa0315b2e499dd0947cdda05d9a2e1aa2203",
+   "sha256": "0pjp51di1jv7ziq4sf0q526jjjizvrd8xw5qlzjd2pz7gsz754rc"
   }
  },
  {
@@ -29789,15 +29784,15 @@
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20241118,
-    224
+    20250112,
+    2041
    ],
    "deps": [
     "llm",
     "triples"
    ],
-   "commit": "942457bb75574f17058cba1da25e46aeee3fde4b",
-   "sha256": "0cmridxl0ngvh93lbndpbvzp4wbi5wd3hm30hhh4wp8qw280xygj"
+   "commit": "aed37ebadb0ff7dac12039a0e794519ce0f2e55c",
+   "sha256": "1a13nm0wcyxss5niw0jf0ww9pfqlcp176w9547pj6ad7p6rlwi7l"
   },
   "stable": {
    "version": [
@@ -29976,26 +29971,26 @@
   "repo": "meedstrom/el-job",
   "unstable": {
    "version": [
-    20241229,
-    1444
+    20250121,
+    1602
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5c28a27d993c295527e9fa6c0b5d833a9bdcc1f7",
-   "sha256": "0zwnp4larmfbkzlrjhk3qwr25350hf1k859iswzifmkpxcclj70w"
+   "commit": "6c5879c74bf10203ab6f2c91ca346d28d029e20b",
+   "sha256": "0jxq4j7sc46wp4niakrcfavv3jiba89civ492aj4szlx0wnz08pl"
   },
   "stable": {
    "version": [
     0,
     3,
-    19
+    21
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5c28a27d993c295527e9fa6c0b5d833a9bdcc1f7",
-   "sha256": "0zwnp4larmfbkzlrjhk3qwr25350hf1k859iswzifmkpxcclj70w"
+   "commit": "6c5879c74bf10203ab6f2c91ca346d28d029e20b",
+   "sha256": "0jxq4j7sc46wp4niakrcfavv3jiba89civ492aj4szlx0wnz08pl"
   }
  },
  {
@@ -30237,11 +30232,20 @@
   "repo": "Lindydancer/el2markdown",
   "unstable": {
    "version": [
-    20170630,
-    1858
+    20250105,
+    1836
    ],
-   "commit": "368d99313683cd943c99feaffca356be60bdb636",
-   "sha256": "1h0cr8qcvj9r3acb6bf5nyglvi5gdglwflkfl5jbzp0nm1p9iqcg"
+   "commit": "66f11d8e46f2def11b3c46abdc114bfd9cfa185e",
+   "sha256": "1qc64ib86g2pq8aih9h1a2ys7143ixbyc4wija6jqmld5pvl6rxq"
+  },
+  "stable": {
+   "version": [
+    0,
+    0,
+    8
+   ],
+   "commit": "66f11d8e46f2def11b3c46abdc114bfd9cfa185e",
+   "sha256": "1qc64ib86g2pq8aih9h1a2ys7143ixbyc4wija6jqmld5pvl6rxq"
   }
  },
  {
@@ -30327,11 +30331,11 @@
   "repo": "Mstrodl/elcord",
   "unstable": {
    "version": [
-    20240826,
-    1824
+    20250121,
+    305
    ],
-   "commit": "b47767e1cdc8e0e4aa50913db19609e7e093f002",
-   "sha256": "1qc4c6cix17gihr7sgi3a5kyc1jya4g5yynv4r04z4pwz60d9ybh"
+   "commit": "fbcce82150a02f5c8cdb00293e45c17006c208c2",
+   "sha256": "1x8hyhqxxg6zli32biq5ifw6rhjcabwzdaj3jbzvzjdqdgb8crwv"
   }
  },
  {
@@ -30414,20 +30418,20 @@
   "repo": "casouri/eldoc-box",
   "unstable": {
    "version": [
-    20241026,
-    259
+    20250120,
+    502
    ],
-   "commit": "cd01cc9cc9aee1f604f4259a41b0ab2659c946af",
-   "sha256": "14dn43v8plz3m9r79jpx60h13g2vs0jcjrkmh7fgi80cdzyf54rn"
+   "commit": "ebc0e2c13791f5a22cf81be050b32f0ebf726855",
+   "sha256": "0l8xrl7p50ixdfg100my71y88m5pvn1arhhfy3dw1b26w1wxh8p0"
   },
   "stable": {
    "version": [
     1,
-    12,
-    1
+    13,
+    2
    ],
-   "commit": "0be491c30e2f97da6bd680174a3223847eae567a",
-   "sha256": "1v163zk8qazz92q2iv9f0sgq2paryx80m94hbl588lhnyk227lsb"
+   "commit": "1b9274be8973e3685f5ffe19f2089f42b4072298",
+   "sha256": "1136rgi7qy5kmciqrz88lxvk01fdcpry2srsvv3h2rfqwmiccpl0"
   }
  },
  {
@@ -30608,14 +30612,14 @@
   "repo": "davidshepherd7/electric-operator",
   "unstable": {
    "version": [
-    20241201,
-    1151
+    20250120,
+    734
    ],
    "deps": [
     "dash"
    ],
-   "commit": "1dbda747a3164018a0bb11cf39088627cc892019",
-   "sha256": "12lndaqg2nx1ls4srmy9xrmr94yz2k817xzj2bcfc4z1xmhh53yh"
+   "commit": "c5201bd5a70847ebb37b4962264c12e1bac05c43",
+   "sha256": "05iw2jhqcblbrxm6vyp2smk3gnaa909q1y4nyi8qq3wv977qxpca"
   },
   "stable": {
    "version": [
@@ -31507,8 +31511,8 @@
   "repo": "s-kostyaev/ellama",
   "unstable": {
    "version": [
-    20250102,
-    1513
+    20250126,
+    2045
    ],
    "deps": [
     "compat",
@@ -31516,14 +31520,14 @@
     "spinner",
     "transient"
    ],
-   "commit": "d208ec10cebbea5412e6dd333f741a2be7919f87",
-   "sha256": "15p9mdkjda7q9s2wgl4k74bwh72agk5f35al8fpfyzpk3187gpm5"
+   "commit": "77ad1e2c38fbd205407eea48a4ccb56a8a2e18e3",
+   "sha256": "0qkdhgzlwav17jn46vsd001sj1h452vf6acng2nw0295zl8hdjsm"
   },
   "stable": {
    "version": [
     0,
     13,
-    1
+    4
    ],
    "deps": [
     "compat",
@@ -31531,8 +31535,8 @@
     "spinner",
     "transient"
    ],
-   "commit": "d208ec10cebbea5412e6dd333f741a2be7919f87",
-   "sha256": "15p9mdkjda7q9s2wgl4k74bwh72agk5f35al8fpfyzpk3187gpm5"
+   "commit": "77ad1e2c38fbd205407eea48a4ccb56a8a2e18e3",
+   "sha256": "0qkdhgzlwav17jn46vsd001sj1h452vf6acng2nw0295zl8hdjsm"
   }
  },
  {
@@ -32274,28 +32278,28 @@
   "repo": "emacscollective/elx",
   "unstable": {
    "version": [
-    20250101,
-    1415
+    20250112,
+    1452
    ],
    "deps": [
     "compat",
     "llama"
    ],
-   "commit": "bc6f3c20fff7f1e6fe424e6573b0932d8eb291b8",
-   "sha256": "1j3h45gmqb2zl72ia7h60xp89cjwb9jnirf9sbh8xgbhxhk4wihh"
+   "commit": "9dcfcaa2bb3ff01fdf6ca18a8e768433d070b9d6",
+   "sha256": "1linxzr0mkjz7zmvjddrkr628v2vqhhbqv2m5cpbzm1rscqk7fim"
   },
   "stable": {
    "version": [
     2,
-    0,
-    4
+    1,
+    0
    ],
    "deps": [
     "compat",
     "llama"
    ],
-   "commit": "bc6f3c20fff7f1e6fe424e6573b0932d8eb291b8",
-   "sha256": "1j3h45gmqb2zl72ia7h60xp89cjwb9jnirf9sbh8xgbhxhk4wihh"
+   "commit": "9dcfcaa2bb3ff01fdf6ca18a8e768433d070b9d6",
+   "sha256": "1linxzr0mkjz7zmvjddrkr628v2vqhhbqv2m5cpbzm1rscqk7fim"
   }
  },
  {
@@ -32306,14 +32310,14 @@
   "repo": "lanceberge/elysium",
   "unstable": {
    "version": [
-    20241203,
-    2249
+    20250119,
+    2338
    ],
    "deps": [
     "gptel"
    ],
-   "commit": "1847dc71bef86e1828be34539a9ae60c3debedc4",
-   "sha256": "1ci5zbhxmyfkvbz3ssqlaa4s9j9pi6z1k77jqax30cxf8q8j5dqm"
+   "commit": "98476a2b7165dc31a9e25c4528db70efecf57f1e",
+   "sha256": "05vzqj8cpnyxda122bcd4ihz635ikg4ggj87pj51sj2lszpwngyf"
   },
   "stable": {
    "version": [
@@ -32603,16 +32607,16 @@
   "repo": "elken/embark-vc",
   "unstable": {
    "version": [
-    20230212,
-    1920
+    20250121,
+    1558
    ],
    "deps": [
     "compat",
     "embark",
     "forge"
    ],
-   "commit": "070666b0de8fc2832aa2510b9ba492565cb5e35e",
-   "sha256": "17hlwxxp5waz0n2bgn4755jc5c8z8xkx0y0ln9hkg565d35ms5wc"
+   "commit": "2bc2b3a3e610c217a61355a33b7e6c73b3b3ad44",
+   "sha256": "09gfs92wg0hmllzvjv3swvgik0j7hchi0zvmxp8d7di93kzgb9aa"
   }
  },
  {
@@ -32748,16 +32752,16 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20241227,
-    1254
+    20250120,
+    1913
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "28127920e4e7dfb225bcff250e1efef30d347663",
-   "sha256": "05ynmzgspc66z3i6r95lk302zyx78yn7m6ap3s1dvqb14ykx6gn7"
+   "commit": "6fe8f7a69807326255e514b024315e8d9f206a43",
+   "sha256": "09v4mhdc2zaxqlhrjz7587vglzva8lv5jv6wkbyi1if5vgj6ghrh"
   },
   "stable": {
    "version": [
@@ -33159,15 +33163,15 @@
   "repo": "isamert/empv.el",
   "unstable": {
    "version": [
-    20241231,
-    1639
+    20250124,
+    1233
    ],
    "deps": [
     "compat",
     "s"
    ],
-   "commit": "ee29a3ea6459f68100e6365ac150a220b8c80700",
-   "sha256": "16xplsbiv1ybaws3n7xlysyqgx78haa9m260r4z8w5zfvl0h0lxz"
+   "commit": "a27c9d29bde03ee6ce7f9a84e449c50066566087",
+   "sha256": "043xckqwvfn8gay1a21rs24pd8k6c9apjk66mhmlsb57mc6mnmld"
   },
   "stable": {
    "version": [
@@ -33347,15 +33351,15 @@
   "repo": "jamescherti/enhanced-evil-paredit.el",
   "unstable": {
    "version": [
-    20241202,
-    2305
+    20250121,
+    2019
    ],
    "deps": [
     "evil",
     "paredit"
    ],
-   "commit": "e4b6c1fd000454d8b7730cc072069cc194f8a2bc",
-   "sha256": "1n26rm0dnknv206spck7cgbpwwv0xg790yb3jzp6jirbw54a59ll"
+   "commit": "5dc0dc6eb98f5d598cdce25ec674e57ad546a720",
+   "sha256": "12qa2y7xzl36i3n0zl29jah7gfb3asiisns0s4i5kcsk7v9i619g"
   },
   "stable": {
    "version": [
@@ -33524,15 +33528,15 @@
   "repo": "purcell/envrc",
   "unstable": {
    "version": [
-    20241118,
-    1700
+    20250110,
+    1756
    ],
    "deps": [
     "inheritenv",
     "seq"
    ],
-   "commit": "9bbe723eb0749b66da0dead9d7eb49aa62a36bb9",
-   "sha256": "06gh4nm80gzz5h1364rrb60qq77n8y48pr75lii275gyxpx2663x"
+   "commit": "2b818ca6e4a2f723e7cab70cd0101c2728581c3a",
+   "sha256": "0zz51rs45vxhqhlw423haxw360xc1yk8x32p8vy7pxaylngk950p"
   },
   "stable": {
    "version": [
@@ -34385,19 +34389,20 @@
   "repo": "erlang/otp",
   "unstable": {
    "version": [
-    20241217,
-    813
+    20250115,
+    1500
    ],
-   "commit": "11e5e81a95795b3c17dedc94d20297e20d994f03",
-   "sha256": "1dyy0fma0p6lm2xbyw5law0qji10zvjp8qydd4d1s162iphnpbza"
+   "commit": "dd160c846e656634a34f4cc4b4aed46cbe5d6744",
+   "sha256": "17dyf73iaqlifccyjxjvm3yafq4rwkifd7widnpswgdqwhd49fka"
   },
   "stable": {
    "version": [
     27,
-    2
+    2,
+    1
    ],
-   "commit": "6bf99d64a0df3feceb25c166c3a3cb3f80594f59",
-   "sha256": "00zk0cziyylmzg63gq3h5p2p348ahg2wp5h8zhbva4h3v5w6fi7j"
+   "commit": "4726e39654c7a7412f7c2f66c7eb567c978a9947",
+   "sha256": "0czalhx15g0sg5468pn7hhm2fqpcb8whd488d64vcywqddlgimfz"
   }
  },
  {
@@ -35446,20 +35451,20 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20241216,
-    1709
+    20250110,
+    1437
    ],
-   "commit": "dda9a9400b2d03b2fdae25045d2af08a37f907ee",
-   "sha256": "18vriqck8x85gw13qcgcn3gzv0k94y49wmqaxfcgzwg7gcv7clvz"
+   "commit": "0eb240bcb6d0e933615f6cfaa9761b629ddbabdd",
+   "sha256": "089kvjjrzas0zsv6wjhmcir62mkbscjpzvqifq0cp58m7wmrbxs2"
   },
   "stable": {
    "version": [
-    24,
+    25,
     1,
-    1
+    0
    ],
-   "commit": "ab2faeca1ba6c456333312c58f58ef9e5ef4aa8b",
-   "sha256": "0jfdfqpa3x1zm65cllkzhqir057xd3hxi4z2ddii1i26zy56iikf"
+   "commit": "cd3b31ebf4ed8c2782f4421c8840497ab35f30ec",
+   "sha256": "0v56b47qidpyxvyk0q487qxhj9si0jkm852frl832iraks02l5h5"
   }
  },
  {
@@ -35831,14 +35836,11 @@
   "repo": "oitofelix/eterm-fn",
   "unstable": {
    "version": [
-    20191010,
-    2331
-   ],
-   "deps": [
-    "term"
+    20250110,
+    1354
    ],
-   "commit": "66f3b2f6308fa2ac4d8a32be5a7e35a96e08a9ee",
-   "sha256": "1vw2ha3x2yfkb20g9hfppkrb3mp9r07shb65wsf1b99mw8m22xwi"
+   "commit": "b5d433fedc030046ea0e4a217f4dd3846a113fe4",
+   "sha256": "1sxf9aq2kv9sqw0b44lqmlwci1n6jj0wzkgajm3fymq912a7i0yb"
   }
  },
  {
@@ -36107,11 +36109,11 @@
   "repo": "mekeor/evenok",
   "unstable": {
    "version": [
-    20241207,
-    2102
+    20250126,
+    2129
    ],
-   "commit": "e39c589714c737633fd1302636526ac7cf4fadab",
-   "sha256": "0r9gmff6bw51mk4lqswayg697idsznzklmvxdz8k4kdvprdwkpgk"
+   "commit": "591d06ab2d5bb7d145b2fbde182041a7fabd5c3a",
+   "sha256": "1cbyxb7y1s2bp9l9b1v1xa4n6xrrrrv63g8bapr36b2i9kpxjih5"
   },
   "stable": {
    "version": [
@@ -36154,16 +36156,16 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20241229,
-    1623
+    20250121,
+    1800
    ],
    "deps": [
     "cl-lib",
     "goto-chg",
     "nadvice"
    ],
-   "commit": "cc1a7bde72b38cba3f3612aac460fce57f7c3f68",
-   "sha256": "104kwsvz7vbhff10a9h3mrnn7ph3ylfn6fsbr6arby6cgsjp23c0"
+   "commit": "c222ce1ea6fbefaed08308c061371ebdf01b078f",
+   "sha256": "1idsjcycw0s1v7ixj5202fa63ld3axxn4lh7p45wz9yh3wk5vs3v"
   },
   "stable": {
    "version": [
@@ -36356,15 +36358,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20241217,
-    1415
+    20250124,
+    1436
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "a0af9fea1dffcddd5465aa5c67fe3020acafb092",
-   "sha256": "1ljn7yxzywzbwzin49gl5zdniq0aizb9wf84cx1y7mzwk2yck5xa"
+   "commit": "7ab9179591bc2f9474f480f52ec8dc44cf0a05f1",
+   "sha256": "0409lx529lml1g2jz7wl0vw6n5x0wnpmj7ir2vcp7msjgz89ji8g"
   },
   "stable": {
    "version": [
@@ -39103,11 +39105,20 @@
   "repo": "Lindydancer/face-explorer",
   "unstable": {
    "version": [
-    20190517,
-    1857
+    20250117,
+    932
+   ],
+   "commit": "4dc83bffbaf41c22795556fed63f8dc938efd9b8",
+   "sha256": "0qph9ajhy9a132dwx1q09n4yd6ialnyjy8snlx104dlf7mp76nvj"
+  },
+  "stable": {
+   "version": [
+    0,
+    0,
+    6
    ],
-   "commit": "ad1300e13e5643e4c246cabfd91f833d39113052",
-   "sha256": "0nq36h6kwyi2sv1fklm42spfkllm6jlz0alh2qlpgy4ixq5sp2pv"
+   "commit": "4dc83bffbaf41c22795556fed63f8dc938efd9b8",
+   "sha256": "0qph9ajhy9a132dwx1q09n4yd6ialnyjy8snlx104dlf7mp76nvj"
   }
  },
  {
@@ -39226,11 +39237,11 @@
   "repo": "ideasman42/emacs-fancy-compilation",
   "unstable": {
    "version": [
-    20240422,
-    111
+    20250120,
+    946
    ],
-   "commit": "347db70ec7252245ab745c1087e8806c684e2a04",
-   "sha256": "191q1gr1nm7q1vh3sp4xx7gwzfpy5c2r7qrqa7dbnd640s8bpq5y"
+   "commit": "0fc42482983d62e60bc48226464513505d128fb1",
+   "sha256": "183ff0paxq6nvgi85cb1sj21iy81v45dxvf88qkdlmndzhvzwnf5"
   }
  },
  {
@@ -39744,11 +39755,11 @@
   "repo": "technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20241110,
-    2157
+    20241223,
+    2116
    ],
-   "commit": "259470b29748fdfec3d3a4f9603f3f42ddd9cc50",
-   "sha256": "0wb5hqzll4b4s2505cwnvldaxi8cp7dnhlfs2n8mq2kv5na5a7wf"
+   "commit": "3632cc77de3ba350297b46bea9ccc3e41e4c1def",
+   "sha256": "0bgkg8zi4555j9pn1ccjqpf2v3idp7p99mxn6amhv65jxvcwmj02"
   },
   "stable": {
    "version": [
@@ -40128,20 +40139,20 @@
   "repo": "redguardtoo/find-file-in-project",
   "unstable": {
    "version": [
-    20241207,
-    1249
+    20250116,
+    128
    ],
-   "commit": "53752d3ca67fb494e0854902ee54af56b200d279",
-   "sha256": "0kiqc451mrp9rqx84jx4d0sbnyyjx79s5nxq3chmyfv5c47wzrjc"
+   "commit": "3ae5d067a8613f2b9a51c3de8a851bdc85323542",
+   "sha256": "1aqlzx1aibhkmvqasb7vbawj277rbyrk93v6svqs0m3v6n3g996i"
   },
   "stable": {
    "version": [
     6,
     2,
-    1
+    2
    ],
-   "commit": "889466d047ee93ab33fa8eaa4e1ef279d884f1da",
-   "sha256": "1vrr3fwifn3lpajh03rx5rzzgc5dks0p6154y1c7f49wqffds36p"
+   "commit": "3ae5d067a8613f2b9a51c3de8a851bdc85323542",
+   "sha256": "1aqlzx1aibhkmvqasb7vbawj277rbyrk93v6svqs0m3v6n3g996i"
   }
  },
  {
@@ -40892,11 +40903,11 @@
   "repo": "crmsnbleyd/flexoki-emacs-theme",
   "unstable": {
    "version": [
-    20240901,
-    1100
+    20250114,
+    959
    ],
-   "commit": "860de68a971e0f8cae98da897ba626ae7c27261e",
-   "sha256": "0b6r42l4m435a7kp2jcam0m9ssg10hyj18pvcw8ci6ks7ym5m197"
+   "commit": "a777d2377a3d80af625c701d182c396316c0338d",
+   "sha256": "0sdnq0xhwy91zbyazdshjc3izkccq782ivvn7dmx5js0nzj6xqj7"
   }
  },
  {
@@ -41208,11 +41219,11 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20250104,
-    705
+    20250109,
+    714
    ],
-   "commit": "e2a7f331d0e3c3f74981a805ef849cfdfb5657f1",
-   "sha256": "1kqljl40cvzg2ws6hr993zxpgyhm5y2jag959d2w3qgvbyj4p6l0"
+   "commit": "87ad201889b2055d0c4b0839d2f8b80eeccae59e",
+   "sha256": "0xv1vpyvsic51ndpqq2aqvr95hfvdwdfc22az9j8v2mdjwh3y1n7"
   },
   "stable": {
    "version": [
@@ -41321,14 +41332,14 @@
   "repo": "leotaku/flycheck-aspell",
   "unstable": {
    "version": [
-    20240101,
-    1945
+    20250118,
+    2052
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "aa73874abc60a43fcf615af9bdd85d3008bfe687",
-   "sha256": "1lnkkj4p8mnghrdcdfb66n6b6h974ik68l2d460njc4yxryjk6di"
+   "commit": "0d9291fd3422de0eedbac387e8c1eb037904f808",
+   "sha256": "1fivvfrcdkdavpdv6hglzj5snwx97gw1zrb1abyc60p91fsqab1k"
   }
  },
  {
@@ -44047,11 +44058,11 @@
   "repo": "jamescherti/flymake-ansible-lint.el",
   "unstable": {
    "version": [
-    20241202,
-    1538
+    20250121,
+    2019
    ],
-   "commit": "a68530a0aab9a83382131b46bcace12505c65d29",
-   "sha256": "0nddzhc4jv1lmja1y0f1cafyiagrywcf9brb2yagcv1jhzxjnkcq"
+   "commit": "4f9a7a8c5777467e8ccc1495afe02e36db75e671",
+   "sha256": "1qklmvna3rgzdkx85ghnh4l2ahsvc9dczkw4dknxacghimwq1vmi"
   },
   "stable": {
    "version": [
@@ -44071,11 +44082,11 @@
   "repo": "leotaku/flycheck-aspell",
   "unstable": {
    "version": [
-    20240101,
-    1945
+    20250118,
+    2052
    ],
-   "commit": "aa73874abc60a43fcf615af9bdd85d3008bfe687",
-   "sha256": "1lnkkj4p8mnghrdcdfb66n6b6h974ik68l2d460njc4yxryjk6di"
+   "commit": "0d9291fd3422de0eedbac387e8c1eb037904f808",
+   "sha256": "1fivvfrcdkdavpdv6hglzj5snwx97gw1zrb1abyc60p91fsqab1k"
   }
  },
  {
@@ -44086,14 +44097,14 @@
   "repo": "jamescherti/flymake-bashate.el",
   "unstable": {
    "version": [
-    20241202,
-    1536
+    20250121,
+    2019
    ],
    "deps": [
     "flymake-quickdef"
    ],
-   "commit": "b3a1031f95b1521b7b12f069914c9f8b004372fc",
-   "sha256": "12lwc81d149dyzwvjqm4ibj1k8vf88qs0m9qq661c5jcxchzz7br"
+   "commit": "dc5cb9efb73f1e5b0f5504d1abf0ab37822c0b97",
+   "sha256": "0zkggbppl5akrp8vsz1nw01dmkd1jmdahvi3x4jfkrfn4ll1ghyv"
   },
   "stable": {
    "version": [
@@ -45266,20 +45277,20 @@
  },
  {
   "ename": "flymake-relint",
-  "commit": "955201925a17e1259eb17872c772701620c43003",
-  "sha256": "1p67r3g8pk3fq7kqfh37k4vizpkvhs5daiq3406ljyp5q3nscij8",
+  "commit": "3b0fd7ee4e58efb4c57187d0fa889f2e526fedcc",
+  "sha256": "0gnrpbdsvwp2bfakzrk442lhicy5llli8mlir5hzggzp0fdbjlk8",
   "fetcher": "github",
-  "repo": "liuyinz/flymake-relint",
+  "repo": "eki3z/flymake-relint",
   "unstable": {
    "version": [
-    20230803,
-    120
+    20250123,
+    2108
    ],
    "deps": [
     "relint"
    ],
-   "commit": "cded537b8208e87632e1fb5b9bdc819a736eb9a3",
-   "sha256": "17p3ffbjv362gbncajfpj3113h1iaz0hd7zq6svfwqhd22075xg6"
+   "commit": "7fd3dabe4fdc258aaf18abbe70e46f49f2fe6b69",
+   "sha256": "07vnwx0dbhsx98lfqr9jzq0fy5kbfa7biiws4702v3ipn5f0779a"
   }
  },
  {
@@ -45986,11 +45997,11 @@
   "repo": "jaalto/project-emacs--folding-mode",
   "unstable": {
    "version": [
-    20240308,
-    334
+    20250120,
+    1132
    ],
-   "commit": "b27c4a1d19e8b91777be0e346cc0ed7c73e2c446",
-   "sha256": "06g07ndxkz1nrbar95aa1vwp0jdz22x4l1j6mx0pllfwffaxn5xb"
+   "commit": "443b826c76a4938fc0961298ff0e6c924c723ed7",
+   "sha256": "05z1xg474mar77wax2lxlf35461w2wk0bwkg79c671wcsgjixvdw"
   }
  },
  {
@@ -46270,24 +46281,24 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20250101,
-    1813
+    20250126,
+    1750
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
+   "commit": "839dc74b5e8e90e79f1527f75e7242ae2feac973",
+   "sha256": "13gyhamhd4nhygpi5hxfgv9k7lhcz3malzdsvd6qxbmabh8rwhq8"
   },
   "stable": {
    "version": [
@@ -46993,11 +47004,11 @@
   "repo": "pdo/frimacs",
   "unstable": {
    "version": [
-    20230805,
-    1731
+    20250125,
+    1556
    ],
-   "commit": "0ff73440dcaced28cf35e5e542c8936702395185",
-   "sha256": "0qnxsggq14fs06f70sm9b5wv799hqnqqp769b5rvv950qck0hfhq"
+   "commit": "8585ab33b109c977f3f05bea49ca8ff148df878a",
+   "sha256": "07x9x0zz3k0vb20m9bxy3fhs5d69ipv4ply3d8jswk95xxcyd024"
   }
  },
  {
@@ -47702,11 +47713,11 @@
   "stable": {
    "version": [
     1,
-    1,
+    3,
     0
    ],
-   "commit": "303af57dd2ae0fc1363a3d1a84d475167f58c84a",
-   "sha256": "1q9bz294bc6bplwfrfzsczh444v9152wv7zm2l1pcpwv8n8581p6"
+   "commit": "b85bf10552561ca687633d73070efbcb1e2ce2b8",
+   "sha256": "1hqbyd0ig3vabx59sz93p4rxjgiwv5d3kkn21xkg0zsizdx5h9q0"
   }
  },
  {
@@ -47863,14 +47874,14 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20240907,
-    2235
+    20250119,
+    1424
    ],
    "deps": [
     "project"
    ],
-   "commit": "32196db8f8ddab071565a5ae6d799ada4f8fbe6b",
-   "sha256": "13r87v4aqrdsk62jwp0ywnl0ih51fvgskygg9r6pr9cxswddfaim"
+   "commit": "c1c27072a46a959fa28f963c5e381e219916f85a",
+   "sha256": "0i8pghyfza3mwfb4gc8lr6wya3s4z8k3264wnrxb9v7m1m5bal3w"
   },
   "stable": {
    "version": [
@@ -48418,16 +48429,16 @@
   "repo": "twmr/gerrit.el",
   "unstable": {
    "version": [
-    20241218,
-    820
+    20250112,
+    802
    ],
    "deps": [
     "dash",
     "magit",
     "s"
    ],
-   "commit": "62ebf2b3d32b9a235103d12e1b131b0c3f42a10c",
-   "sha256": "0zzzm89s11b3zv3s8l5j5xhnmzzpv4qridqgszi19krgw37adb8h"
+   "commit": "69e12cee9da6b08a87039e247c069a099539cb19",
+   "sha256": "1bv76q574gpfnqzmb3z99xzfbkpndkvmq0fyd80y07ply9w9mb95"
   }
  },
  {
@@ -48726,16 +48737,17 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20241208,
-    2219
+    20250123,
+    1204
    ],
    "deps": [
     "compat",
     "let-alist",
+    "llama",
     "treepy"
    ],
-   "commit": "97edaf450ef74f40e6c0bd6a35ebd3fcb710ca4d",
-   "sha256": "1dlvhpwz4i2z70xh4rzkq8d1wfhbc6n0hp17kdwsy5x5d891dczi"
+   "commit": "02a83b5560114a18e7c3f79c7f3b356c11d46ee7",
+   "sha256": "1x1k3lyq63gynalx7parmz5x4qk8ls9gywwlpb1jz764kwz34nr8"
   },
   "stable": {
    "version": [
@@ -49079,34 +49091,34 @@
  },
  {
   "ename": "git-cliff",
-  "commit": "ed389b952e88592ea8a5d60e5154dbfc07e612b6",
-  "sha256": "1ry26aap3yj2nkvs9wp580rgh73qxam4nnimjv7csj601gaagni0",
+  "commit": "3b0fd7ee4e58efb4c57187d0fa889f2e526fedcc",
+  "sha256": "0gaxgw511b86n9afqcxhkrvnz0ygh5qyfnc00wrfb7ml7imq1b3f",
   "fetcher": "github",
-  "repo": "liuyinz/git-cliff.el",
+  "repo": "eki3z/git-cliff.el",
   "unstable": {
    "version": [
-    20250102,
-    1432
+    20250123,
+    1912
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "1a8bed36236338815d5f3c1420d4e6ac9a88ca0f",
-   "sha256": "1s1iq1cnhqn5xh50dcbc7ppl9706ajri9j5dz6sjss5wp0v0n2lb"
+   "commit": "936095b416edecd999a013e3cc0aab9a6050bdde",
+   "sha256": "0cwaqq597dw8zgmd06kxlcbvgvhz4g5xxdi8lknj4dxh7a5av3qp"
   },
   "stable": {
    "version": [
+    1,
     0,
-    9,
     0
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "cc03ce1e7dcf6fd139453ef2cba02fcf98acd6a7",
-   "sha256": "0c6pz4wcr1fkymnb1gx19n8qr48zl0nhlz262r4i6rbp1838507m"
+   "commit": "936095b416edecd999a013e3cc0aab9a6050bdde",
+   "sha256": "0cwaqq597dw8zgmd06kxlcbvgvhz4g5xxdi8lknj4dxh7a5av3qp"
   }
  },
  {
@@ -50574,16 +50586,16 @@
   "url": "https://git.thanosapollo.org/gnosis",
   "unstable": {
    "version": [
-    20241211,
-    1054
+    20241212,
+    147
    ],
    "deps": [
     "compat",
     "emacsql",
     "transient"
    ],
-   "commit": "852c3e25eda24471100ea210f7b0ecbb0225136f",
-   "sha256": "1ccx49f8lh94any0m246wnna7xcb8zhjmsw9c16g9qk6gmzv9fng"
+   "commit": "263075f83498b387161fef3e82b8b6f3619ff77a",
+   "sha256": "1z4mj8wjmv2d23mznjvcr9aqrz9xjlmq5kvldz0nbc2vx0bny1yh"
   },
   "stable": {
    "version": [
@@ -51301,28 +51313,28 @@
   "repo": "grafov/go-playground",
   "unstable": {
    "version": [
-    20240322,
-    17
+    20250107,
+    2014
    ],
    "deps": [
     "go-mode",
     "gotest"
    ],
-   "commit": "52227ad154249fc0df2e8a53fa9e2c76c5a6fc76",
-   "sha256": "0c45dmg6xb37baly5s903zbdiv0hw0kb2y2226g1yyfh8hsgw7dk"
+   "commit": "e4b9a82a11bc1a368eb517185813904c76d05336",
+   "sha256": "1kwy8wkj5m31z51zkaw5lmgg13jv1zxq091pzkbfkc9f2r75yhkb"
   },
   "stable": {
    "version": [
     1,
-    9,
+    10,
     0
    ],
    "deps": [
     "go-mode",
     "gotest"
    ],
-   "commit": "52227ad154249fc0df2e8a53fa9e2c76c5a6fc76",
-   "sha256": "0c45dmg6xb37baly5s903zbdiv0hw0kb2y2226g1yyfh8hsgw7dk"
+   "commit": "e4b9a82a11bc1a368eb517185813904c76d05336",
+   "sha256": "1kwy8wkj5m31z51zkaw5lmgg13jv1zxq091pzkbfkc9f2r75yhkb"
   }
  },
  {
@@ -51861,14 +51873,14 @@
   "repo": "atykhonov/google-translate",
   "unstable": {
    "version": [
-    20220921,
-    245
+    20250115,
+    609
    ],
    "deps": [
     "popup"
    ],
-   "commit": "e60dd6eeb9cdb931d9d8bfbefc29a48ef9a21bd9",
-   "sha256": "07w3vcinb4wzcancfmhi7ips6dr2lg6va1xlm74kvk5n8vqafp8a"
+   "commit": "e84599df7c70870b33dd6c902b527d7f78310815",
+   "sha256": "1g098rbqqi26bvn0a8cpxwjx3z603n9zn7fakpnrgzz96vqhfxgx"
   },
   "stable": {
    "version": [
@@ -52151,7 +52163,7 @@
    "version": [
     0,
     47,
-    0
+    1
    ],
    "deps": [
     "dash",
@@ -52159,8 +52171,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "95396cdfbb5ce4929e5fc1cf8d3e191408e319b4",
-   "sha256": "177v3lqhaf2yjkl416g3iimf5sz42vn1j31wldmvadk2risxxi9p"
+   "commit": "f84160224997985dcf92e45f546a2d9f12e1dc74",
+   "sha256": "09nm4q6yn394ndby6x86giiz1wsfx968s3g1gih0wxnckc3k31vr"
   }
  },
  {
@@ -52210,11 +52222,11 @@
   "repo": "brownts/gpr-ts-mode",
   "unstable": {
    "version": [
-    20241212,
-    104
+    20250111,
+    1503
    ],
-   "commit": "4790595bb0a6108a27ee8600dd36dc10d3c9afea",
-   "sha256": "0wv2xshr5ws2v1c5p4jyqp1ad7panm96kzi0qfjgng4kfvvsfxb6"
+   "commit": "b8aeca2c8fd5ed370dad0676da8f380627c916d5",
+   "sha256": "1aczmvyaa0z5z4bxr87k8v3vs915331kccc85y2jm99rc3786r1q"
   }
  },
  {
@@ -52243,11 +52255,11 @@
   "repo": "stuhlmueller/gpt.el",
   "unstable": {
    "version": [
-    20241208,
-    1724
+    20250112,
+    2218
    ],
-   "commit": "3575afcb3c379f9067ab80eefe696f3758564397",
-   "sha256": "0q836g45kwz7a6qrpjk771si3a8rbfvfx376syffvwxb5kmw38h1"
+   "commit": "781c08949d95b49a4342c5cb6035e2ae2732040b",
+   "sha256": "0bykdilh3ykh8xsagjh6gwywihrfql444ya1r63lbak2vamxvvx6"
   }
  },
  {
@@ -52314,15 +52326,15 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20250103,
-    1837
+    20250127,
+    9
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "7ac9201b84f3d132dce0094d135a525ebcfafa12",
-   "sha256": "079yk4mn0ahwlc7vv4w3bvdqm4nvs3gm9wch9xds80dlpgvyl85m"
+   "commit": "de0dedbe31703e2235278868821a3cc364061f74",
+   "sha256": "1q0kgl1i7dqdh0h7hwxv9msc7jd43xph8d23l5b0cfb96q8h2375"
   },
   "stable": {
    "version": [
@@ -52809,15 +52821,15 @@
   "repo": "michelangelo-rodriguez/greader",
   "unstable": {
    "version": [
-    20241231,
-    2331
+    20250106,
+    1838
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "a7a8d4adc4f4590669cb8cbad086db12d831ad82",
-   "sha256": "0k954p27g6i0ing3gbkzx40g3wisd6wy5p2fjcmq4xxqn18icv20"
+   "commit": "6db9710e60f3d7bd85ab6c3e95bf9f9ab208b2a9",
+   "sha256": "1d3a6bma7inv1sqbg9pfqh8zv9y7akf5v5swl407l44snj9gis5x"
   }
  },
  {
@@ -52966,11 +52978,11 @@
   "repo": "seagle0128/grip-mode",
   "unstable": {
    "version": [
-    20250104,
-    1058
+    20250123,
+    1407
    ],
-   "commit": "df0ba7589db7c54c4b68bd6a96a246676d7893c3",
-   "sha256": "0kmvc7yk9p04iz0jzg0iqa9m2q4v91q9yrl4y6vsmm45diy7r60z"
+   "commit": "008a8bb829045113848f504269221fbb76180cab",
+   "sha256": "0injp6mxb6cyngf61nlg7vdim36brlplcpaijbyf6c4x0dfy8cy2"
   },
   "stable": {
    "version": [
@@ -53159,26 +53171,26 @@
   "repo": "greduan/emacs-theme-gruvbox",
   "unstable": {
    "version": [
-    20240615,
-    432
+    20250117,
+    222
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "d2404eb157845536b111999a4332d58a4867427e",
-   "sha256": "1bnmp9nbpsrnxhn6v81533xcb9hx043wf86n5hwj9mpacl5ic33y"
+   "commit": "6cbf80b6cde3c2390502dc94a911ab7378495249",
+   "sha256": "0w86zp5hvj7s8irb2y4rcggm8m5znljlv53vqhwzfv87piyqbl61"
   },
   "stable": {
    "version": [
     1,
     30,
-    1
+    2
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "3177b458dcbd5db6135a8d57fd5b765131e4da6a",
-   "sha256": "0dgjf86i8179l1nsjyc20chysqmy8yhphpd5lzv2ypx79l4z3jka"
+   "commit": "d2404eb157845536b111999a4332d58a4867427e",
+   "sha256": "1bnmp9nbpsrnxhn6v81533xcb9hx043wf86n5hwj9mpacl5ic33y"
   }
  },
  {
@@ -53698,11 +53710,11 @@
   "repo": "idlip/haki",
   "unstable": {
    "version": [
-    20241204,
-    736
+    20250119,
+    823
    ],
-   "commit": "0609b1bb31340419a458618cc9909f6ba0351357",
-   "sha256": "0br510904vfq12g464b14h4a6rbiphhn9i9qa37msgfzl78q6mac"
+   "commit": "38ab81334e11dd11c797aa724149b7cb1fa8eafa",
+   "sha256": "0n67a098cxkacrymk15vjq487rd8wcc1d9ly6ynbysiz6b5nr5s1"
   }
  },
  {
@@ -54211,11 +54223,11 @@
   "repo": "haskell/haskell-mode",
   "unstable": {
    "version": [
-    20241111,
-    1514
+    20250116,
+    1954
    ],
-   "commit": "1a285fc4c50ca74bb5cd9b2a8c1a46a64a77384a",
-   "sha256": "13z6bvhg8lflk0y42x5pjdfkxyy8nvd2xxx6jbfydwq4a87n3gbi"
+   "commit": "4cec530008ef4054826eb1b55d6b26ae8e2807c0",
+   "sha256": "1h8sba2jyypd9g4wc84c8mmdbx2b0gcvzpxbxvjj12i427qs1fhw"
   },
   "stable": {
    "version": [
@@ -54530,15 +54542,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20250104,
-    1759
+    20250123,
+    1459
    ],
    "deps": [
     "helm-core",
     "wfnames"
    ],
-   "commit": "3372d13b928ffc3977516eb5a397ab3a555559ce",
-   "sha256": "0156kjcyx7s34clz3m2qbfsn6ysvj0savwxlqd2lp5x3bqavyyz5"
+   "commit": "87de3fd4d1eaf71c51f68863a9c1848c42a8be17",
+   "sha256": "1kvi742kaj298g8qd59gq4510wq8c00l0fydh479npqn6hh1rwv2"
   },
   "stable": {
    "version": [
@@ -55419,14 +55431,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20250104,
-    1025
+    20250126,
+    757
    ],
    "deps": [
     "async"
    ],
-   "commit": "01b50bc4e427bb9e16581da2ddf34848297b5c59",
-   "sha256": "0v3s9nn28w5rgkgk2ivlazv3z5kl7had81pc2q1k6ffr7g9dkjr1"
+   "commit": "b30d1f3e3bf2e5db6fbc48f5535c501504d8b735",
+   "sha256": "0jz7vfc7qgvdp2v320hxzlk7xz8palp3mw0dasfgixf4g8liics2"
   },
   "stable": {
    "version": [
@@ -57812,16 +57824,16 @@
   "repo": "bbatsov/helm-projectile",
   "unstable": {
    "version": [
-    20231023,
-    1425
+    20250126,
+    623
    ],
    "deps": [
     "cl-lib",
     "helm",
     "projectile"
    ],
-   "commit": "e2e38825c975269a4971df25e79b2ae98929624e",
-   "sha256": "1q1699qqalgd3pkdhl4bijn9zv2l2bsazjgaiyi2yzmk9ksjwiiq"
+   "commit": "9db797615e090b134ad53acbfe074482bbd52124",
+   "sha256": "0ca0w3xvqbpljm7aw15spasfkwpmzyx3xgq6hdkjrh0yb09f0za4"
   },
   "stable": {
    "version": [
@@ -60066,11 +60078,11 @@
   "repo": "bdsatish/hindu-calendar",
   "unstable": {
    "version": [
-    20241220,
-    1951
+    20250126,
+    743
    ],
-   "commit": "057fd579c5d3ca69a11d130bf7972efc9fe2e83a",
-   "sha256": "0v1srz1727bdxg3n96gvcz307majj2yb8hpp15wz53irgbpf9y82"
+   "commit": "83466761789adc230ec3b586cc08bb70eadf5616",
+   "sha256": "1pvrzzwhf265k8rmsk0xdx3dbhr8c11qw2xlipx4rzs9yh6i0hw6"
   }
  },
  {
@@ -60278,11 +60290,11 @@
   "repo": "ideasman42/emacs-hl-block-mode",
   "unstable": {
    "version": [
-    20241208,
-    459
+    20250113,
+    1242
    ],
-   "commit": "e13222b70dcce09400c98e028bb9159148c1a6b4",
-   "sha256": "04im0qkb1nx9vygqi5g7w995fc486dpm986pg5s5cbi5l0a3irkl"
+   "commit": "4823c96d0a0d21e73fcf7a6cfcceba693d84e87d",
+   "sha256": "128y26v9gn2hg1pdniw0r8a63z7n6iz0wazb9d6688ac32wxy719"
   }
  },
  {
@@ -60311,11 +60323,29 @@
   "repo": "ideasman42/emacs-hl-indent-scope",
   "unstable": {
    "version": [
-    20240422,
-    204
+    20250121,
+    2358
    ],
-   "commit": "b7816f73c1000975835ac28f54f8ecfc6648c0dc",
-   "sha256": "1jl1ica2idnrzcz7m1llvg6rak8kgdvjg7m3ymhlfbai2jycnw9f"
+   "commit": "3f88fbc324d6b164643b302d36db598721423a1d",
+   "sha256": "03pfwl3lrcdby9c8l1d35phipxak06aa5ly1fqz96gvkbcyv9b6n"
+  }
+ },
+ {
+  "ename": "hl-printf",
+  "commit": "868b39518d0b92258017d2a5eaa8abd712e6a80e",
+  "sha256": "1cqa338py4kqh642a42d005cfr3hjn27cw8nvbqhsbyv37cwhsa9",
+  "fetcher": "github",
+  "repo": "8dcc/hl-printf.el",
+  "unstable": {
+   "version": [
+    20250121,
+    1818
+   ],
+   "deps": [
+    "compat"
+   ],
+   "commit": "8b16339f96bc33ab471fd8d6e7861e867000b9d9",
+   "sha256": "06sjbj0cy6k27kyvhfd30jr94l5sd493zkf0w4046szny5ixczk4"
   }
  },
  {
@@ -60363,26 +60393,26 @@
   "repo": "tarsius/hl-todo",
   "unstable": {
    "version": [
-    20240805,
-    1444
+    20250105,
+    1956
    ],
    "deps": [
     "compat"
    ],
-   "commit": "82eba6b8f7b5a4cbcf22436d5c5b88fb3134f57e",
-   "sha256": "00x17bcpdp7xa49jf2np77s8rxk6q8wb0rhfwmbg52z5y61gl7f8"
+   "commit": "fb692ec0923bcd98eaa8760127921aca61db8e1e",
+   "sha256": "0py936brc7kwggzcxi8mdndpgphzrxdd3ig9hbjlccs9ihwq3hi4"
   },
   "stable": {
    "version": [
     3,
     8,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "82eba6b8f7b5a4cbcf22436d5c5b88fb3134f57e",
-   "sha256": "00x17bcpdp7xa49jf2np77s8rxk6q8wb0rhfwmbg52z5y61gl7f8"
+   "commit": "fb692ec0923bcd98eaa8760127921aca61db8e1e",
+   "sha256": "0py936brc7kwggzcxi8mdndpgphzrxdd3ig9hbjlccs9ihwq3hi4"
   }
  },
  {
@@ -60765,14 +60795,14 @@
   "repo": "kaorahi/howm",
   "unstable": {
    "version": [
-    20250103,
-    449
+    20250122,
+    1141
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "b1a3066f089cebda7932f8b2cd41fd6d8a68d364",
-   "sha256": "1vq2nw00s0fv739himswkgpci0b4mv77jkh8gp71mxahy3kvmvkz"
+   "commit": "f02a472ed2d79070b2ae84218051c7b066589743",
+   "sha256": "0a95qzaj7cfqdfy2l6fll8rgp5y4r1w80s772nd36kl8r8bw9ip8"
   },
   "stable": {
    "version": [
@@ -61392,11 +61422,11 @@
   "url": "https://git.savannah.gnu.org/git/hyperbole.git",
   "unstable": {
    "version": [
-    20250104,
-    2227
+    20250126,
+    1627
    ],
-   "commit": "14e002c3f1f405d26f69facb3fe9736a3d79e187",
-   "sha256": "09cbkjxrm7s6kxfq234m6cyy5cvdvg5znj88h5glf8h0jlsysqya"
+   "commit": "4694551e3eddc1ff097f66161a517537ebf9a252",
+   "sha256": "12bq7j24ndffxhjw8ry02lk32yzkyv1cvka5jsbwjswrj3y9pzzw"
   },
   "stable": {
    "version": [
@@ -61416,8 +61446,8 @@
   "repo": "ushin/hyperdrive.el",
   "unstable": {
    "version": [
-    20241101,
-    2353
+    20241223,
+    733
    ],
    "deps": [
     "compat",
@@ -61428,13 +61458,13 @@
     "taxy-magit-section",
     "transient"
    ],
-   "commit": "581752cad8bcd701c863b08a779e4ca982325cae",
-   "sha256": "0f6h20jq10b1drad7j3m7k47l6ddphm2s8fc2sc1cjlbhzn5q70j"
+   "commit": "9a25b7acbf1566007addf9396d359cb5c86f606f",
+   "sha256": "1s49r8cdk1pbc1ryc3h2lrd2zlk3ij7s3rwrl8lp9ckgarb0gxny"
   },
   "stable": {
    "version": [
     0,
-    4,
+    5,
     2
    ],
    "deps": [
@@ -61446,8 +61476,8 @@
     "taxy-magit-section",
     "transient"
    ],
-   "commit": "6b70954da945664ca798bf483f1d60e9d5859409",
-   "sha256": "1banr2v1gp9ng7ls32w5yavsb2mks7pazp9pn27570329nl40cy7"
+   "commit": "4dceb8e88160bd28e31f4b56f1e5c01138c8fcdc",
+   "sha256": "1fhg2733c2fbx6rp5hmyikxaw9a2aqvkc4mn32g2grvgn5rx95jc"
   }
  },
  {
@@ -62844,11 +62874,11 @@
   "repo": "QiangF/imbot",
   "unstable": {
    "version": [
-    20250102,
-    1113
+    20250108,
+    1419
    ],
-   "commit": "d0fe4aca029e251d00102107c3747b41376c32c6",
-   "sha256": "1ywfy009ir90iiza9nig2p241zmypbzf488m20lxrabcxx7qnzq4"
+   "commit": "3d4d5b0e73981a5249bcedfabd6bb188a1283075",
+   "sha256": "0smy2pnl8czqgr70zhrz3l6p5vi877y9hlws3izww2gnnvv4xrvb"
   }
  },
  {
@@ -63010,20 +63040,20 @@
   "repo": "petergardfjall/emacs-immaterial-theme",
   "unstable": {
    "version": [
-    20241230,
-    756
+    20250124,
+    826
    ],
-   "commit": "de29da5f47e4508c31439d4c29ea57d0659c19df",
-   "sha256": "1vmscxm26g8fy05b0rrhqwdqyjcqdfbilz5mflaiwrlag55r9ir6"
+   "commit": "cbfe12f95d05d56929dad6b0f996089288fb9eae",
+   "sha256": "11i1xkh7sva5dlqrxylrzjk8j5qhh5x1ml13n23yp6zvd4b63z00"
   },
   "stable": {
    "version": [
     0,
     9,
-    3
+    4
    ],
-   "commit": "de29da5f47e4508c31439d4c29ea57d0659c19df",
-   "sha256": "1vmscxm26g8fy05b0rrhqwdqyjcqdfbilz5mflaiwrlag55r9ir6"
+   "commit": "cbfe12f95d05d56929dad6b0f996089288fb9eae",
+   "sha256": "11i1xkh7sva5dlqrxylrzjk8j5qhh5x1ml13n23yp6zvd4b63z00"
   }
  },
  {
@@ -63866,11 +63896,11 @@
   "repo": "jamescherti/inhibit-mouse.el",
   "unstable": {
    "version": [
-    20241203,
-    153
+    20250121,
+    2019
    ],
-   "commit": "436cc1b764873771955ee239c63f5db37f7acc22",
-   "sha256": "0j4xjxs74liz01cs5gqnl2bh50y161zj8q8c74c43wy8qy96p2gm"
+   "commit": "8f03a8f6ca8c980e7d90c6ea4cb308fd6ea3e24a",
+   "sha256": "0fkg75zm2mbdn7pv51m8vzcqmyf0g0pkb0cchzra22f8sycgbplv"
   },
   "stable": {
    "version": [
@@ -64995,19 +65025,19 @@
   "repo": "doublep/iter2",
   "unstable": {
    "version": [
-    20250104,
-    2139
+    20250110,
+    2005
    ],
-   "commit": "b4657712a6680886c963025f48798a5f1620d236",
-   "sha256": "0y4azqxpl9pnlxxwmkryasvlzfsmg8scvb9bzig0v2sqvlp1h136"
+   "commit": "727cdbc0b8a3c7e59d00c7e2ddd61694110be943",
+   "sha256": "05acp6rm98jsxf5j426xd22f4p2mrwipa5wdf9pv9mbnig6l9mjg"
   },
   "stable": {
    "version": [
-    1,
-    4
+    2,
+    0
    ],
-   "commit": "37913b80fb7a2b6c265378c55ea50d502f2cce77",
-   "sha256": "1k0n35vxcvvy8c2yih24c8gjc4bqd5lawda0zz62c5kgksgn87ri"
+   "commit": "8b3fb215d22161f303ecd6c96c0693b96bda3c4c",
+   "sha256": "17rraqidypxypmvqrh8k0ja57is178q72p6fxj3wlp7mbld1hcp3"
   }
  },
  {
@@ -65073,11 +65103,11 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20240829,
-    1723
+    20250109,
+    1452
    ],
-   "commit": "8dc02d5b725f78d1f80904807b46f5406f129674",
-   "sha256": "10gggaddmny3jgvppmka854cbf4ifv5gljdlhqyww6g7zlhwz48d"
+   "commit": "abb9e1e5649bcd078a2a75bcb27abb42311b4f86",
+   "sha256": "15h0sfng2w7rxm90kr4gfwcq9n9z7dkxak4ix7nsd3m0n6am51wy"
   },
   "stable": {
    "version": [
@@ -66811,14 +66841,14 @@
   "repo": "minad/jinx",
   "unstable": {
    "version": [
-    20250101,
-    920
+    20250125,
+    1947
    ],
    "deps": [
     "compat"
    ],
-   "commit": "8407ed958001f6a4718f225737665e50e6666dbf",
-   "sha256": "16830ax1ijy451ikahg1vxadbmjm414jqg2wpkkj36qz0ia6jq4j"
+   "commit": "bbda659a74dd9e05ccb28b04efa309338122c950",
+   "sha256": "1xc8p06m2aldr96s7yqjmlql0q33kqzddj0sf21sz1wvfa137zm9"
   },
   "stable": {
    "version": [
@@ -67083,11 +67113,11 @@
   "repo": "ljos/jq-mode",
   "unstable": {
    "version": [
-    20240528,
-    752
+    20250113,
+    1214
    ],
-   "commit": "a0f79eba786d46f01aeabb5913aadc337e985d6c",
-   "sha256": "0x2rgy5f55zrgmcg4rz2ivrb8pws1v5yyy69bfkbqqggniplh5y8"
+   "commit": "eeb86b4d5ad823e97bd19979fcb22d0aa90ff07b",
+   "sha256": "1pcrx8vdb4vvvgg8x2jlw7dd1qs6zzmcc90v89bsx3bsv5vanarp"
   },
   "stable": {
    "version": [
@@ -68044,14 +68074,14 @@
   "repo": "JuliaEditorSupport/julia-ts-mode",
   "unstable": {
    "version": [
-    20230921,
-    1433
+    20250115,
+    1449
    ],
    "deps": [
     "julia-mode"
    ],
-   "commit": "44260b265359c7ed4052398e099ad019ce899109",
-   "sha256": "0wv3pk08278f47bivh17c1gwd7xyybxr5np3pdr5i6fyw0pk4cwm"
+   "commit": "d693c6b35d3aed986b2700a3b5f910de12d6c53c",
+   "sha256": "0jg59d6q4lab2p5d2f8yp95xpbqkc614ayl137mv14l5apgayvbc"
   },
   "stable": {
    "version": [
@@ -68751,28 +68781,28 @@
   "repo": "ogdenwebb/emacs-kaolin-themes",
   "unstable": {
    "version": [
-    20250104,
-    708
+    20250122,
+    1521
    ],
    "deps": [
     "autothemer",
     "cl-lib"
    ],
-   "commit": "fc43da84f4f786f30ee7f34fa4ceda64f2246074",
-   "sha256": "0akvlrsj2x7112vjd61zx3vii5ni4wm02wi8c6dav4yy1xq2y128"
+   "commit": "0411236811220cad845b8f80ebe73e4a0317af05",
+   "sha256": "1f6wd5vm9p9nwa8km72g8c4g5q2cz915qxrjyjrjhgpp32pfq33d"
   },
   "stable": {
    "version": [
     1,
     7,
-    1
+    2
    ],
    "deps": [
     "autothemer",
     "cl-lib"
    ],
-   "commit": "343ad8cd73c7509af2ea7af5eb856ece97dee7a3",
-   "sha256": "0s4pnb8wblnj0kpqd35b6z7b719p7rfs0n2qcs6l8wyd8f3xdzwa"
+   "commit": "0411236811220cad845b8f80ebe73e4a0317af05",
+   "sha256": "1f6wd5vm9p9nwa8km72g8c4g5q2cz915qxrjyjrjhgpp32pfq33d"
   }
  },
  {
@@ -68950,8 +68980,8 @@
   "repo": "jinnovation/kele.el",
   "unstable": {
    "version": [
-    20240927,
-    2129
+    20250112,
+    2243
    ],
    "deps": [
     "async",
@@ -68963,8 +68993,8 @@
     "s",
     "yaml"
    ],
-   "commit": "09c465a5d34ecc5d97f958e05d8c352e6fdbd62d",
-   "sha256": "0309dfvbb5wwr2k8rs1rpp758kz2q52s0g8g24k9mlblqlldq447"
+   "commit": "1d23e6a18a031466a2c41f72d0e2f67b5cc45373",
+   "sha256": "1vhhjy7wz6cazi4qfnraxl6km611cyb9gfynya2hmpmjkhdmg7b2"
   },
   "stable": {
    "version": [
@@ -69503,28 +69533,28 @@
   "repo": "khoj-ai/khoj",
   "unstable": {
    "version": [
-    20241229,
-    1839
+    20250123,
+    542
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "8f69eb949bb0ab79e2c74aa18e77f82420e9fbe6",
-   "sha256": "1ymz2p9yanblpg3v7l9l990s8dgwayjcicgkh8x6dvsrq2afqvfq"
+   "commit": "a3b5ec4737c1acf52738d803bc98d5d936e6abeb",
+   "sha256": "0z7b9wkjlhaak4dd3aqh79l4pqz576ls6z1gqgfryp1map93pcf6"
   },
   "stable": {
    "version": [
     1,
-    33,
-    0
+    35,
+    2
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "8f69eb949bb0ab79e2c74aa18e77f82420e9fbe6",
-   "sha256": "1ymz2p9yanblpg3v7l9l990s8dgwayjcicgkh8x6dvsrq2afqvfq"
+   "commit": "a3b5ec4737c1acf52738d803bc98d5d936e6abeb",
+   "sha256": "0z7b9wkjlhaak4dd3aqh79l4pqz576ls6z1gqgfryp1map93pcf6"
   }
  },
  {
@@ -69791,11 +69821,11 @@
   "repo": "WammKD/emacs-klere-theme",
   "unstable": {
    "version": [
-    20240815,
-    454
+    20250112,
+    951
    ],
-   "commit": "fec81fb9925cbcc4472f34ca9625ee310802cbf3",
-   "sha256": "04kv6mca1j1h90l1jg7abwnwn6q5a193d4r51jv2j8cs9pi6rrfy"
+   "commit": "2c112c425376293ae05909dce1c39b2efe2f5740",
+   "sha256": "02xga3b5xm7rdr06f1fxlwznjzkm15vysykl9v6v32c4ck5q4msz"
   }
  },
  {
@@ -70006,6 +70036,29 @@
    "sha256": "1achcr3v0d85narnxqpbfxy9qfk537kl83wiq5lyfy3lwqqf7dmp"
   }
  },
+ {
+  "ename": "kql-mode",
+  "commit": "5d19c597b4fc8268cebd316e3dbb3d57f9b9b1ba",
+  "sha256": "0adgyb6vizkmashn0xk6axxhl33s6lf94ly9l4x07k7d6fqwhpvs",
+  "fetcher": "gitlab",
+  "repo": "aimebertrand/kql-mode",
+  "unstable": {
+   "version": [
+    20250126,
+    2159
+   ],
+   "commit": "e7504518e0febabeef48b165aab75c905e6dd81a",
+   "sha256": "1g6clq23nrigvigr2v0adr6j3pkq6srxqg8ya6zr4sdasl7s7ags"
+  },
+  "stable": {
+   "version": [
+    0,
+    3
+   ],
+   "commit": "3833e5d0c95ceca9b1b5ecc3ef379d184b734f04",
+   "sha256": "1g6clq23nrigvigr2v0adr6j3pkq6srxqg8ya6zr4sdasl7s7ags"
+  }
+ },
  {
   "ename": "kroman",
   "commit": "ff990cb7ff2c10c3d6c97b820c9eaad7c4e86b11",
@@ -70121,8 +70174,8 @@
   "repo": "abrochard/kubel",
   "unstable": {
    "version": [
-    20241110,
-    1456
+    20250110,
+    1811
    ],
    "deps": [
     "dash",
@@ -70130,8 +70183,8 @@
     "transient",
     "yaml-mode"
    ],
-   "commit": "52d1bbdb74fd885b32188784144bb84b980da5e1",
-   "sha256": "0vcb5svjr7fp96z4svpg1wpb370c5m94chrbckpd7xigzg3n9win"
+   "commit": "d587d6a09faa4add084847643821ec1aa60882d5",
+   "sha256": "19s4jc0ml22di47c7fz51bk24b56mzwrfgkba0k3qcpjhjrnv51f"
   },
   "stable": {
    "version": [
@@ -70412,8 +70465,8 @@
   "repo": "isamert/lab.el",
   "unstable": {
    "version": [
-    20241229,
-    2148
+    20250121,
+    1920
    ],
    "deps": [
     "async-await",
@@ -70424,14 +70477,14 @@
     "request",
     "s"
    ],
-   "commit": "7552236f24f704a83ed2c8b8a53f59af312a844e",
-   "sha256": "1mrwqdf5xkv03458jd82v95a965ha6f4jgp0daxjsj2980nv7nx4"
+   "commit": "17614c9becbb4d52075ccb5bac66ea51895e9e3a",
+   "sha256": "0wfjbk679r8qj5lng8wg3d3b6ss9w5979chihzk62z5lbn5g9pf6"
   },
   "stable": {
    "version": [
     2,
-    1,
-    1
+    2,
+    2
    ],
    "deps": [
     "async-await",
@@ -70442,8 +70495,8 @@
     "request",
     "s"
    ],
-   "commit": "1edebf13309b39a2b0299115e011c751310fa158",
-   "sha256": "1majirap2aqc9ch9d7rzkb7k2az3a8aaaq60f4q9izpdn5pi3wkd"
+   "commit": "17614c9becbb4d52075ccb5bac66ea51895e9e3a",
+   "sha256": "0wfjbk679r8qj5lng8wg3d3b6ss9w5979chihzk62z5lbn5g9pf6"
   }
  },
  {
@@ -70532,16 +70585,16 @@
   "repo": "Deducteam/lambdapi",
   "unstable": {
    "version": [
-    20250102,
-    959
+    20250125,
+    1144
    ],
    "deps": [
     "eglot",
     "highlight",
     "math-symbol-lists"
    ],
-   "commit": "15d4eeaeefd33f44a8e6258dc905dacdb731cacc",
-   "sha256": "0yng70df2rk57bs9l0h69fim9ivd0whvmwvgygxc1d8rrlmhnx8y"
+   "commit": "20749ec0c9e9ff2135dcc474f53c7bb78bff7c8e",
+   "sha256": "1q2ms06g2y47kqjhmf3zrb9wpb1imnk6hlkysl7gl3glxhkakdbf"
   },
   "stable": {
    "version": [
@@ -71217,14 +71270,14 @@
   "repo": "AnselmC/le-gpt.el",
   "unstable": {
    "version": [
-    20241218,
-    909
+    20250125,
+    1952
    ],
    "deps": [
     "markdown-mode"
    ],
-   "commit": "07c7bce41e33eda70c1d2023f6c96fe4428097a8",
-   "sha256": "15vggpcy1c7gclbkwq72ljf8bnmsldvnxhwvmjwf386948d0hz5c"
+   "commit": "f880e6f7529a080599aadaedebdb88884849d01c",
+   "sha256": "1xm4sc9iv86cwral9fmndni67clyzl1rfsngh2gc1vkckcny3w27"
   }
  },
  {
@@ -71692,11 +71745,15 @@
   "repo": "mtenders/emacs-leo",
   "unstable": {
    "version": [
-    20220111,
-    1045
+    20250109,
+    1131
    ],
-   "commit": "9f6aeb9670241255c373432af7785c7b87cee290",
-   "sha256": "0z9am48c86a3463jvnbagl49csdg98288i0lnl113imba2w6kq0f"
+   "deps": [
+    "aio",
+    "s"
+   ],
+   "commit": "24020b11de5975f71f4b57efbb9ef874ec0bcd87",
+   "sha256": "0yrb6pwygvhkfrhy8liad8a67qlzd2ic6cbpx9z87k2rkri334kr"
   }
  },
  {
@@ -71783,20 +71840,20 @@
   "repo": "fniessen/emacs-leuven-theme",
   "unstable": {
    "version": [
-    20241224,
-    1031
+    20250119,
+    1708
    ],
-   "commit": "d784771770894bd27659cc9db252ee4578d228b6",
-   "sha256": "01ipwgg3klbq4pc1vpsg2042hlcgqlfp24rildb9ddqzhnfx6mlm"
+   "commit": "264ed5beac3ab6917d28dc38dae2bdb0a81e9af6",
+   "sha256": "11pv98060cdavfbz33by4ll188lnivfnppaqh8gdp2ympvfhqwf0"
   },
   "stable": {
    "version": [
     1,
-    2,
-    2
+    3,
+    0
    ],
-   "commit": "d784771770894bd27659cc9db252ee4578d228b6",
-   "sha256": "01ipwgg3klbq4pc1vpsg2042hlcgqlfp24rildb9ddqzhnfx6mlm"
+   "commit": "264ed5beac3ab6917d28dc38dae2bdb0a81e9af6",
+   "sha256": "11pv98060cdavfbz33by4ll188lnivfnppaqh8gdp2ympvfhqwf0"
   }
  },
  {
@@ -71880,11 +71937,11 @@
   "stable": {
    "version": [
     2,
-    1,
-    5
+    2,
+    0
    ],
-   "commit": "6616ce0127b564eadf05c2e8ef654668528fc675",
-   "sha256": "00k96ark82x63v28fa8qyc735a2v4c5q4grxf7wywrw1521fmnaz"
+   "commit": "716a6959e4f02d200273fdabb7e1900e0a4c6a8e",
+   "sha256": "1hjm1hy1s49gnxswp1hbl28pr1b8ghlghsixcasrh0ixam8l9fg3"
   }
  },
  {
@@ -73170,20 +73227,26 @@
   "repo": "tarsius/llama",
   "unstable": {
    "version": [
-    20250101,
-    1412
+    20250120,
+    2046
+   ],
+   "deps": [
+    "compat"
    ],
-   "commit": "07a47101ab2b0dab47094b369585443b89ac31c9",
-   "sha256": "1664y6b1djwfhj8iv0hac9y78nqs4hhakvp6f7js3m61hd5rizfp"
+   "commit": "0b6d79826f2cdc78fd7a0dcc4e59a4baca8c025b",
+   "sha256": "1zb3iqb1nks2y9i1033x4pa0kb7nb4jqwrcrkqrsq3w612213hkd"
   },
   "stable": {
    "version": [
     0,
-    4,
-    1
+    5,
+    0
+   ],
+   "deps": [
+    "compat"
    ],
-   "commit": "07a47101ab2b0dab47094b369585443b89ac31c9",
-   "sha256": "1664y6b1djwfhj8iv0hac9y78nqs4hhakvp6f7js3m61hd5rizfp"
+   "commit": "0b6d79826f2cdc78fd7a0dcc4e59a4baca8c025b",
+   "sha256": "1zb3iqb1nks2y9i1033x4pa0kb7nb4jqwrcrkqrsq3w612213hkd"
   }
  },
  {
@@ -73391,6 +73454,24 @@
    "sha256": "1ds9bvz6rq7vkw3vgl77arawkcf854sb5a57c77h849mgypj43wz"
   }
  },
+ {
+  "ename": "locs-and-refs",
+  "commit": "65dd8476e55631b5abbe52f97c085a1e7149099d",
+  "sha256": "07x3c8ks68qx0gi4hr6pd24ih0srvqk2yd57l0whhf82nbrlxgal",
+  "fetcher": "github",
+  "repo": "phf-1/locs-and-refs",
+  "unstable": {
+   "version": [
+    20250120,
+    835
+   ],
+   "deps": [
+    "pcre2el"
+   ],
+   "commit": "132abd4436c16ac02301e67d7afce9e5c935f30c",
+   "sha256": "0c7id5bmkl14a5akvim34qllaa1y4rcb7yhk05y61xzxypzp7r9g"
+  }
+ },
  {
   "ename": "lodgeit",
   "commit": "c82e72535aefade20e23e38931ca573e3459401e",
@@ -73764,14 +73845,14 @@
  },
  {
   "ename": "loopy",
-  "commit": "7f4e68f6feb5d0082580cc28f6184a6091e7c117",
-  "sha256": "1w4416vjbbba80bhcalpvr9ram1ijk3y9687525p3wicrfylx9s3",
+  "commit": "f43d9c8c9862f4f008af6206467c58ae4edfc4a8",
+  "sha256": "0zrib0gvzk3rnvskpwi5d3v4624lf4z7l8kg4dg944v0x5qgy8iy",
   "fetcher": "github",
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20250104,
-    2303
+    20250119,
+    135
    ],
    "deps": [
     "compat",
@@ -73779,13 +73860,13 @@
     "seq",
     "stream"
    ],
-   "commit": "95f7d12f0175519d86c40ecd8c5159dd7b99e540",
-   "sha256": "0j23c1k48dswa183vsw7vj95j0fp34dscjpnlynlas5ycrp8df2q"
+   "commit": "36f76980ea52a31a4c7682f7bd26c4baa32a1d4c",
+   "sha256": "0a0yjn5g8bsaaamc5374jw2wvs6mi7i5p77rd48xn4vmrb24h3b9"
   },
   "stable": {
    "version": [
     0,
-    13,
+    14,
     0
    ],
    "deps": [
@@ -73794,8 +73875,8 @@
     "seq",
     "stream"
    ],
-   "commit": "80a30903628bc8de36c51c966e6cf5b114001e47",
-   "sha256": "1yxgv2g42q3nqn24mnrk329jx0d0h2igc499xskfc46a5dqfxjym"
+   "commit": "36f76980ea52a31a4c7682f7bd26c4baa32a1d4c",
+   "sha256": "0a0yjn5g8bsaaamc5374jw2wvs6mi7i5p77rd48xn4vmrb24h3b9"
   }
  },
  {
@@ -74065,15 +74146,14 @@
   "repo": "emacs-lsp/lsp-haskell",
   "unstable": {
    "version": [
-    20241024,
-    1701
+    20250126,
+    1101
    ],
    "deps": [
-    "haskell-mode",
     "lsp-mode"
    ],
-   "commit": "6981f8d1225c038c1a130e8cf70530cfe15f976e",
-   "sha256": "1l51v2di8hgm2n8fb8kj5q6ns501vfkv5706v1q0fa8amvmralgb"
+   "commit": "1d618c62e87e0dd254cb267e7c41a24f2f054296",
+   "sha256": "1jb069k7n7w46wfl2wk158nih2km1z94c2ayqgnjdr8iyrk0fj9v"
   }
  },
  {
@@ -74260,28 +74340,28 @@
   "repo": "ROCKTAKEY/lsp-latex",
   "unstable": {
    "version": [
-    20250101,
-    655
+    20250126,
+    1416
    ],
    "deps": [
     "consult",
     "lsp-mode"
    ],
-   "commit": "ec9a8674781162c8878f6339087cae0679e3a6e3",
-   "sha256": "0iqy4xfgxfhc17kxrwf1lgz3v8sacazr5m5l0231lf2kbhjb2lnb"
+   "commit": "07741fe9a959bfd1f831eec15e1c5e1c6fe04794",
+   "sha256": "1772jjp4hfqan91ngx9dlgsah1z5bqqnwa52pgc82l1hv6izn82r"
   },
   "stable": {
    "version": [
     3,
-    9,
+    10,
     0
    ],
    "deps": [
     "consult",
     "lsp-mode"
    ],
-   "commit": "570e61629a3a2a895067f7a5766482717c820004",
-   "sha256": "0q08bazvkpmgbkq2bxw4kj32mljs2is14gyl27hh1v58x17616p0"
+   "commit": "07741fe9a959bfd1f831eec15e1c5e1c6fe04794",
+   "sha256": "1772jjp4hfqan91ngx9dlgsah1z5bqqnwa52pgc82l1hv6izn82r"
   }
  },
  {
@@ -74368,8 +74448,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20250105,
-    453
+    20250126,
+    1915
    ],
    "deps": [
     "dash",
@@ -74380,8 +74460,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "f3bd38d50b6d4f803c490b64f8c5e69988a0b933",
-   "sha256": "1r7garg51bcxzv9cpmpxdzislrwp0803bzli9kh1cqnj1l9zj2jq"
+   "commit": "567a49b830dcc448c29267db8b2c440418bca1ec",
+   "sha256": "0sl8r34h8sgmgdkvf6n1zvadk6xzx32ncacpcnddjdnq9kcc9z0v"
   },
   "stable": {
    "version": [
@@ -74790,6 +74870,37 @@
    "sha256": "162bxyhiqz4saxvh6n3sdb9hx7px5wpy45wbfg5aiqzlqwgqyg42"
   }
  },
+ {
+  "ename": "lte",
+  "commit": "8ebd89ea072912f0fd1b9376f08cb9c1facdac72",
+  "sha256": "00xxgp3f01r1kn59i5bzjh51ajbfj3kcx4xhryl6b10ca1axrghh",
+  "fetcher": "github",
+  "repo": "fredericgiquel/lte.el",
+  "unstable": {
+   "version": [
+    20250112,
+    2154
+   ],
+   "deps": [
+    "edit-indirect",
+    "org"
+   ],
+   "commit": "011c86d9fb72d00105293efabef4756274d851b4",
+   "sha256": "0wphfl4v0018wvygkh7kdr22f4vk1hx12vq4knaqaab6g4k96spa"
+  },
+  "stable": {
+   "version": [
+    0,
+    4
+   ],
+   "deps": [
+    "edit-indirect",
+    "org"
+   ],
+   "commit": "011c86d9fb72d00105293efabef4756274d851b4",
+   "sha256": "0wphfl4v0018wvygkh7kdr22f4vk1hx12vq4knaqaab6g4k96spa"
+  }
+ },
  {
   "ename": "lua-mode",
   "commit": "bca497f2dba29506de9d09c0b13eb025a6f12218",
@@ -75326,8 +75437,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20250104,
-    2022
+    20250125,
+    1132
    ],
    "deps": [
     "compat",
@@ -75337,8 +75448,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "92f6d57a0a1378555b3e93976ed6ffd77696b990",
-   "sha256": "1k6pky6a54sp4229rb9cdm1dcb7q001bvbbxiq7r9pyw3wnzs8vg"
+   "commit": "a43c1d8d7a99dd2b9f865285bed442dddb0e5ce8",
+   "sha256": "0q5nn02plsb0g4lxsldgdcks7xn4qmsznqsdw9ilivi2mk59sanf"
   },
   "stable": {
    "version": [
@@ -75548,15 +75659,15 @@
   "repo": "emacsorphanage/magit-gerrit",
   "unstable": {
    "version": [
-    20241026,
-    1641
+    20250110,
+    1248
    ],
    "deps": [
     "magit",
     "transient"
    ],
-   "commit": "ddf9c8db7c1c0d8063dc010c3a795a10e9eaa5e0",
-   "sha256": "0r668mk6rdw9ja39145mlb7rb8gkp534aksgnxndzidhllpk5cz7"
+   "commit": "07307dbdff9ec8042457dbeed21281c336fba104",
+   "sha256": "175vw3khs3bcm4ry98bcpd8dw7n1y8al01z4p5xcrlrzfp21cn0y"
   },
   "stable": {
    "version": [
@@ -75915,16 +76026,16 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20250101,
-    1803
+    20250126,
+    2059
    ],
    "deps": [
     "compat",
     "dash",
     "seq"
    ],
-   "commit": "7dfebba55bf687a25049882c2316166d968048ea",
-   "sha256": "0zmrd6xlrvlr0i1a75xwlknmyx4hvpfxaqjkl61n12gd8598ji1j"
+   "commit": "a5962c0b916c1caf211a4f87fb85023068ab50b9",
+   "sha256": "0vyjdamws4505dwna3j60vzmc1v5b3smaykicp7hs9ksllr0j3sb"
   },
   "stable": {
    "version": [
@@ -75976,16 +76087,16 @@
   },
   "stable": {
    "version": [
-    2,
-    2,
-    1
+    3,
+    0,
+    0
    ],
    "deps": [
     "magit",
-    "magit-popup"
+    "transient"
    ],
-   "commit": "cd1e04e63002ea47f7b858dbe475e90150ae6c00",
-   "sha256": "01s16dwmbm3yiibd09i39dqabh1bga1lccyyww689jis5iz1jd09"
+   "commit": "51168b7438dfb5ca6b9239b8564397cc0cc6e798",
+   "sha256": "1z2dhc1m510iyrks5lxp3jlqg4n7qwwirbmxg4c4ll0xngfhnalc"
   }
  },
  {
@@ -76751,26 +76862,26 @@
   "repo": "plandes/mark-thing-at",
   "unstable": {
    "version": [
-    20241022,
-    2232
+    20250126,
+    2020
    ],
    "deps": [
     "choice-program"
    ],
-   "commit": "d9499bc82e214e35eac074303a64c023fb10ea5c",
-   "sha256": "0lmagbhm9fjz4bh1zwp0wwzraihf4rd1pp8i1jc75hfas827k5hg"
+   "commit": "a9a6c824ede52825a1dea8d880776ad20f12f488",
+   "sha256": "1nq3f05js3zvksc43i01pavy9iyjdmvfr5rcy67r9x9ahdjs1nmm"
   },
   "stable": {
    "version": [
     1,
-    0,
+    1,
     0
    ],
    "deps": [
     "choice-program"
    ],
-   "commit": "22ce137450890421c8dce79943c96dec79a65d77",
-   "sha256": "0fw3198mlxa22pq0qg0xakckc3hi540nv72a21gh071ii2mc2wl1"
+   "commit": "a9a6c824ede52825a1dea8d880776ad20f12f488",
+   "sha256": "1nq3f05js3zvksc43i01pavy9iyjdmvfr5rcy67r9x9ahdjs1nmm"
   }
  },
  {
@@ -76849,11 +76960,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20241117,
-    1510
+    20250115,
+    1658
    ],
-   "commit": "b8637bae075231d70fe7f845305eaba2c0240d89",
-   "sha256": "1sz7l7kbdahczqg52f4qnfpvykzczgrc9iwfn32i8n2cbby25clk"
+   "commit": "7659bc470d096e7a53285fa246cbabcb07d66a33",
+   "sha256": "1h4yksxdy0ah6dw97vgl6li9dcsx561x04yjj5r3fiz2bb2qrvv3"
   },
   "stable": {
    "version": [
@@ -78404,20 +78515,20 @@
   "repo": "org2blog/org2blog",
   "unstable": {
    "version": [
-    20230501,
-    234
+    20250126,
+    517
    ],
-   "commit": "814f8a7098508286195e3053bf24f6af928c7f0b",
-   "sha256": "1fgcvpb09xyf40dp0q5m63zn3xi9g4mvb34552c965vafqnpmpxl"
+   "commit": "175244a0b7dae8211cf42c17a51c35e9236eda71",
+   "sha256": "1fdx2zhszskkfff4qzcqs2xgqdyhq62hiqdfcc7130fxvqxxqv3k"
   },
   "stable": {
    "version": [
     1,
     1,
-    16
+    18
    ],
-   "commit": "0d435af91c237351f0880536cb3cf21a91041ba4",
-   "sha256": "1h2i63b7615kdn7d8bfhpn8c5ml17vf9lj7cyz4bhgrd8jdsrm71"
+   "commit": "175244a0b7dae8211cf42c17a51c35e9236eda71",
+   "sha256": "1fdx2zhszskkfff4qzcqs2xgqdyhq62hiqdfcc7130fxvqxxqv3k"
   }
  },
  {
@@ -78428,14 +78539,14 @@
   "repo": "ianxm/emacs-tracker",
   "unstable": {
    "version": [
-    20231006,
-    1213
+    20250120,
+    1606
    ],
    "deps": [
     "seq"
    ],
-   "commit": "3f32267635e7b73334cc661a01f3b4d31580eaf5",
-   "sha256": "1zhpmzd7g42d7sgl7d1wkr3br2588vrvq319gn0cpn555wnlw5wc"
+   "commit": "a58591bad91854f63f539eb4657004f029c1ca24",
+   "sha256": "1s8y2h779jz5m6vmj52mp2lzwhscylvfh5w02639zwaa33h5dw3h"
   }
  },
  {
@@ -78540,11 +78651,11 @@
   "repo": "purpleidea/mgmt",
   "unstable": {
    "version": [
-    20240330,
-    2205
+    20250126,
+    2124
    ],
-   "commit": "1b00af6926d8699d9d04062f28fddd43c6340bac",
-   "sha256": "0mwbym8j4d4jhba0a1kqmgmdjw7rix91cly45pwjd0g47szm96pl"
+   "commit": "d30ff6cfae6e6b1a6fef8b30fb86ce572c422307",
+   "sha256": "0i5i97043ajkfydly8psar7kaqvl5llcddm5pqky7m6rj7rrib7s"
   },
   "stable": {
    "version": [
@@ -78832,34 +78943,34 @@
  },
  {
   "ename": "mini-echo",
-  "commit": "327f330c9d7f07aa32a31ab45512e503947ca609",
-  "sha256": "1d2l37w6hbflm6243c6iqgz4ci2p45ssh1kq1x8llpwq6s22r090",
+  "commit": "3b0fd7ee4e58efb4c57187d0fa889f2e526fedcc",
+  "sha256": "06hnmbkx7wavkmfjg2wds2f536ajwhfyhilrpkj2wvll866hmrm6",
   "fetcher": "github",
-  "repo": "liuyinz/mini-echo.el",
+  "repo": "eki3z/mini-echo.el",
   "unstable": {
    "version": [
-    20241213,
-    1102
+    20250123,
+    1917
    ],
    "deps": [
     "dash",
     "hide-mode-line"
    ],
-   "commit": "d0fd92f30db71b8fd37cb7f8c18155d26ef8a2f7",
-   "sha256": "1183nwp245yi9vh5zfbzgkgmvhs15hs5w9rp4z8fdi44d4gmr28f"
+   "commit": "fe1fe43b3ad616a29288c82d8d7fe189dd2eccff",
+   "sha256": "1fgh93xzf4y3fhi7nby0h1vnay78sc2hv06ai5x3j972qz5b0v5v"
   },
   "stable": {
    "version": [
     0,
-    14,
+    15,
     0
    ],
    "deps": [
     "dash",
     "hide-mode-line"
    ],
-   "commit": "95d1abc3cb7d468dccf6b624fac574e6cffe6e5e",
-   "sha256": "1yvrwdni4dsqb19rqpb4sy1brx5jg13v2m4l9gqvb2v9mk9al681"
+   "commit": "fe1fe43b3ad616a29288c82d8d7fe189dd2eccff",
+   "sha256": "1fgh93xzf4y3fhi7nby0h1vnay78sc2hv06ai5x3j972qz5b0v5v"
   }
  },
  {
@@ -79205,6 +79316,37 @@
    "sha256": "0fwxhkkhvbwdxrg9j9pjgkh864fa8rvc6dcr46a69spyjja3rw90"
   }
  },
+ {
+  "ename": "minuet",
+  "commit": "d4663654f0d7596ab365b9aad593ad6ddfdc0ab8",
+  "sha256": "1nd5fsj94a0w0v0mpiycyyzzd75w0vabvbyin7b7b3d5rgg20vli",
+  "fetcher": "github",
+  "repo": "milanglacier/minuet-ai.el",
+  "unstable": {
+   "version": [
+    20250126,
+    2201
+   ],
+   "deps": [
+    "dash",
+    "plz"
+   ],
+   "commit": "cc8c890413cab2008e7674b4b9ef55627fcf5766",
+   "sha256": "1ff9ia8lcz919p5n9jnqw6259nlqj7vdb58lhxvps86xcralrk4h"
+  },
+  "stable": {
+   "version": [
+    0,
+    3
+   ],
+   "deps": [
+    "dash",
+    "plz"
+   ],
+   "commit": "cc8c890413cab2008e7674b4b9ef55627fcf5766",
+   "sha256": "1ff9ia8lcz919p5n9jnqw6259nlqj7vdb58lhxvps86xcralrk4h"
+  }
+ },
  {
   "ename": "mip-mode",
   "commit": "cbfefacda071c0f5ee698a4c345a2d6fea6a0d24",
@@ -79246,34 +79388,34 @@
  },
  {
   "ename": "mise",
-  "commit": "46ca1d980230fdc13454d9011b5e6c55f047027c",
-  "sha256": "00haka75iildiq554pdq7zsn5pw88xw0glaa05dvahy3n3p5k61b",
+  "commit": "3b0fd7ee4e58efb4c57187d0fa889f2e526fedcc",
+  "sha256": "1fbm8p8zx2d1ljgxw86y415vqngw9sp6yw0nc96fjyjr8gq553s1",
   "fetcher": "github",
-  "repo": "liuyinz/mise.el",
+  "repo": "eki3z/mise.el",
   "unstable": {
    "version": [
-    20250102,
-    1433
+    20250123,
+    1922
    ],
    "deps": [
     "dash",
     "inheritenv"
    ],
-   "commit": "99e4ca1acd987099f84993bc8a2facb42628dcbf",
-   "sha256": "0z3z9svs6mf4iypskb6vdzwxjkhk5238b0gzggkys6gn1259fmf7"
+   "commit": "2ba633b84c5d678ef128901c443ee43f6052d3de",
+   "sha256": "0insbf8gcg172yg1w7gmy4hf3krv58gxqbb1ch2902djyvsfwwdn"
   },
   "stable": {
    "version": [
     0,
     3,
-    0
+    1
    ],
    "deps": [
     "dash",
     "inheritenv"
    ],
-   "commit": "20179a58132e5518a0868eac01dcd1d72db2e254",
-   "sha256": "0s81nsk500g5aqh1d8q3rbp4b9jkv4msfxsiqbgkf60ypzchc3zp"
+   "commit": "2ba633b84c5d678ef128901c443ee43f6052d3de",
+   "sha256": "0insbf8gcg172yg1w7gmy4hf3krv58gxqbb1ch2902djyvsfwwdn"
   }
  },
  {
@@ -79284,11 +79426,11 @@
   "repo": "szermatt/mistty",
   "unstable": {
    "version": [
-    20250104,
-    1744
+    20250126,
+    1726
    ],
-   "commit": "e53cfba60cf956294979cdf25e0871425ad5f4c7",
-   "sha256": "10pfps6mvgwgfxkaccqvk539ld5zdcxf4f6ayxc0ad50x65z2izk"
+   "commit": "0622a702ddc5767b841bb0374342c0456bd1d8b8",
+   "sha256": "1jqrhs7c2qwsd2nh2i0rl4lvccg80j9v0w0bfv6wvjmx1579qxsn"
   },
   "stable": {
    "version": [
@@ -79364,20 +79506,20 @@
   "repo": "jdtsmith/mlscroll",
   "unstable": {
    "version": [
-    20241021,
-    255
+    20250112,
+    1440
    ],
-   "commit": "c1bc37709c27d005190d7fcd6a17376b9413381f",
-   "sha256": "1fp166qgsj95smg2918r33pw5vpwwd395fr6xd7y7asjbwzaqpjy"
+   "commit": "d22f5d8e6ca5054d01f06ac57419267098b709a5",
+   "sha256": "00q0s1y8y4j9qyldbp9bwd7cqd5023wizlmsm7rkns5icf42hwbm"
   },
   "stable": {
    "version": [
     0,
     2,
-    2
+    3
    ],
-   "commit": "c1bc37709c27d005190d7fcd6a17376b9413381f",
-   "sha256": "1fp166qgsj95smg2918r33pw5vpwwd395fr6xd7y7asjbwzaqpjy"
+   "commit": "d22f5d8e6ca5054d01f06ac57419267098b709a5",
+   "sha256": "00q0s1y8y4j9qyldbp9bwd7cqd5023wizlmsm7rkns5icf42hwbm"
   }
  },
  {
@@ -79638,20 +79780,20 @@
   "repo": "DCsunset/modaled",
   "unstable": {
    "version": [
-    20240728,
-    1414
+    20250124,
+    2004
    ],
-   "commit": "9a60234760b937728ebdec42b378edf99f29a484",
-   "sha256": "15s7brlab3whfsn1rj057q4626shlkss3bz3369yj1g0wzjb5waj"
+   "commit": "d9ec83a00317ae7ed69a5d7b427c968495761e5c",
+   "sha256": "05gbavnz70g3v925a4yyqn0018dcz24i12c2zrdwmxpxidczqzxx"
   },
   "stable": {
    "version": [
     0,
     9,
-    1
+    2
    ],
-   "commit": "9a60234760b937728ebdec42b378edf99f29a484",
-   "sha256": "15s7brlab3whfsn1rj057q4626shlkss3bz3369yj1g0wzjb5waj"
+   "commit": "b8808c97b8720843c562800f0bfd71484781e87b",
+   "sha256": "1g73nmgcv0vwx40i0ymcj5l4fbw36k1z3w9wsnfhm72fwbx2h2na"
   }
  },
  {
@@ -79913,11 +80055,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20241228,
-    1050
+    20250127,
+    622
    ],
-   "commit": "d807e1f013d1dae0e44860f45c9e9b7b4cb2ce49",
-   "sha256": "0lfr9irp6c86922sg6gjsllnn2lh3n3wh9nbjiz0vpzjyv6jyr99"
+   "commit": "d565ad1bf15c63e6e326e6b84e0c1b8307e4aadc",
+   "sha256": "13kfrlrqpi4pbamp4j96avhf0gjxykhv3nmyss2c5pz9hivm0z8v"
   },
   "stable": {
    "version": [
@@ -80104,11 +80246,11 @@
   "repo": "ideasman42/emacs-mono-complete",
   "unstable": {
    "version": [
-    20240627,
-    317
+    20250127,
+    427
    ],
-   "commit": "3db3fa4ff88fc77fb56a54eee345bf326e0fa963",
-   "sha256": "0il28846vkql28a0dxsfncji9i2zmbqy4y6mdh4hbhg6xl16qbvk"
+   "commit": "b55a2ee553a3d96d38400309497a31ce6a75a357",
+   "sha256": "04k2lqkflmg6bablj2g648p0lv1slzshdrgldw13wqzkb8cw533q"
   }
  },
  {
@@ -80149,11 +80291,11 @@
   "repo": "belak/emacs-monokai-pro-theme",
   "unstable": {
    "version": [
-    20231120,
-    1622
+    20250116,
+    1621
    ],
-   "commit": "d56fa38a9ed3b1d8e4f8401cb4c3f08073f3ba26",
-   "sha256": "10c6rq9jfjdgz8wnnbwhya6s2jjxf4jw6jlah75kzqyw16y9ckd9"
+   "commit": "2c886bbeeb354f5f9da7435b2662f6b1511d17e8",
+   "sha256": "1b7l2swyj2xvncsb8mkw92rd64bnjfry23g7bmyc43b8bhp45fp0"
   }
  },
  {
@@ -80402,26 +80544,20 @@
   "repo": "tarsius/morlock",
   "unstable": {
    "version": [
-    20241001,
-    1022
-   ],
-   "deps": [
-    "compat"
+    20250121,
+    1634
    ],
-   "commit": "cd349e401fd55ce2eab21fb02474ae8aeee39252",
-   "sha256": "13rph6qll6r727kf8hkzmpjavr9a1svzyjz11f4apmdf6bpab2pw"
+   "commit": "538ce842358172b97fc5028b6faa6fdf2549f0c3",
+   "sha256": "1gmnx2s4qjcbfkhpnvhpc9833ibkb2wkj4jgdkw7i4hda63as4d9"
   },
   "stable": {
    "version": [
-    1,
     2,
-    0
-   ],
-   "deps": [
-    "compat"
+    0,
+    1
    ],
-   "commit": "cd349e401fd55ce2eab21fb02474ae8aeee39252",
-   "sha256": "13rph6qll6r727kf8hkzmpjavr9a1svzyjz11f4apmdf6bpab2pw"
+   "commit": "538ce842358172b97fc5028b6faa6fdf2549f0c3",
+   "sha256": "1gmnx2s4qjcbfkhpnvhpc9833ibkb2wkj4jgdkw7i4hda63as4d9"
   }
  },
  {
@@ -80566,6 +80702,24 @@
    "sha256": "17570labnwdnwca2cg4ga0mrrm00n0h3wlxry823k5yn3k93rnj1"
   }
  },
+ {
+  "ename": "motion-selection-mode",
+  "commit": "fa8bb4d6dd65706f97fe147020e9fdd57e9a2b0c",
+  "sha256": "1nkchr876nxc0fg0yj5kwcnscg590r48jdvzzhqha5wx2iz6c3v9",
+  "fetcher": "github",
+  "repo": "alexispurslane/motion-selection-mode",
+  "unstable": {
+   "version": [
+    20250122,
+    313
+   ],
+   "deps": [
+    "god-mode"
+   ],
+   "commit": "0349287a95418276d7868a8840a21eeaf8cb6a13",
+   "sha256": "1ki34nkgglgkn5x9wjil38ik3zqbl19impfbpky8y0azmbq1axry"
+  }
+ },
  {
   "ename": "move-dup",
   "commit": "3ea1f7f015a366192492981ff75672fc363c6c18",
@@ -80670,11 +80824,11 @@
   "repo": "mekeor/mowie",
   "unstable": {
    "version": [
-    20240626,
-    717
+    20250113,
+    122
    ],
-   "commit": "5236a231c172ffe3a831bb649031f4a1aaec5b15",
-   "sha256": "0kz0av456mzp3cblvkdwr6l6xwi9ibw7jhd7wjfypjajz5bzb9d1"
+   "commit": "26f605cf632579af897a85a3922bf17fac616519",
+   "sha256": "091ylr2mk1767h076g6wcx99rv2v78bmfw2b6hjmc9260m7mvr8y"
   },
   "stable": {
    "version": [
@@ -80694,21 +80848,21 @@
   "repo": "google/mozc",
   "unstable": {
    "version": [
-    20240729,
-    1542
+    20250116,
+    1442
    ],
-   "commit": "5e6abfe1853b080766def432b746a9bed79e54b0",
-   "sha256": "0r37j85xh1nf3279c7v6bafp82g4sxav7bfzw1lw8v67kg1l4flf"
+   "commit": "58ebfadae04bc46c46e70edc9662347a29d8b7bc",
+   "sha256": "1n930s9dmgwrb4adxkwzxnpbd9dji6saf2k2vqwxcqkfhpn33b7f"
   },
   "stable": {
    "version": [
     2,
-    30,
-    5544,
+    31,
+    5712,
     102
    ],
-   "commit": "5e6abfe1853b080766def432b746a9bed79e54b0",
-   "sha256": "0r37j85xh1nf3279c7v6bafp82g4sxav7bfzw1lw8v67kg1l4flf"
+   "commit": "58ebfadae04bc46c46e70edc9662347a29d8b7bc",
+   "sha256": "1n930s9dmgwrb4adxkwzxnpbd9dji6saf2k2vqwxcqkfhpn33b7f"
   }
  },
  {
@@ -83016,35 +83170,6 @@
    "sha256": "0l9pbgpp90rhji42zmcn8rlp6pnhkplnpn8w6xflw51iwhdkm1rb"
   }
  },
- {
-  "ename": "netease-cloud-music",
-  "commit": "07f4c49aff1e2d476fdca80d39b1be8bc7e34ee7",
-  "sha256": "19xvy5jbwbgf7lg7lzhjrms5s336cc29cnxamv1a75bwrix04k1b",
-  "fetcher": "github",
-  "repo": "SpringHan/netease-cloud-music.el",
-  "unstable": {
-   "version": [
-    20231226,
-    1525
-   ],
-   "deps": [
-    "request"
-   ],
-   "commit": "f5d622e2d376d995f412aef93d031836d8c9997c",
-   "sha256": "1dwgxx8d519m1ci4wg3qkfl8ad34dy9gr3m8f0d0ckwffn00ppwl"
-  },
-  "stable": {
-   "version": [
-    2,
-    0
-   ],
-   "deps": [
-    "request"
-   ],
-   "commit": "7cfa76d79b8432b0edb4c188c7a9b6634b78fe53",
-   "sha256": "0ikkg9llch1rh0infwcwf4104ahckxbsrhpbmy01p928rjkhvl3q"
-  }
- },
  {
   "ename": "netease-music",
   "commit": "ca3d4a8f8d9080e26a8fe2c38c0001d5cfc3c88c",
@@ -83308,8 +83433,8 @@
   "repo": "ewantown/nice-org-html",
   "unstable": {
    "version": [
-    20241227,
-    800
+    20250118,
+    656
    ],
    "deps": [
     "dash",
@@ -83317,8 +83442,8 @@
     "s",
     "uuidgen"
    ],
-   "commit": "aeb00c4d89f51991cc697b7b52ecdb9ae88866cf",
-   "sha256": "1lrj4gd4kc3lb8jyfv8cb1gc4zjkr8a1mz08y8fpv8s1l8llf9p1"
+   "commit": "43925176313d7a2d7c7d89cbd8bc55a5bc7ad73a",
+   "sha256": "1mih36bjc923x56bnkry2s5j92fxnfwi0miz922iy6qqkd5fp2fr"
   }
  },
  {
@@ -83898,8 +84023,8 @@
   "repo": "dickmao/nnreddit",
   "unstable": {
    "version": [
-    20241014,
-    1932
+    20250111,
+    350
    ],
    "deps": [
     "anaphora",
@@ -83909,8 +84034,8 @@
     "s",
     "virtualenvwrapper"
    ],
-   "commit": "4f8f6e8d1bf584a2bdbb4e9039576ad361f9636d",
-   "sha256": "0mxqgx7dajlxzvpasj03n2sg42iv7aivzdrszkxmx2ayc8dlx1gz"
+   "commit": "c3ce69a8864d8333a390dcb20f78de3ba2c4111f",
+   "sha256": "1n82v2vhrmxg9pcqmxj63wpgk7rn9csbzv2vvgl1vfshh58swkr8"
   }
  },
  {
@@ -84458,28 +84583,28 @@
   "repo": "tarsius/notmuch-addr",
   "unstable": {
    "version": [
-    20240831,
-    2204
+    20250117,
+    1240
    ],
    "deps": [
     "compat",
     "notmuch"
    ],
-   "commit": "815e18e6d2a11833af616dd1915c550c26104da8",
-   "sha256": "0chb83flik38c9xlpxlfz50iii9cqla0ysbby5vhbw69yqc3wxnq"
+   "commit": "7dde87a44b6576eb736cb6a3b69df6b9946c5ecc",
+   "sha256": "1xr78yw679swbl1bcwhk5k6qj1l9zr9nyl34ry2bpdryi370zkkp"
   },
   "stable": {
    "version": [
     1,
-    0,
-    1
+    1,
+    0
    ],
    "deps": [
     "compat",
     "notmuch"
    ],
-   "commit": "815e18e6d2a11833af616dd1915c550c26104da8",
-   "sha256": "0chb83flik38c9xlpxlfz50iii9cqla0ysbby5vhbw69yqc3wxnq"
+   "commit": "7dde87a44b6576eb736cb6a3b69df6b9946c5ecc",
+   "sha256": "1xr78yw679swbl1bcwhk5k6qj1l9zr9nyl34ry2bpdryi370zkkp"
   }
  },
  {
@@ -84550,28 +84675,28 @@
   "repo": "tarsius/notmuch-maildir",
   "unstable": {
    "version": [
-    20240906,
-    1343
+    20250117,
+    1241
    ],
    "deps": [
     "compat",
     "notmuch"
    ],
-   "commit": "3831751156024603e0ad54a503c22f17cd21ae2a",
-   "sha256": "1ac78njvfgqjvq4bqk8g6bhlqv6lzyihkhydm242i1sij3psx4f8"
+   "commit": "82462458718eb5dd4c26638879ff933cd5f7590b",
+   "sha256": "1aj07s374iildmmi0mrak13ghl7g11xchhhblsqdyn4cg8cfqk0q"
   },
   "stable": {
    "version": [
     1,
-    1,
+    2,
     0
    ],
    "deps": [
     "compat",
     "notmuch"
    ],
-   "commit": "3831751156024603e0ad54a503c22f17cd21ae2a",
-   "sha256": "1ac78njvfgqjvq4bqk8g6bhlqv6lzyihkhydm242i1sij3psx4f8"
+   "commit": "82462458718eb5dd4c26638879ff933cd5f7590b",
+   "sha256": "1aj07s374iildmmi0mrak13ghl7g11xchhhblsqdyn4cg8cfqk0q"
   }
  },
  {
@@ -84582,30 +84707,30 @@
   "repo": "tarsius/notmuch-transient",
   "unstable": {
    "version": [
-    20250101,
-    1804
+    20250117,
+    1241
    ],
    "deps": [
     "compat",
     "notmuch",
     "transient"
    ],
-   "commit": "f9006043702a3d0178d0118d8348c5733c1c81aa",
-   "sha256": "0pj20k27d1scdva5wh2gxpiv8360gj19lkzd5ljw6x0v6inmh6iy"
+   "commit": "4902879d93402e140a048def88f8fec8cf45d9cb",
+   "sha256": "16c0b87pz4mixqsz44ws02ynlbzgnyvn3j98rxfg24m1hl38c7zm"
   },
   "stable": {
    "version": [
     1,
-    0,
-    1
+    1,
+    0
    ],
    "deps": [
     "compat",
     "notmuch",
     "transient"
    ],
-   "commit": "f9006043702a3d0178d0118d8348c5733c1c81aa",
-   "sha256": "0pj20k27d1scdva5wh2gxpiv8360gj19lkzd5ljw6x0v6inmh6iy"
+   "commit": "4902879d93402e140a048def88f8fec8cf45d9cb",
+   "sha256": "16c0b87pz4mixqsz44ws02ynlbzgnyvn3j98rxfg24m1hl38c7zm"
   }
  },
  {
@@ -86121,11 +86246,11 @@
   "repo": "arnm/ob-mermaid",
   "unstable": {
    "version": [
-    20240906,
-    213
+    20250124,
+    1831
    ],
-   "commit": "9c895330d532427522f13b1b9ca9934c7f90c135",
-   "sha256": "170776qhwx6nifm4nxcngf9js9x60y0d6mw6qwgxgg3rdcn2p0s0"
+   "commit": "0e7abc14f887e7da6914caf6aaa3226d00d590f7",
+   "sha256": "0agq1nkzx62ki9n8qhyvhkvl4anxpbxm6s9smjknhzlllwr4xraj"
   }
  },
  {
@@ -86874,11 +86999,20 @@
   "repo": "tarides/ocaml-eglot",
   "unstable": {
    "version": [
-    20241230,
-    1328
+    20250124,
+    1030
+   ],
+   "commit": "795bc3c14a74fc018af47f05cbf1f1cbd9e2daa3",
+   "sha256": "1vz7sfavhfdzn39gw21h06dl8ppfglnrwr50yl9wc0c5fn23yzz8"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
    ],
-   "commit": "7bb5b4ec64a9037b10b316cd48e2e3bfb3d5e662",
-   "sha256": "1zw311kz9wwcjyrk4jvvycfh5ihldm7y46kf308fv0hn1dlymc47"
+   "commit": "43e60321cf3b12e7a4137087f8810346e4e1bcfd",
+   "sha256": "04kcs40mizfm792qjqfmabyiapam54vxvsjcc2yyavwrwiz2m94q"
   }
  },
  {
@@ -87189,30 +87323,30 @@
   "repo": "tarsius/ol-notmuch",
   "unstable": {
    "version": [
-    20240805,
-    1917
+    20250117,
+    1242
    ],
    "deps": [
     "compat",
     "notmuch",
     "org"
    ],
-   "commit": "437aab56192ea86a52738fa5e9216c006df80bd0",
-   "sha256": "08anmfnk019d8xgmhxi1jhz3wlraz25f66k7rq3knn0lk8dgfm4w"
+   "commit": "9a69506a3f9ed31e2f1f967dfaa600702089be45",
+   "sha256": "1xipph77bzxhd6jspxz0ppja4p0wzrkhp4y41nix3lcky3f7a6s1"
   },
   "stable": {
    "version": [
     2,
-    0,
-    3
+    1,
+    0
    ],
    "deps": [
     "compat",
     "notmuch",
     "org"
    ],
-   "commit": "437aab56192ea86a52738fa5e9216c006df80bd0",
-   "sha256": "08anmfnk019d8xgmhxi1jhz3wlraz25f66k7rq3knn0lk8dgfm4w"
+   "commit": "9a69506a3f9ed31e2f1f967dfaa600702089be45",
+   "sha256": "1xipph77bzxhd6jspxz0ppja4p0wzrkhp4y41nix3lcky3f7a6s1"
   }
  },
  {
@@ -88659,14 +88793,14 @@
   "url": "https://repo.or.cz/org-bookmarks.git",
   "unstable": {
    "version": [
-    20241204,
-    825
+    20250113,
+    647
    ],
    "deps": [
     "nerd-icons"
    ],
-   "commit": "a353f97c1ebe65ebd35287dfe3008b5414f7e8ee",
-   "sha256": "0pn1n815hi222w33p263crrspizdn22k6zs1r50nv1pgfph8bj6l"
+   "commit": "7c9387862b3035f4c722706fbe94a59e18d06a96",
+   "sha256": "1gvmvd5vakvlc6a116ajgzryar5pvzw7v8chzx5801vamg964fz9"
   },
   "stable": {
    "version": [
@@ -90164,16 +90298,16 @@
   "repo": "beacoder/org-ivy-search",
   "unstable": {
    "version": [
-    20240430,
-    1713
+    20250106,
+    1704
    ],
    "deps": [
     "beacon",
     "ivy",
     "org"
    ],
-   "commit": "2ec41a54f3849e783cfb16eddcfd310097ed6d5e",
-   "sha256": "08y2hzx5444cf16q44hyb53zna0yklp7jxjrj63cqvlyjgxx37pz"
+   "commit": "5e09d3dbdc99d4d6a88067f1113f3cd43c0107ed",
+   "sha256": "121kzq26szdj068x8fssr78gqi6ww07kc8wz08avacdl77635fpq"
   }
  },
  {
@@ -90214,16 +90348,16 @@
   "repo": "ahungry/org-jira",
   "unstable": {
    "version": [
-    20240928,
-    2340
+    20250110,
+    2220
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "5f591f5f4abd0ef12c64676e38d8ec3b13eba280",
-   "sha256": "134wgr75cjliakkh8sb5x1si01x6mpw9gs0b20j0hv75ar2mpx57"
+   "commit": "5d8b291d66fca2bf8bbdaab673400570d1bbc295",
+   "sha256": "1h722cxfp7s712hfp08wakkqxxzjqqwfxivg7hgvlkjxgs092m5b"
   },
   "stable": {
    "version": [
@@ -90327,28 +90461,28 @@
   "repo": "gizmomogwai/org-kanban",
   "unstable": {
    "version": [
-    20240607,
-    1612
+    20250115,
+    2301
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "cdc66ff97cdf5275db9f507bf2c915bbc0183c30",
-   "sha256": "1v3r7yrvlxhaj5mj0r8vgd0a22q6qj9d61zf7q9cixcl72ifq8qr"
+   "commit": "90b135d534e428f1b06626ec9ce2f3e735ab5ddd",
+   "sha256": "1iawkr1nkaw7lhdh5cf6g6yy4il311kl2970cyykn98x7s804q7h"
   },
   "stable": {
    "version": [
     0,
     6,
-    9
+    10
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "cdc66ff97cdf5275db9f507bf2c915bbc0183c30",
-   "sha256": "1v3r7yrvlxhaj5mj0r8vgd0a22q6qj9d61zf7q9cixcl72ifq8qr"
+   "commit": "90b135d534e428f1b06626ec9ce2f3e735ab5ddd",
+   "sha256": "1iawkr1nkaw7lhdh5cf6g6yy4il311kl2970cyykn98x7s804q7h"
   }
  },
  {
@@ -90421,15 +90555,16 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20250102,
-    150
+    20250125,
+    1539
    ],
    "deps": [
     "nerd-icons",
-    "org"
+    "org",
+    "qrencode"
    ],
-   "commit": "1edd6f4a0c4de076e1eddd7bff8e9e157b1cfbde",
-   "sha256": "0vcpb3mm5ln6ljm7ah8bn6w5l03fjaiqzja2pxq435pjkq0dg04r"
+   "commit": "8f8bdb65a32cf6fd09b7dddf2f84d96934620cf4",
+   "sha256": "181qcrhs3r21pdzvpha4dab3rzx015y8pw5h6n8ikgwcspz7mvbn"
   },
   "stable": {
    "version": [
@@ -90919,30 +91054,30 @@
   "repo": "meedstrom/org-node",
   "unstable": {
    "version": [
-    20241229,
-    1555
+    20250125,
+    1047
    ],
    "deps": [
     "compat",
     "el-job",
     "llama"
    ],
-   "commit": "823f2f3d3f2367e181fdcb81db48deafae6b3ae2",
-   "sha256": "15m5wn5qghglqpnhqn1nnpvnwp8jjn5fwcfzp1p89zw851ic44zb"
+   "commit": "a8b4826efe2e6bb6e3d9ba9f4464792063c5f75b",
+   "sha256": "0zjwmcxgnhrs4a0kj39fphwah0jqyjpprzmpn2pclcc4gbbl9qp9"
   },
   "stable": {
    "version": [
     1,
     9,
-    19
+    28
    ],
    "deps": [
     "compat",
     "el-job",
     "llama"
    ],
-   "commit": "823f2f3d3f2367e181fdcb81db48deafae6b3ae2",
-   "sha256": "15m5wn5qghglqpnhqn1nnpvnwp8jjn5fwcfzp1p89zw851ic44zb"
+   "commit": "a8b4826efe2e6bb6e3d9ba9f4464792063c5f75b",
+   "sha256": "0zjwmcxgnhrs4a0kj39fphwah0jqyjpprzmpn2pclcc4gbbl9qp9"
   }
  },
  {
@@ -91568,11 +91703,11 @@
   "repo": "KaratasFurkan/org-rainbow-tags",
   "unstable": {
    "version": [
-    20230921,
-    2038
+    20250125,
+    950
    ],
-   "commit": "fd0b68921302fdc3f0d086db7a09b5196251160f",
-   "sha256": "01hrk4hw7ama2zsiccc0d7r95a5rg268laz0hiy4rai6c30fs2zm"
+   "commit": "dfe36047bc9646b621452f3e2e97170e99e2b43f",
+   "sha256": "1rhgvbhsbm999l5kg19747dxwscd5h5sl330d6a422f0dxvvxqrq"
   }
  },
  {
@@ -91954,11 +92089,11 @@
   "repo": "unhammer/org-rich-yank",
   "unstable": {
    "version": [
-    20240302,
-    659
+    20250124,
+    1418
    ],
-   "commit": "50925a1183a51a6b3a9cf9ce23c425735e622e42",
-   "sha256": "1g6afgq5yb75j7v8sl5a5y2xnfhvkgk55lkykxix8ly11554x6dy"
+   "commit": "6e63e2f0d448edf6aea26146dfabb55de4117e25",
+   "sha256": "0vnbzlg96ykpnsd89yslg2rr51dyynrz10j38hdgjhp0ln5hd13d"
   },
   "stable": {
    "version": [
@@ -91978,8 +92113,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20250105,
-    443
+    20250111,
+    252
    ],
    "deps": [
     "dash",
@@ -91987,8 +92122,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "cad3518788991623aa5621341471aef67108937d",
-   "sha256": "15v72fga505w9y7910lsjxkhhllfrv5sqvlksfvx5lyfcmjkk9zm"
+   "commit": "64e302c1269a1a16c4c0b5a7d1e3baf2d5ded174",
+   "sha256": "1vfbmfs0rhlzpij2zcgq7297vyp3vw4asvjqy3v5n6xvki8fqzna"
   },
   "stable": {
    "version": [
@@ -92768,14 +92903,14 @@
   "url": "https://repo.or.cz/org-tag-beautify.git",
   "unstable": {
    "version": [
-    20241229,
-    516
+    20250115,
+    504
    ],
    "deps": [
     "nerd-icons"
    ],
-   "commit": "245ac5f991f073a4baa68c01cf5330a4fe29bee7",
-   "sha256": "0rpps1grr0xzjghq6wr6k8c7w8mg3sfwprydgkqwm0pz18ac9rwy"
+   "commit": "bf02185770b56122d3b3d0c685f55676b7453c7f",
+   "sha256": "05x35dzcwzdhfpb644scw3s8hr241zagf4x8fmfgvpq2mcz928mj"
   }
  },
  {
@@ -93427,28 +93562,30 @@
   "repo": "p-snow/org-web-track",
   "unstable": {
    "version": [
-    20241110,
-    1121
+    20250112,
+    1533
    ],
    "deps": [
     "enlive",
+    "gnuplot",
     "request"
    ],
-   "commit": "3e75df16ec05960e973f044966cdc0b9d1a0fa6d",
-   "sha256": "1r6ksxkph8r0i5vfw5z7bi0c0d5r9sg4lam580wy0aap9srsnwgq"
+   "commit": "2cf9367ef6f8800fa058a8ca30cbb6f2e75fe4de",
+   "sha256": "0ski1bvmxvjr2kf819hjr0lgx1q5y48g4g21mm0wmjcqjngfsh1r"
   },
   "stable": {
    "version": [
     0,
     1,
-    0
+    1
    ],
    "deps": [
     "enlive",
+    "gnuplot",
     "request"
    ],
-   "commit": "4371a177af1072076a5799a12bd37635b7e33942",
-   "sha256": "0c1rgz2harmp1si2fbdxiyfsxb6jnwkv58vzx28dh5v6ijf6hfd5"
+   "commit": "2cf9367ef6f8800fa058a8ca30cbb6f2e75fe4de",
+   "sha256": "0ski1bvmxvjr2kf819hjr0lgx1q5y48g4g21mm0wmjcqjngfsh1r"
   }
  },
  {
@@ -93594,8 +93731,8 @@
   "repo": "org2blog/org2blog",
   "unstable": {
    "version": [
-    20230501,
-    2319
+    20250126,
+    517
    ],
    "deps": [
     "htmlize",
@@ -93604,14 +93741,14 @@
     "writegood-mode",
     "xml-rpc"
    ],
-   "commit": "a9eb85449975191f214b566cc091004dd81672d8",
-   "sha256": "06sbz2w04jb6akjky6pw7gmnkbjhslbgkicf7ff5j9v25n9dc9pa"
+   "commit": "175244a0b7dae8211cf42c17a51c35e9236eda71",
+   "sha256": "1fdx2zhszskkfff4qzcqs2xgqdyhq62hiqdfcc7130fxvqxxqv3k"
   },
   "stable": {
    "version": [
     1,
     1,
-    16
+    18
    ],
    "deps": [
     "htmlize",
@@ -93620,8 +93757,8 @@
     "writegood-mode",
     "xml-rpc"
    ],
-   "commit": "0d435af91c237351f0880536cb3cf21a91041ba4",
-   "sha256": "1h2i63b7615kdn7d8bfhpn8c5ml17vf9lj7cyz4bhgrd8jdsrm71"
+   "commit": "175244a0b7dae8211cf42c17a51c35e9236eda71",
+   "sha256": "1fdx2zhszskkfff4qzcqs2xgqdyhq62hiqdfcc7130fxvqxxqv3k"
   }
  },
  {
@@ -94280,14 +94417,14 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20250101,
-    924
+    20250111,
+    2135
    ],
    "deps": [
     "compat"
    ],
-   "commit": "fa52c07484bb5ce57b066c7e59783be3f45205a2",
-   "sha256": "0616d0wphar6m97izrzyf48h6qh315n0i6fyi9pjp2ka05wxql24"
+   "commit": "9f83dda3e774d8c62ba54a8dce2ff1550b455457",
+   "sha256": "1npnyws1jp33c2zrcixkh8p09ilhwn9c3xi433lyzyqgp4x7y5aj"
   },
   "stable": {
    "version": [
@@ -94603,20 +94740,20 @@
   "repo": "jamescherti/outline-indent.el",
   "unstable": {
    "version": [
-    20241219,
-    1754
+    20250126,
+    217
    ],
-   "commit": "7a3d0c896d85b28aeabede47b31e194cc88f8769",
-   "sha256": "0af0gy8yfknx05crsqzyvki1rsdhl107fk8fbk8fg0npxdgr3g5z"
+   "commit": "5b8792c0949f4298c00e1791cf6097614bf9b339",
+   "sha256": "1rndanc9gy62g3r0m4n56ad7nlb6smmm9fnfsv6mis69dxxbbk37"
   },
   "stable": {
    "version": [
     1,
     1,
-    0
+    1
    ],
-   "commit": "86f1ea4be8a0fa1f498bf317dcf54467033fd75b",
-   "sha256": "0m27vinajmdaks0qc9is4329z97g0avgrj1324hp87j55r87kx56"
+   "commit": "5b8792c0949f4298c00e1791cf6097614bf9b339",
+   "sha256": "1rndanc9gy62g3r0m4n56ad7nlb6smmm9fnfsv6mis69dxxbbk37"
   }
  },
  {
@@ -96101,14 +96238,14 @@
   "repo": "purcell/package-lint",
   "unstable": {
    "version": [
-    20241127,
-    1826
+    20250108,
+    1407
    ],
    "deps": [
     "let-alist"
    ],
-   "commit": "0dee43756be149aac216cfa2794ba28f66137962",
-   "sha256": "1p3s7dl8gd54hyyvx0q7ficp60iiyim4js8195nksdqyb71df6vx"
+   "commit": "6f05a369e0718e93c5dce0951cad5e6646296612",
+   "sha256": "08f8pw27nk6pjx8qydn2xf6d5026afhaa50263wlwsgymsbkyimb"
   },
   "stable": {
    "version": [
@@ -96174,14 +96311,14 @@
   "repo": "Silex/package-utils",
   "unstable": {
    "version": [
-    20241206,
-    754
+    20250106,
+    1354
    ],
    "deps": [
     "restart-emacs"
    ],
-   "commit": "8839e98870499c06c3bffe090b4e42a156509a7a",
-   "sha256": "00iw1zq0yjh1wqmzxb677b86nkhw0l7v9sf4abx9cmh955kfchg5"
+   "commit": "41c7bf2c0174a9a8bd6efc2260fa9805fbb44c5e",
+   "sha256": "07292pfhk0lyyiz4gy0kz43xpbzjxddy8a7dpcksbkxy9dlqs9l1"
   },
   "stable": {
    "version": [
@@ -96486,27 +96623,28 @@
   "repo": "joostkremers/pandoc-mode",
   "unstable": {
    "version": [
-    20241109,
-    2313
+    20250117,
+    843
    ],
    "deps": [
     "dash",
     "hydra"
    ],
-   "commit": "db94e520f1ef228b94664ffb748150007af1f40d",
-   "sha256": "1qbh06lj19rxx138j6zj9lrfvfj95qi8fwa9l5g1wqbqlwixcl3v"
+   "commit": "bbb687a6ad9d8af07e38910a0bffeb707b334688",
+   "sha256": "1kraah7663cr9lsymqff25ad80nlih94y871byd925nhyl908kfl"
   },
   "stable": {
    "version": [
     2,
-    33
+    34,
+    1
    ],
    "deps": [
     "dash",
     "hydra"
    ],
-   "commit": "3068a544fc2d1e2cdfd681f931e73f74d15be9ba",
-   "sha256": "13hg9qf64drpz7ak0sz13gj0dblgrfypjszx8iprf6z5kvh33zpk"
+   "commit": "bbb687a6ad9d8af07e38910a0bffeb707b334688",
+   "sha256": "1kraah7663cr9lsymqff25ad80nlih94y871byd925nhyl908kfl"
   }
  },
  {
@@ -96517,11 +96655,11 @@
   "repo": "coldnew/pangu-spacing",
   "unstable": {
    "version": [
-    20221025,
-    522
+    20250124,
+    142
    ],
-   "commit": "2303013e5cd7852136f1429162fea0e1c8cb0221",
-   "sha256": "15myim253yw5pipjidqcj09ayi7zyliaw9dcr4kwcyh6ymv0syaw"
+   "commit": "6509df9c90bbdb9321a756f7ea15bb2b60ed2530",
+   "sha256": "1i52qmky0azwp5pn20nh1zrikn71m95v4hgfc3l3cgq2rqkzzm8x"
   },
   "stable": {
    "version": [
@@ -96892,19 +97030,19 @@
   "repo": "joostkremers/parsebib",
   "unstable": {
    "version": [
-    20241219,
-    14
+    20250116,
+    1521
    ],
-   "commit": "db2de6e30a4fa2a56f165fe7a493307689cc7279",
-   "sha256": "1rgawqwa7dqfiz74fsj1z6nsmjp7dszrxm9jjc9kgnr8w4s3yb2a"
+   "commit": "6843ecc22073484e0e48dbd63735b9b4ba103539",
+   "sha256": "0f3kssvyxjw75g3d5039zznbx3lr7hrcc8ma0gwd2fj0y8a63bjz"
   },
   "stable": {
    "version": [
     6,
-    3
+    4
    ],
-   "commit": "db2de6e30a4fa2a56f165fe7a493307689cc7279",
-   "sha256": "1rgawqwa7dqfiz74fsj1z6nsmjp7dszrxm9jjc9kgnr8w4s3yb2a"
+   "commit": "f0e57a3606d615a54a05d82edb94058a0a6d92a9",
+   "sha256": "1mx47gkn3l7hvknksfcl9r36hhm2hlskibvbkxd31sgzhzgjaxdr"
   }
  },
  {
@@ -97135,26 +97273,26 @@
   "repo": "rjekker/password-store-menu",
   "unstable": {
    "version": [
-    20240820,
-    1055
+    20250120,
+    1455
    ],
    "deps": [
     "password-store"
    ],
-   "commit": "0b181f878c47f2f06da51f5279e04382d6da6527",
-   "sha256": "021kjbzcxqxscy90mmdhv4ia97c5p3n7bdl178imb68k5sigkl5q"
+   "commit": "479c5c6e09ee57ff3737cb69d744acbcc81725ea",
+   "sha256": "01q2kfwd9axaxam4wrnd5sq2swdvfswlmann1bfiv1jhswhhvd09"
   },
   "stable": {
    "version": [
     1,
-    0,
-    1
+    1,
+    0
    ],
    "deps": [
     "password-store"
    ],
-   "commit": "0b181f878c47f2f06da51f5279e04382d6da6527",
-   "sha256": "021kjbzcxqxscy90mmdhv4ia97c5p3n7bdl178imb68k5sigkl5q"
+   "commit": "479c5c6e09ee57ff3737cb69d744acbcc81725ea",
+   "sha256": "01q2kfwd9axaxam4wrnd5sq2swdvfswlmann1bfiv1jhswhhvd09"
   }
  },
  {
@@ -97676,6 +97814,36 @@
    "sha256": "1xkkyz7y08jr71rzdacb9v7gk95qsxlsshkdsxq8jp70irq51099"
   }
  },
+ {
+  "ename": "pdf-meta-edit",
+  "commit": "1b7a7bd3968b75ab987dd67c3e90b713f4b608fc",
+  "sha256": "0g53cgq4mfx9293cmpqblinl9zvnk88rd8z57k3ybl5fazn7j0wa",
+  "fetcher": "github",
+  "repo": "krisbalintona/pdf-meta-edit",
+  "unstable": {
+   "version": [
+    20250114,
+    2348
+   ],
+   "deps": [
+    "compat"
+   ],
+   "commit": "74af23554ee929c191c734794f322cbb854f880d",
+   "sha256": "19vk7zvajm99asrm7dai3ip53clfsjs1bfxv6sqqb0d1vlxm056r"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    1
+   ],
+   "deps": [
+    "compat"
+   ],
+   "commit": "74af23554ee929c191c734794f322cbb854f880d",
+   "sha256": "19vk7zvajm99asrm7dai3ip53clfsjs1bfxv6sqqb0d1vlxm056r"
+  }
+ },
  {
   "ename": "pdf-tools",
   "commit": "1ae754064cd1f062bbdd6ecf9af03fa0c2798cf6",
@@ -97927,15 +98095,15 @@
   "repo": "overideal/perject",
   "unstable": {
    "version": [
-    20241204,
-    1632
+    20250115,
+    1657
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "27c6fdad199f930aff5b0fb1343654ee3b4c4205",
-   "sha256": "1wi61cy4bkwclsviwcfrhyxg0c9facbgx1jh5syqy6pmccw54gi0"
+   "commit": "28fad17c048685d89c815b6bf6e69c3102ee3712",
+   "sha256": "0yg0my4mcgxjf6vdlqh0rmwq4vanf302nlz6kff83vg2wjykg8ln"
   }
  },
  {
@@ -98314,16 +98482,16 @@
   "repo": "wyuenho/emacs-pet",
   "unstable": {
    "version": [
-    20241127,
-    2351
+    20250115,
+    422
    ],
    "deps": [
     "f",
     "map",
     "seq"
    ],
-   "commit": "c2278f9bc1c3a5070021fe3251ed09b5a468d331",
-   "sha256": "0zr5vnbk3bgwx8nj563pbyv93rc0n7xmhqcdgv2nc8pdsvdd7sxi"
+   "commit": "f6b1be00c280419ac1d0edd18529c04aa6f8a6d1",
+   "sha256": "08lslcxa2sd0swn7jp4jyg5772gnma8d0afalcg3bprjlbnwqrrr"
   },
   "stable": {
    "version": [
@@ -98372,25 +98540,25 @@
   "repo": "emarsden/pg-el",
   "unstable": {
    "version": [
-    20241231,
-    1316
+    20250125,
+    1305
    ],
    "deps": [
     "peg"
    ],
-   "commit": "912ad0086a81e672232fa319322a1226bb11fb3c",
-   "sha256": "0z5h1chpvyza7fzqg1li7nl2q7g35xsdpyk51ah34hk5vxq1mwbm"
+   "commit": "a945e203f4f2ca734ddebeaf96b0382c8770a383",
+   "sha256": "1fi6w24jhqdj114y75ncl42202d65sg3n97b5az61l74kgbx55fj"
   },
   "stable": {
    "version": [
     0,
-    45
+    46
    ],
    "deps": [
     "peg"
    ],
-   "commit": "e1510f691bd6bb124e73f6604187c81d2b0c667f",
-   "sha256": "10k166l3zh6wi59il147cal0p50md3dv618wnkg1clax51xk1h44"
+   "commit": "e6199fa1e883c0e6eb47ce6547bd2a782e35820e",
+   "sha256": "0i2ckljbfnc1sgjs14zpzppv1i1icidkrhzss3gkl7fj5wqgdqlh"
   }
  },
  {
@@ -98720,11 +98888,11 @@
   "repo": "emacs-php/php-mode",
   "unstable": {
    "version": [
-    20250103,
-    157
+    20250109,
+    2103
    ],
-   "commit": "b45992a6a9d019fafe7a9dcde19401b0f20a20bf",
-   "sha256": "0810hbdakjasldl4vanigjhj7pixkq3dxad2w60grg0kb8xj9rz6"
+   "commit": "0f756a8c0782ebdc00557addc68763305c91ca51",
+   "sha256": "12alin9lfp8lxrd8g9d1nld8cha4zmfbpjz6mjzmi1midv4b0zdc"
   },
   "stable": {
    "version": [
@@ -98832,8 +99000,8 @@
   "repo": "emacs-php/phpactor.el",
   "unstable": {
    "version": [
-    20241211,
-    1614
+    20250112,
+    201
    ],
    "deps": [
     "async",
@@ -98841,8 +99009,8 @@
     "f",
     "php-runtime"
    ],
-   "commit": "bfbf23983828a067e1dc84d99a45523c60097252",
-   "sha256": "1a3bj2id25lg52qadh85svyjckzn0hh8n20lzddkfl8l11bzgvlr"
+   "commit": "7d08be074a96778eddb07118c016dd1b6ad5f302",
+   "sha256": "07qgxpwcxkc13r4lzw57mgs43n6a4709fqs9xhly2h17vmf4b153"
   },
   "stable": {
    "version": [
@@ -99515,11 +99683,11 @@
   "repo": "juergenhoetzel/pkgbuild-mode",
   "unstable": {
    "version": [
-    20241216,
-    2246
+    20250106,
+    2055
    ],
-   "commit": "1531fd0e4112a633ead0a7ba72d51c2255a4b959",
-   "sha256": "1x1nlcywxik19ldy6bsykx7zhbgj20y50hw5r90ysii4yci4in08"
+   "commit": "aadf3d1d19c5eb9b52c15c5b73b1a46faac5b7d5",
+   "sha256": "086czq4k70ycw8yzck7c51x8lldz4kbv0ha8hlvc76wgcwcb5zv4"
   },
   "stable": {
    "version": [
@@ -101085,19 +101253,19 @@
   "repo": "OpenSauce04/portage-modes",
   "unstable": {
    "version": [
-    20241230,
-    1837
+    20250112,
+    1959
    ],
-   "commit": "5f6b5aa7eb1d8508ca82e5ed1cb4da5870801161",
-   "sha256": "12fl3jx6r650cmiw6d9906ckbqdbcl5qiskz7r1z8dz968pmvn4y"
+   "commit": "05863001fb528ed737c3ba6b7872dbfe1646debd",
+   "sha256": "04l2kx21d6gsgpq5xf6jk3p5j51ci2lr8p77dzhgpagvpbp6lvgw"
   },
   "stable": {
    "version": [
     0,
-    3
+    4
    ],
-   "commit": "5f6b5aa7eb1d8508ca82e5ed1cb4da5870801161",
-   "sha256": "12fl3jx6r650cmiw6d9906ckbqdbcl5qiskz7r1z8dz968pmvn4y"
+   "commit": "05863001fb528ed737c3ba6b7872dbfe1646debd",
+   "sha256": "04l2kx21d6gsgpq5xf6jk3p5j51ci2lr8p77dzhgpagvpbp6lvgw"
   }
  },
  {
@@ -102421,11 +102589,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20241102,
-    1410
+    20250111,
+    1055
    ],
-   "commit": "9b466af28bac6d61fd0e717f1a4b0fcd2f18f37f",
-   "sha256": "1mbrvp1irjlsd3k2qajhlr44c2pc7sbbw57skisl3h2a5fbhygd1"
+   "commit": "0c6e8c105d552ce436ef3da08788101f648285fd",
+   "sha256": "1abmyw7dqbdkcv9gckr7h2zdcb5z87k06am5a4mjikdsq60ljym0"
   },
   "stable": {
    "version": [
@@ -102920,11 +103088,11 @@
   "repo": "ProofGeneral/PG",
   "unstable": {
    "version": [
-    20241126,
-    32
+    20250125,
+    1556
    ],
-   "commit": "d6689469298b4140dc1f0f8b0ff7e8f937041ffe",
-   "sha256": "1d12z41rn5nh15qj4sf0w8xrbd9djxlrz0r6g38fiq63i7krbm4x"
+   "commit": "3c3a21e4dad205dc17a54e568ed387e59ae2ff69",
+   "sha256": "1f330abya5cf6gvhfb9l9j2vbhz3ryd473lf98sipmxkw6a06lm1"
   },
   "stable": {
    "version": [
@@ -103033,10 +103201,10 @@
   "stable": {
    "version": [
     29,
-    2
+    3
    ],
-   "commit": "233098326bc268fc03b28725c941519fc77703e6",
-   "sha256": "0jz2cssbgm895cykv8c76sby9q9g6r0ddgv86n7ss95lp67n0afc"
+   "commit": "b407e8416e3893036aee5af9a12bd9b6a0e2b2e6",
+   "sha256": "0hjngw4bdl2zjw42l5srkn87p3k0rmzzvialfjmj9lsdnz683lyd"
   }
  },
  {
@@ -103601,11 +103769,11 @@
   "repo": "smoeding/puppet-ts-mode",
   "unstable": {
    "version": [
-    20250102,
-    1219
+    20250107,
+    1617
    ],
-   "commit": "e9e40ebfdf61b18bba5986c1ccd33266fce4aaa0",
-   "sha256": "081fszyimxh2r001lzyhwvfppfwsi3p6sk8ab374l8ajp9lin2q1"
+   "commit": "052145cf6c30114c6e6492a1b6fdfda4945e0ac9",
+   "sha256": "0hnd7xixrji80c3k3khm2ypwd4ixij9fix5cpb784xq276y84h7z"
   }
  },
  {
@@ -103872,28 +104040,28 @@
   "repo": "vale981/py-vterm-interaction.el",
   "unstable": {
    "version": [
-    20240915,
-    2042
+    20250122,
+    1757
    ],
    "deps": [
     "python",
     "vterm"
    ],
-   "commit": "95d6842790767c5b8ed1043c1a10c437d955b436",
-   "sha256": "08zd641wadfwa6xm9i3k30id7542bi338pmcjvg97nmgdfv9yrxw"
+   "commit": "461b8c423b53dfd1b40e94377724e9b7b0911811",
+   "sha256": "0bkn2h47iwcba6xgbfgwjsm21g03pa9xfh339ilp9k2y6v00z58i"
   },
   "stable": {
    "version": [
     1,
     0,
-    6
+    8
    ],
    "deps": [
     "python",
     "vterm"
    ],
-   "commit": "95d6842790767c5b8ed1043c1a10c437d955b436",
-   "sha256": "08zd641wadfwa6xm9i3k30id7542bi338pmcjvg97nmgdfv9yrxw"
+   "commit": "6b39ac33fcb622cfc4245f5ec27c708c9fe000b5",
+   "sha256": "144ygc1swx3p9zjc0y8qdlg0sn6fh85s17w6byyzvm0kbrk97hvv"
   }
  },
  {
@@ -104859,11 +105027,11 @@
   "repo": "psaris/q-mode",
   "unstable": {
    "version": [
-    20241129,
-    100
+    20250119,
+    1527
    ],
-   "commit": "b4bbee3ef8cfa5f98fe141dfc61da77385da3b90",
-   "sha256": "1qsj9ng0zxpcqpdgmwkxi9v9p2hr0p6zya5qdjpnag2h2hzcdksv"
+   "commit": "a4a8718605c418c3de0bc48be305dec765151f29",
+   "sha256": "1kf6afhfm1asqy7hps4wxyda1ssw8h4s3h58m6z05j7yhrgamfq9"
   }
  },
  {
@@ -105041,11 +105209,11 @@
   "repo": "quelpa/quelpa",
   "unstable": {
    "version": [
-    20230620,
-    1343
+    20250113,
+    1906
    ],
-   "commit": "b6a73d4e9e06631d2adb7bfbd83bbe7ee4211809",
-   "sha256": "0r7s7y8y7kj5bl6csqyx2jv2kighhj5ch6ck661r1n3095ahjhfj"
+   "commit": "cf01224edd82920a0fb8a90568d2e14347354fc8",
+   "sha256": "08ib68hvw75sdpbqcp3vikcxs3vqvwx2cnrdjwap2by5bwifhdk5"
   },
   "stable": {
    "version": [
@@ -105173,11 +105341,11 @@
   "repo": "jamescherti/quick-sdcv.el",
   "unstable": {
    "version": [
-    20241202,
-    2303
+    20250121,
+    2019
    ],
-   "commit": "7209fba2175cccf67827487e9399538396939a82",
-   "sha256": "1qw46y6fx7bgg33qqjhi6xis77r2ld33dn3yxdf9fk9vg55phcjc"
+   "commit": "c7aa436449f7329304913b1d08ce504b3c56ff1e",
+   "sha256": "0mqaz3828iz3nbzd01x1p84f3h179371i4vw2hwcls89wvaky8g4"
   },
   "stable": {
    "version": [
@@ -105414,11 +105582,11 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20250103,
-    1921
+    20250125,
+    2036
    ],
-   "commit": "571f8266d3ac4e0a4c6684e0da642fdcd649b6ef",
-   "sha256": "1amy3svp3wpj6cadshn1gyh3a34vfbxls8r8amjvqnd94p25kbad"
+   "commit": "a3bcfd2e25bb0e79a5d33b113e12a4375d99de76",
+   "sha256": "12vkhgwbwcqwb8gkahv4mdapr4qn0y15zqcik1krcf1pqf03vdrh"
   }
  },
  {
@@ -106154,20 +106322,20 @@
   "repo": "xenodium/ready-player",
   "unstable": {
    "version": [
-    20241229,
-    1720
+    20250126,
+    1157
    ],
-   "commit": "ecd1a42fa02bac4080a7605f4d2243603a2c30fa",
-   "sha256": "19v9a4x18ayqa1m81zcc23bywz74pd2qsqhvcvwrgrpil1mrrp91"
+   "commit": "b343eaad59b144c48ad35287be4d97cef4c2e57f",
+   "sha256": "1ppcz2n6fj5iv97hgi8w6xh8mr7gx7abxajnjk4qmnnx80vr143y"
   },
   "stable": {
    "version": [
     0,
-    25,
-    1
+    26,
+    4
    ],
-   "commit": "ecd1a42fa02bac4080a7605f4d2243603a2c30fa",
-   "sha256": "19v9a4x18ayqa1m81zcc23bywz74pd2qsqhvcvwrgrpil1mrrp91"
+   "commit": "b343eaad59b144c48ad35287be4d97cef4c2e57f",
+   "sha256": "1ppcz2n6fj5iv97hgi8w6xh8mr7gx7abxajnjk4qmnnx80vr143y"
   }
  },
  {
@@ -106472,20 +106640,20 @@
   "repo": "xendk/reaper",
   "unstable": {
    "version": [
-    20231104,
-    2100
+    20250123,
+    619
    ],
-   "commit": "c78a06b0d10c08ec4090ba61b964022e54415aa5",
-   "sha256": "0kn41lbihrmwjbly3kk7fn47ig80vnciw6kf7pidsqcxagcvwj0y"
+   "commit": "7515ef42e0bfb0fd45d2e283e654271fe20cf447",
+   "sha256": "0lgsyabksiqlsh0m7x0ngryxkjpwl2lx42apjnpcbhl0ddwz9qhm"
   },
   "stable": {
    "version": [
     1,
-    4,
+    5,
     0
    ],
-   "commit": "c78a06b0d10c08ec4090ba61b964022e54415aa5",
-   "sha256": "0kn41lbihrmwjbly3kk7fn47ig80vnciw6kf7pidsqcxagcvwj0y"
+   "commit": "7515ef42e0bfb0fd45d2e283e654271fe20cf447",
+   "sha256": "0lgsyabksiqlsh0m7x0ngryxkjpwl2lx42apjnpcbhl0ddwz9qhm"
   }
  },
  {
@@ -106583,11 +106751,11 @@
   "repo": "svaante/recall",
   "unstable": {
    "version": [
-    20241226,
-    1135
+    20250120,
+    2131
    ],
-   "commit": "37da3dc6db4f734f76a6f1a2965da59030cd63df",
-   "sha256": "04add4kx78jslpa24fx1aq88dw57qfih00mazi0v1k6h8msarlin"
+   "commit": "a8f961e9a5d6b609ee1934a0ae68ed003ee4987b",
+   "sha256": "1zzr92s9sjcxjgwpfgh8dyd9gapyvbr9sp3234465vr21l3ckjfj"
   }
  },
  {
@@ -106677,11 +106845,11 @@
   "repo": "ideasman42/emacs-recomplete",
   "unstable": {
    "version": [
-    20241208,
-    454
+    20250119,
+    1158
    ],
-   "commit": "42642d2e0208eae4bb2a2a886b720fc4e3491ab9",
-   "sha256": "0c4ps9wm994ngbq2rsr1i7zil7ywwsx7f218ws7njd07xf02ik4h"
+   "commit": "9c4245bc1e8961c94e18519528f56c55de1561b2",
+   "sha256": "0akh1ksnziz311njdqgyb93rfnqmwx9ql0390vmc1awq4z7bl747"
   }
  },
  {
@@ -106715,11 +106883,11 @@
   "repo": "mhayashi1120/Emacs-rectplus",
   "unstable": {
    "version": [
-    20150621,
-    44
+    20250120,
+    829
    ],
-   "commit": "299b742faa0bc4448e0d5fe9cb98ab1eb93b8dcc",
-   "sha256": "1vpsihrl03hkd6n6b7mrjccm0a023qf3154a8rw4chihikxw27pj"
+   "commit": "6b1d49b64b331c4f59a265e0fa91333a0e8243c2",
+   "sha256": "12p5rq6403n9jcwgf05g9khy940m9hbfjlpjz5vg8iq30z05zryq"
   },
   "stable": {
    "version": [
@@ -108748,11 +108916,11 @@
   "repo": "tad-lispy/roc-ts-mode",
   "unstable": {
    "version": [
-    20241202,
-    15
+    20250122,
+    208
    ],
-   "commit": "de6a523be86c5ec925b8c58c950dcebef233b09a",
-   "sha256": "0f7002bzckinq14s5q9f39ad3jmzjps9fm4v215zw2lzcd5knlg1"
+   "commit": "8b652d53e3eeb457c4a820a5ca0c1ad4430c9d73",
+   "sha256": "1zxhyx555jwfcrf31sxi24v066d23nvw0ng3ylrlzh3k4fkm1njl"
   }
  },
  {
@@ -108827,6 +108995,30 @@
    "sha256": "03dkccds1pyv3irdjng2abrsi7lzqnyhzh0vnc8xv74nz6rzcvhr"
   }
  },
+ {
+  "ename": "romanian-holidays",
+  "commit": "cda5d9be4ae6f7d07d0560694303952d61f8418c",
+  "sha256": "1r25d7wqy73bb228s0lafccnmx3dhl59gsqzbm21nd6xgmysfcdd",
+  "fetcher": "github",
+  "repo": "petrem/romanian-holidays",
+  "unstable": {
+   "version": [
+    20250102,
+    1029
+   ],
+   "commit": "96c9983ea170503abbd5b3cd79bfe4481c72f43d",
+   "sha256": "1g747pkx6a31x1xybs6fq4yaqgz3ngx87rg97i15v3ff2mc5lcr7"
+  },
+  "stable": {
+   "version": [
+    0,
+    0,
+    1
+   ],
+   "commit": "96c9983ea170503abbd5b3cd79bfe4481c72f43d",
+   "sha256": "1g747pkx6a31x1xybs6fq4yaqgz3ngx87rg97i15v3ff2mc5lcr7"
+  }
+ },
  {
   "ename": "ron-mode",
   "commit": "962f7c87d0630399ea388f25ec5792fa2f2b4489",
@@ -109209,11 +109401,11 @@
   "repo": "ruby/elisp-ruby-electric",
   "unstable": {
    "version": [
-    20200328,
-    1528
+    20250110,
+    1017
    ],
-   "commit": "f2323cd9b5df3b34aa9810ba8109502824925d23",
-   "sha256": "1p0l0fsn0jcgb4raimyc4d1wpfksrfhn0rkwdazadvm6s8baydf7"
+   "commit": "c53376da891713e0c49f01aad2ff64d4fbb0b812",
+   "sha256": "14grv2gwr6lyjlcp8h1frvipyisakkw2q0jpv4h5rd5bzky7m8w0"
   },
   "stable": {
    "version": [
@@ -109736,8 +109928,8 @@
   "repo": "emacs-rustic/rustic",
   "unstable": {
    "version": [
-    20241110,
-    729
+    20250117,
+    306
    ],
    "deps": [
     "dash",
@@ -109751,8 +109943,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "9fdf5c76b20cfc2985d518b3a4ae7b9634b39999",
-   "sha256": "0kwvvk2gx2dcm9y676n00jhaqicxlb0nf4kqwj3grwvhdjvr93wg"
+   "commit": "c1e1d5db1c156aaf2b29cc537abd89a07a76f88b",
+   "sha256": "0f38w5flac84ar2mdmmsd11ksa18czfabh5dz8d51a0nlgz8vg0r"
   },
   "stable": {
    "version": [
@@ -110331,14 +110523,14 @@
   "repo": "openscad/emacs-scad-mode",
   "unstable": {
    "version": [
-    20250102,
-    957
+    20250112,
+    1857
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7f5b0e34885346a18b381ac0dc457e0f347a7187",
-   "sha256": "1l50fd0fr66ws4i071kfzm28jscw3gcl9ss1nf2z97d052p457lj"
+   "commit": "7f74580a34fa80b44412dc2e6b40a0ff332a20e5",
+   "sha256": "1c1mi7w9rcjaqx3araxzaj1dnmwxnbqi1fd28pq9xjmh4bkhm24g"
   },
   "stable": {
    "version": [
@@ -110352,24 +110544,6 @@
    "sha256": "1m71n6kx6fg5hprk1zry3is1hg32bmhh476960lygxp195hkx9y8"
   }
  },
- {
-  "ename": "scad-preview",
-  "commit": "18a043064223906510adbb837f1be329252dbd50",
-  "sha256": "0wcd2r60ibbc2mzpq8fvyfc1fy172rf9kzdj51p4jyl51r76i86z",
-  "fetcher": "github",
-  "repo": "zk-phi/scad-preview",
-  "unstable": {
-   "version": [
-    20211212,
-    1128
-   ],
-   "deps": [
-    "scad-mode"
-   ],
-   "commit": "c5449b26c63f3e0a695905a7e4e84f8d844f761b",
-   "sha256": "1syz8cjyw4rjv1hbvs42r7n56jzjz5c71s21kmm8rp7hlbz71jhr"
-  }
- },
  {
   "ename": "scala-mode",
   "commit": "eb0b5735e9d930502ea7346e29d350ba8068440c",
@@ -110560,11 +110734,11 @@
   "repo": "meain/scopeline.el",
   "unstable": {
    "version": [
-    20240928,
-    813
+    20250120,
+    331
    ],
-   "commit": "f9166b1df3aa3eebdac3b544da159b09eebcb3cc",
-   "sha256": "0yd7qxv1dcyzf2gcxnifk46rwx0h9zribc7k6mqmjdwazc5sskyl"
+   "commit": "5f2cd5aad329190ee3dc56d8003fc957dd65f211",
+   "sha256": "1i5bxhrmhljhn2nkv7zvm38yyhvj16i07k96zas4zciwn899a65m"
   }
  },
  {
@@ -110575,14 +110749,14 @@
   "repo": "technomancy/scpaste",
   "unstable": {
    "version": [
-    20230627,
-    1800
+    20250125,
+    453
    ],
    "deps": [
     "htmlize"
    ],
-   "commit": "4723c551951c5e86ceaf078846f4f46db38739fe",
-   "sha256": "0hahk2m0cvky77h9p5zrfx0qcig4r3qyp9c1ji02kal64i9aib1s"
+   "commit": "7d4f9d5f392e05877ba3865c08a8f04892da3705",
+   "sha256": "04mndh337x4dm3giz59c0impgq439dzn9m41sbc8r95z2y5pak5w"
   },
   "stable": {
    "version": [
@@ -110776,11 +110950,11 @@
   "repo": "ideasman42/emacs-scroll-on-jump",
   "unstable": {
    "version": [
-    20240421,
-    905
+    20250113,
+    923
    ],
-   "commit": "b89127aa03a1add43017493c51f1f09b775bc92c",
-   "sha256": "1i3hq9lhb0rsq3ccwkaw151bk4gb68d0vwzwklxwaz4yx2np9rn8"
+   "commit": "1badf2f909871d30b0256c41cf2252716a4b5da1",
+   "sha256": "0svqxl48vgdlk50c34l0yx3hv01gaa8jwq7nkj6fjbf9vn4xw9yd"
   }
  },
  {
@@ -111251,11 +111425,11 @@
   "repo": "Anoncheg/selected-window-contrast",
   "unstable": {
    "version": [
-    20241226,
-    953
+    20250108,
+    1338
    ],
-   "commit": "41003daf4b17f9cc38f24b834e8e26668760f2da",
-   "sha256": "1p7asx9y8ixa8a8jv3ncymf8llz7fnj6ib0pbb7znpw35fjh96pb"
+   "commit": "a913fda9fcb2e73cfa213444ca811c388b5fcc6c",
+   "sha256": "0j5lpykjhjddai0hji1qcsaxbxr0n2wi2jf7pb2sxz9b17c570d6"
   },
   "stable": {
    "version": [
@@ -112721,15 +112895,15 @@
   "repo": "chenyanming/shrface",
   "unstable": {
    "version": [
-    20240916,
-    440
+    20250121,
+    1122
    ],
    "deps": [
     "language-detection",
     "org"
    ],
-   "commit": "2c3de9cb0c90b573f763243666e013901f472bf6",
-   "sha256": "027vi8gwwma6wr8n4n8n4grab821rm15a2xq639s0rglgqzy212i"
+   "commit": "04ec50b3be4263ba3226b1fc7ebdc122c5312825",
+   "sha256": "1jy8l5z521nrxxki1d053d9ir5vqj7jyyhqll8byraajii4b73bj"
   },
   "stable": {
    "version": [
@@ -113594,11 +113768,11 @@
   "repo": "laishulu/emacs-smart-input-source",
   "unstable": {
    "version": [
-    20241229,
-    1843
+    20250120,
+    852
    ],
-   "commit": "fa12ae71e96dc3eb620db301c7e16ea1d15cc4c9",
-   "sha256": "1s9irjww9dsd7la81nsczxarp44y3v75axg912337w2pzj569bj1"
+   "commit": "16cde9e5c0a262933ff22e1e56d872b2cb64fa06",
+   "sha256": "1i3zqx730q442q1r6v74q1s8jpqaafllln5xba4961cpcn3nxqvx"
   }
  },
  {
@@ -113862,8 +114036,8 @@
   "repo": "emacs-slack/emacs-slack",
   "unstable": {
    "version": [
-    20241226,
-    2336
+    20250121,
+    2324
    ],
    "deps": [
     "alert",
@@ -113875,8 +114049,8 @@
     "ts",
     "websocket"
    ],
-   "commit": "ea3b1a30dc349df33288eb4eefbbd3a5ee28a9ae",
-   "sha256": "107d4kxj2r62k5p0rdy9dz78qrn104rrmz6ig1983dxjq7sxxfkn"
+   "commit": "76b90367e11cb11927e44392fbc432c444afebf3",
+   "sha256": "0k9kyvdn4yfgv1311sbihfv7z9348xx7zndzn6xmybxcrr13wz14"
   }
  },
  {
@@ -113887,14 +114061,11 @@
   "repo": "mhayashi1120/Emacs-slideview",
   "unstable": {
    "version": [
-    20150324,
-    2240
-   ],
-   "deps": [
-    "cl-lib"
+    20250121,
+    324
    ],
-   "commit": "b6d170bda139aedf81b47dc55cbd1a3af512fb4c",
-   "sha256": "11p1pghx55a4gcn45cadw7c594134b21cdim723k2h99z14f89az"
+   "commit": "4d7c8b91d339126b4c5a6365362aadb90ee0e7f9",
+   "sha256": "070rq46rl215sklvmknk3vln8l81c7rfh4cwh97rh5sc878nlrv9"
   },
   "stable": {
    "version": [
@@ -113937,14 +114108,14 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20250101,
-    459
+    20250126,
+    2243
    ],
    "deps": [
     "macrostep"
    ],
-   "commit": "af6f1fca2f45c151f830f42905d6fc0f66053798",
-   "sha256": "0wxxlcik32cggjr591ksvxcrsbwalf1bcysjj5yal8jw0b8k7fi1"
+   "commit": "5006caa5b44665b53431ece0baa298f2ffc521eb",
+   "sha256": "12wxaa0r8jly16ng0r76qbla3slpsw3lavv85ad48jwzwsf65ws0"
   },
   "stable": {
    "version": [
@@ -115196,16 +115367,16 @@
   "repo": "danielfm/smudge",
   "unstable": {
    "version": [
-    20250101,
-    2103
+    20250115,
+    52
    ],
    "deps": [
     "oauth2",
     "request",
     "simple-httpd"
    ],
-   "commit": "5768ea8048b906bfa6ae942ecd4f533a9a55e8c5",
-   "sha256": "1j4p088kzhsdil4svimhcp02xb09islr7zzk5qy35dxa1ak2pv8r"
+   "commit": "aa806e84506d332bdbf379c199f66813daf4c855",
+   "sha256": "1qc4zysyny84a3z755nlqsjhhn2igbn1i2284dxarcswl56i6a7d"
   }
  },
  {
@@ -115351,15 +115522,15 @@
   "repo": "SpringHan/sniem",
   "unstable": {
    "version": [
-    20240814,
-    931
+    20250124,
+    733
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "e57e3b2afdabfa3ed02307f2f8839c822d680f92",
-   "sha256": "1nk6q0a2ssbdqcidfbbq54alhpb7w1i4l00c8y3690n1i2q1r2rx"
+   "commit": "24c5279b4dc031755fb4ad7d64dbebd476d65750",
+   "sha256": "1442hv3qvfp11hs14mhpg0xkiay9x3yqrz795g61f9lv7wpm4gna"
   }
  },
  {
@@ -116426,11 +116597,11 @@
   "repo": "brailcom/speechd-el",
   "unstable": {
    "version": [
-    20250104,
-    1435
+    20250118,
+    1141
    ],
-   "commit": "4dc3e407509e18c383a21b6a2368a27c7dbb354a",
-   "sha256": "1qvrd8w5lx3kgjb3jdnkvhgfi4wpx0d1l526slgrz3nrqi3f7dp3"
+   "commit": "0e509d392c7f82ca2451a59b97d551382136d2d5",
+   "sha256": "0xh8hvpdy1k054pfkl00imf43nvflh2ykzj3z83h8j2i0ngxn80h"
   },
   "stable": {
    "version": [
@@ -116692,20 +116863,20 @@
  },
  {
   "ename": "spotify",
-  "commit": "855ea20024b606314f8590129259747cac0bcc97",
-  "sha256": "07y6d3cz3nziasza3znysvcnx3kw156ab78kw5y0pdll45nw210x",
-  "fetcher": "github",
-  "repo": "remvee/spotify-el",
+  "commit": "7df53b5d2ac1f86e31f08279755ffc3b0552574a",
+  "sha256": "1z8j5nr56zzhm8zd9jim2kgfj9xdz02xhvpixygj2pq92pzijn0q",
+  "fetcher": "codeberg",
+  "repo": "rwv/spotify-el",
   "unstable": {
    "version": [
-    20200615,
-    1418
+    20250106,
+    1015
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "7e28ef0b4519c6a46fce6a89c0ff1ed775eda71a",
-   "sha256": "0mi8g6ryjg7czrr6fchwq9459ijd5c9wsvj3s9j0l0w4jcyxrvrd"
+   "commit": "d918b5187638e0c44a2a2584f3980244b6aae3fa",
+   "sha256": "1mxyd2x387smwahqqk5417rg7m7zzl7w6abb03v6rfyahn723hsw"
   },
   "stable": {
    "version": [
@@ -117159,11 +117330,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20241230,
-    338
+    20250126,
+    2130
    ],
-   "commit": "9e667e59946c47a78cca88bf708efbe88ccc4a9e",
-   "sha256": "1fqzw7lqh3zrilxmdcsnfn0pbq9wqrjpmmkjsx4al688s31pbhan"
+   "commit": "04cdb7758d1af7abec70209aece9d6c02bba1ea6",
+   "sha256": "16gzi95ifz0dyibcinxqjsnk6x40qi1pacy1hwwjr8xwfps0rfmi"
   },
   "stable": {
    "version": [
@@ -117633,20 +117804,20 @@
   "repo": "stacked-git/stgit",
   "unstable": {
    "version": [
-    20250102,
-    253
+    20250118,
+    2328
    ],
-   "commit": "10db7b5131d11b6bd27fb516fa13ecd2967b50cf",
-   "sha256": "1lcy8sib9l551dp3f5z9akmpdq9jkndfbp8kcj917gkbhdp5a82z"
+   "commit": "67c7c7b25f5d128b1b5a6ab8d2195ef130540b8e",
+   "sha256": "0ahilkpwh56lv1c02sdlnnxmq5r37v8mxm7sd3pyq0li93789am7"
   },
   "stable": {
    "version": [
     2,
     5,
-    0
+    1
    ],
-   "commit": "10db7b5131d11b6bd27fb516fa13ecd2967b50cf",
-   "sha256": "1lcy8sib9l551dp3f5z9akmpdq9jkndfbp8kcj917gkbhdp5a82z"
+   "commit": "67c7c7b25f5d128b1b5a6ab8d2195ef130540b8e",
+   "sha256": "0ahilkpwh56lv1c02sdlnnxmq5r37v8mxm7sd3pyq0li93789am7"
   }
  },
  {
@@ -117760,15 +117931,15 @@
   "repo": "beacoder/stock-tracker",
   "unstable": {
    "version": [
-    20240430,
-    247
+    20250106,
+    1702
    ],
    "deps": [
     "async",
     "dash"
    ],
-   "commit": "7004467c995e0104cad874361669e6b395b3da48",
-   "sha256": "03f27qmmfdqj4khjgs611222lc38s80fjimfggg4641rzqgxqq4h"
+   "commit": "d77cbbe114342ce7cddece16c8caafd806a2e4ce",
+   "sha256": "01h29gg8zbfm29xdkmiq20ky0zvrn4lg8jflc3r49d5hprdvggk4"
   },
   "stable": {
    "version": [
@@ -118494,11 +118665,11 @@
   "repo": "mkleehammer/surround",
   "unstable": {
    "version": [
-    20231211,
-    1514
+    20250124,
+    1628
    ],
-   "commit": "5c6e4ba9a4540fbcebfe6d21363179a15bc4ee9e",
-   "sha256": "1fcr9jbvmh3vaabk0bjnczkli594vw5mblc5awzib672p288pwij"
+   "commit": "32a63da201064bb0787fd2e7a79e41878e0223a4",
+   "sha256": "12p5srddv2acmklsl9d8rkhk9i680i3c0ws2slhb8imja45k6w3z"
   }
  },
  {
@@ -118882,14 +119053,14 @@
   "repo": "swift-emacs/swift-mode",
   "unstable": {
    "version": [
-    20240921,
-    444
+    20250111,
+    539
    ],
    "deps": [
     "seq"
    ],
-   "commit": "ab189d6e89ac4c0f776d691a41ddeaf9730260d1",
-   "sha256": "176p83c5gjm645qdvw0zcgs5l2yr68l6nyy03rs30b170yah14h6"
+   "commit": "2c0b2b72dc908652914b62a1e64b1d30144839ce",
+   "sha256": "06zhz1rhh2lwj12dmx4qsixwfavg3mxkp65isnxmg2bvvx4q96mi"
   },
   "stable": {
    "version": [
@@ -118912,11 +119083,11 @@
   "repo": "rechsteiner/swift-ts-mode",
   "unstable": {
    "version": [
-    20240811,
-    853
+    20250115,
+    1906
    ],
-   "commit": "e094c17022e5a3fc27cc504fef6138cdde14ad00",
-   "sha256": "1qrlxw0v9skj318vfllnalz7013bxdmmqp4cdv2hmdl6jnmzcz13"
+   "commit": "43a0be79f9758fc444f5fafdff6023c4c7bf80f7",
+   "sha256": "1bpcgzzllmraaaic0kam78ka9ikx56jz8lkdjijzk3fsgc9jmnh6"
   }
  },
  {
@@ -119466,26 +119637,26 @@
   "repo": "hpdeifel/synosaurus",
   "unstable": {
    "version": [
-    20191125,
-    552
+    20250113,
+    2057
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "14d34fc92a77c3a916b4d58400424c44ae99cd81",
-   "sha256": "1z6ij6yydjym1ds2vshnkaakng0qgix4r7kzndh8jwrisvb5vml3"
+   "commit": "690755ce88a50e65ab0441ce9aabe6341aae3964",
+   "sha256": "143kb32vairra6fvi3jdr60a2lqjjrgliwvqd1q7dcjyyn35j25z"
   },
   "stable": {
    "version": [
     0,
     2,
-    0
+    1
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "14d34fc92a77c3a916b4d58400424c44ae99cd81",
-   "sha256": "1z6ij6yydjym1ds2vshnkaakng0qgix4r7kzndh8jwrisvb5vml3"
+   "commit": "690755ce88a50e65ab0441ce9aabe6341aae3964",
+   "sha256": "143kb32vairra6fvi3jdr60a2lqjjrgliwvqd1q7dcjyyn35j25z"
   }
  },
  {
@@ -119624,16 +119795,16 @@
   "repo": "vapniks/syslog-mode",
   "unstable": {
    "version": [
-    20240818,
-    2215
+    20250122,
+    2126
    ],
    "deps": [
     "hide-lines",
     "hsluv",
     "ov"
    ],
-   "commit": "3972f7e6697c052b293a8b090f08a94bf7296729",
-   "sha256": "1bhksmfrbzq2mirx8rqh3ccp0946rj53lh4218vg88pbvb9dh1v2"
+   "commit": "b17ad3520bb9ebf0cd2837581dcca0d26559a8c8",
+   "sha256": "1vv251b6bgmk4xvjsdp9k2l8cbzak900wa4valxbpc8zgiy7klm8"
   },
   "stable": {
    "version": [
@@ -120047,14 +120218,14 @@
   "repo": "mclear-tools/tabspaces",
   "unstable": {
    "version": [
-    20241123,
-    1957
+    20250116,
+    229
    ],
    "deps": [
     "project"
    ],
-   "commit": "4fd52c33f4a215360e2b2e1b237115a217ae9bbe",
-   "sha256": "0k17vaflbqm5n7jcllpaz4idmvmy79njsaq9i4r5py367g85qa7z"
+   "commit": "f552823f51f11d66492f754deb51abd709c08ed9",
+   "sha256": "038il7nvymxh7wryskylz3ma4xl63jjvg6fvdjpa8x4ry60w4z5j"
   }
  },
  {
@@ -120444,15 +120615,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20241220,
-    1052
+    20250124,
+    1508
    ],
    "deps": [
     "transient",
     "visual-fill-column"
    ],
-   "commit": "3836cff15393fe1dc1addb4fe46b11878dab4891",
-   "sha256": "14f3hsc6rkbb7b6z35154y9hqhgv2rmwnkl0xz18py8y8s524j77"
+   "commit": "d724ded7b83b52af1b9ab1ea34ca208c5e71b7bd",
+   "sha256": "1q325gf99v82qhz0gp3dvsdcn4vj8bn8crnxmmhlz4339k1pllag"
   },
   "stable": {
    "version": [
@@ -120532,14 +120703,14 @@
   "repo": "caramelhooves/teleport.el",
   "unstable": {
    "version": [
-    20240718,
-    652
+    20250110,
+    1250
    ],
    "deps": [
     "dash"
    ],
-   "commit": "929f87990a6ee83dfcb7ebf9f8580828f1281ebb",
-   "sha256": "03l7g5cjsi6cnmd119fpkvhnc2arid467s9f7i4sh36l6xw5q5li"
+   "commit": "30bd57e3040b2d7e0a527e47cc773584e3b873a6",
+   "sha256": "0mdwsfmdiji493v276phb8q62znc57mx3ys7xvy3aj57rn0yj2ca"
   }
  },
  {
@@ -121785,21 +121956,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20241229,
-    2000
+    20250120,
+    1115
    ],
-   "commit": "1b906076d75be39b1b6b5e7bcae9a43530ec0d80",
-   "sha256": "0apiyi0715xigyqf168kxm85jsjyy0ryqvphmmb9rm5hi510ixi9"
+   "commit": "2979524b28f0519adc1c6150a689c5436953b22e",
+   "sha256": "1bxymybdjimvxd2qj3vhi6izdj6plnc7j6b7s34w9iqw68xikcn9"
   },
   "stable": {
    "version": [
-    2024,
-    12,
-    30,
+    2025,
+    1,
+    20,
     0
    ],
-   "commit": "1b906076d75be39b1b6b5e7bcae9a43530ec0d80",
-   "sha256": "0apiyi0715xigyqf168kxm85jsjyy0ryqvphmmb9rm5hi510ixi9"
+   "commit": "2979524b28f0519adc1c6150a689c5436953b22e",
+   "sha256": "1bxymybdjimvxd2qj3vhi6izdj6plnc7j6b7s34w9iqw68xikcn9"
   }
  },
  {
@@ -121849,14 +122020,14 @@
   "repo": "tidalcycles/Tidal",
   "unstable": {
    "version": [
-    20240407,
-    1952
+    20250120,
+    1406
    ],
    "deps": [
     "haskell-mode"
    ],
-   "commit": "88f09edf6bef2228d5f530dea872b08a9d803066",
-   "sha256": "1r1d5hl49vdbwg5fcbfd0r0kwnc36knbfbr8fii4j73icm1g3frd"
+   "commit": "d1023afe4703c2d43cc9b5ab20897c31d02b46f3",
+   "sha256": "18z7cds0mhlx9bi19jl8irk2pb9nv674w7rxvvxr6hhww5pqkdgp"
   },
   "stable": {
    "version": [
@@ -122189,11 +122360,11 @@
   "repo": "aimebertrand/timu-caribbean-theme",
   "unstable": {
    "version": [
-    20240227,
-    2103
+    20250107,
+    1439
    ],
-   "commit": "9c6ea9dd33dffd939a8f4a67097329d72c381b11",
-   "sha256": "1z488qr0y6grq3zadyq1xwhgxcxvwdjfdn7bm9mynf84iixikff3"
+   "commit": "ef46da7bf6c3f597a49be9e38aa0acecc07fa587",
+   "sha256": "16ns9f7600nw4aj6cyi2a43kflyrsrxdp5v1f24w5wa527iqp4dv"
   },
   "stable": {
    "version": [
@@ -122212,19 +122383,19 @@
   "repo": "aimebertrand/timu-line",
   "unstable": {
    "version": [
-    20241107,
-    2145
+    20250113,
+    1710
    ],
-   "commit": "cbb456f96f5a300d4705565660de7e6dbb225dbe",
-   "sha256": "0m6z0ckypp2lkh4s1yqlsq724axwh5spnx06jjcr0dcdv4rkj2sp"
+   "commit": "b3222491602e29f79c2e569903fc7d3b67c18f34",
+   "sha256": "10kxxzbjdb5kvpbjc4jxa476c5kvcikjjrr60gkf9zajzd372nhn"
   },
   "stable": {
    "version": [
     1,
-    0
+    4
    ],
-   "commit": "9744c8ac9070ca8b744c0207a6f573d8eddf5adc",
-   "sha256": "0zlaqdzij0pfqyq7ln8zpk5r2rx0vvv98a29f2wwxccspikps0sj"
+   "commit": "7320c7eddd18703d0897283556f0ad68c50ec4e6",
+   "sha256": "19xj74m7i2mvk0xy6yx16brwpf8m4riwfphh5qzdwaib7nha5q26"
   }
  },
  {
@@ -122235,19 +122406,19 @@
   "repo": "aimebertrand/timu-macos-theme",
   "unstable": {
    "version": [
-    20240404,
-    1614
+    20250120,
+    1937
    ],
-   "commit": "ed50e3b01f832f60aa183643c8223ce9787c729f",
-   "sha256": "0c9xyg9hbrbn52y7lcpjzf2ipkd7xmp7rgswcbci4nmi7plxcwc2"
+   "commit": "1371531fd95cf034b3069f91a678dd0ab0d52027",
+   "sha256": "159r4zyjanwnb5msvs6yf1312hbaq2fsmp51mbxvqhmqwpyr9h3z"
   },
   "stable": {
    "version": [
     1,
-    4
+    5
    ],
-   "commit": "7734bd7287fa18cad8c146beabd52b52444e9da3",
-   "sha256": "0zm7wyjjwz9hlx23v1nvxnxgizb8q31bcg1fqh5gsgijka9fdzqx"
+   "commit": "1371531fd95cf034b3069f91a678dd0ab0d52027",
+   "sha256": "159r4zyjanwnb5msvs6yf1312hbaq2fsmp51mbxvqhmqwpyr9h3z"
   }
  },
  {
@@ -122258,11 +122429,11 @@
   "repo": "aimebertrand/timu-rouge-theme",
   "unstable": {
    "version": [
-    20241002,
-    1205
+    20250107,
+    1435
    ],
-   "commit": "5ad5e1c35ef9228938598aac7b0f3aef51c9d257",
-   "sha256": "0jm9wavq7pj6akp4q75nxa6bal8gazj8h8rp51fnp05wj5frp6pb"
+   "commit": "143dbef14cff70bd111ca4a6d15ad863146eb9b8",
+   "sha256": "1iypnzgd2f7p6pgs0g321a0s8g69myx262i25jk13vn1x93qci5z"
   },
   "stable": {
    "version": [
@@ -122281,11 +122452,11 @@
   "repo": "aimebertrand/timu-spacegrey-theme",
   "unstable": {
    "version": [
-    20241002,
-    1256
+    20250107,
+    1423
    ],
-   "commit": "720168572c48ec0c527db89c7bf2699b5f87d477",
-   "sha256": "14wx40qv4nnqmswc9qrw7vl43vwqz9bw7l4s41m0ww2liwrdx4cr"
+   "commit": "cc5133287bb4949f8b286e98a7f7f034e06cda07",
+   "sha256": "1ddsn8a3gx28pnj1fs489nq7m5ci6khk73cg5mpkhk3pjvrxab96"
   },
   "stable": {
    "version": [
@@ -122786,11 +122957,11 @@
   "repo": "jamescherti/tomorrow-night-deepblue-theme.el",
   "unstable": {
    "version": [
-    20241202,
-    1540
+    20250124,
+    1956
    ],
-   "commit": "44b864c94b76310fd8429dbd6b7484c7c2ac50cf",
-   "sha256": "1sj8a3vvl2kz9hkbfc4zk4k6qykp7ds0h7y6a8bxpqrcmna9m4c5"
+   "commit": "b8f714d4d5d97660206abe626b1d887cb49f7031",
+   "sha256": "1dh1ffqypf5pi2ij9hsldw4xc7wpf1dkbrrw0hb3f9qfsjd506j7"
   },
   "stable": {
    "version": [
@@ -123270,20 +123441,20 @@
   "repo": "fosskers/transducers.el",
   "unstable": {
    "version": [
-    20241103,
-    35
+    20250113,
+    1054
    ],
-   "commit": "f8f46db6ddba6641669160fffb3f98213ab5b213",
-   "sha256": "1xdiyzzy2ld7xv2wd9aghivzm90cnjykm3hfaa1wr75006bsm88f"
+   "commit": "18f61af19d9187bebe4d4cbd95ed855618a81668",
+   "sha256": "00kb7fq1ljms0mwr1m0kq9dy7f6hah5g7x57f93fnhaf769bsc2j"
   },
   "stable": {
    "version": [
     1,
-    1,
-    0
+    3,
+    1
    ],
-   "commit": "7e75ccee58edaf16d98a1b3aef14035daf4a5370",
-   "sha256": "1c26xw7q4ksdrifs347br6rxmb36gz4fsz5j51b2gmr9v0fpy3ml"
+   "commit": "18f61af19d9187bebe4d4cbd95ed855618a81668",
+   "sha256": "00kb7fq1ljms0mwr1m0kq9dy7f6hah5g7x57f93fnhaf769bsc2j"
   }
  },
  {
@@ -123331,15 +123502,15 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20250103,
-    1731
+    20250122,
+    1219
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "000ff15942878aa1108abaa020da86ada675fea9",
-   "sha256": "137h1m67dyrnb9l3lm90xfwsl56ih8rc0vahw38fm6ny87sl64sd"
+   "commit": "680f079b5e2b67ef5e904168a27680cbf6831b6a",
+   "sha256": "0rrmzix73w2yx7p2pyd7i9winw029syd3sxjba1h4wgjl4jxq6sn"
   },
   "stable": {
    "version": [
@@ -123807,26 +123978,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20241229,
-    1957
+    20250127,
+    444
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "e2ee3f66c62139f4cd4483c4d97ec34cb279df9d",
-   "sha256": "18yzy3xgiidrxz30fyj4wagjz55m3xh78cm7k8fqb4inir1hi7ws"
+   "commit": "0b91637e22182f2102903ca7203909f1a0d16d3d",
+   "sha256": "1fv91sd9amy2q176q78kmlmjkfs14v67plgv6g0nnjxa1dhjmz7h"
   },
   "stable": {
    "version": [
     0,
     12,
-    245
+    249
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "e2ee3f66c62139f4cd4483c4d97ec34cb279df9d",
-   "sha256": "18yzy3xgiidrxz30fyj4wagjz55m3xh78cm7k8fqb4inir1hi7ws"
+   "commit": "0b91637e22182f2102903ca7203909f1a0d16d3d",
+   "sha256": "1fv91sd9amy2q176q78kmlmjkfs14v67plgv6g0nnjxa1dhjmz7h"
   }
  },
  {
@@ -123903,8 +124074,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20250104,
-    1240
+    20250105,
+    1321
    ],
    "deps": [
     "ace-window",
@@ -123916,8 +124087,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "ac3f0706bf6248b7321da683438efdcc6bce3e4c",
-   "sha256": "0r0iwf4606l21aljh971lbndjdynbm9yxvzcg9srrlgmf80ghzxp"
+   "commit": "32bb3dd02ddfca85661614b3b227e770fab821e2",
+   "sha256": "0ys4mn9rgx4mc7s701hz2a4z7ymghbd1248yj26ygal89jpar9sq"
   },
   "stable": {
    "version": [
@@ -124070,8 +124241,21 @@
   "repo": "rainstormstudio/treemacs-nerd-icons",
   "unstable": {
    "version": [
-    20230828,
-    544
+    20250116,
+    1651
+   ],
+   "deps": [
+    "nerd-icons",
+    "treemacs"
+   ],
+   "commit": "eac9fb5d92b8b29e7c4fcf9f3baddb2cb0b04575",
+   "sha256": "15mfxaimbwv87nxsna83wcslmpzyclx8n09kzwmchy97ri2xl67h"
+  },
+  "stable": {
+   "version": [
+    0,
+    0,
+    1
    ],
    "deps": [
     "nerd-icons",
@@ -124387,6 +124571,30 @@
    "sha256": "1vc50y7a248f0b4bk6mawb6f7n5dd6skrln8asall2m834bzzg37"
   }
  },
+ {
+  "ename": "trope-mode",
+  "commit": "53a7fd9cb99a45c1b4b763d0706e525f1b2ba365",
+  "sha256": "1xwaajl2y2q9c1rxpl4nwhvq1l6ciwvfq3gz8gp0c9p12nkrrh3z",
+  "fetcher": "github",
+  "repo": "TriAttack238/trope-mode",
+  "unstable": {
+   "version": [
+    20250120,
+    2029
+   ],
+   "commit": "50ff6d4181a01115aa5a483eb16bc7bfc4b1aaa9",
+   "sha256": "0w0flpg7bhqlmvf88cgrz0bd73d3j67n0vjiqz3aahvj6jr8jz8q"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "commit": "f0f276d2a69bc97faee7d1f53d34a50d8ca51c61",
+   "sha256": "01qh1xvn4a83k8smi7005v3qmirs5a8x8s8hypyha6zxbfpng4wm"
+  }
+ },
  {
   "ename": "trr",
   "commit": "56fa3c0b65e4e300f01804df7779ba6f1cb18cec",
@@ -124657,14 +124865,14 @@
   "repo": "smallwat3r/tubestatus.el",
   "unstable": {
    "version": [
-    20241215,
-    2343
+    20250112,
+    1642
    ],
    "deps": [
     "request"
    ],
-   "commit": "bf482b445ac00addffcff634bc4ca51021d7f373",
-   "sha256": "187laykgr5cs7y8fl08arsmyav0imhjiqismgbgxbvdvfanf4bgj"
+   "commit": "3d7bcfb12823c0084190b1a02bbeed3768db2bff",
+   "sha256": "0310i78a6p266xa8rry72a1c06d8mi3aj17cribq1pwrgccq5x98"
   }
  },
  {
@@ -124702,16 +124910,16 @@
   "repo": "gcr/tumblesocks",
   "unstable": {
    "version": [
-    20191014,
-    356
+    20250109,
+    547
    ],
    "deps": [
     "htmlize",
     "markdown-mode",
     "oauth"
    ],
-   "commit": "0e4c3847e31a59d405b9927107a23dde9531d744",
-   "sha256": "1gns60yj1ylm87456gzwr0gy0kivp5bd290rg6d8xbc86jdcls19"
+   "commit": "4e72482b21750f495bffa6785b873d86743e9c0a",
+   "sha256": "0y7m5m1q1wx23786mi2y38i6qw922qczd40qmjd2vr5xzndphn5j"
   }
  },
  {
@@ -124772,6 +124980,36 @@
    "sha256": "0khl4q22x6vdn87xdqqg5f535d4dqpnfbhk6qhlh187p1w7qaiq4"
   }
  },
+ {
+  "ename": "turtles",
+  "commit": "f354e900b7ca1654bfd0a38736aa6c97d4234c42",
+  "sha256": "0sn4a2brsyjcfbd41l6p2s497xgwfgqhlr607fli1n7mg4hcd5r6",
+  "fetcher": "github",
+  "repo": "szermatt/turtles",
+  "unstable": {
+   "version": [
+    20250113,
+    1249
+   ],
+   "deps": [
+    "compat"
+   ],
+   "commit": "3b7a9fdfd5b12decaef86e4988314e5a027959bb",
+   "sha256": "0rrkbmdjlr26yphfagsbdkl9ndprkm9ag2y9cgmzml6g2m7jpai9"
+  },
+  "stable": {
+   "version": [
+    2,
+    0,
+    0
+   ],
+   "deps": [
+    "compat"
+   ],
+   "commit": "08bd2c218f1ab75711c62bfa549beb2094009270",
+   "sha256": "0gwnsrfiiizcrcccbs3pyx030wydg6xmh7vy9r7lvbh8hmxghbyg"
+  }
+ },
  {
   "ename": "twig-mode",
   "commit": "400c75bf336b8d610f0a2c1732cc78beb502e1f3",
@@ -124928,11 +125166,11 @@
   "repo": "emacs-typescript/typescript.el",
   "unstable": {
    "version": [
-    20240603,
-    630
+    20250118,
+    2056
    ],
-   "commit": "5bb294411ff06ad40186bb7ca141fdbfff902e09",
-   "sha256": "1gspkch0dv9fx22n1sp0yq0qj61lg43hc1n5x0nz8mzy6bxc6bsx"
+   "commit": "481df3ad2cdf569d8e6697679669ff6206fbd2f9",
+   "sha256": "15ralz23n4x1iyxwl4427hlpqcncyl60rcplw5k3bqrpkfdk0ggq"
   },
   "stable": {
    "version": [
@@ -124943,6 +125181,21 @@
    "sha256": "186bpvqxx87kp3857mq0mzn1ddsvzmpijix810k6bdz8522x7zdw"
   }
  },
+ {
+  "ename": "typespec-ts-mode",
+  "commit": "b9ea407d8d23735ce29f399fda42c32b548f9084",
+  "sha256": "0hgi4ij51wabrbr0nmbrkcsg9vmbn26iyn3m5b7wmhpnzd008lqs",
+  "fetcher": "github",
+  "repo": "pradyuman/typespec-ts-mode",
+  "unstable": {
+   "version": [
+    20250120,
+    743
+   ],
+   "commit": "4b814a3578b414430c99837bdc1bac8984e4994c",
+   "sha256": "017kzp8s3vnxfc7ql5h47k6cyvs9bmbqv9slsp9qidha3salgrd2"
+  }
+ },
  {
   "ename": "typewriter-roll-mode",
   "commit": "57abce9f9faa4109672516a3a9beff684f8f5a3e",
@@ -125903,14 +126156,14 @@
   "repo": "tbanel/uniline",
   "unstable": {
    "version": [
-    20250102,
-    729
+    20250125,
+    1507
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "9a40005adb12f2c66a9457a8088f8b44c9fae9f4",
-   "sha256": "1ppalp1y5azs7yi42aynrxzalhf59hxybnyhlvnwdsy8i1m8d2vm"
+   "commit": "ac83d580adb0bc84e7878f1e81d919bd7e1db8f4",
+   "sha256": "0q30fchs6zidgv1yfgqmr3if9vy68na6j3vqkghql2ppsrhf3614"
   }
  },
  {
@@ -126289,15 +126542,15 @@
   "repo": "smallwat3r/untappd.el",
   "unstable": {
    "version": [
-    20240316,
-    1755
+    20250112,
+    1604
    ],
    "deps": [
     "emojify",
     "request"
    ],
-   "commit": "0b46faab755c8f6c4b70a45c24af1673465d9958",
-   "sha256": "042kw4sxazjvl7x90n4b7ilasc1z5lniw691wiz9jmzj8h1j3niw"
+   "commit": "78b9b30e42135917ac68c9b3caab4984b3f491e2",
+   "sha256": "1zyas0909scj1bsxx3gywm9dzvx3y0pp50m8f6lpgqyvy6s1rfdp"
   }
  },
  {
@@ -127448,11 +127701,11 @@
   "repo": "federicotdn/verb",
   "unstable": {
    "version": [
-    20241223,
-    1316
+    20250125,
+    1517
    ],
-   "commit": "2c46542a64e79919496f5a8255b7321f6ba00fd1",
-   "sha256": "0kkdlckbmj8sq1r8if53c6hdqgy92vxvcx5c2dm8byndmjnqqc2n"
+   "commit": "7dcdc41a2e5f02dffac774c451b9798bb1feb90c",
+   "sha256": "1mw60v41yz3fy7cglynf49bsn1vwg4napvslpm1s41fm8idpmd0g"
   },
   "stable": {
    "version": [
@@ -127509,8 +127762,8 @@
   "repo": "gmlarumbe/verilog-ext",
   "unstable": {
    "version": [
-    20241205,
-    2105
+    20250109,
+    1727
    ],
    "deps": [
     "ag",
@@ -127525,8 +127778,8 @@
     "verilog-ts-mode",
     "yasnippet"
    ],
-   "commit": "ca8713c3a406877976314e41ff75896cb44c7560",
-   "sha256": "1q5ca8la3wynqwkgaqwdyk36dshrr3yzmn9a22zpcmwnddhgahrn"
+   "commit": "3d5ca4d0f74ac23336f5e970e2b0ea8bcc520513",
+   "sha256": "1ngf1sdxhcnlm4d0p3gm487wsxmzgbjxjw3a373kxvxkl384dgp7"
   },
   "stable": {
    "version": [
@@ -127559,14 +127812,14 @@
   "repo": "gmlarumbe/verilog-ts-mode",
   "unstable": {
    "version": [
-    20241211,
-    1357
+    20250110,
+    122
    ],
    "deps": [
     "verilog-mode"
    ],
-   "commit": "096d385bb7d6f03ac93ccc21ebeb6b4a1313d463",
-   "sha256": "0cir562zxlspmbyx644a7cpvr5nly7qw5ili4sg91vpnvvzxgxi2"
+   "commit": "aab6050757e95bf7afbbc3de66d4f9525fd9b6cf",
+   "sha256": "0c7lch9mix76cjdhnnlyzl0qznc2qqfzcx5vc8gkd4wk5nsby2n2"
   },
   "stable": {
    "version": [
@@ -127667,14 +127920,14 @@
   "repo": "minad/vertico",
   "unstable": {
    "version": [
-    20250101,
-    928
+    20250117,
+    1814
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7f36ecf5a550b7605da3433448970448deac4bb3",
-   "sha256": "02kz5ahg3b0m2ymllzmbzcpcr1kqjlcpanpd244mmgfyyrcr81a7"
+   "commit": "fef56a0c7fe571c28ad102b54b26e07ebbbd5e82",
+   "sha256": "0lqjpmwjbc8m5ba6hp5l7z3vyv7psd8xccb1x6y5gr5ypd7qvac9"
   },
   "stable": {
    "version": [
@@ -127851,11 +128104,11 @@
   "repo": "gmlarumbe/vhdl-ts-mode",
   "unstable": {
    "version": [
-    20241211,
-    1404
+    20250110,
+    117
    ],
-   "commit": "05bb98bec618395ab59e1c11a27dafc0a8b7ee96",
-   "sha256": "1095y6a0pph8pimzypxb3y6pl6v33r9lxhcjd8sliz3v9x5blpy7"
+   "commit": "0c0b8f769de13f9e63d84032e50bd4a8578335ed",
+   "sha256": "0n2x8ghh5n28v5nzlks5yf9wh38cyd9l7kvwad9qmwxga0mm36sr"
   },
   "stable": {
    "version": [
@@ -127965,11 +128218,11 @@
   "repo": "jamescherti/vim-tab-bar.el",
   "unstable": {
    "version": [
-    20241202,
-    2307
+    20250121,
+    2019
    ],
-   "commit": "51c0fb29613ab9e7544723667b32be79e7b33c7c",
-   "sha256": "0rdsz2caiac103f338njnga9rpnc257dr7z5d17j0phhfh4xbwnx"
+   "commit": "d2dbbd857ff65133a3f4a2c5bc38d6b2202d002f",
+   "sha256": "08cj5z85f5kbjphca16p46mj5468kzgprmmpv7bip07h0ws6vwlz"
   },
   "stable": {
    "version": [
@@ -128715,8 +128968,8 @@
   "repo": "d12frosted/vulpea",
   "unstable": {
    "version": [
-    20240826,
-    1228
+    20250123,
+    1936
    ],
    "deps": [
     "dash",
@@ -128724,8 +128977,8 @@
     "org-roam",
     "s"
    ],
-   "commit": "f5c7a68b5308336927d24a166681a2a1903289c3",
-   "sha256": "17pbn74gixvzdrj4yac3kgswid8ranjm8x15f4360604wmyz7ga7"
+   "commit": "70b99251321e2c8b4dc04409e06a8a68875357e8",
+   "sha256": "07f726m2qbwn7yh1q0p3qj3r4vjrah82wc5dblxw8mfrsl7yc6l9"
   },
   "stable": {
    "version": [
@@ -128922,11 +129175,20 @@
   "repo": "darkstego/wakib-keys",
   "unstable": {
    "version": [
-    20220211,
-    1304
+    20240609,
+    1601
+   ],
+   "commit": "85a96e0476d620add31e6e73481dbcf57cabc13e",
+   "sha256": "0fr70jmrcnyyl16h0k6kj3gcd50422ggqps688wa7x51dk6f9cvr"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
    ],
-   "commit": "ed86134f91c532a38d2739dd15ea6cec879cbd8a",
-   "sha256": "1p23jr4h6hhalvsi3mk3kcf6dbph6di2h3h92ym86fxry4jjxlzh"
+   "commit": "85a96e0476d620add31e6e73481dbcf57cabc13e",
+   "sha256": "0fr70jmrcnyyl16h0k6kj3gcd50422ggqps688wa7x51dk6f9cvr"
   }
  },
  {
@@ -130992,26 +131254,26 @@
   "repo": "zonuexe/emacs-wiz",
   "unstable": {
    "version": [
-    20240629,
-    447
+    20250107,
+    2133
    ],
    "deps": [
     "exec-path-from-shell"
    ],
-   "commit": "4f48029d39b870c9e6545516af1be9764e08cccc",
-   "sha256": "1cq12w81gbw2gmv92y9grh7fbfwhab73z9gwxwycz300xzakzydz"
+   "commit": "1b8b8d54e011dd989a52cde9596e077aa09e5894",
+   "sha256": "0fpzjplq0jh4fas82mf699cm0c22wm0wmdjf0nj905sjhzqk6si2"
   },
   "stable": {
    "version": [
     0,
-    0,
-    5
+    1,
+    0
    ],
    "deps": [
     "exec-path-from-shell"
    ],
-   "commit": "2c88a65205b11f97d20c3de907ccb19aa5830175",
-   "sha256": "0gi36imnx6gpv3jbjkd1dx2y7273cbn2a0lwzyczr17h6mq97h4r"
+   "commit": "1b8b8d54e011dd989a52cde9596e077aa09e5894",
+   "sha256": "0fpzjplq0jh4fas82mf699cm0c22wm0wmdjf0nj905sjhzqk6si2"
   }
  },
  {
@@ -131808,8 +132070,25 @@
   "repo": "dandavison/xenops",
   "unstable": {
    "version": [
-    20220821,
-    1111
+    20250103,
+    1420
+   ],
+   "deps": [
+    "aio",
+    "auctex",
+    "avy",
+    "dash",
+    "f",
+    "s"
+   ],
+   "commit": "6d9a8d654a6102484ac9087f25931f0664e7dd07",
+   "sha256": "1sasm6rrhvsqndcwm74cgmlk96g2wx81fk9z32rq095yvim4y5qq"
+  },
+  "stable": {
+   "version": [
+    0,
+    0,
+    1
    ],
    "deps": [
     "aio",
@@ -131819,8 +132098,8 @@
     "f",
     "s"
    ],
-   "commit": "4d75c1cd5ee7afba62af3a39a1f43432b295c29c",
-   "sha256": "11sxypdpf31hmimskqqg9fd6qnycmx9wr2274ghws9l7mn20df60"
+   "commit": "6d9a8d654a6102484ac9087f25931f0664e7dd07",
+   "sha256": "1sasm6rrhvsqndcwm74cgmlk96g2wx81fk9z32rq095yvim4y5qq"
   }
  },
  {
@@ -132036,6 +132315,30 @@
    "sha256": "096i29v0badx0a6339h9ckdz78zj59gbjdp7vj7vhkq9d830392s"
   }
  },
+ {
+  "ename": "xmltokf",
+  "commit": "fecbe0968b155c9d1cdc0fb6beb8ea0036d60fcf",
+  "sha256": "19p1w2k7qvx4d3lbp9jyvvr0qgfkx8w1kp4da71wa3fvrm45q984",
+  "fetcher": "github",
+  "repo": "paddymcall/xmltokf.el",
+  "unstable": {
+   "version": [
+    20250126,
+    656
+   ],
+   "commit": "b241550af98c7c367803d0fa34735c7aa0eb352c",
+   "sha256": "0jzmm77lv0z57xy3r1dslwf753syn54k32lw4dm914v52qipkrlm"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    3
+   ],
+   "commit": "b241550af98c7c367803d0fa34735c7aa0eb352c",
+   "sha256": "0jzmm77lv0z57xy3r1dslwf753syn54k32lw4dm914v52qipkrlm"
+  }
+ },
  {
   "ename": "xmlunicode",
   "commit": "b636126a389a337a3685f9d0dcbca9bf8e784f20",
@@ -132741,11 +133044,11 @@
   "repo": "hron/yari.el",
   "unstable": {
    "version": [
-    20151128,
-    739
+    20250120,
+    851
    ],
-   "commit": "a2cb9656ee5dfe1fc2ee3854f3079a1c8e85dbe9",
-   "sha256": "0w9a6j0ndpfwaz1g974vv5jqgbzxw26l19kq51j3ah73063cavpf"
+   "commit": "de61285ceb21f56c29f4be12e2e65b2aa2bccf56",
+   "sha256": "0sik21rifw0q1rw4wrffnnwynsmgrv6w323gz3fw89cz6n8kqsgn"
   }
  },
  {
@@ -132803,14 +133106,14 @@
   "repo": "joaotavora/yasnippet",
   "unstable": {
    "version": [
-    20241013,
-    1557
+    20250112,
+    1504
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "fe1f4e0e96ce42d8668920335eb22c3c009dab3e",
-   "sha256": "0x0zdssbpdd49gd0h7m389jqaq0rs2slzg0nxgc2macl5j5js8in"
+   "commit": "03b1b11547eab76851574eadd18e2ad186b2a080",
+   "sha256": "14rmv13110x9ljj1kf3qji1dl7rgag88chrqkvh21w0q0cil4miz"
   },
   "stable": {
    "version": [
@@ -133044,26 +133347,26 @@
   "url": "https://git.thanosapollo.org/yeetube",
   "unstable": {
    "version": [
-    20250104,
-    1648
+    20250126,
+    231
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c4e3488b0a4ca3113c27f55aefc7ae44837e4fda",
-   "sha256": "06frawlz2b6lh2cc53039sga6zv2jq1gwdi5s7csfhgck3hkq2mm"
+   "commit": "7b1bc7529b58dfe93a284959d5f494d5562adb00",
+   "sha256": "0y1195l8lf957irkckdb5bym7axixkiklk19hk4vivmircdc5x7m"
   },
   "stable": {
    "version": [
     2,
     1,
-    7
+    8
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5c0a3efd2fb5cc25a6a90741ad198e31fdb15640",
-   "sha256": "0a3pm8cz6yl5s2xnbnjvdwm8mf5hyman419xl4fyyfgwy6vrxp70"
+   "commit": "b8877e61b58dfabcc30044680d0975b3c6b12052",
+   "sha256": "1gii2y4cvw795039kdky1mdmgpfrfm4s48ld7z4gv7bvb0fs9hpq"
   }
  },
  {
