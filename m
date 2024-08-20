From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] melpa-packages: updated 2024-08-20 (from overlay)
Date: Tue, 20 Aug 2024 15:23:54 +0000
Message-ID: <336085.patch.b69391897e0a@nixpkgs.nixlore.dev>
In-Reply-To: <336085@nixpkgs.nixlore.dev>
References: <336085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336085/commits/b69391897e0a31d193064d34b73fa189d2d6f4a2
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 4784 +++++++++--------
 1 file changed, 2549 insertions(+), 2235 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index bba5811c01df..375b589bcb9a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -318,8 +318,8 @@
   "repo": "abstools/abs-mode",
   "unstable": {
    "version": [
-    20240701,
-    1407
+    20240723,
+    1401
    ],
    "deps": [
     "erlang",
@@ -327,8 +327,8 @@
     "maude-mode",
     "yasnippet"
    ],
-   "commit": "252d9f2de3773dcfc7b07f5edfafc2d9298c366e",
-   "sha256": "1z52wlv60y002xniy7klnp9aww8c4y6lkfif52h1v4l4q23czbhh"
+   "commit": "c3ba6466507bd35ae1d5a2d12e1da9d5c44a02b3",
+   "sha256": "1xssk5srbs56jibkpl8wb8qn021kwdg36kafi7immnrpic4fx1xk"
   },
   "stable": {
    "version": [
@@ -1621,6 +1621,21 @@
    "sha256": "1mww6x8gwhkrqcylxxm25xhcvam52nhj7q3f3bvaxhyfdc7jw9yq"
   }
  },
+ {
+  "ename": "act-mode",
+  "commit": "cf407f944186776070ec6900d1bb8846cb3b8e57",
+  "sha256": "01nybw8gz2fk4938nkb68znbgcpw1ik31kqc2h6iwn6kvnchpw26",
+  "fetcher": "github",
+  "repo": "rafaelcn/act",
+  "unstable": {
+   "version": [
+    20240718,
+    39
+   ],
+   "commit": "90d7d626691591b24d83596149bc89fd51ba39b4",
+   "sha256": "14ym2i12d3nz7wrqbq6xy44zvh8fw601idapafi5zcsl1mpfc9f0"
+  }
+ },
  {
   "ename": "actionscript-mode",
   "commit": "2c11e74f2156f109b713380cebf83022d7159d4a",
@@ -1687,11 +1702,11 @@
   "repo": "brownts/ada-ts-mode",
   "unstable": {
    "version": [
-    20240506,
-    1140
+    20240713,
+    1754
    ],
-   "commit": "3f83ab4c99cf13cf4693dde29eb1e950bbbb6595",
-   "sha256": "1jqsv7f24j39kbh4msvsfm0sv90k20fnw9r1wvmbgi8m7xgdhgzv"
+   "commit": "1e7ea28c1cdfe10a37855105bd47f820bfc90a27",
+   "sha256": "1z1w4wxk7dkhyjp4wh5m3r7v8izbr0iikc09gyq0120h7k51nagx"
   }
  },
  {
@@ -1726,10 +1741,10 @@
  },
  {
   "ename": "add-hooks",
-  "commit": "901f846aef46d512dc0a1770bab7f07c0ae330cd",
-  "sha256": "09a5b3prznibkb5igfn8x3vsjrlkh3534zycs8g25g4li87mcb6p",
+  "commit": "acd620719dff4fcbd32c6cd50d7954732c182c73",
+  "sha256": "14jh1nfzn529i6l3zf005rx9zmlmrxl7pgb6vwkc469ij1hdddn5",
   "fetcher": "github",
-  "repo": "nickmccurdy/add-hooks",
+  "repo": "nickserv/add-hooks",
   "unstable": {
    "version": [
     20171217,
@@ -1904,14 +1919,14 @@
   "repo": "minad/affe",
   "unstable": {
    "version": [
-    20240102,
-    331
+    20240718,
+    1250
    ],
    "deps": [
     "consult"
    ],
-   "commit": "1fd5732afa5d68b120fd2e949702b1abde0466d7",
-   "sha256": "16xi584ls9ll7x3y63hwqp2gv3j0b4dgy40xsnjkmzifp5xl0npr"
+   "commit": "e82be0be353dafe15c5ff617917806bd3728463a",
+   "sha256": "08ph4h883fyzx88jd70pjjraj0ya4rq3k7g2q9l1jjcf2hh0wmmb"
   },
   "stable": {
    "version": [
@@ -3261,11 +3276,11 @@
   "repo": "anki-editor/anki-editor",
   "unstable": {
    "version": [
-    20240710,
-    536
+    20240716,
+    1922
    ],
-   "commit": "b14a6ccb2c3d0b06f2359ce44f8fe6fb535bf391",
-   "sha256": "180f6wb9whnzifpl3x9gcqfs94w04plyy99xk1nl5syx6ila6km3"
+   "commit": "ba7c7bf3269f7630ef8c06f342ab04bdd8efea53",
+   "sha256": "1pf243pv9mnqb1dlb2n3677abg7r3b69zizc7laxxqhik5dn9dd9"
   }
  },
  {
@@ -3424,12 +3439,11 @@
   "stable": {
    "version": [
     2,
-    6,
-    4,
-    3
+    7,
+    0
    ],
-   "commit": "714c7d2c76c5ffda3180e95c28669259f0dc5b5c",
-   "sha256": "1vyah8rxizx8gi5j17k1llii7i7nlqf2yw8nsqj4ky7q3dvy3zyy"
+   "commit": "df1a26d96683ebb06aa8476e4af6bbeddf23efbe",
+   "sha256": "1vi2h8lwfixpphh0kz5jiam43ld8ddzz71jspwfvmyhmyrriabb8"
   }
  },
  {
@@ -3795,19 +3809,19 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20240517,
-    2228
+    20240803,
+    2322
    ],
-   "commit": "61766b50b24fa16be519d77795dc63522e04dce8",
-   "sha256": "1zichs8b1kczzb63r1pwyiqzav7c0x8sxdvg0inv02w5wq96r2wc"
+   "commit": "3e347cff47eb0072b47c56f6188c4f440e477770",
+   "sha256": "1an8k1zgahsjscmdm5s4mp71afb1mf86s63vg3pc8kalj4yw9gbj"
   },
   "stable": {
    "version": [
     4,
-    1
+    2
    ],
-   "commit": "7ba74c7cc28e4f0da4006968ecb8587133daa142",
-   "sha256": "10adk4l5090dy0as6xqv5qpgdc0vf7jy8s1nrsn3zgf6n3s3ffqb"
+   "commit": "3e347cff47eb0072b47c56f6188c4f440e477770",
+   "sha256": "1an8k1zgahsjscmdm5s4mp71afb1mf86s63vg3pc8kalj4yw9gbj"
   }
  },
  {
@@ -3885,11 +3899,11 @@
   "repo": "alexmurray/apparmor-mode",
   "unstable": {
    "version": [
-    20240703,
-    221
+    20240801,
+    505
    ],
-   "commit": "66136e99ad507e9b5404e09d01fe6e1828a930c7",
-   "sha256": "033sy23ybkv5y8194xi9693dwzmrpdxf4r1agy2rs6lkxssd1hb8"
+   "commit": "770f2f0356dbf56a5ae2e2d3abc11f317f5e2556",
+   "sha256": "0jlxy7q4p05d922cm1prxk06b9dzc791kly66gkflgkwl5jmwb3a"
   }
  },
  {
@@ -4404,20 +4418,20 @@
   "repo": "Sorixelle/astro-ts-mode",
   "unstable": {
    "version": [
-    20230802,
-    437
+    20240724,
+    332
    ],
-   "commit": "207e5da093aa8141b9dd2f5e98afd8952832b4b0",
-   "sha256": "0yfz5xdpwzbpihbnm5kixmjpqcmj86h6lm71ji8vzq044rassfga"
+   "commit": "78e7e942011839bd4f4de0a1d8460f5879ba4ca5",
+   "sha256": "1aqgpgxi1abfq2frpzrw5qphc3ca85n1l5f1isyhdigqrps8hpw2"
   },
   "stable": {
    "version": [
     2,
     0,
-    0
+    1
    ],
-   "commit": "688b7c9f661571fcd7d6d754a91e48a9938d8684",
-   "sha256": "00smy30cxx0n0v2r2pl4jh10vw3w0klhbgk14cbw3yq73gp29pmi"
+   "commit": "78e7e942011839bd4f4de0a1d8460f5879ba4ca5",
+   "sha256": "1aqgpgxi1abfq2frpzrw5qphc3ca85n1l5f1isyhdigqrps8hpw2"
   }
  },
  {
@@ -4461,11 +4475,11 @@
   "repo": "jwiegley/emacs-async",
   "unstable": {
    "version": [
-    20240712,
-    457
+    20240811,
+    1434
    ],
-   "commit": "585231547a495d0a36bdf6db9ef50bb9a19119f3",
-   "sha256": "17mrj3bvh29r7bncsz47gbpwhr1j7d4scj97yb4c58d2a6zmwwcz"
+   "commit": "e1d46f97a56e0c57206bd1ea31d04311097a8cbb",
+   "sha256": "0ik0vb37nlrx6pg4x8dd3cm3b585a9fp6bgp341f5slr108k8nsg"
   },
   "stable": {
    "version": [
@@ -4569,11 +4583,11 @@
   "repo": "meedstrom/asyncloop",
   "unstable": {
    "version": [
-    20240407,
-    1153
+    20240818,
+    1247
    ],
-   "commit": "46e38388870b238221a4d96017874309aada7660",
-   "sha256": "188633b7fxy94xpdafksxxh3hd9cahcrg1f62d6p2j0qvw9a9ly7"
+   "commit": "7d60950d160098a879293e049b9863bc955f8666",
+   "sha256": "1bykvwx85pmh67s4yi8rpi94yx6zrhb8hnah4z5whxviwql3z3ld"
   },
   "stable": {
    "version": [
@@ -4618,10 +4632,10 @@
  },
  {
   "ename": "atl-long-lines",
-  "commit": "e3144a999d236d2718b4b7b94cfafe26c3e4aada",
-  "sha256": "0pb8ysvv2wi5vsv1wj1aac2khjwkjm4rvf70fa0cla4xmnnczxla",
+  "commit": "024ff21dffa39b76019a0acb81a69de318665055",
+  "sha256": "07dyrs95dxm9xaqlzvhidbrdxz90wh02qy8g87vrkqqy006g4h40",
   "fetcher": "github",
-  "repo": "jcs-elpa/atl-long-lines",
+  "repo": "jcs-legacy/atl-long-lines",
   "unstable": {
    "version": [
     20240101,
@@ -4642,10 +4656,10 @@
  },
  {
   "ename": "atl-markup",
-  "commit": "42025212ccfe998023f7eb563588be76282d53de",
-  "sha256": "1123lbnc6hlycm6bg5f7292z7cdnp2iv0wb8mg0n0ydma524s6bm",
+  "commit": "a80fa33585eae3add2e3249862be6195e0bd3b37",
+  "sha256": "0w95jvphv0fzas61ah11fiy961f7c2p2w2kzs8n5ffmw69i1yl29",
   "fetcher": "github",
-  "repo": "jcs-elpa/atl-markup",
+  "repo": "jcs-legacy/atl-markup",
   "unstable": {
    "version": [
     20240101,
@@ -5097,20 +5111,20 @@
   "repo": "emacscollective/auto-compile",
   "unstable": {
    "version": [
-    20240628,
-    2027
+    20240805,
+    1931
    ],
-   "commit": "8f6d708d7021559e0d4577f77b5d42afb3a6cb4f",
-   "sha256": "1dicy4srxlr07qj4sbwaa8bcdbhz91wnxh9zrk2w29z08m0f18c7"
+   "commit": "5cc4e97443727554357f6c57614f12ca87419627",
+   "sha256": "1pgc4m73yxz0hivf6cclqiwmjmg9hs3ncggk7wa10p8scd39ky2p"
   },
   "stable": {
    "version": [
     2,
     0,
-    2
+    3
    ],
-   "commit": "a495b3b92a555953b58ec4b6a8ab8411c337ea3d",
-   "sha256": "1a7b0k0znlqxc47plp7ydm0qs3ql29fk0rzg13jg23n8g1sjhsnl"
+   "commit": "5cc4e97443727554357f6c57614f12ca87419627",
+   "sha256": "1pgc4m73yxz0hivf6cclqiwmjmg9hs3ncggk7wa10p8scd39ky2p"
   }
  },
  {
@@ -6447,28 +6461,28 @@
   "repo": "tarsius/backline",
   "unstable": {
    "version": [
-    20240712,
-    2214
+    20240805,
+    1306
    ],
    "deps": [
     "compat",
     "outline-minor-faces"
    ],
-   "commit": "39726634051b2c1ee8d661df894b130447fb7632",
-   "sha256": "07rk77zbjysdqkw2zh6rr3wf2mvqvcgkfjkplg1vyfqqvlsl5lwh"
+   "commit": "9c791fb9a4a2e4a09443ec8b0da8f1f10890c0c6",
+   "sha256": "1gpfg0bvp0333aw9nfaa61nyd01linn9fhishfsyri167k3avihr"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
    "deps": [
     "compat",
     "outline-minor-faces"
    ],
-   "commit": "af07e3862950c77bba6994ecbe9f62e0110dfc50",
-   "sha256": "0d0dh67acqzqsys5rn0lfd8xwg4mhcyk32093s0qwybvsx42x7ng"
+   "commit": "9c791fb9a4a2e4a09443ec8b0da8f1f10890c0c6",
+   "sha256": "1gpfg0bvp0333aw9nfaa61nyd01linn9fhishfsyri167k3avihr"
   }
  },
  {
@@ -6681,11 +6695,11 @@
   "repo": "tinted-theming/base16-emacs",
   "unstable": {
    "version": [
-    20240621,
-    2329
+    20240819,
+    340
    ],
-   "commit": "8789114e45d09d114e0e197cb090ce7beb993901",
-   "sha256": "1gipaykmrp20ncf6jlc1cl2w8swsg70iagzid4hj69cc3klay6mk"
+   "commit": "c49bb721af8f15434731bccf42f64dd226c38733",
+   "sha256": "1bv537jys33jv8hkvpdw686wwqjq4k8d13bx8n0iq2j61zsx49fv"
   },
   "stable": {
    "version": [
@@ -7779,26 +7793,26 @@
   "repo": "tarsius/bicycle",
   "unstable": {
    "version": [
-    20240712,
-    2215
+    20240810,
+    2050
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0b7ea156d211e8a87a931afa210d4f6beea20f5d",
-   "sha256": "0mmmxxi29jcngslfas309nv7hvkr94w3m0yb111663x28z24v523"
+   "commit": "80858c93ba5e24b89f1ccc6e4b21548f3eec35ae",
+   "sha256": "0l3lfx362vpbix3hq0hrimxdgv2s4nx1kg7ldsk5qnv8yxmf3xh6"
   },
   "stable": {
    "version": [
     0,
     4,
-    7
+    8
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6244c479486b9a48369236b22a40d0830722e950",
-   "sha256": "1vildffmcj2k5q507ijn2s7f8x4fnabrq4gl2zrsx6ddddsbrym5"
+   "commit": "2f1f037af123df2b8c971f0137da87e55813eefa",
+   "sha256": "0q0cd4xyw0wi6hyj9d914mwvm57vglh82r8mc29rca21ss143id5"
   }
  },
  {
@@ -8903,34 +8917,34 @@
  },
  {
   "ename": "borg",
-  "commit": "af5c1593052d63146e850683c461a760ab166033",
-  "sha256": "0gn4hf7hn190gl0kg59nr6jzjnb39c0hy9b3brrsfld9hyxga9jr",
+  "commit": "6a9de9fbe3147c9816ac909cfe365e66e888f9b7",
+  "sha256": "10nszv2wwzp5g95wgw2yj9n0na1a8rp6iy84b4myhpii9bvs5bd6",
   "fetcher": "github",
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20240609,
-    1435
+    20240817,
+    1958
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "940dc6af73cc40b5254fdb15ff1a6058e1b2b8a5",
-   "sha256": "1hlq3ss6waz6xi8qcqig1267l626fddpaz9038xy96w5zcm5wzdj"
+   "commit": "ad76a76424654d77b2b5d95472d86c03ce2c5410",
+   "sha256": "0vfyxd8si7ffwy1jryqk0d92zn0g3w09xr8130ikksazwqjfqzvx"
   },
   "stable": {
    "version": [
-    3,
-    3,
-    1
+    4,
+    0,
+    0
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "66f00318777a3530741535f64a420addc1ccf44a",
-   "sha256": "0w180am9p952j2iyidf5krivlx19mv1ji1f34cwm969mhb3652fy"
+   "commit": "e7a5a696d776f2b61c38335a8cec6108f4af2166",
+   "sha256": "1aclajsxr2nqd0mamr50j8xlgzk7pycigjw3n5wi6yr5c37pq30p"
   }
  },
  {
@@ -9069,11 +9083,11 @@
   "repo": "museoa/bqn-mode",
   "unstable": {
    "version": [
-    20240623,
-    126
+    20240721,
+    2036
    ],
-   "commit": "b2a524b67d07483888fa17649a0618dfb6b22990",
-   "sha256": "1saq9fkdr4wflpnf257ddm3yhnvryhjms5isrik5vjwjv5j5lwrh"
+   "commit": "80f6be6ca678d2f072be7a39e88b10d3c56e63e5",
+   "sha256": "1nwa39yslizdqkh8wixx55b153gri8gnj68s6b612jn8mry1dgny"
   }
  },
  {
@@ -9378,25 +9392,6 @@
    "sha256": "1pmaz7gw45y7mlina3h0db26khdsbmlcw7adkvri33sgrr9x83q7"
   }
  },
- {
-  "ename": "btc-ticker",
-  "commit": "f78796a8835ec44f4d13c99559fd4d113c6f4f29",
-  "sha256": "1vfnx114bvnly1k3fmcpkqq4m9558wqr5c9k9yj8f046dgfh8dp1",
-  "fetcher": "github",
-  "repo": "niedbalski/emacs-btc-ticker",
-  "unstable": {
-   "version": [
-    20220409,
-    1647
-   ],
-   "deps": [
-    "json",
-    "request"
-   ],
-   "commit": "2ed18ac6338d5fe98c578f0875840af07f0bc42a",
-   "sha256": "0hx96ah2y1s5hj5f3i2y50v1m0lfphg71sr4fhssjls0yvl995sr"
-  }
- },
  {
   "ename": "bts",
   "commit": "0d2f9c2f465b06c97cd03c5644155cd6c7fade24",
@@ -9990,14 +9985,14 @@
   "repo": "alphapapa/burly.el",
   "unstable": {
    "version": [
-    20231218,
-    1045
+    20240727,
+    545
    ],
    "deps": [
     "map"
    ],
-   "commit": "6626df0c2054cb0662bf113ba4cbad641b588d0f",
-   "sha256": "10ggzbg04midvk932cj9vzg7ni5w97yn1gmx4mj0h5yr7h1lwzhp"
+   "commit": "d5b7133b5b629dd6bca29bb16660a9e472e82e25",
+   "sha256": "18qq5zsmb9gg701158dwx7qkh2l5m4m029lmgmydchi9xb2g9as9"
   },
   "stable": {
    "version": [
@@ -10142,11 +10137,11 @@
   "repo": "jorgenschaefer/emacs-buttercup",
   "unstable": {
    "version": [
-    20240328,
-    2016
+    20240718,
+    14
    ],
-   "commit": "a1a86b027ffe030e1c78a9f43c50cd20a6fed19a",
-   "sha256": "0s5c7ia7b873dr6rqljkb1z4bf84zb3p3wjvcvpjhdcnf67m5x10"
+   "commit": "dfbef2177209e3a045e981b7d2956ec46ce3b25b",
+   "sha256": "1vgk6v22pldgi62f3gf816hdzbxfrl3sg4snxs0snfzb16si1bpc"
   },
   "stable": {
    "version": [
@@ -10672,8 +10667,8 @@
   "repo": "chenyanming/calibredb.el",
   "unstable": {
    "version": [
-    20240707,
-    1121
+    20240714,
+    642
    ],
    "deps": [
     "dash",
@@ -10683,8 +10678,8 @@
     "s",
     "transient"
    ],
-   "commit": "a12746cdd2605eba0ff88706473a04492dec84a2",
-   "sha256": "1a4gyc3gcq18j29pw2i296d70nvx5fbzlw9fdmqwzncciqz5as6m"
+   "commit": "bb9cfb5e5f9c2bb45386c1a9d1273a7832f8c28b",
+   "sha256": "0hmcmwmcv951v9bl8cr1cij6pkak84b9frr7h4aiydw6jpb0lcaa"
   },
   "stable": {
    "version": [
@@ -10851,25 +10846,25 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20240710,
-    1919
+    20240818,
+    1414
    ],
    "deps": [
     "compat"
    ],
-   "commit": "040c1ee30b6ff766ba0f3e1458b43ce4a65f068b",
-   "sha256": "1h3xnjp1897syj2dwbb32x8s00hkcsvn09vsgjg1z204cd2i5czj"
+   "commit": "944c60cc3ff81ceceeb239746f7dd9d8e7d0a663",
+   "sha256": "1y043hha07bi4q6wnq1sii8g4fihmm458xsvlk55p43c3dph1ms9"
   },
   "stable": {
    "version": [
     1,
-    5
+    6
    ],
    "deps": [
     "compat"
    ],
-   "commit": "bf22aa6ce0ffca1a1a77b693dddcd05eddc386f0",
-   "sha256": "1ah0nwib2k46467j0fhq9kckx7cqnjgwpdb7zk9jw8rbrjlndcpw"
+   "commit": "5c468d6d657e8dc604ddf3feb80f70e1e05ac0a1",
+   "sha256": "0bkkb4fpga7r0rmyj8i621xmn5s0l7w49xyj1byy8z4rgl73zlhb"
   }
  },
  {
@@ -11219,28 +11214,58 @@
   "repo": "kickingvegas/casual-avy",
   "unstable": {
    "version": [
-    20240703,
-    1846
+    20240714,
+    202
    ],
    "deps": [
     "avy",
     "casual-lib"
    ],
-   "commit": "1f03aaddd1ad093a577fb7068af3e5e4ff7573f9",
-   "sha256": "1n369d7yk6wr5b1145zxviiri1n2f8pzfmzchcnii34zwa2y7x2y"
+   "commit": "0f9072dc98b1af9200cf03c15b776cbd901333fc",
+   "sha256": "120dnixi8if8v4s4xr0lilpbkikk93v5icf16fydsd143q8x81gg"
   },
   "stable": {
    "version": [
     1,
     4,
-    0
+    1
    ],
    "deps": [
     "avy",
     "casual-lib"
    ],
-   "commit": "1f03aaddd1ad093a577fb7068af3e5e4ff7573f9",
-   "sha256": "1n369d7yk6wr5b1145zxviiri1n2f8pzfmzchcnii34zwa2y7x2y"
+   "commit": "0f9072dc98b1af9200cf03c15b776cbd901333fc",
+   "sha256": "120dnixi8if8v4s4xr0lilpbkikk93v5icf16fydsd143q8x81gg"
+  }
+ },
+ {
+  "ename": "casual-bookmarks",
+  "commit": "19999b89a2fb2eddd3edbf0df4b9c674b4c2ef29",
+  "sha256": "18w9l94y9zzvdib8im232asw7vhqq49qhylph07ilj5gmqawdwfh",
+  "fetcher": "github",
+  "repo": "kickingvegas/casual-bookmarks",
+  "unstable": {
+   "version": [
+    20240806,
+    2233
+   ],
+   "deps": [
+    "casual-lib"
+   ],
+   "commit": "d105638d9440581c4557a76f4d042a64b34e10ab",
+   "sha256": "18i4agmm00vn8lzjlnxm6iqgdfsww8yc0zx8isfjliw0c52licyl"
+  },
+  "stable": {
+   "version": [
+    1,
+    1,
+    0
+   ],
+   "deps": [
+    "casual-lib"
+   ],
+   "commit": "d105638d9440581c4557a76f4d042a64b34e10ab",
+   "sha256": "18i4agmm00vn8lzjlnxm6iqgdfsww8yc0zx8isfjliw0c52licyl"
   }
  },
  {
@@ -11251,26 +11276,26 @@
   "repo": "kickingvegas/casual-calc",
   "unstable": {
    "version": [
-    20240628,
-    2332
+    20240811,
+    103
    ],
    "deps": [
     "casual-lib"
    ],
-   "commit": "47d8c4fd2b4a2d91d3891320a42451577d9c804a",
-   "sha256": "0qdi6p3aybg0zwscf35l2dx51q7h4rz2g7r4xf7ml520dag7h5cw"
+   "commit": "a304f1ad086fad8cd78087f6b541940bf36d20d0",
+   "sha256": "0arc034pxqgc0ic4x880fmdj9mr8cj4npd32aah90mlh1ys81zfa"
   },
   "stable": {
    "version": [
     1,
-    10,
-    0
+    11,
+    2
    ],
    "deps": [
     "casual-lib"
    ],
-   "commit": "47d8c4fd2b4a2d91d3891320a42451577d9c804a",
-   "sha256": "0qdi6p3aybg0zwscf35l2dx51q7h4rz2g7r4xf7ml520dag7h5cw"
+   "commit": "a304f1ad086fad8cd78087f6b541940bf36d20d0",
+   "sha256": "0arc034pxqgc0ic4x880fmdj9mr8cj4npd32aah90mlh1ys81zfa"
   }
  },
  {
@@ -11281,26 +11306,26 @@
   "repo": "kickingvegas/casual-dired",
   "unstable": {
    "version": [
-    20240710,
-    2115
+    20240811,
+    2038
    ],
    "deps": [
     "casual-lib"
    ],
-   "commit": "fadaf987ea42e0f0b4adb96ceba86bdf3f02e897",
-   "sha256": "0l5cakm5fb4jihm7v0c0axmwypyflcqy2x8k589yqwwpi5xy0frq"
+   "commit": "9f0b49035c8bf16e0b3c1869709ce4a86fc2f31c",
+   "sha256": "024dyyk05r9kpvjizcr3lqn5kz4kwv8vkp66h2q2bf0k03vaj40c"
   },
   "stable": {
    "version": [
     1,
-    6,
-    1
+    8,
+    0
    ],
    "deps": [
     "casual-lib"
    ],
-   "commit": "fadaf987ea42e0f0b4adb96ceba86bdf3f02e897",
-   "sha256": "0l5cakm5fb4jihm7v0c0axmwypyflcqy2x8k589yqwwpi5xy0frq"
+   "commit": "9f0b49035c8bf16e0b3c1869709ce4a86fc2f31c",
+   "sha256": "024dyyk05r9kpvjizcr3lqn5kz4kwv8vkp66h2q2bf0k03vaj40c"
   }
  },
  {
@@ -11311,26 +11336,26 @@
   "repo": "kickingvegas/casual-ibuffer",
   "unstable": {
    "version": [
-    20240712,
-    423
+    20240730,
+    329
    ],
    "deps": [
     "casual-lib"
    ],
-   "commit": "524453b71cb701b7366dd946fed1f97c4ebd1731",
-   "sha256": "02lvaqlvx95iqg676plk5xkkjyy3kdihyja0lvrcbah8qd6j6idq"
+   "commit": "877bffe4e69f2715f5f84ad15ca54f4a14493b80",
+   "sha256": "0gpklvr70vwkhsbb0s9khaj4mv8mizdyjrag8q6f5ajivaxp67vi"
   },
   "stable": {
    "version": [
     1,
     1,
-    1
+    3
    ],
    "deps": [
     "casual-lib"
    ],
-   "commit": "524453b71cb701b7366dd946fed1f97c4ebd1731",
-   "sha256": "02lvaqlvx95iqg676plk5xkkjyy3kdihyja0lvrcbah8qd6j6idq"
+   "commit": "877bffe4e69f2715f5f84ad15ca54f4a14493b80",
+   "sha256": "0gpklvr70vwkhsbb0s9khaj4mv8mizdyjrag8q6f5ajivaxp67vi"
   }
  },
  {
@@ -11371,26 +11396,26 @@
   "repo": "kickingvegas/casual-isearch",
   "unstable": {
    "version": [
-    20240711,
-    403
+    20240808,
+    1638
    ],
    "deps": [
     "casual-lib"
    ],
-   "commit": "f86c54330a99961aa72e284a8744861f1ec8d94e",
-   "sha256": "1k7kpvxj4jgf53icrynl4w1zb00kglyvdngyijf7sy3z6mbr9qlj"
+   "commit": "812355ca972c81d9a31611572c490a2ea8ed8881",
+   "sha256": "1kpwq046lw1sp07grxf9qlgnhiar32r65flrgbnyqafwgy95biky"
   },
   "stable": {
    "version": [
     1,
     8,
-    1
+    3
    ],
    "deps": [
     "casual-lib"
    ],
-   "commit": "f86c54330a99961aa72e284a8744861f1ec8d94e",
-   "sha256": "1k7kpvxj4jgf53icrynl4w1zb00kglyvdngyijf7sy3z6mbr9qlj"
+   "commit": "812355ca972c81d9a31611572c490a2ea8ed8881",
+   "sha256": "1kpwq046lw1sp07grxf9qlgnhiar32r65flrgbnyqafwgy95biky"
   }
  },
  {
@@ -11401,26 +11426,56 @@
   "repo": "kickingvegas/casual-lib",
   "unstable": {
    "version": [
-    20240628,
-    2300
+    20240815,
+    1946
    ],
    "deps": [
     "transient"
    ],
-   "commit": "a7b4a576f01fa227aaff074e0ef2778cdd06fc5d",
-   "sha256": "0dn6jz8bbz17326g0jd1hvz80xxmbl7dwifb2nnw7nl6q6adbkmf"
+   "commit": "db18e23ca60c9b0ba21644d54bb343a1099c6dbb",
+   "sha256": "1y45iqswhib9bfwbqfmlvxmfdn0wcvyfy696skn2cr7sn2q0n8a3"
   },
   "stable": {
    "version": [
     1,
     1,
-    0
+    2
    ],
    "deps": [
     "transient"
    ],
-   "commit": "a7b4a576f01fa227aaff074e0ef2778cdd06fc5d",
-   "sha256": "0dn6jz8bbz17326g0jd1hvz80xxmbl7dwifb2nnw7nl6q6adbkmf"
+   "commit": "db18e23ca60c9b0ba21644d54bb343a1099c6dbb",
+   "sha256": "1y45iqswhib9bfwbqfmlvxmfdn0wcvyfy696skn2cr7sn2q0n8a3"
+  }
+ },
+ {
+  "ename": "casual-re-builder",
+  "commit": "4963d8a23ffb1ed7222f3672e35239798ee1560d",
+  "sha256": "0li8vx0vq8abjnnssm2kx29mqzlpc7x8gcxjl1n4za315m3007wb",
+  "fetcher": "github",
+  "repo": "kickingvegas/casual-re-builder",
+  "unstable": {
+   "version": [
+    20240730,
+    49
+   ],
+   "deps": [
+    "casual-lib"
+   ],
+   "commit": "f52e0f2ae1faee0d2988fe701880f13fda66ab86",
+   "sha256": "1j9mqj1xf09q1iwkxrgz2k83dcaa214khk3xcmndbl0c86amzd0z"
+  },
+  "stable": {
+   "version": [
+    1,
+    1,
+    1
+   ],
+   "deps": [
+    "casual-lib"
+   ],
+   "commit": "f52e0f2ae1faee0d2988fe701880f13fda66ab86",
+   "sha256": "1j9mqj1xf09q1iwkxrgz2k83dcaa214khk3xcmndbl0c86amzd0z"
   }
  },
  {
@@ -11431,36 +11486,40 @@
   "repo": "kickingvegas/casual-suite",
   "unstable": {
    "version": [
-    20240705,
-    1758
+    20240730,
+    426
    ],
    "deps": [
     "casual-avy",
+    "casual-bookmarks",
     "casual-calc",
     "casual-dired",
     "casual-ibuffer",
     "casual-info",
-    "casual-isearch"
+    "casual-isearch",
+    "casual-re-builder"
    ],
-   "commit": "c4ff037ac6a662968b499b9d18b3b2ef9ba6c956",
-   "sha256": "073rwpayr19ssci60gvqv68a4hh65sldb6fzb7wrqpgzcq6wl7mi"
+   "commit": "328c9a02af56d56fe794fb073c0b720cb7ff7efc",
+   "sha256": "09n9b1g6diclj3wvy3nqig4a7hq9l1y8fjga7y5zn51bawmk6spd"
   },
   "stable": {
    "version": [
     1,
-    2,
-    0
+    4,
+    1
    ],
    "deps": [
     "casual-avy",
+    "casual-bookmarks",
     "casual-calc",
     "casual-dired",
     "casual-ibuffer",
     "casual-info",
-    "casual-isearch"
+    "casual-isearch",
+    "casual-re-builder"
    ],
-   "commit": "c4ff037ac6a662968b499b9d18b3b2ef9ba6c956",
-   "sha256": "073rwpayr19ssci60gvqv68a4hh65sldb6fzb7wrqpgzcq6wl7mi"
+   "commit": "328c9a02af56d56fe794fb073c0b720cb7ff7efc",
+   "sha256": "09n9b1g6diclj3wvy3nqig4a7hq9l1y8fjga7y5zn51bawmk6spd"
   }
  },
  {
@@ -11495,11 +11554,11 @@
   "repo": "catppuccin/emacs",
   "unstable": {
    "version": [
-    20240607,
-    1703
+    20240818,
+    734
    ],
-   "commit": "2f15c7c7cca7834b072bb26421a2755a67786899",
-   "sha256": "19gbkdmjq6616x9q4zhzf6hz9g1d91sh26h00pjzpbp1cj1qml3l"
+   "commit": "0b4a7e43b80aedcb7a8088ce0ab4928bd34d5f95",
+   "sha256": "0875x96djls8yhk1j6g6rl9pml8zyx4r5vysbqjda1m98vdm23np"
   },
   "stable": {
    "version": [
@@ -11780,14 +11839,14 @@
   "repo": "ema2159/centaur-tabs",
   "unstable": {
    "version": [
-    20240704,
-    1048
+    20240813,
+    1143
    ],
    "deps": [
     "powerline"
    ],
-   "commit": "12663a3ea01d2652d28e63a9644b68ac31c400be",
-   "sha256": "1jlwk3930i389f38mmkrzq5nwk1vfffczdcsc9i0si5rzr010zbs"
+   "commit": "ecee903518f1650421891f6c7bf521f200e22765",
+   "sha256": "0npi4r8bzbsha5m2zi77srlwyak6fk35xcmqyzl233dm7k9yi4sv"
   },
   "stable": {
    "version": [
@@ -12007,16 +12066,16 @@
   "repo": "worr/cfn-mode",
   "unstable": {
    "version": [
-    20240630,
-    804
+    20240811,
+    805
    ],
    "deps": [
     "f",
     "s",
     "yaml-mode"
    ],
-   "commit": "a16c17e7765f1ae54ae7d40e748871e6b1ffced6",
-   "sha256": "1m1v2an9dpsksar9v60srg9bdhsiiwjxba7lbd7s6iyraj30r2dn"
+   "commit": "4784f043b214aa38c0c2c7f01e67802832a6c380",
+   "sha256": "0zjwf654wf6d18jgn1kw8ll6pb476jqzrlixzlf8bbygsypw5pr8"
   },
   "stable": {
    "version": [
@@ -12106,11 +12165,11 @@
   "repo": "GrammarSoft/cg3",
   "unstable": {
    "version": [
-    20240430,
-    2040
+    20240808,
+    1902
    ],
-   "commit": "06fb61345a4f3aae4bda74f3dfe261b1ec9d902d",
-   "sha256": "1bvbwk79wd13gvfa99ngz2z00b6wc2w8fh1py27zk024hxqbhf3v"
+   "commit": "07e099991185330b1d14e940e6e0e1d203972183",
+   "sha256": "1d4z03n8bl00axrkdkknmw48dlsf83s4fbh5gw9dcd01a41157dh"
   },
   "stable": {
    "version": [
@@ -12280,14 +12339,26 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20240709,
-    808
+    20240816,
+    737
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "fce2b6d3609135f827da46dbb6d1f37d65a8b024",
-   "sha256": "1qlm6v2nbalfwwjwz956zmj9ipy2smfimlllidxdlbq0463hnsgs"
+   "commit": "0efead292f053774bba3c0789370e8e383aa49ec",
+   "sha256": "0bqc5d93nplfhhcfh1605pi6ymqbb15774f7ij58wvy98yb5rh0s"
+  },
+  "stable": {
+   "version": [
+    1,
+    3,
+    1
+   ],
+   "deps": [
+    "shell-maker"
+   ],
+   "commit": "6fb85746bd0d316c97e375dcc14eb5314778e74d",
+   "sha256": "1kkq4wxkhv7cgksjpbdzm0r9x17y3sra1zk6h0213w4fi20z06lc"
   }
  },
  {
@@ -12706,26 +12777,26 @@
   "repo": "breatheoutbreathein/chordpro-mode.el",
   "unstable": {
    "version": [
-    20240618,
-    626
+    20240819,
+    649
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ea530813edb4936f36efea9b2f0009c9feb6b90b",
-   "sha256": "1rxqqarhspfvyf7ii0h6sg5z8qknn6zqj3cfy797awc2fv3m3drs"
+   "commit": "75b5d36f56ede3af921126ea63bf9639c8dfedb5",
+   "sha256": "0b6mv3qlkc4cylhynkbzxb1h2qwfcw9jsd3pw331i8cg30rsggqy"
   },
   "stable": {
    "version": [
     2,
-    2,
+    3,
     0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5dd6e08bda7caea872d56b01d83080e5465d3548",
-   "sha256": "0jvw1pkncr27x86iyh51hkhxsnxl37rj4zrpdis2vk7hghqxca1v"
+   "commit": "1cff95d5974d1fb13c4e3e76176270a1342ea176",
+   "sha256": "10vhbjds90pwa2yfna5yfg2h4fvbccrd7fkqw932wc2h4fm84pb5"
   }
  },
  {
@@ -12736,11 +12807,11 @@
   "repo": "galdor/chroma",
   "unstable": {
    "version": [
-    20230503,
-    1210
+    20240716,
+    1131
    ],
-   "commit": "e6ebe08ce439b0dd8cfd2a0a78abf34f195feb3c",
-   "sha256": "1j8zap0jx0dx4f7n7851ipmky70cnq6ixz2jnpmdccpk4w6w6cv6"
+   "commit": "89324b476498bdfc657079040cfbbe33d1da48a3",
+   "sha256": "1zjcmaav6rfirbarqhdaicb7c1sgv90ya704ldmbl7xfi96s7z0v"
   },
   "stable": {
    "version": [
@@ -12775,16 +12846,16 @@
   "repo": "contrapunctus/chronometrist",
   "unstable": {
    "version": [
-    20230712,
-    1532
+    20240807,
+    1850
    ],
    "deps": [
     "dash",
     "seq",
     "ts"
    ],
-   "commit": "dbbcdfd4398cc2845a20aca4161358fafcb60c65",
-   "sha256": "1dq7gnvcck1sg7d8xr93inljfdc736kdlg8y4fa3796mbwb22vl9"
+   "commit": "fdeeba0c0f23cd0ebfa76d5ec2bf4e5e93f87941",
+   "sha256": "1xf7bnqxigc4c3pprv4b6hajc1dr33qsdnwfxjcfpk087xf48a1a"
   },
   "stable": {
    "version": [
@@ -12953,8 +13024,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20240711,
-    1319
+    20240815,
+    918
    ],
    "deps": [
     "clojure-mode",
@@ -12965,8 +13036,8 @@
     "spinner",
     "transient"
    ],
-   "commit": "42608a1369760b6e36a86f0a63daa876c8b24e9e",
-   "sha256": "1rwsfcmxm1fy1lc0h9d511hhp3x17vhsxzmwizdzpfw42xpa1pyq"
+   "commit": "144811a819b469cd797c88ec1f24119cfa8454af",
+   "sha256": "0lydhza3jy60y5wcqgaikbq3wa2gv4n4d4rkbbkqm6kbm5mphk5j"
   },
   "stable": {
    "version": [
@@ -13397,8 +13468,8 @@
   "repo": "andras-simonyi/citeproc-el",
   "unstable": {
    "version": [
-    20240621,
-    1425
+    20240722,
+    1110
    ],
    "deps": [
     "compat",
@@ -13410,8 +13481,8 @@
     "s",
     "string-inflection"
    ],
-   "commit": "cfa30b6c95c7465a05da98eccf273608880b22d7",
-   "sha256": "0layhvngypfxms7ivhiqfhfx5787kq0vdp2m4k51mwgjk0cagfqc"
+   "commit": "54184baaff555b5c7993d566d75dd04ed485b5c0",
+   "sha256": "003c8xjdz69irdgi58yibkgai4is0ffbavvkl370n214rwhhhib9"
   },
   "stable": {
    "version": [
@@ -13796,11 +13867,11 @@
   "repo": "llaisdy/clingo-mode",
   "unstable": {
    "version": [
-    20230825,
-    1941
+    20240724,
+    1135
    ],
-   "commit": "8ea6ab5fa7dca439ec0e1dca8f3cdf7ace43390d",
-   "sha256": "0n13i8xkwz6r42qmd7id4bbzhj0q3lnsrvq0hl6y22c1awqi9dr7"
+   "commit": "feff7d3308a824e918740461e9df636ab67a8874",
+   "sha256": "0ci2sc7hc0lxlbkzfz8nbcivfjw3xzsvac64hzdmsys49k5hzwil"
   },
   "stable": {
    "version": [
@@ -14405,11 +14476,11 @@
   "repo": "clojure-emacs/clojure-ts-mode",
   "unstable": {
    "version": [
-    20240618,
-    301
+    20240725,
+    1139
    ],
-   "commit": "7b7a4705d1a952b4414672955e67fb9471213f2a",
-   "sha256": "02hz3wfpfkkiqx92swmj5avisq408934iybip6rs4pwrh69630aq"
+   "commit": "0e6816e76ea31c0f0e4d39d8f016c262e57dcb10",
+   "sha256": "13dwgkqricisnxkp7x066f7gm9w22myc9s7m88s3kslvf9k4qap2"
   },
   "stable": {
    "version": [
@@ -14464,27 +14535,28 @@
   "repo": "magit/closql",
   "unstable": {
    "version": [
-    20240712,
-    2215
+    20240808,
+    1934
    ],
    "deps": [
     "compat",
     "emacsql"
    ],
-   "commit": "ebfb860510d895ebcbbe920dd0d86381f1b6504c",
-   "sha256": "0v1maxvxzcihg1ssvxc1h1m4l0yzhfp9702s6fmb7h18yd2g2gvy"
+   "commit": "c1a346d56ecee16d1f0d7707f0d62c72604a8802",
+   "sha256": "0fh7mvm2qcwkkmzpkagwzrsi11nm4laj2bvjdmyrv8pnmjigwwqw"
   },
   "stable": {
    "version": [
-    1,
     2,
-    1
+    0,
+    0
    ],
    "deps": [
-    "emacsql-sqlite"
+    "compat",
+    "emacsql"
    ],
-   "commit": "1ba85ce9f7094aeddce25044689278eda6739531",
-   "sha256": "1s9riibws28xjn2bjn9qz3m2gvcmrn18b7g5y6am4sy7rgkx3nwx"
+   "commit": "c1a346d56ecee16d1f0d7707f0d62c72604a8802",
+   "sha256": "0fh7mvm2qcwkkmzpkagwzrsi11nm4laj2bvjdmyrv8pnmjigwwqw"
   }
  },
  {
@@ -14657,20 +14729,20 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20240624,
-    1425
+    20240814,
+    1725
    ],
-   "commit": "4b874546fc3711bb24fcdba5718e6c85a17c740a",
-   "sha256": "1mjw3wwn0bqqyvlf251mwbjq5pbw018qd6cnid5mjlxglfbj4y75"
+   "commit": "cf1bc1b9371dc6063a1734a1cd80d6cb654ad53e",
+   "sha256": "1anxrj0bdl1z811dqz6cmxqyw0ipsim0hgxlqc0kngms9dnjilnx"
   },
   "stable": {
    "version": [
     3,
     30,
-    0
+    2
    ],
-   "commit": "0f88f57389fd636d76b7f726ac94933476d6c195",
-   "sha256": "1p6jq4yq81r0vdzr7wshllvn8dl80snz6q4ihp2fhd2yjngxj1l4"
+   "commit": "d88682dff6bf053e5bbdc10accf5d6825303e656",
+   "sha256": "1apk3vkg7n6mqpqibib02xmvzsy99zhyc6ajsk4ajr1iri9wyv1h"
   }
  },
  {
@@ -15717,6 +15789,30 @@
    "sha256": "1835kg05794p1wdi7fsmpzlnnqy79dgfnfrxjfjj2j1gzcwmynsw"
   }
  },
+ {
+  "ename": "communinfo",
+  "commit": "4e4c7240098f486d91cc819a13add2aabfc1f2b3",
+  "sha256": "1g6jhy7ibpxpri1spl4p26f52ba3bgcxf93sxg6vbi03f8p2dcwa",
+  "fetcher": "codeberg",
+  "repo": "mekeor/communinfo",
+  "unstable": {
+   "version": [
+    20240709,
+    913
+   ],
+   "commit": "2e1481c2441725f1938d8b11848e954906d118b8",
+   "sha256": "01vf2fz8s02ph3ppnx4sprk7cl7m3ifd5qfbz5d777swhar0wdsl"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    1
+   ],
+   "commit": "07bc9343c13809619f2c2229841d690df7f78312",
+   "sha256": "0f5yd86dym98jgf0h4ns6gq22cf9fgk3m382n18kiwpkgzxcdqx0"
+  }
+ },
  {
   "ename": "company",
   "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
@@ -15725,11 +15821,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20240713,
-    303
+    20240729,
+    846
    ],
-   "commit": "31f7ad52e4d353a8b2f0ec7e2c3135c012e500e2",
-   "sha256": "1xj4nghrdns30s8672566gpcbqz22wz6wkchq6g370s76ngmrqhs"
+   "commit": "1321e285a54dfe43cae71f52e58bff4f0c8c161d",
+   "sha256": "0h6hls2w2yl00wqqs187k3zr3g0yjkg7zw7v3g4dsjynkkri55f9"
   },
   "stable": {
    "version": [
@@ -16534,10 +16630,10 @@
  },
  {
   "ename": "company-lean",
-  "commit": "42f4d6438c8aeb94ebc1782f2f5e2abd17f0ffde",
-  "sha256": "1hqkn7w5dyznf7i3r3132q8x31r74q188jsm5kdrjqgbwak2p91a",
+  "commit": "0bad7f91094d96d387bf0b121d6223afdc0f236c",
+  "sha256": "1grfa9944ssbpprrrz77jk6x0r8840kx6cb9pnd4mxwckgb7p2hv",
   "fetcher": "github",
-  "repo": "leanprover/lean-mode",
+  "repo": "leanprover/lean3-mode",
   "unstable": {
    "version": [
     20210305,
@@ -17016,27 +17112,28 @@
   "repo": "radian-software/prescient.el",
   "unstable": {
    "version": [
-    20240226,
-    204
+    20240803,
+    2320
    ],
    "deps": [
     "company",
     "prescient"
    ],
-   "commit": "c39bf07c56b427bf41aafd7d20eaef5cf3c312b5",
-   "sha256": "0pfc0ycp4cr9zwkjv3rqfkwkx8p52ad7aq2c60j0qwp3yd0cghc4"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   },
   "stable": {
    "version": [
     6,
-    3
+    3,
+    1
    ],
    "deps": [
     "company",
     "prescient"
    ],
-   "commit": "c39bf07c56b427bf41aafd7d20eaef5cf3c312b5",
-   "sha256": "0pfc0ycp4cr9zwkjv3rqfkwkx8p52ad7aq2c60j0qwp3yd0cghc4"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   }
  },
  {
@@ -18070,11 +18167,11 @@
   "repo": "tralph3/conner",
   "unstable": {
    "version": [
-    20240707,
-    2220
+    20240816,
+    2343
    ],
-   "commit": "583d8288b07f4372b68e1c06917eb77c419c555d",
-   "sha256": "1ix3lrgdhc425kninmq9nly7472nzx9m925c3bpd8bf49pnd7ypk"
+   "commit": "7ea91fb4f1a067a3352ad66b70acfe86c76610da",
+   "sha256": "1av59fgwpp9gvhdlkfxqa20lk0g2vmj9pxdbiwkkvn65jxpn4hml"
   },
   "stable": {
    "version": [
@@ -18108,25 +18205,25 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20240710,
-    2028
+    20240818,
+    1112
    ],
    "deps": [
     "compat"
    ],
-   "commit": "3d7f3d2de22eacb125f56ae5b5af6411bbe00b46",
-   "sha256": "1j6biflxz03ywqnvwiwhpk2x3gscb26q72sxcm8s8p4zkx5wrcwq"
+   "commit": "d403b8bd1b49922de5a8060e79f647db7988ace6",
+   "sha256": "0kwa6vyd54hvlfscjy2i3rc0ln1n7d4614n1hy9vgk5w27iqnnng"
   },
   "stable": {
    "version": [
     1,
-    7
+    8
    ],
    "deps": [
     "compat"
    ],
-   "commit": "fe4852280006e61be7f1374d021ee06155ce5a26",
-   "sha256": "1xvxqv21b0d1c129dc72iajrbyyfibcv8gmv643h388p5wb69msv"
+   "commit": "4889458dccf842ab6223099f8a73ff8b147e9459",
+   "sha256": "06jckxwagpvp4w8hykc0wr90pba9ih8376562g1q93g0nbb3rhrg"
   }
  },
  {
@@ -18348,15 +18445,15 @@
   "repo": "minad/consult-flycheck",
   "unstable": {
    "version": [
-    20240310,
-    1442
+    20240718,
+    1011
    ],
    "deps": [
     "consult",
     "flycheck"
    ],
-   "commit": "754f5497d827f7d58009256a21af614cc44378a3",
-   "sha256": "19smn8wyindw92nvfskg5s889pdc5hn0w9q5z13hmjb8iv2gx9yp"
+   "commit": "3b999ae983900c16c0b5b5c30b7eca640d386a76",
+   "sha256": "108ajqqi0dbcjykippsa6v25bvcc3d17jjyypknznlskch68yw88"
   },
   "stable": {
    "version": [
@@ -18528,16 +18625,16 @@
   "repo": "mclear-tools/consult-notes",
   "unstable": {
    "version": [
-    20240624,
-    1219
+    20240810,
+    1318
    ],
    "deps": [
     "consult",
     "dash",
     "s"
    ],
-   "commit": "9858bb13b54934ea0a95df45947ff40ffde4553b",
-   "sha256": "0kv5hdc3cl7vkr06llyd6dcbddd55rmhhsfr8hzjpmvgw0h317kg"
+   "commit": "6ece62337d6065e88a91b222fac5e252c00a8d53",
+   "sha256": "0jqfybd96wkqcdnwavsp2fzjxmqb7lff8ix23rvq7c1dsgrp0c0v"
   }
  },
  {
@@ -18697,14 +18794,14 @@
   "repo": "titus.pinta/consult-tex",
   "unstable": {
    "version": [
-    20240417,
-    1149
+    20240808,
+    1300
    ],
    "deps": [
     "consult"
    ],
-   "commit": "675755e106f9e64e2c1fd3cf05a43275c09497da",
-   "sha256": "18kz99lmfqr7hm3n3xkp51hi6fibyj2ry6abpl897rl4ky9rabr9"
+   "commit": "9df92b31a8e7ef253667229a4e05153ea13346de",
+   "sha256": "0ipabvybhfk6zzv4q7vvlcpvhr7pxs4shwbvj3bxwr76303ajxvi"
   },
   "stable": {
    "version": [
@@ -19078,25 +19175,25 @@
   "repo": "minad/corfu",
   "unstable": {
    "version": [
-    20240713,
-    1327
+    20240726,
+    359
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f74d3e7b5aa658663705035aaac2c321bb8ed5cc",
-   "sha256": "1xm04c98kj5qnnjb2kn4ckhsykbvzsgyzp44xh4kma1q76g1glxj"
+   "commit": "5e3a959766d2313651c5db3beedd937bfc27b57a",
+   "sha256": "00w0qzx2cqyxy15ndqzl3d6f1k8gvqdxz407zbgy5n46408pjsi0"
   },
   "stable": {
    "version": [
     1,
-    4
+    5
    ],
    "deps": [
     "compat"
    ],
-   "commit": "cdc3e13ad312f5f12b3f78f842fff0b398eb4473",
-   "sha256": "04vsy5dv3zlid914igyi6ya9hf08ph0hc4c09pbja0z1if4mjrqh"
+   "commit": "5e3a959766d2313651c5db3beedd937bfc27b57a",
+   "sha256": "00w0qzx2cqyxy15ndqzl3d6f1k8gvqdxz407zbgy5n46408pjsi0"
   }
  },
  {
@@ -19136,27 +19233,28 @@
   "repo": "radian-software/prescient.el",
   "unstable": {
    "version": [
-    20240226,
-    204
+    20240803,
+    2320
    ],
    "deps": [
     "corfu",
     "prescient"
    ],
-   "commit": "c39bf07c56b427bf41aafd7d20eaef5cf3c312b5",
-   "sha256": "0pfc0ycp4cr9zwkjv3rqfkwkx8p52ad7aq2c60j0qwp3yd0cghc4"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   },
   "stable": {
    "version": [
     6,
-    3
+    3,
+    1
    ],
    "deps": [
     "corfu",
     "prescient"
    ],
-   "commit": "c39bf07c56b427bf41aafd7d20eaef5cf3c312b5",
-   "sha256": "0pfc0ycp4cr9zwkjv3rqfkwkx8p52ad7aq2c60j0qwp3yd0cghc4"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   }
  },
  {
@@ -20486,8 +20584,8 @@
   "repo": "hlolli/csound-mode",
   "unstable": {
    "version": [
-    20231024,
-    1442
+    20240813,
+    1802
    ],
    "deps": [
     "dash",
@@ -20495,8 +20593,8 @@
     "multi",
     "shut-up"
    ],
-   "commit": "2c9107a78048f16c4e274390eb3021e974372d64",
-   "sha256": "1sfmvqmgvvff56s39jb51sp9b5sz308y99b0xp4galw51s0vm4vq"
+   "commit": "bea3a94f4e1b4d3b32a4ed7943d2beda794908b5",
+   "sha256": "17mq1wkf9rx3idrvn99y2vyylm2xvh9k7288xjl0c6whznaya3zs"
   },
   "stable": {
    "version": [
@@ -20877,11 +20975,14 @@
   "repo": "chachi/cuda-mode",
   "unstable": {
    "version": [
-    20201013,
-    2230
+    20240819,
+    11
+   ],
+   "deps": [
+    "compat"
    ],
-   "commit": "7f593518fd135fc6af994024bcb47986dfa502d2",
-   "sha256": "0ibap1k70b3c4fnyvgvnqdcxnchqwrpz20k2dk2lw3wgznv3bsx2"
+   "commit": "c3dae31b3d1abedf4d0b98840127e2cac73d6ad8",
+   "sha256": "1025v3x4wr8pljjry9dvawyv3yjfs94kvvrn1hjknifq7mfrdwhm"
   },
   "stable": {
    "version": [
@@ -21287,11 +21388,11 @@
   "repo": "Emacs-D-Mode-Maintainers/Emacs-D-Mode",
   "unstable": {
    "version": [
-    20240529,
-    611
+    20240813,
+    659
    ],
-   "commit": "cbdabb9ca566cc12403f37f46d4102fe778e2721",
-   "sha256": "1rzmmc40cyg5z5jd8bns7fxb0pkiiiki4cg03wjq415mx7lli5n8"
+   "commit": "9b1676d70edbc2f2788130adfd5797515a5c8538",
+   "sha256": "1fwrf9iy85z1hz1g65k52yyg9z17lmnk4bwci5p6pvcqb8dm2qgm"
   },
   "stable": {
    "version": [
@@ -21431,14 +21532,26 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20240112,
-    1749
+    20240814,
+    938
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "39dd8e7415ebe6d836a1d721337019cfea89f5ad",
-   "sha256": "0xylvqjhdwmgbcm412jgyir8kwb16j1jzwp708z1p0yaw4j7c54c"
+   "commit": "6fb85746bd0d316c97e375dcc14eb5314778e74d",
+   "sha256": "1kkq4wxkhv7cgksjpbdzm0r9x17y3sra1zk6h0213w4fi20z06lc"
+  },
+  "stable": {
+   "version": [
+    1,
+    3,
+    1
+   ],
+   "deps": [
+    "shell-maker"
+   ],
+   "commit": "6fb85746bd0d316c97e375dcc14eb5314778e74d",
+   "sha256": "1kkq4wxkhv7cgksjpbdzm0r9x17y3sra1zk6h0213w4fi20z06lc"
   }
  },
  {
@@ -21489,11 +21602,11 @@
   "repo": "rails-to-cosmos/danneskjold-theme",
   "unstable": {
    "version": [
-    20231110,
-    722
+    20240723,
+    1000
    ],
-   "commit": "b3335e44f468c019c95a8210ce1ed9fe23c65735",
-   "sha256": "19lncwxzxyi73cn7439rk8cvgcj6l4x1kj6fykmw3b18s7rj555f"
+   "commit": "d495ba64e4a9e3e44b028b9fbc3898da3348ffdc",
+   "sha256": "00x2r95xivww43al98w0pak7dh9rrh1vdjhkspyw8cdvq4259s3y"
   }
  },
  {
@@ -21920,11 +22033,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20240529,
-    2058
+    20240813,
+    838
    ],
-   "commit": "3852301f9c6f3104d9cc98389612b5ef3452a7de",
-   "sha256": "198xf1ydmgz795a7ffk9s5q4jszy6nrg1d54g1bacipwnq0c654v"
+   "commit": "187699e2d80f6a3b0ec7b2fb2e1d7ece2712208f",
+   "sha256": "0agx20phxdx4wrm4y6zhsin061a6945sdqh5vnqgs4kg1irhan42"
   },
   "stable": {
    "version": [
@@ -22348,11 +22461,11 @@
   "url": "https://salsa.debian.org/emacsen-team/debian-el.git",
   "unstable": {
    "version": [
-    20240704,
-    2138
+    20240727,
+    2230
    ],
-   "commit": "8e41a9b4957b9d56ec6c55ee5d4ce84038d01dd6",
-   "sha256": "1k8w5h0n8imf7w2mnic68rkhb3mhp38nngwzssvmvfilnfb4bmiv"
+   "commit": "232a4b3f20ca7834a8993c4aac2678b7aecca505",
+   "sha256": "1n1c3gnv6svq9v4pji5ry4h6m1kr8gcrdfwrh26l5s61q6bdzk68"
   },
   "stable": {
    "version": [
@@ -22483,20 +22596,20 @@
   "repo": "KeyWeeUsr/decor",
   "unstable": {
    "version": [
-    20231210,
-    1247
+    20240818,
+    1100
    ],
-   "commit": "b0c8dfee69c9c5fe54c82cfcb2638377eb744464",
-   "sha256": "01c65ppj2ygi5vbpgxyk15dbkl8ls8b00l66vd9i2gmkyj0pca93"
+   "commit": "f96828a9415f89eebe72a46b84aa047eb38279b9",
+   "sha256": "1jv11z29xn9gap6g62bx8w2pasmk3x986dhdps16ya0h5b39wpfy"
   },
   "stable": {
    "version": [
     1,
     3,
-    0
+    1
    ],
-   "commit": "b0c8dfee69c9c5fe54c82cfcb2638377eb744464",
-   "sha256": "01c65ppj2ygi5vbpgxyk15dbkl8ls8b00l66vd9i2gmkyj0pca93"
+   "commit": "f96828a9415f89eebe72a46b84aa047eb38279b9",
+   "sha256": "1jv11z29xn9gap6g62bx8w2pasmk3x986dhdps16ya0h5b39wpfy"
   }
  },
  {
@@ -22578,10 +22691,10 @@
  },
  {
   "ename": "defcapture",
-  "commit": "1d636bef32d060df0e0da9dff699436bf949ed3b",
-  "sha256": "1hkbmhirlb1pbpavr61nxzw58a9pjvh0f93abbdf3sqs1lhybbbk",
+  "commit": "4075575ffa0487a8371fb893cf8acdcdf012573d",
+  "sha256": "062y3pna2yx2fi66a3ig2asdd3is5r3a7ki6fqis92rijlh39h0c",
   "fetcher": "github",
-  "repo": "sawyerkirbi/defcapture",
+  "repo": "aaguilarss/defcapture",
   "unstable": {
    "version": [
     20230909,
@@ -22915,15 +23028,15 @@
   "repo": "pprevos/denote-explore",
   "unstable": {
    "version": [
-    20240616,
-    359
+    20240727,
+    804
    ],
    "deps": [
     "dash",
     "denote"
    ],
-   "commit": "242c4d79ee13e9aca4566b552d29c74026b1ff6d",
-   "sha256": "1lgk351d33h0inp9i0vmaz12i57f1l73yswlipd59mpjvdzg04fa"
+   "commit": "ffa666846ab1c890b9475a13c196d9ab7511cbe4",
+   "sha256": "0sj6bpdsyxwp5axprmnhrnybphrmq6d4kh1gass13hkaxdg2f63r"
   }
  },
  {
@@ -23403,11 +23516,11 @@
   "repo": "ideasman42/emacs-diff-ansi",
   "unstable": {
    "version": [
-    20240616,
-    2345
+    20240818,
+    2359
    ],
-   "commit": "0338970469375eadd3c0e492997aec2fcb06bb27",
-   "sha256": "1mjazx6zcskijijdrgm0iqdi2kii01q2j1b6ifwdzg8c9pr7swmq"
+   "commit": "8edf92e34058f49788a085f490ad7ff169ef0d72",
+   "sha256": "17dm7b909j92hlfdz97k12mg7z71xvm9kncip36szflqrm14q33h"
   }
  },
  {
@@ -23433,26 +23546,26 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20240702,
-    2020
+    20240802,
+    2316
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "a942b2383db0dc16df389611b84031c29d5c17ed",
-   "sha256": "1i4wgf0mb7c0w2i1zkapds6gbs2njr7ddpfh9g2a7yfjlpb9hyln"
+   "commit": "b80ff9b4a772f7ea000e86fbf88175104ddf9557",
+   "sha256": "0vfqyhzf3lyrhn788fbyc4p3lf36fkh8qnxvg6vddg4bxmqcjnsw"
   },
   "stable": {
    "version": [
     1,
-    9,
-    2
+    10,
+    0
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d20f16bf5eadd66e775f215e800f25caddae8cb5",
-   "sha256": "0nh3rrvjjddyng5j7wjrk4ls7l6cjx3fpf8ksg4kjq7wzw4abf1s"
+   "commit": "b80ff9b4a772f7ea000e86fbf88175104ddf9557",
+   "sha256": "0vfqyhzf3lyrhn788fbyc4p3lf36fkh8qnxvg6vddg4bxmqcjnsw"
   }
  },
  {
@@ -23598,11 +23711,11 @@
   "repo": "retroj/digistar-mode",
   "unstable": {
    "version": [
-    20240613,
-    225
+    20240814,
+    1546
    ],
-   "commit": "1a02a4773d1380d8cab44f5e342a1e9bcc7276e8",
-   "sha256": "0x0927zfhxx25xplyifnq4qg76ahifk9m51dqqqyahnf9rpljrhl"
+   "commit": "2d7e1a11304399f4a625053ffce8a3ad05f4ec7f",
+   "sha256": "1cybl34n18ib051lq5mnrg5f1b8j5rys2bly82x6a5ic640288dn"
   },
   "stable": {
    "version": [
@@ -23731,26 +23844,26 @@
   "repo": "tarsius/dim-autoload",
   "unstable": {
    "version": [
-    20240712,
-    2215
+    20240805,
+    1309
    ],
    "deps": [
     "compat"
    ],
-   "commit": "9d08ecf4f8b00e53093864a59b51f58e4fb6ae4b",
-   "sha256": "18mp2ls5fs1kjg6wd11gkyqn9x83hkzqzq1djjssbh65z5ln6qd9"
+   "commit": "dbe0f038c0a7fcc7e0f021947a42db5b0e8f143d",
+   "sha256": "1mj1h0j6sdb5c7ylcks51xn69003l0j12kifwz7cmwrhv55g54az"
   },
   "stable": {
    "version": [
     2,
     0,
-    6
+    7
    ],
    "deps": [
     "compat"
    ],
-   "commit": "bb57bf5367b48862864f0dea4287fa81d51a0d5e",
-   "sha256": "0li7s5ny3w75k1r11bsh5psc9d0a3r9ap909brcldrpnp567wvq6"
+   "commit": "dbe0f038c0a7fcc7e0f021947a42db5b0e8f143d",
+   "sha256": "1mj1h0j6sdb5c7ylcks51xn69003l0j12kifwz7cmwrhv55g54az"
   }
  },
  {
@@ -23894,6 +24007,30 @@
    "sha256": "1hma72dyn3w6cwd3vrgg4hdlrxgwqs55cjyxb05vs9csz7r42208"
   }
  },
+ {
+  "ename": "dir-config",
+  "commit": "6b4cfc97f1fa63011ed08eca66d415b1b5fce96a",
+  "sha256": "1vhsrsai0kgw0q06i4km6bx9dp6wc352qvkjb8d4yab989ypqn7g",
+  "fetcher": "github",
+  "repo": "jamescherti/dir-config.el",
+  "unstable": {
+   "version": [
+    20240819,
+    1747
+   ],
+   "commit": "d070df87aa5872c9d36e20e6f10b1b2a6642e1fd",
+   "sha256": "1wnlp35wz7gyywxvb1lmj8b0sqnav0dl9n034wf5sd1n01abmdap"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    1
+   ],
+   "commit": "5cbc2655a5ee734a4747a1b580e331e88c720737",
+   "sha256": "13flkflgbbh41zr0x378hpcnvkbyld5qa2asr76087dd238ygxhz"
+  }
+ },
  {
   "ename": "dir-treeview",
   "commit": "763f2c1d932d6f415fb2e0be0ef514406fa74151",
@@ -24255,11 +24392,11 @@
   "repo": "mattiasb/dired-hide-dotfiles",
   "unstable": {
    "version": [
-    20210222,
-    1919
+    20240727,
+    1720
    ],
-   "commit": "6a379f23f64045f5950d229254ce6f32dbbf5364",
-   "sha256": "0cwsjndvnv9a62ism7ckj27jdqx362947lyizka78qvmv369avv3"
+   "commit": "0d035ba8c5decc5957d50f3c64ef860b5c2093a1",
+   "sha256": "0c2qb2jnwzgv55qki4lciik6xm32xj1w183ngv7gy4inmr5shz4h"
   },
   "stable": {
    "version": [
@@ -24371,11 +24508,11 @@
   "repo": "thomp/dired-launch",
   "unstable": {
    "version": [
-    20240417,
-    1903
+    20240809,
+    1910
    ],
-   "commit": "933aa6b921010c9d33ddf18f48c8ce780443f963",
-   "sha256": "0al5pglxj12l13j849m4khgyq43nzrnsahn5n7d9a3pkrqhjwqkq"
+   "commit": "31066f860735325a284c12a2f79c51a640d13556",
+   "sha256": "0y4gl6krwbr5g8ac6qfxygd8h9wqx0cw51np5nga3zwnh9z8x766"
   }
  },
  {
@@ -24520,14 +24657,14 @@
   "repo": "xuhdev/dired-quick-sort",
   "unstable": {
    "version": [
-    20240411,
-    229
+    20240805,
+    545
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "d50b910baa716dfcf4830f1c08226c92bcaee7f6",
-   "sha256": "143rgmf4bn4mcfx3g4pa5qcd6ij4zqrn86qnhm0bffmd2x6pljsb"
+   "commit": "eaeab1021b391e3d6275ba7c186c5ac95fb8a10e",
+   "sha256": "1sxdiw1qwpr49a0l2q899r78mnwcwqhj4dfs22261acw7ifk07yb"
   },
   "stable": {
    "version": [
@@ -25793,8 +25930,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20231110,
-    1006
+    20240805,
+    1313
    ],
    "deps": [
     "aio",
@@ -25803,8 +25940,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "2def2ab7fa04ed14403d00e3547a94c3822302cb",
-   "sha256": "13927ns3393q40gxrfzyqh6ajxzfjg14d0srfxi6ild3pmaz0460"
+   "commit": "d837c7dfc6c5a949f19e9d673a4ac70b960d282e",
+   "sha256": "09fyd6affgp7rfzfviw1qqqfpizkpyh0dl5pk7ck1ha1m2dymna0"
   },
   "stable": {
    "version": [
@@ -26194,16 +26331,16 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20240625,
-    230
+    20240816,
+    749
    ],
    "deps": [
     "compat",
     "nerd-icons",
     "shrink-path"
    ],
-   "commit": "1505c13564b83e44d3187611e326a48b742cad3a",
-   "sha256": "1scq3ahqg6s7ccvd0gs0m2ifa8k9rzflaslz3lmp0i7kmv1prs49"
+   "commit": "37fc5cfe4cc8487e82942cf8478c4e42eb0a95bd",
+   "sha256": "104k3mj44qhb6m3bi3h84zgqrncfbhcc4frlig1ikbzpybmlxyi3"
   },
   "stable": {
    "version": [
@@ -26247,14 +26384,14 @@
   "repo": "doomemacs/themes",
   "unstable": {
    "version": [
-    20240712,
-    1822
+    20240809,
+    2135
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "2c794a09b023bda09d2f36a7be80684f4e416d88",
-   "sha256": "16mhcbnk8cv0lacl9wycbj1d1i2brrb3vf6lb4hxyici5qlfyykh"
+   "commit": "c589b245d643dcc5ec93054ea436efc5255f9b88",
+   "sha256": "1dqcfh72x87lyx8f60nl25k7x9vdvgncl3a0cv952p022rclry00"
   },
   "stable": {
    "version": [
@@ -26474,14 +26611,14 @@
   "url": "https://salsa.debian.org/emacsen-team/dpkg-dev-el.git",
   "unstable": {
    "version": [
-    20240626,
-    1953
+    20240727,
+    2303
    ],
    "deps": [
     "debian-el"
    ],
-   "commit": "dbebf6fc2c50facff195ae9fb14bf691ad0f4544",
-   "sha256": "0pj2sjj0dnv12m982icaqf93bnklaab4wg96bbyzhiji981yjs2x"
+   "commit": "eb00c58726be5e914b2487bccf7e3f716e7a61e1",
+   "sha256": "0by13757bxq794b1c11all0yd418mwjb0az70pf3m4lq6j9kn6pm"
   },
   "stable": {
    "version": [
@@ -26685,26 +26822,26 @@
   "repo": "arnested/drupal-mode",
   "unstable": {
    "version": [
-    20220125,
-    1044
+    20240816,
+    1236
    ],
    "deps": [
     "php-mode"
    ],
-   "commit": "17927723adc5921e8058f7c29e5e50e88b975639",
-   "sha256": "1j0zlcjrz0pswcc8wh476vx503qvlyzjscwh0gs3cfss8j6r6gd5"
+   "commit": "3f91d1d44df11ebd0137a896055fca6a1bb2f554",
+   "sha256": "0gia6qrzdai0qa903gnxvnfn5mnva577jdf8zccz3i3f2ki02ygb"
   },
   "stable": {
    "version": [
     0,
-    7,
-    3
+    8,
+    1
    ],
    "deps": [
     "php-mode"
    ],
-   "commit": "49ce63c659aa0af7a2daf0c9e74e58fbce6deb71",
-   "sha256": "1l2xc24y037b3z62yxmq2bx1x3qqv56d15bf3qmb3mpgm4gh85j6"
+   "commit": "a353f8bdf3ed98f76b9418afbbc4ef17b5552647",
+   "sha256": "0gia6qrzdai0qa903gnxvnfn5mnva577jdf8zccz3i3f2ki02ygb"
   }
  },
  {
@@ -26844,11 +26981,11 @@
   "repo": "jscheid/dtrt-indent",
   "unstable": {
    "version": [
-    20240623,
-    2118
+    20240714,
+    543
    ],
-   "commit": "339755e4fb5245862737babf7f2c1e3bae1c129c",
-   "sha256": "1sw0wabk68ixqip7kmkdvhw9rxz266cj8rs4hz3zlbcf7q6pjq6r"
+   "commit": "a8aa356684804c52f26602d4e315f1306c6f3e59",
+   "sha256": "1bbgpljx6cqbcx9j35k1rid8bb2cydpkcssbh126pic53ng83iln"
   },
   "stable": {
    "version": [
@@ -27121,11 +27258,20 @@
   "repo": "xenodium/dwim-shell-command",
   "unstable": {
    "version": [
-    20240712,
-    859
+    20240818,
+    1615
    ],
-   "commit": "715f0ae8cfe455f1dc611074bb8bb90e03533dab",
-   "sha256": "0gjz3sliwdxgsvd2c1chmqfzwzk1bbflb7qn8gc3ims1fwjhz0jc"
+   "commit": "2a97a027a0bb1c48fc2004d6e9ae4340522a9bfc",
+   "sha256": "1vb1irv81hzzpbdhgzxmq9zdfih1w9ckri9db4pfciy54gcsbwk8"
+  },
+  "stable": {
+   "version": [
+    0,
+    62,
+    2
+   ],
+   "commit": "7d1c45aa2bc782c448cadd989dc776c2e5f83514",
+   "sha256": "0iy4pg86sl1z3mwnfm6nsy9gjanddbpyg9w099wvflpq0l54lm0g"
   }
  },
  {
@@ -27847,6 +27993,36 @@
    "sha256": "18bm5ns1qrxq0rrz9sylshr62wkymh1m6b7ch2y74f8rcwdwjgnq"
   }
  },
+ {
+  "ename": "easysession",
+  "commit": "3e9ed8efcc22219b1d4fb804521a47670b7668d3",
+  "sha256": "0k540y7vp5cb378fh3nn15f29551rj1b47dw4ambjn8gl0c0x7jq",
+  "fetcher": "github",
+  "repo": "jamescherti/easysession.el",
+  "unstable": {
+   "version": [
+    20240814,
+    1817
+   ],
+   "deps": [
+    "f"
+   ],
+   "commit": "7bf893a307be84af43c00fa6b9eed2e4f9d920b8",
+   "sha256": "1mg6kkvgdb8fwbmw2ipb1jmrm4gdmkl62cdqr045mii5vkpmpmmf"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    5
+   ],
+   "deps": [
+    "f"
+   ],
+   "commit": "3558bcf052e5cd9936ffd2a0d648d991a35581bd",
+   "sha256": "18ga3sq8jfyp4y7w16hkpbvlpmshv5la3ajgvagmanlqg3q81pys"
+  }
+ },
  {
   "ename": "ebdb-mua-sidecar",
   "commit": "14ce9b9c023ca8d3b42485253212c65e50a5e352",
@@ -27920,15 +28096,15 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20240618,
-    1008
+    20240723,
+    1149
    ],
    "deps": [
     "compat",
     "parsebib"
    ],
-   "commit": "dcebdbfdd3129a8e0b40fe69c27a6933bc0b7a4f",
-   "sha256": "1ib9jicj3hfwqz909fw4mzspbdg61g1kbi142r6qg99kaim5py2k"
+   "commit": "5ea510a1e4ab17a442352d0212777da5f78d4be2",
+   "sha256": "080n9k0r9w4hdcg5g89blyyr0c6q2jhwqn42fvizn6z8xkkn5cbp"
   },
   "stable": {
    "version": [
@@ -28495,14 +28671,11 @@
   "repo": "editorconfig/editorconfig-emacs",
   "unstable": {
    "version": [
-    20240604,
-    602
-   ],
-   "deps": [
-    "nadvice"
+    20240813,
+    801
    ],
-   "commit": "0ce1abc65bfb030ccec97b0d4231667ca431e663",
-   "sha256": "1kxj0srq9f6ibhdd25428585h5v73xgdf5wq95qlz2r4vshmpxw0"
+   "commit": "648f0cf9aeb72db77b252832a58367332b7bc055",
+   "sha256": "03fms46mfdqi9czp1nkccm9zpi1g5n41djfh299phs4sz8nl19lk"
   },
   "stable": {
    "version": [
@@ -29247,28 +29420,28 @@
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20240506,
-    419
+    20240818,
+    437
    ],
    "deps": [
     "llm",
     "triples"
    ],
-   "commit": "c23f6672fa1075d11e942dffc1c37701731b94f0",
-   "sha256": "0s0cdvifxiz0r4widbcqlg19mcnxkhpcbgibi0c4p9n1iaqc1bfp"
+   "commit": "789cb6d954e0b31f8c25cc0bfa84ba812820f5cf",
+   "sha256": "0klwjc2k0kmbqpija9r4cjmdnf1j58n1gmmhqdp123q22pk4d96y"
   },
   "stable": {
    "version": [
     0,
-    5,
-    1
+    6,
+    2
    ],
    "deps": [
     "llm",
     "triples"
    ],
-   "commit": "8f050a65837d6d3ec4ea3ba7539541518d061539",
-   "sha256": "0hd5d7kiw8qbdpgxkv6zpknp799g61cqdjsi7jlgmj1dznryrxz6"
+   "commit": "00ae22d95ee7a006214589b905fc9b7e268141b2",
+   "sha256": "1hfp2v3d6wgbi8v53da72yanqrksyqygmqq6wkfhz896h21fi99j"
   }
  },
  {
@@ -29740,11 +29913,11 @@
   "repo": "Mstrodl/elcord",
   "unstable": {
    "version": [
-    20240305,
-    2138
+    20240815,
+    30
    ],
-   "commit": "e2775f40ec55dfdceea83d535dff77d60534b6bc",
-   "sha256": "0dw5vf6iqncs12x494z5cj7ym9daxaa9ldzbja7vgzkdyy82yvp4"
+   "commit": "252019e21d7de9c06124f4ceddae324b477a64b8",
+   "sha256": "1bvscz7v17p9f03n9mmxqwvnfp316f2z90h8zrd6fyvcafbw3af5"
   }
  },
  {
@@ -29789,11 +29962,11 @@
   "repo": "vilij/slurpbarf-elcute",
   "unstable": {
    "version": [
-    20240708,
-    1910
+    20240724,
+    2106
    ],
-   "commit": "625da6298f7128204de7464d6e2df298741f784f",
-   "sha256": "1g6gajikz1g9hni15r2sa206208q1v23d9yryrr7vrp8my1n72d4"
+   "commit": "b604f934c0c919f5eb0155e38202875b796ac4de",
+   "sha256": "1ba6kf4fzjzcz30sv5976c4p25wd4xavw8hyh50hyyi4zsaqxdp6"
   }
  },
  {
@@ -30179,20 +30352,20 @@
   "repo": "skeeto/elfeed",
   "unstable": {
    "version": [
-    20240331,
-    1348
+    20240729,
+    1741
    ],
-   "commit": "5c05a1eab37bc113ecb158a4d57fe05352fa2c6a",
-   "sha256": "1ir9vp2629dg3gxhlrf043gwbbf093p08q4igvx2r9hh6kraca5c"
+   "commit": "904b6d4feca78e7e5336d7dbb7b8ba53b8c4dac1",
+   "sha256": "0yq93abyadzrmcd40pi06wcr4jg9ddhlz2phg0wjypprqvv4q49z"
   },
   "stable": {
    "version": [
     3,
     4,
-    1
+    2
    ],
-   "commit": "0ccd59aaace34546017a1a0d7c393749747d5bc6",
-   "sha256": "1ghdvfn4f9y69r59i1ga9b3ib1r8sbqg6q1v5rz3f9paagfavrd1"
+   "commit": "904b6d4feca78e7e5336d7dbb7b8ba53b8c4dac1",
+   "sha256": "0yq93abyadzrmcd40pi06wcr4jg9ddhlz2phg0wjypprqvv4q49z"
   }
  },
  {
@@ -30487,28 +30660,28 @@
   "repo": "skeeto/elfeed",
   "unstable": {
    "version": [
-    20210226,
-    258
+    20240729,
+    1741
    ],
    "deps": [
     "elfeed",
     "simple-httpd"
    ],
-   "commit": "0ccd59aaace34546017a1a0d7c393749747d5bc6",
-   "sha256": "1ghdvfn4f9y69r59i1ga9b3ib1r8sbqg6q1v5rz3f9paagfavrd1"
+   "commit": "904b6d4feca78e7e5336d7dbb7b8ba53b8c4dac1",
+   "sha256": "0yq93abyadzrmcd40pi06wcr4jg9ddhlz2phg0wjypprqvv4q49z"
   },
   "stable": {
    "version": [
     3,
     4,
-    1
+    2
    ],
    "deps": [
     "elfeed",
     "simple-httpd"
    ],
-   "commit": "0ccd59aaace34546017a1a0d7c393749747d5bc6",
-   "sha256": "1ghdvfn4f9y69r59i1ga9b3ib1r8sbqg6q1v5rz3f9paagfavrd1"
+   "commit": "904b6d4feca78e7e5336d7dbb7b8ba53b8c4dac1",
+   "sha256": "0yq93abyadzrmcd40pi06wcr4jg9ddhlz2phg0wjypprqvv4q49z"
   }
  },
  {
@@ -30597,8 +30770,8 @@
   "repo": "s-kostyaev/elisa",
   "unstable": {
    "version": [
-    20240712,
-    1639
+    20240721,
+    1247
    ],
    "deps": [
     "async",
@@ -30606,14 +30779,14 @@
     "llm",
     "plz"
    ],
-   "commit": "3882b9b322cc8ac65d552bf8d134c20856ce3c1a",
-   "sha256": "1p05r0gghn97dpr91cs79s2alfj2x2v602brd60azb7drijhglk5"
+   "commit": "85373924896c92b7c27d6737d247f0084df99d6a",
+   "sha256": "09w1vvpx8zbsnp8sxk3ywzmim4w6msqg2cg19azgyd1kllxzsz0q"
   },
   "stable": {
    "version": [
     1,
     0,
-    0
+    4
    ],
    "deps": [
     "async",
@@ -30621,8 +30794,8 @@
     "llm",
     "plz"
    ],
-   "commit": "3882b9b322cc8ac65d552bf8d134c20856ce3c1a",
-   "sha256": "1p05r0gghn97dpr91cs79s2alfj2x2v602brd60azb7drijhglk5"
+   "commit": "85373924896c92b7c27d6737d247f0084df99d6a",
+   "sha256": "09w1vvpx8zbsnp8sxk3ywzmim4w6msqg2cg19azgyd1kllxzsz0q"
   }
  },
  {
@@ -30633,11 +30806,11 @@
   "repo": "ideasman42/emacs-elisp-autofmt",
   "unstable": {
    "version": [
-    20240616,
-    2345
+    20240801,
+    1325
    ],
-   "commit": "98edd8158b778ff9a0e34b5c6615523c0035f8d6",
-   "sha256": "11p41lpw0vvbwm3mshmhqmgqs39b9lmrba45im0hwfpa9wcmx73z"
+   "commit": "43a44dcbd17adf3b235de93e748321c7076f1c3c",
+   "sha256": "1c03qssa74jrsszcsvz1whj5md5vcdximxg8yfyq0s3spld8bs2n"
   }
  },
  {
@@ -30947,30 +31120,30 @@
   "repo": "s-kostyaev/ellama",
   "unstable": {
    "version": [
-    20240710,
-    2027
+    20240721,
+    1138
    ],
    "deps": [
     "compat",
     "llm",
     "spinner"
    ],
-   "commit": "8ee58b9f850f788f3fddd8e924a01091f3c76328",
-   "sha256": "08wk11fnic41piv0pf4skmnl54np69cyi4kp3mgvkb08zhaxnpby"
+   "commit": "8270e71c335b1656384e6c1b9d61c2a7ecc65bbb",
+   "sha256": "12p56vynj86qyz0bif1pcqz83n2q694frgxbfxlw5ws8igzx1hzl"
   },
   "stable": {
    "version": [
     0,
     11,
-    9
+    13
    ],
    "deps": [
     "compat",
     "llm",
     "spinner"
    ],
-   "commit": "8ee58b9f850f788f3fddd8e924a01091f3c76328",
-   "sha256": "08wk11fnic41piv0pf4skmnl54np69cyi4kp3mgvkb08zhaxnpby"
+   "commit": "8270e71c335b1656384e6c1b9d61c2a7ecc65bbb",
+   "sha256": "12p56vynj86qyz0bif1pcqz83n2q694frgxbfxlw5ws8igzx1hzl"
   }
  },
  {
@@ -31712,28 +31885,28 @@
   "repo": "emacscollective/elx",
   "unstable": {
    "version": [
-    20240712,
-    2216
+    20240805,
+    1311
    ],
    "deps": [
     "compat",
     "llama"
    ],
-   "commit": "1159333ab9a09eaf32b3ab4fe10e4e7cea5a1a64",
-   "sha256": "1976vnpfpk4bz5pw7abh2624dwjwn0bfyf7fyb75djr4yg3g1bjy"
+   "commit": "be1afda54a182c726d7f0c584b2ac4854384ffda",
+   "sha256": "02wy4wsp2lk07kwb2pzi9bsb947walsndbjgllqpc35bhky50l0k"
   },
   "stable": {
    "version": [
     2,
     0,
-    2
+    3
    ],
    "deps": [
     "compat",
     "llama"
    ],
-   "commit": "bb621713e2a111be5d2e3c45f4d168ccc8dd6fcd",
-   "sha256": "071x09yh7zaqpm3yphs6gn3lj1yxxzqlh5lf2rzykhnl6241pmv5"
+   "commit": "be1afda54a182c726d7f0c584b2ac4854384ffda",
+   "sha256": "02wy4wsp2lk07kwb2pzi9bsb947walsndbjgllqpc35bhky50l0k"
   }
  },
  {
@@ -31793,185 +31966,170 @@
  },
  {
   "ename": "emacsql",
-  "commit": "2e40e3364a5dec38672753093c28ae97d85de189",
-  "sha256": "0chvx5y58zabp690fvxxizmvc8px62vqb88xq0s1qmi4k7w08bad",
+  "commit": "d3a5173a519b5b6d3dc37a8ff62d3c0e2dad8dff",
+  "sha256": "1jmci7m6my4w0k5xl1bhw2fa3f21546mf51lg13dmkjk7608bvy5",
   "fetcher": "github",
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20240623,
-    1340
+    20240819,
+    1559
    ],
-   "commit": "efddd69c5e69214dbbe921fbf90f938501414894",
-   "sha256": "1abwc7kzlmk6z68glnya6kxffrrqrhgpwrpzqpjc1l179gg1i1rg"
+   "commit": "e5f0928a047dba8e3a00b6333400422b301bac35",
+   "sha256": "1d7628rmb5wwvafrn3m3f8z3mb696wklwlcds71j8l5x782wh8hf"
   },
   "stable": {
    "version": [
-    3,
-    1,
+    4,
+    0,
     1
    ],
-   "commit": "c1a44076c0e44d5730b67b13c0e741f66f52fc85",
-   "sha256": "1xpmji2qgr9r38cdhws65x9s9jy7fk93q8g1j2fm7j8kcfjh9x3g"
+   "commit": "e5f0928a047dba8e3a00b6333400422b301bac35",
+   "sha256": "1d7628rmb5wwvafrn3m3f8z3mb696wklwlcds71j8l5x782wh8hf"
   }
  },
  {
   "ename": "emacsql-mysql",
-  "commit": "f7e6b437ceaaba30f84580656fcaee728332bece",
-  "sha256": "01zs7cprfjcjmw661k8c88nvp2lk7ynvhgbj9n24p8m042p4jj4v",
+  "commit": "9875de56d4c4f5e1d6f127a0b2e408e87a9dd932",
+  "sha256": "1bpi5iqfydcii7di990l5nskgxk0cqg6zg1yddadbdfdznsi37hm",
   "fetcher": "github",
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20240415,
-    1535
-   ],
-   "deps": [
-    "emacsql"
+    20240808,
+    2016
    ],
-   "commit": "5108c16c5e1d5bfdd41fcc0807241e28886ab763",
-   "sha256": "0sww0d4kbrsvf3123m0ddqxi59p4myajz1y2v25yx3ixrpy6xpmv"
+   "commit": "c786ea159facf5892e9c4e5b7bdda44da95cd62e",
+   "sha256": "0839mkwqb81g27bi6h92rpvl3dfy0dgc2yabrn9c4lby9c3pivp3"
   },
   "stable": {
    "version": [
-    3,
-    1,
+    4,
+    0,
     1
    ],
-   "deps": [
-    "emacsql"
-   ],
-   "commit": "c1a44076c0e44d5730b67b13c0e741f66f52fc85",
-   "sha256": "1xpmji2qgr9r38cdhws65x9s9jy7fk93q8g1j2fm7j8kcfjh9x3g"
+   "commit": "e5f0928a047dba8e3a00b6333400422b301bac35",
+   "sha256": "1d7628rmb5wwvafrn3m3f8z3mb696wklwlcds71j8l5x782wh8hf"
   }
  },
  {
   "ename": "emacsql-pg",
-  "commit": "f7e6b437ceaaba30f84580656fcaee728332bece",
-  "sha256": "0p3kq642lgjqfhfk1dfa15wfi0axb1zq9g7n75ci0p4fi761i020",
+  "commit": "9875de56d4c4f5e1d6f127a0b2e408e87a9dd932",
+  "sha256": "0pryfj9wi3kd6cbxnh8wwgyxhj17ihnic26a9a21rd769m2bsg5a",
   "fetcher": "github",
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20240415,
-    1535
-   ],
-   "deps": [
-    "emacsql",
-    "pg"
+    20240808,
+    2016
    ],
-   "commit": "5108c16c5e1d5bfdd41fcc0807241e28886ab763",
-   "sha256": "0sww0d4kbrsvf3123m0ddqxi59p4myajz1y2v25yx3ixrpy6xpmv"
+   "commit": "c786ea159facf5892e9c4e5b7bdda44da95cd62e",
+   "sha256": "0839mkwqb81g27bi6h92rpvl3dfy0dgc2yabrn9c4lby9c3pivp3"
   },
   "stable": {
    "version": [
-    3,
-    1,
+    4,
+    0,
     1
    ],
-   "deps": [
-    "emacsql",
-    "pg"
-   ],
-   "commit": "c1a44076c0e44d5730b67b13c0e741f66f52fc85",
-   "sha256": "1xpmji2qgr9r38cdhws65x9s9jy7fk93q8g1j2fm7j8kcfjh9x3g"
+   "commit": "e5f0928a047dba8e3a00b6333400422b301bac35",
+   "sha256": "1d7628rmb5wwvafrn3m3f8z3mb696wklwlcds71j8l5x782wh8hf"
   }
  },
  {
   "ename": "emacsql-psql",
-  "commit": "f7e6b437ceaaba30f84580656fcaee728332bece",
-  "sha256": "10fxnb0l5y0l39yry6y3gshnaml19m62ii72770sdcfqi2llm3hw",
+  "commit": "9875de56d4c4f5e1d6f127a0b2e408e87a9dd932",
+  "sha256": "1kgpmjc81y1851cwn3z2hfs4ia3hllh5b7h7iw5kzpb44kpicqpl",
   "fetcher": "github",
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20240415,
-    1535
-   ],
-   "deps": [
-    "emacsql"
+    20240808,
+    2016
    ],
-   "commit": "5108c16c5e1d5bfdd41fcc0807241e28886ab763",
-   "sha256": "0sww0d4kbrsvf3123m0ddqxi59p4myajz1y2v25yx3ixrpy6xpmv"
+   "commit": "c786ea159facf5892e9c4e5b7bdda44da95cd62e",
+   "sha256": "0839mkwqb81g27bi6h92rpvl3dfy0dgc2yabrn9c4lby9c3pivp3"
   },
   "stable": {
    "version": [
-    3,
-    1,
+    4,
+    0,
     1
    ],
-   "deps": [
-    "emacsql"
-   ],
-   "commit": "c1a44076c0e44d5730b67b13c0e741f66f52fc85",
-   "sha256": "1xpmji2qgr9r38cdhws65x9s9jy7fk93q8g1j2fm7j8kcfjh9x3g"
+   "commit": "e5f0928a047dba8e3a00b6333400422b301bac35",
+   "sha256": "1d7628rmb5wwvafrn3m3f8z3mb696wklwlcds71j8l5x782wh8hf"
   }
  },
  {
   "ename": "emacsql-sqlite",
-  "commit": "f5f22149f13c361f6657d41f4a22ede651eaaa25",
-  "sha256": "0323bvxrg7sgkb8fpi96b7ks4ypgxgxkryk0ccx0wsjp2v87kajb",
+  "commit": "9875de56d4c4f5e1d6f127a0b2e408e87a9dd932",
+  "sha256": "1dxc8iyshlg5k4hn3alpg4wwfs138f0i65bdjj9rlwl6qinxq0ab",
   "fetcher": "github",
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20240623,
-    1340
-   ],
-   "deps": [
-    "emacsql"
+    20240808,
+    2016
    ],
-   "commit": "efddd69c5e69214dbbe921fbf90f938501414894",
-   "sha256": "1abwc7kzlmk6z68glnya6kxffrrqrhgpwrpzqpjc1l179gg1i1rg"
+   "commit": "c786ea159facf5892e9c4e5b7bdda44da95cd62e",
+   "sha256": "0839mkwqb81g27bi6h92rpvl3dfy0dgc2yabrn9c4lby9c3pivp3"
   },
   "stable": {
    "version": [
-    3,
-    1,
+    4,
+    0,
     1
    ],
-   "deps": [
-    "emacsql"
-   ],
-   "commit": "c1a44076c0e44d5730b67b13c0e741f66f52fc85",
-   "sha256": "1xpmji2qgr9r38cdhws65x9s9jy7fk93q8g1j2fm7j8kcfjh9x3g"
+   "commit": "e5f0928a047dba8e3a00b6333400422b301bac35",
+   "sha256": "1d7628rmb5wwvafrn3m3f8z3mb696wklwlcds71j8l5x782wh8hf"
   }
  },
  {
   "ename": "emacsql-sqlite-builtin",
-  "commit": "62abfe3f85904858c9a1651ab98df763612f1b51",
-  "sha256": "10v2bf0av7li9q90csa6b478hjhfq83kr7laqvrcxxdx4kwi6cr3",
+  "commit": "9875de56d4c4f5e1d6f127a0b2e408e87a9dd932",
+  "sha256": "0yyabz7ai276lhqyc9w7jac8rky96635p34jy9bssh3nq2l99b9b",
   "fetcher": "github",
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20240415,
-    1535
+    20240808,
+    2016
    ],
-   "deps": [
-    "emacsql"
+   "commit": "c786ea159facf5892e9c4e5b7bdda44da95cd62e",
+   "sha256": "0839mkwqb81g27bi6h92rpvl3dfy0dgc2yabrn9c4lby9c3pivp3"
+  },
+  "stable": {
+   "version": [
+    4,
+    0,
+    1
    ],
-   "commit": "5108c16c5e1d5bfdd41fcc0807241e28886ab763",
-   "sha256": "0sww0d4kbrsvf3123m0ddqxi59p4myajz1y2v25yx3ixrpy6xpmv"
+   "commit": "e5f0928a047dba8e3a00b6333400422b301bac35",
+   "sha256": "1d7628rmb5wwvafrn3m3f8z3mb696wklwlcds71j8l5x782wh8hf"
   }
  },
  {
   "ename": "emacsql-sqlite-module",
-  "commit": "62abfe3f85904858c9a1651ab98df763612f1b51",
-  "sha256": "1nhwc1yk0w3sa9x454j8gyi77h2d31dzvfph56xvfaa7r5i4a0j0",
+  "commit": "9875de56d4c4f5e1d6f127a0b2e408e87a9dd932",
+  "sha256": "07flj471cxdbhx4z8qzqghgk0n4y72mnw947ighasg9042564vqs",
   "fetcher": "github",
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20240415,
-    1535
+    20240808,
+    2016
    ],
-   "deps": [
-    "emacsql",
-    "sqlite3"
+   "commit": "c786ea159facf5892e9c4e5b7bdda44da95cd62e",
+   "sha256": "0839mkwqb81g27bi6h92rpvl3dfy0dgc2yabrn9c4lby9c3pivp3"
+  },
+  "stable": {
+   "version": [
+    4,
+    0,
+    1
    ],
-   "commit": "5108c16c5e1d5bfdd41fcc0807241e28886ab763",
-   "sha256": "0sww0d4kbrsvf3123m0ddqxi59p4myajz1y2v25yx3ixrpy6xpmv"
+   "commit": "e5f0928a047dba8e3a00b6333400422b301bac35",
+   "sha256": "1d7628rmb5wwvafrn3m3f8z3mb696wklwlcds71j8l5x782wh8hf"
   }
  },
  {
@@ -32078,14 +32236,14 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20240607,
-    2213
+    20240724,
+    1801
    ],
    "deps": [
     "compat"
    ],
-   "commit": "9c166c4b96a0b1e85401bcc6fb95ce021e7b5013",
-   "sha256": "1l8jqvcn61a1lzclq77z82645f7qsq7i61f9rknwbdwxb9aaidij"
+   "commit": "19a13e344e04bbf861eaa74491b23da52b398672",
+   "sha256": "1w9xr6dq625mnpzzxlkkkln5mmf85msjzm4nqgxh910xslk1xbrr"
   },
   "stable": {
    "version": [
@@ -32107,16 +32265,16 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20240419,
-    452
+    20240717,
+    2103
    ],
    "deps": [
     "compat",
     "consult",
     "embark"
    ],
-   "commit": "195add1f1ccd1059472c9df7334c97c4d155425e",
-   "sha256": "1361jvwr3wjbpmq6dfkrhhhv9vrmqpkp1j18syp311g6h8hzi3hg"
+   "commit": "4ddbe6326bc596a05b574cf0109acdb5a79bc748",
+   "sha256": "0919drkk78ksqar8a9k2k9n84aq7fhmx5cpdbc3kqrwsyf3g8alm"
   },
   "stable": {
    "version": [
@@ -32728,28 +32886,28 @@
   "repo": "isamert/empv.el",
   "unstable": {
    "version": [
-    20240712,
-    2241
+    20240818,
+    1845
    ],
    "deps": [
     "compat",
     "s"
    ],
-   "commit": "89d378e2e94ef12ef473535ee3fa50ff6db5f53e",
-   "sha256": "1x756842bwyzp8qqlkcnisbsvpb1i8dc7ajq32ra4l3zfk8vqbh1"
+   "commit": "4bb96d112cab80a7c3a2cdf24e9457c313a9e3d2",
+   "sha256": "0j9qqmyszbaizzz6fwnkf0640wivjav1l3lqa0myi3spby3abnqn"
   },
   "stable": {
    "version": [
     4,
-    4,
+    5,
     0
    ],
    "deps": [
     "compat",
     "s"
    ],
-   "commit": "89d378e2e94ef12ef473535ee3fa50ff6db5f53e",
-   "sha256": "1x756842bwyzp8qqlkcnisbsvpb1i8dc7ajq32ra4l3zfk8vqbh1"
+   "commit": "ccfe44bbfa79a2a4d2cab06b807d494d4e85d45b",
+   "sha256": "1qwbxhdcl2vvdf0sjgl1iafh47rgbabzmjjwg6jq32p7q64pw6dr"
   }
  },
  {
@@ -32894,11 +33052,11 @@
   "repo": "zenspider/enhanced-ruby-mode",
   "unstable": {
    "version": [
-    20221011,
-    1957
+    20240724,
+    1809
    ],
-   "commit": "7e76d754e1632b4fc9a024fa393c3fc837bcc86b",
-   "sha256": "1gc2kgvnzq6m6hswcvsd4c00xywi2phdnr121r53kvsv46avrq9z"
+   "commit": "69484d6cf0cb2d8bb1f873319bd7c448cb7add33",
+   "sha256": "00fcy97sfyac0c38xcq18zm3qcw2wvqa6149h617c4hlq9rx1lh8"
   },
   "stable": {
    "version": [
@@ -33198,14 +33356,14 @@
  },
  {
   "ename": "epkg",
-  "commit": "1ae754064cd1f062bbdd6ecf9af03fa0c2798cf6",
-  "sha256": "0vvkjjaffvwvsvld3c6hwd18icmp2lc7f9yqvclifpadi98dhpww",
+  "commit": "6a9de9fbe3147c9816ac909cfe365e66e888f9b7",
+  "sha256": "1p9l23c9ym306n1nlap2hvx9fy75pkx36cw2l467v954rj2ja5qa",
   "fetcher": "github",
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20240712,
-    2216
+    20240818,
+    1954
    ],
    "deps": [
     "closql",
@@ -33213,20 +33371,23 @@
     "emacsql",
     "llama"
    ],
-   "commit": "e864055a1916a54127050fbb50f07614e2f6319b",
-   "sha256": "0d0y50dacjg6jwz1vn8hmacighn0q7g1h15pwh32gd9qakmp15z1"
+   "commit": "b0003f88afae8b9843e77149c1b1284f7ec4de33",
+   "sha256": "0mffnxs5wwjx6vm82i4217kr8dwkylhdf7cpq5zqvbygs4p7sfhg"
   },
   "stable": {
    "version": [
-    3,
-    3,
-    3
+    4,
+    0,
+    0
    ],
    "deps": [
-    "closql"
+    "closql",
+    "compat",
+    "emacsql",
+    "llama"
    ],
-   "commit": "3075b621a56f13a93337e2f04aea3565b625b8de",
-   "sha256": "0d09ddlhvgp8rpybqmzvzpzdp1hjaq97wp2br4g90lpx2vclkgn7"
+   "commit": "e14d2b4808631d37faac1ff1c7f962d60ec28825",
+   "sha256": "0w06bpwbwsl3diypywfzrwp6l0kr3h34xja34xssym2bmdl11z8p"
   }
  },
  {
@@ -33237,8 +33398,8 @@
   "repo": "emacscollective/epkg-marginalia",
   "unstable": {
    "version": [
-    20240712,
-    2216
+    20240808,
+    1951
    ],
    "deps": [
     "compat",
@@ -33246,14 +33407,14 @@
     "llama",
     "marginalia"
    ],
-   "commit": "11e551187b7fa37aa8989bee50939ed0adbacdeb",
-   "sha256": "1mplkpm7h33g0y3p98kcywyrw6k0xvyrwjpy1xkiswlwknmvx51i"
+   "commit": "1e291facfbcce0d515a7a90b0bfd82d5b6358e92",
+   "sha256": "1fyfsav3n4y635apda6601g3jnyyfjq58jsclp6xb0b0sbq1gws8"
   },
   "stable": {
    "version": [
     0,
-    1,
-    2
+    2,
+    0
    ],
    "deps": [
     "compat",
@@ -33261,8 +33422,8 @@
     "llama",
     "marginalia"
    ],
-   "commit": "f5eda857a99d02aad9e89bd80c327930e815fc8a",
-   "sha256": "04z5xgcrl2q37fgr9bb1fwnspnn7zq5svmfkfslfmzbb3klvdkcw"
+   "commit": "1e291facfbcce0d515a7a90b0bfd82d5b6358e92",
+   "sha256": "1fyfsav3n4y635apda6601g3jnyyfjq58jsclp6xb0b0sbq1gws8"
   }
  },
  {
@@ -33362,20 +33523,20 @@
  },
  {
   "ename": "equake",
-  "commit": "2a4a0ec11a9c720d7ed90addcb31d0a9d5594f5b",
-  "sha256": "17r10d3acmhixbi24k19rx720qi8ss4v53n107arqmr04rkd1v2y",
-  "fetcher": "gitlab",
+  "commit": "7408152ad61656aee13c94678c76eb0a07baae37",
+  "sha256": "1kxybrzlhcpnjh7ikg2qdi71wj2m7j7gwka3ajk9s9039m9r5a2r",
+  "fetcher": "github",
   "repo": "emacsomancer/equake",
   "unstable": {
    "version": [
-    20220627,
-    2248
+    20240801,
+    1619
    ],
    "deps": [
     "dash"
    ],
-   "commit": "7aa2e1715e6ea286b08bb446d2d9915afa0fdf03",
-   "sha256": "11wag6sgfr62yj4zjr9n71kxd3kfa105l0rpbag47qmac2wsg7h5"
+   "commit": "2506c058fc8cc51539e80d093c9bcdac87720216",
+   "sha256": "0p8b016kqnxhvpb74p54s156qqvrvw20j67if5484y4lkdzispjs"
   }
  },
  {
@@ -33810,15 +33971,15 @@
   "repo": "ergoemacs/ergoemacs-mode",
   "unstable": {
    "version": [
-    20240129,
-    1407
+    20240809,
+    2246
    ],
    "deps": [
     "cl-lib",
     "nadvice"
    ],
-   "commit": "095129648e9846fbda1f585806de39c12e82f37e",
-   "sha256": "0bwvfgrn44hwswnmkhb3qsvgmaphh4c9vxwdy1rrj9x11n0c54z1"
+   "commit": "3c9081fe83f70cf791abc98d6b9184f8ea7fb714",
+   "sha256": "19r0gin181cmaip2jjm0j5kj6b8sba4lgqb37pyg0zvq5z7mjjf5"
   },
   "stable": {
    "version": [
@@ -33870,12 +34031,11 @@
   "stable": {
    "version": [
     2,
-    6,
-    4,
-    3
+    7,
+    0
    ],
-   "commit": "714c7d2c76c5ffda3180e95c28669259f0dc5b5c",
-   "sha256": "1vyah8rxizx8gi5j17k1llii7i7nlqf2yw8nsqj4ky7q3dvy3zyy"
+   "commit": "df1a26d96683ebb06aa8476e4af6bbeddf23efbe",
+   "sha256": "1vi2h8lwfixpphh0kz5jiam43ld8ddzz71jspwfvmyhmyrriabb8"
   }
  },
  {
@@ -34950,11 +35110,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20240516,
-    811
+    20240803,
+    1733
    ],
-   "commit": "f307097eac4d182986ed200924f92f14210a7c46",
-   "sha256": "08cnnmzj0da0vwv8m4cszhk0yy347pmqjmld7cvzn9xvqpghkmxv"
+   "commit": "950bf61054bd96d2203ac0457792c0af8dfba721",
+   "sha256": "19b88yd09rxrljfbai8q5hqcdpnsx8pjxkprzprk1smaqc4ppifg"
   },
   "stable": {
    "version": [
@@ -35566,11 +35726,11 @@
   "repo": "mekeor/evenok",
   "unstable": {
    "version": [
-    20240627,
-    2213
+    20240718,
+    723
    ],
-   "commit": "0f3291547de570ce8f03326443bf65452e848fd7",
-   "sha256": "1gf611r3vaq03gf696c2ig7idvxz0k52nji9w08rcmg1qwbl09va"
+   "commit": "2963a451b12c3287879e3872dcc85c9ac476ac3d",
+   "sha256": "0sqgyks726lsy3lqasvkkm10pvm57s8ksj4d6qrvcnn43h7g54yq"
   },
   "stable": {
    "version": [
@@ -35613,15 +35773,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20240712,
-    2240
+    20240810,
+    1655
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "fc993435bbb3c486bdf0666298e2204ec170880b",
-   "sha256": "09a7kl45sj1wxlz8abir2c4d8whmf4kcbv2baldqj80jbljfvpyd"
+   "commit": "5db0bdc7dcd9300b983526d37cbe480f35e36211",
+   "sha256": "1vq7ks1j7h3h2x51mf64pph0ix5jnl6qfpvp3lvvy6wsrcvnmf07"
   },
   "stable": {
    "version": [
@@ -35814,15 +35974,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20240711,
-    1239
+    20240817,
+    2119
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "28d64031ff58871828a0dec25ef437beb9371337",
-   "sha256": "0zm7mgcapkc6nhn531qxnv8wsr5zvhhpd966yfi5f6nwhj7yv10l"
+   "commit": "772571fc6762b6cd1d35cc869e266de9a5c6022b",
+   "sha256": "196j1jnshb5skbngqisb43im0cl6s2fgpbxgwasyrxhingpzaj8i"
   },
   "stable": {
    "version": [
@@ -36513,6 +36673,35 @@
    "sha256": "08ycwss58zh2zikk79jfj074q78yjcd7vbjgv5ssqvws09x5rgfq"
   }
  },
+ {
+  "ename": "evil-neo",
+  "commit": "15650a2fbc95c50bb09bb38a3f6d875a3f91d56f",
+  "sha256": "1p1kjyvwhwsmbd28i77fvs6xk98a1zlnq26fnv041vqs62dj7n5i",
+  "fetcher": "sourcehut",
+  "repo": "p-conrad/evil-neo",
+  "unstable": {
+   "version": [
+    20240721,
+    1241
+   ],
+   "deps": [
+    "evil"
+   ],
+   "commit": "18f115a0ddc12a0930f0eb2f9f119b190c71017e",
+   "sha256": "0lkdl2g8h8sada4g3rzh8kcl14y5kidqy3fynmpjk17s3rv97747"
+  },
+  "stable": {
+   "version": [
+    1,
+    0
+   ],
+   "deps": [
+    "evil"
+   ],
+   "commit": "18f115a0ddc12a0930f0eb2f9f119b190c71017e",
+   "sha256": "0lkdl2g8h8sada4g3rzh8kcl14y5kidqy3fynmpjk17s3rv97747"
+  }
+ },
  {
   "ename": "evil-nerd-commenter",
   "commit": "a3e1ff69e7cc95a5b5d628524ad836833f4ee736",
@@ -38117,11 +38306,11 @@
   "url": "https://repo.or.cz/external-dict.el.git",
   "unstable": {
    "version": [
-    20231129,
-    1043
+    20240817,
+    149
    ],
-   "commit": "17807ac7e671b44da495e7e3fac5b8cb72a25feb",
-   "sha256": "1vb6xpwpvr0ly36rzbk7hvxxmr33yb0sif0x0sc5ld4zigr23xl6"
+   "commit": "0399b1c086417030f914bd26fff636dfdd55833a",
+   "sha256": "032ydp8vcl576hamq16wwmk6fl2j13yp6bimsscxjjz0lwiwsr39"
   }
  },
  {
@@ -39170,11 +39359,11 @@
   "repo": "technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20240502,
-    1555
+    20240721,
+    1732
    ],
-   "commit": "b07a726f4d8b6e7f69fdf7f2105abfa5707680dc",
-   "sha256": "129s957d4g288x75x1ixb4i8g6nbf2y032jj4minzhn51627cy88"
+   "commit": "f4bd34e1c3b14313c20af94dd34430b40c0ef35f",
+   "sha256": "1wfk3blx89afdllr47xgqz2ikfl8ya3lblrfwdydwcnbhv2jvq7w"
   },
   "stable": {
    "version": [
@@ -39710,8 +39899,8 @@
   "repo": "LaurenceWarne/finito.el",
   "unstable": {
    "version": [
-    20240219,
-    2059
+    20240818,
+    1003
    ],
    "deps": [
     "async",
@@ -39722,8 +39911,8 @@
     "s",
     "transient"
    ],
-   "commit": "b4f1c776e3a6cda2f51dd71e55f72de6fd3c1dcf",
-   "sha256": "1qrr86xdf9dh7nwlsri5s2i27ynrwj2b3pqcyab3g49qdd2gwnx6"
+   "commit": "9ad22dbf34574c5d6070724eba0d22350b347e6b",
+   "sha256": "1vigknjchsz60pg9qgx95h3xkng5yhrn118rdldsyv03725ld7h8"
   },
   "stable": {
    "version": [
@@ -39882,11 +40071,11 @@
   "repo": "Anoncheg1/firstly-search",
   "unstable": {
    "version": [
-    20240408,
-    556
+    20240804,
+    955
    ],
-   "commit": "2045d990509074a8151c8a27db50e477d254aa31",
-   "sha256": "1xaddr6zgnif4gng8sdqfsxckh2k35yblpn3mirz6zw7iyd46zs3"
+   "commit": "d2f58ef2411f664617e8164a1c8d036541f57cef",
+   "sha256": "035sh3nbdjdg7mg69mrykgz4gfy3rf5i70d2yraznazbzyab7nx9"
   },
   "stable": {
    "version": [
@@ -40306,15 +40495,15 @@
   "repo": "plandes/flex-compile",
   "unstable": {
    "version": [
-    20231219,
-    2113
+    20240729,
+    1757
    ],
    "deps": [
     "buffer-manage",
     "dash"
    ],
-   "commit": "817dd32411748682c13f752786b901041a470504",
-   "sha256": "0c2ysf7asb840xdf5x255r18c2v3j93bgjxsf5wsbgvykx21za00"
+   "commit": "335f6f2e9abb5b5bc1ccabf1136688a3a4e851b6",
+   "sha256": "077q93apmaibia9wr61zi3vzw43sj9y8vbicpnyq4s4cqj72hplv"
   },
   "stable": {
    "version": [
@@ -40668,11 +40857,11 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20240703,
-    1352
+    20240726,
+    456
    ],
-   "commit": "eb29cd8b4adb211226e2b87eac49b8d5fb169c55",
-   "sha256": "1rnn63vwy8fx3g578zlqipffr0w0zl43mmzz0bgdafr4mal4ac5x"
+   "commit": "7a6398ea3538a898eba0276f0f89b2f878325a89",
+   "sha256": "12y29m1gp0gdq8lfc2cd80869xsyasgsp4n2ck8rn4h164bnnn4q"
   },
   "stable": {
    "version": [
@@ -40944,14 +41133,14 @@
   "repo": "zpp0/flycheck-checkpatch",
   "unstable": {
    "version": [
-    20170217,
-    1025
+    20240810,
+    1951
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "6461fc7b0d493eb9863814055f8bce5fa35739de",
-   "sha256": "1651xmw01n5h7x81y3cvsamdmb67jcf385ax52dkp8miyq1a090r"
+   "commit": "61710dff2828ff119968161e7118fce2a4a0b67f",
+   "sha256": "0zbsal98k8d0vxrabq40jpfpmg2m67yldnc1l91wm0jwqym0w14d"
   },
   "stable": {
    "version": [
@@ -42903,14 +43092,14 @@
   "repo": "msherry/flycheck-pycheckers",
   "unstable": {
    "version": [
-    20220923,
-    2250
+    20240817,
+    2
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "897fba15787df94c1ce6a48551f1b149940ffc25",
-   "sha256": "1sdiixvc3rx4ig7p0gag58imc6gjsqr75zvkygnag2y0mfl3vzic"
+   "commit": "1bd9b7a7d4009a81ebd34515a72a3a94c313ad76",
+   "sha256": "1m33yrx2nbwawh38fsibv97fb8gnr461bbrh5yqcnjyw635n7199"
   },
   "stable": {
    "version": [
@@ -43823,11 +44012,11 @@
   "repo": "orzechowskid/flymake-eslint",
   "unstable": {
    "version": [
-    20240322,
-    2315
+    20240819,
+    1943
    ],
-   "commit": "6ab909b85a8e97815db9831cdd5f283a7830177f",
-   "sha256": "19jyim5rrmv8bdskaw8gxb6fch3jj3irqhddi2aaxvgdxn321yxm"
+   "commit": "8d6e7e23a1407eb0c6a68213622de7ac24338c5f",
+   "sha256": "097qd7740vrfbjrpbrp9sf443qybcnb1sb6ixmalqn7wajcgc50q"
   },
   "stable": {
    "version": [
@@ -44710,14 +44899,14 @@
   "repo": "erickgnavar/flymake-ruff",
   "unstable": {
    "version": [
-    20240709,
-    1338
+    20240721,
+    2006
    ],
    "deps": [
     "project"
    ],
-   "commit": "3b69008d6cc3084338392bc03373d00844ad4261",
-   "sha256": "0yy16n5lqyv5bd2q3jlnmcg9hjx79985kf9ap283shx5ssb217zq"
+   "commit": "6405c8a8eb48f371581a05c34ac1110a3d585dd7",
+   "sha256": "0lqjqp8v6ykvpm137cj2fmdw9y3vf2h0rxv5hhls88r72qh0wsdc"
   }
  },
  {
@@ -45637,14 +45826,14 @@
  },
  {
   "ename": "forge",
-  "commit": "1ae754064cd1f062bbdd6ecf9af03fa0c2798cf6",
-  "sha256": "0pzlh2b77qfg4fgpxm8zxvrnfwl7q38srxsvf39r4hgip30sk3lp",
+  "commit": "09f3189b08b8d8fcf2aebc17c048e4ccf7f55583",
+  "sha256": "0f97q2l3q127s3xh8p8ja51ghdf7ysralcmziw3izs9rql3k2zzb",
   "fetcher": "github",
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20240712,
-    1313
+    20240818,
+    1702
    ],
    "deps": [
     "closql",
@@ -45659,28 +45848,30 @@
     "transient",
     "yaml"
    ],
-   "commit": "03d012ae24eafa89a1a5ba7d9ed4069b05d54e21",
-   "sha256": "09pclclvw92i216m45m5hzw55vi3zszps1jkykyqc2vpl0zna0i8"
+   "commit": "a56eb3cbb27c61387d35cbff6b036a2c1bc1559d",
+   "sha256": "0in7qznyxl2b2y1dpfadbbpq3zy6bfhnz66cffiizwzgla7zgy17"
   },
   "stable": {
    "version": [
     0,
-    3,
-    2
+    4,
+    1
    ],
    "deps": [
     "closql",
+    "compat",
     "dash",
-    "emacsql-sqlite",
+    "emacsql",
     "ghub",
     "let-alist",
     "magit",
     "markdown-mode",
+    "seq",
     "transient",
     "yaml"
    ],
-   "commit": "ecedeaf641f3c06ac72db57837d15bdb02ac198b",
-   "sha256": "0p1jlq169hpalhzmjm3h4q3x5xr9kdmz0qig8jwfvisyqay5vbih"
+   "commit": "22a7aa5f0fe8cad99770fdcdb163de919a74ba76",
+   "sha256": "1kn3n1a6gdsd0l2v831sh43cly4p8s1snn494gdd23cw4jkk3qsv"
   }
  },
  {
@@ -45878,14 +46069,14 @@
   "repo": "rnkn/fountain-mode",
   "unstable": {
    "version": [
-    20240710,
-    937
+    20240716,
+    311
    ],
    "deps": [
     "seq"
    ],
-   "commit": "70967d12f59cef29b7d301c2ed51c32b4a11c7f1",
-   "sha256": "1216wfps6zm0rq2ghq8m7m3nrjqk2j4ky6k1fsqkj5d5lj25x2gx"
+   "commit": "f3e821797beecc73cc16e81bfcbbe126581359ec",
+   "sha256": "1jsa85gk92yvnaxf2ra31df7w5l0qzy5rcrzfch44zq4pj9iv7s5"
   },
   "stable": {
    "version": [
@@ -46031,15 +46222,15 @@
   "repo": "davidshepherd7/frames-only-mode",
   "unstable": {
    "version": [
-    20240213,
-    2142
+    20240716,
+    706
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "53b17d712e363991f070d790493cd3cbf1d8a9be",
-   "sha256": "091ppnizhfvrc9clrq9bd7fcbd7hgg39b8ym3ibbhh890b7a4p56"
+   "commit": "057462df122e588dceef472023343dee3315ceea",
+   "sha256": "00cirlblx28q5b6691l93v9ay8ry1gl4v2sxzn1r61d9ni8ig7c5"
   },
   "stable": {
    "version": [
@@ -46062,26 +46253,26 @@
   "repo": "tarsius/frameshot",
   "unstable": {
    "version": [
-    20240712,
-    2217
+    20240805,
+    1314
    ],
    "deps": [
     "compat"
    ],
-   "commit": "23d550389ca978945300f5a1076d5c4f530d8d0e",
-   "sha256": "0563z8ahn4jlmfwrz391h340d69hmn4szkk41cy1v9nig0f7vp8k"
+   "commit": "050ef28e4007a608f12bbd476ccc52d19854f13d",
+   "sha256": "07wl86qamd3hrgybq29gmm1x0xc25qm3b95bj92ywh61wm173n1d"
   },
   "stable": {
    "version": [
+    1,
     0,
-    2,
-    8
+    0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c60ef067f582f7dc7ebdfb8e1b544068f56e2bf1",
-   "sha256": "0pbxzn16hjvmf81hscq3d3jj07d1j4x7amg67j741fwddvzkm8wc"
+   "commit": "050ef28e4007a608f12bbd476ccc52d19854f13d",
+   "sha256": "07wl86qamd3hrgybq29gmm1x0xc25qm3b95bj92ywh61wm173n1d"
   }
  },
  {
@@ -46868,26 +47059,26 @@
   "repo": "tarsius/fwb-cmds",
   "unstable": {
    "version": [
-    20240712,
-    2218
+    20240805,
+    1318
    ],
    "deps": [
     "compat"
    ],
-   "commit": "257659fc0bf0112d40f921717c57e558b25f91ea",
-   "sha256": "02b5kgnmadgnq8cpmrh1srxpzw30gxn52azy58g9p16jy0i0lnnf"
+   "commit": "973a0033c406ce644ce0fb87de70c2f4046ab1b7",
+   "sha256": "0dwrmm4hir83xbnhxqjyalb17zk40y62m32i90q7svp32ydw3abg"
   },
   "stable": {
    "version": [
     2,
     0,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a2569c7c986dcde2c859e390a0da5aeacf69db77",
-   "sha256": "0dql8nh79sh10fhxc2h3sypx6qvrg30j2x3ib3mw32qwgx33v8m2"
+   "commit": "973a0033c406ce644ce0fb87de70c2f4046ab1b7",
+   "sha256": "0dwrmm4hir83xbnhxqjyalb17zk40y62m32i90q7svp32ydw3abg"
   }
  },
  {
@@ -46993,25 +47184,25 @@
  },
  {
   "ename": "gams-mode",
-  "commit": "8b6568f0b8a52659864b90c455fd16c7ccfa7b05",
-  "sha256": "18nv0s9njlsrphpgi05srgvadcqv3071sqqn0jm715f0cd6b1ral",
+  "commit": "07c7057b75a61012e880ea3d4f08ee2b5e8fc06c",
+  "sha256": "0vqs24sf0l314q4g1fzaw99ghs9ig997kcyihnfj5mrmzqwj4n5q",
   "fetcher": "github",
   "repo": "ShiroTakeda/gams-mode",
   "unstable": {
    "version": [
-    20240502,
-    1456
+    20240709,
+    410
    ],
-   "commit": "cf0fce18ed51aa6b66e672e3f5655faf4631d9cd",
+   "commit": "6fb90d9c83747ac020743cd7a8c2efda0c5936eb",
    "sha256": "09ldm491m1zf47x6gwdylilc5slcwzsbl498axlpzy723ysf916y"
   },
   "stable": {
    "version": [
     6,
-    12
+    16
    ],
-   "commit": "ac2d1ef9695e395b4410ef342bbfb75d7852c798",
-   "sha256": "0wmmbz7scd0r1bahlvh9av3lwykni32sgyhcqyzd1w867hc77sv5"
+   "commit": "6fb90d9c83747ac020743cd7a8c2efda0c5936eb",
+   "sha256": "09ldm491m1zf47x6gwdylilc5slcwzsbl498axlpzy723ysf916y"
   }
  },
  {
@@ -47106,11 +47297,11 @@
   "repo": "shepherd/gdb-x",
   "unstable": {
    "version": [
-    20240617,
-    1857
+    20240814,
+    2137
    ],
-   "commit": "367dbb31e1591ffb3f4b7630f2c8ddcc0692e133",
-   "sha256": "0x1i1lrs5szrmabakhm07d6hiywn072b0bid0ir2jva4msqkcajp"
+   "commit": "55dd7a427a83a9abd5719cd2920ab7d2c94ba558",
+   "sha256": "1fncmi0ciz0fwf97li554kfvbpkqv5vwy0aafin9vcc63aawwi2y"
   }
  },
  {
@@ -47222,14 +47413,14 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20240706,
-    1537
+    20240726,
+    1217
    ],
    "deps": [
     "project"
    ],
-   "commit": "a81969a5271f155d2d1e389ccbe47e1c7ec36ae7",
-   "sha256": "17srwjw84lxpcfdl0jg7pxh6vdh3am6fs5dk0l4hy3z1axzd3i12"
+   "commit": "3b02581c8422d416d1d4dc3168db5cf7b0ef16fc",
+   "sha256": "0afsymy0751ngly1kwyw7i9i66ddm1sxdv3vags966n7i03lcj4r"
   },
   "stable": {
    "version": [
@@ -47394,28 +47585,28 @@
   "repo": "emacs-geiser/guile",
   "unstable": {
    "version": [
-    20240712,
-    1202
+    20240811,
+    1520
    ],
    "deps": [
     "geiser",
     "transient"
    ],
-   "commit": "ebdd1923b0780778706ea6b16aa2b0ce3e7dc33d",
-   "sha256": "1fhv3r93vq497rkbwrfn6nwq525vviqlfbry6x2fimcm02sizsa1"
+   "commit": "5a856c2982030ff77e2d151ead4fcd991512f362",
+   "sha256": "0dm1fw3c5m0im8zg2q4zr37xkhw45k366gwmmfjl73bmf8qr8ysy"
   },
   "stable": {
    "version": [
     0,
     28,
-    1
+    2
    ],
    "deps": [
     "geiser",
     "transient"
    ],
-   "commit": "f57bfd5039ce158de95d2ef2933e64fb16def4f6",
-   "sha256": "0gp8xbfm7y2gabjyys8jylfy1pkkglqas32xxrbqxfh1hv0cfh2f"
+   "commit": "5a856c2982030ff77e2d151ead4fcd991512f362",
+   "sha256": "0dm1fw3c5m0im8zg2q4zr37xkhw45k366gwmmfjl73bmf8qr8ysy"
   }
  },
  {
@@ -48033,27 +48224,27 @@
  },
  {
   "ename": "ghub",
-  "commit": "1ae754064cd1f062bbdd6ecf9af03fa0c2798cf6",
-  "sha256": "15kjyi8ialpr1zjqvw68w9pa5sigcwy2szq21yvcy295z7ylzy4i",
+  "commit": "6a9de9fbe3147c9816ac909cfe365e66e888f9b7",
+  "sha256": "0ny8yly8ighk07kiy701rlppkw2jipymwxrf3kkr3zvm9nz5wi4s",
   "fetcher": "github",
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20240618,
-    1527
+    20240818,
+    1702
    ],
    "deps": [
     "compat",
     "let-alist",
     "treepy"
    ],
-   "commit": "e44aceeb12831f8b7afac4e089525b5a2dd5a5e8",
-   "sha256": "18k7w0fw56ris6wkf48dp5x4isq11zxzy712grdgax6gp0ls8m84"
+   "commit": "3ad921bf1f5e91446f2a33004dfd51fa1b64ed59",
+   "sha256": "18f6p9ls4zhykbpsxi2di8d010ca4jyl3zgj4z9y7n56h7hc1i75"
   },
   "stable": {
    "version": [
-    3,
-    6,
+    4,
+    0,
     0
    ],
    "deps": [
@@ -48061,8 +48252,8 @@
     "let-alist",
     "treepy"
    ],
-   "commit": "0fd648f0529f34b5da441d54c9dbff7810477d12",
-   "sha256": "11nrh2lr5179r0brd9vl7r0i0dpjxdr5frplxq6j2ca7l2vzwqyr"
+   "commit": "c20bc86c70eb2f43df8674097db7847e172ef2c2",
+   "sha256": "1dnl4idvc96jv73gdsrp377m1782i5n0cq0y4s0mp4i1vqd5drj2"
   }
  },
  {
@@ -48398,15 +48589,15 @@
   "repo": "liuyinz/git-cliff.el",
   "unstable": {
    "version": [
-    20240517,
-    1042
+    20240730,
+    1912
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "90db86c1a600fc319e7c8172839bfe18c3e4221b",
-   "sha256": "0i0gdcs9lh7jm5sjwss0gadl7k645rns67va5d9xahzvfz1qkzb9"
+   "commit": "514396c9306338f7df49140e3c9d2177ad7f3567",
+   "sha256": "0n31v69vg0qn853pbgkxh1i6cvkas0pwivdxz4f8spg14avp7q6s"
   },
   "stable": {
    "version": [
@@ -48457,36 +48648,38 @@
  },
  {
   "ename": "git-commit",
-  "commit": "325cca8031b99c6abe2ee9858a6b547d1af0cdde",
-  "sha256": "0cdrrmkjxl6dr967i0q9q4f9gw46gic6igw56276ahjk4n1ksqc7",
+  "commit": "3126dac37def07fcaa667a325ee79349fb80d285",
+  "sha256": "0gikqipqd4sp6y60i09bbspxd9q9bh00wn73fgrixkir4p1cgn3c",
   "fetcher": "github",
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20240623,
-    1335
+    20240808,
+    1852
    ],
    "deps": [
     "compat",
+    "seq",
     "transient",
     "with-editor"
    ],
-   "commit": "196abe727054a440bf6262c5c254ad4565cbaa66",
-   "sha256": "09hrg76rhjzz1y5svzbcbw2qpq6hxcq0rc4iasb0bqmvljcra0aq"
+   "commit": "020aca7c9c4154dbc4a72acbd56165ecccea1bf1",
+   "sha256": "0xfwli031hk2c0f6gj6f5f7bd9awyq70dl2a1z8k2a1j9msg1s6k"
   },
   "stable": {
    "version": [
-    3,
-    3,
+    4,
+    0,
     0
    ],
    "deps": [
-    "dash",
+    "compat",
+    "seq",
     "transient",
     "with-editor"
    ],
-   "commit": "f44f6c14500476d918e9c01de8449edb20af4113",
-   "sha256": "0cxyvp2aav27znc7mf6c83q5pddpdniaqkrxn1r8dbgr540qmnpn"
+   "commit": "020aca7c9c4154dbc4a72acbd56165ecccea1bf1",
+   "sha256": "0xfwli031hk2c0f6gj6f5f7bd9awyq70dl2a1z8k2a1j9msg1s6k"
   }
  },
  {
@@ -48533,11 +48726,11 @@
   "repo": "danilshvalov/git-commit-ts-mode",
   "unstable": {
    "version": [
-    20240527,
-    708
+    20240722,
+    1815
    ],
-   "commit": "04219fdac2a5c1816cd08141513770adc0c2a48b",
-   "sha256": "0chhls16pz215hxsh2c9c95msz4jmj941fvpiqp57alsv7fva9ci"
+   "commit": "ba722ba44964e87b2acf48cb7b6154ad4c99bc26",
+   "sha256": "1123h95cks0sk3dkmx0srazxslizdpk2wnmgz4hsgy78yn27i85b"
   }
  },
  {
@@ -48805,11 +48998,11 @@
   "repo": "sshaw/git-link",
   "unstable": {
    "version": [
-    20240630,
-    626
+    20240809,
+    300
    ],
-   "commit": "f66d1f3cdc2c99a2a5c193a6e2521118807f59e8",
-   "sha256": "1z7m7xl72x7as3d9l3zspac53kyij7hixpz1y2aq5gqpa7wzh87z"
+   "commit": "a0a2fff2d2fba516bc4c08cae10e067c3eb10529",
+   "sha256": "130d92jkxq22mz5b9s378nrx93a98nbmb84cjny5vmsl3c2rfzzm"
   },
   "stable": {
    "version": [
@@ -48858,26 +49051,26 @@
   "repo": "magit/git-modes",
   "unstable": {
    "version": [
-    20240618,
-    1609
+    20240805,
+    1320
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7901415b39bef1b789d161ca2c10dfb910d13780",
-   "sha256": "0p7985708fc3nln1qazpdqb0qw0sq12hz5rdkqwvijc5iimdr73i"
+   "commit": "f99010bbeb8b6d8a0819fac0195a2ef0159d08f0",
+   "sha256": "0nvkpy3bv9816hvgm91fv9l8lla4xras4i05579bs7bc8fck1mr3"
   },
   "stable": {
    "version": [
     1,
     4,
-    3
+    4
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7901415b39bef1b789d161ca2c10dfb910d13780",
-   "sha256": "0p7985708fc3nln1qazpdqb0qw0sq12hz5rdkqwvijc5iimdr73i"
+   "commit": "f99010bbeb8b6d8a0819fac0195a2ef0159d08f0",
+   "sha256": "0nvkpy3bv9816hvgm91fv9l8lla4xras4i05579bs7bc8fck1mr3"
   }
  },
  {
@@ -49121,20 +49314,20 @@
   "repo": "Justintime50/github-dark-vscode-emacs-theme",
   "unstable": {
    "version": [
-    20231011,
-    2034
+    20240716,
+    523
    ],
-   "commit": "9906e1412d692ea0c115998c1809bcc135e263f6",
-   "sha256": "087vycm8wjzwv271c2wqymplcwyrin5pj9pwcr1y44di658rckj4"
+   "commit": "00cac57857732999681e14d0c04fd8b8dbf3ef2d",
+   "sha256": "1lj75w4lzjk7c05mc2srjl5ciplwn6z5rd8rjj6q8ahsm5pkkd5k"
   },
   "stable": {
    "version": [
     0,
-    3,
-    1
+    4,
+    0
    ],
-   "commit": "2123bcd08fe42094b07180632be2cd2af606ee21",
-   "sha256": "1n41px99cs6q53lfs2dn9h7ml6hc4yz7mbjlg30hp4l8a3j74lz3"
+   "commit": "00cac57857732999681e14d0c04fd8b8dbf3ef2d",
+   "sha256": "1lj75w4lzjk7c05mc2srjl5ciplwn6z5rd8rjj6q8ahsm5pkkd5k"
   }
  },
  {
@@ -49235,21 +49428,6 @@
    "sha256": "0a5ibyg7hncwiavngzvivhf5sbhp3czsicyfy1rpfijmbjm4whyl"
   }
  },
- {
-  "ename": "github-modern-theme",
-  "commit": "0ee692a25ee31066d22cd1cbe3405ec6c323e72e",
-  "sha256": "1i4589cwf5m7bf1x39mljsi0qjiwva8zpx14i03xbpnmc6h8x3nk",
-  "fetcher": "github",
-  "repo": "vexx9/GitHub-Modern-Theme-for-Emacs",
-  "unstable": {
-   "version": [
-    20171109,
-    1251
-   ],
-   "commit": "a7e7b8e5e9c122138e79e837caf9b7299e748d44",
-   "sha256": "0agfy3wiznb2ksfa00g7066mb0vps4g74mj6nl9wkvx847dzg34h"
-  }
- },
  {
   "ename": "github-notifier",
   "commit": "c09f4e7e8a84a241881d214e8359f8a50ab14ddf",
@@ -49365,21 +49543,6 @@
    "sha256": "03lx8ndhikl2frdblbi3fsaz6xzfay6w2ngl1z0ib85wca55lzqp"
   }
  },
- {
-  "ename": "github-theme",
-  "commit": "41c3ba590a2bb7c864b7f86abf0bf8e82b157f1d",
-  "sha256": "0r22rhhv3qjvd9la0p13hpdk9ar9cblib4m8s8hax0lxqwr0h0gx",
-  "fetcher": "github",
-  "repo": "vexx9/GitHub-Theme-for-Emacs",
-  "unstable": {
-   "version": [
-    20170630,
-    2201
-   ],
-   "commit": "29f00a51d949a248a5f6355a97131e216747c797",
-   "sha256": "16ldfz1k0hxc1b785gzrf70hg0q88ijjxp39hb62iax1k1aw9vlw"
-  }
- },
  {
   "ename": "gitignore-snippets",
   "commit": "b1d03ee45e45fc6ec30936a5f4bd8b756728da31",
@@ -49722,6 +49885,21 @@
    "sha256": "059m30vvp71y630pcam6qfv5bxc35ygj26wcg28p56pccxxyj3q9"
   }
  },
+ {
+  "ename": "gleam-ts-mode",
+  "commit": "51b0a905d5748d4d4f2e807435e56c6c2a312edb",
+  "sha256": "0wbrryjmxczcgd0lp86iwnykmnxij2mxvyz5d9izy7g33092bscb",
+  "fetcher": "github",
+  "repo": "gleam-lang/gleam-mode",
+  "unstable": {
+   "version": [
+    20240819,
+    1355
+   ],
+   "commit": "8d2f1cf6d4b7850bb8fa66cf26b7365f0ad1e925",
+   "sha256": "0cra6mivfgzhizb1nv448jkr6js39blb74hfyckg3l2yf0fdhjxj"
+  }
+ },
  {
   "ename": "global-tags",
   "commit": "2bf3f3de312becb948000a21b280c990a03c8aa0",
@@ -49973,28 +50151,30 @@
   "url": "https://git.thanosapollo.org/gnosis",
   "unstable": {
    "version": [
-    20240712,
-    1936
+    20240818,
+    2127
    ],
    "deps": [
     "compat",
-    "emacsql"
+    "emacsql",
+    "transient"
    ],
-   "commit": "9f678e624d7e89478d0090826f813d05bb811e27",
-   "sha256": "0xlv6vp51gkd2i2xnhajkzhraz0nb8ykynbm8g9kjn8nq5y8dqmp"
+   "commit": "4fe415d70277046f6b81a00e8e012634e4f0ac05",
+   "sha256": "0c8gal7lfibaryb5w85zcmzpmvifdjp959v5bcjxjl37cdws0cnd"
   },
   "stable": {
    "version": [
     0,
-    3,
-    0
+    4,
+    1
    ],
    "deps": [
     "compat",
-    "emacsql"
+    "emacsql",
+    "transient"
    ],
-   "commit": "688dc187a1684fabb209d4d08a2d2baa5ae0e99d",
-   "sha256": "19mzyg4hg6mplv3s2kb8xiaw06zkbj7a3gvfvy51cwvb8k979ap6"
+   "commit": "4fe415d70277046f6b81a00e8e012634e4f0ac05",
+   "sha256": "0c8gal7lfibaryb5w85zcmzpmvifdjp959v5bcjxjl37cdws0cnd"
   }
  },
  {
@@ -50900,19 +51080,20 @@
   "repo": "lorniu/go-translate",
   "unstable": {
    "version": [
-    20240711,
-    28
+    20240802,
+    131
    ],
-   "commit": "97468ed8ff5ae93e01e93d4018e7be1b711046a1",
-   "sha256": "0c6snl8jm9ykpq2h3cl7335pmzycq9kg6ki3mqq8yzzrp51a6ffh"
+   "commit": "424682b94df9efb3dd59e396677b45e4a67b7723",
+   "sha256": "0cyg3wbxxhyp268w4sidbdi0jdig1a7614mnvd8jl91vryinjf55"
   },
   "stable": {
    "version": [
+    3,
     0,
-    4
+    7
    ],
-   "commit": "c12fe8552259e8c8d4e41fd83ce444a94e17f5da",
-   "sha256": "1bhfd41x3i2gabvf50pdpmnvcdqg69ygslyjcg7jvf486b44gvfk"
+   "commit": "334efbddd3d421ec294002fca166fbd6b0152e2e",
+   "sha256": "0603iq1vjbm44sl7qrmkdfcqzzc703h1g5hdcswpj7pi0w7fxb4s"
   }
  },
  {
@@ -50938,11 +51119,11 @@
   "repo": "emacsorphanage/god-mode",
   "unstable": {
    "version": [
-    20221230,
-    708
+    20240812,
+    1014
    ],
-   "commit": "607aff10a7b27a8aa0c1a15c2c39337ab17cfda7",
-   "sha256": "032c82cgf8dafc3w951f2n2a1327rxz9126ri8vz9n3fblwdizj5"
+   "commit": "55490fffd42ae7d4671ce409214a3fcd0868d791",
+   "sha256": "1mi74kzdqdlrhjisj1fg2zjbr0d9kc0fl00mss1r3wyjl1bjac2f"
   },
   "stable": {
    "version": [
@@ -51528,7 +51709,7 @@
   "stable": {
    "version": [
     0,
-    38,
+    42,
     0
    ],
    "deps": [
@@ -51537,8 +51718,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "51648874c24e2232274693e92218551e3292c425",
-   "sha256": "1bk2bnxc5b7y2ng0pdxnxfwr6s3yp4kpw50zwrak3phiv8z862k7"
+   "commit": "7a7c064655147daa9d03c20c764c0dc3cd8111ff",
+   "sha256": "0hy96w8milg8ap7d3145ab84da9gjlwzh9f0c7ll6y6dg4jdrgaa"
   }
  },
  {
@@ -51621,11 +51802,11 @@
   "repo": "stuhlmueller/gpt.el",
   "unstable": {
    "version": [
-    20231112,
-    2012
+    20240721,
+    1747
    ],
-   "commit": "c1091d25db420320de4b121baba99d7ac2e23932",
-   "sha256": "0b9fcj7zkqxj5928038gnk93shi7k4mpikqir80lypbnnbn96l5f"
+   "commit": "06afbecccac8bf0d7a47b4c1b768a74ed66c5e84",
+   "sha256": "0jnaafsnridafqwndgjkp980pnz0lm4nrw2fqnhx15pzqz1w2v34"
   }
  },
  {
@@ -51692,15 +51873,15 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20240626,
-    2246
+    20240814,
+    1558
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "dcc4e3640ebaa0f94e24b3ad2099a01f7f3a517a",
-   "sha256": "00y8kmzgsyqgvy0hcjinnqnm6jsf22wyg7jfadybwbnw9aiy7q6a"
+   "commit": "17f39f6a8144496252eacc012ef7f1d6a2ac883a",
+   "sha256": "1y1jz2njx8ggagjr4dqdjhbm948knb29qk2p2qhx0sgarfzvvsz6"
   },
   "stable": {
    "version": [
@@ -52032,15 +52213,15 @@
   "repo": "ifitzpatrick/graphql-doc.el",
   "unstable": {
    "version": [
-    20220527,
-    1721
+    20240716,
+    38
    ],
    "deps": [
     "promise",
     "request"
    ],
-   "commit": "d37140267e0c426c7c18aff31900aa1650257394",
-   "sha256": "008wnng94pm2p1xjpbvzzm2l29yq1635j45xywgcj66vknsvvijg"
+   "commit": "17755a2466a1acef68eac664093fcd13cd51494a",
+   "sha256": "075p04xd4pkzmhq982x1b2azy7qdazrsdbrniyyrp58xdr83y9kr"
   },
   "stable": {
    "version": [
@@ -52187,15 +52368,15 @@
   "repo": "michelangelo-rodriguez/greader",
   "unstable": {
    "version": [
-    20240712,
-    2322
+    20240806,
+    1624
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "7301a27f22bcae3e57a85e1e88d7917077b4d791",
-   "sha256": "0zxjkihz5x8jwpyxfykmkp5zna1m9p3kg9bir5h5k7aak07jj7mf"
+   "commit": "6664c20a6a6a32e3a6c31d13a160fb8c9c8e118c",
+   "sha256": "09lff7j09132k62zcgxdd0jk55zpvx2nylm63j1fy7mgjc5zxr3c"
   }
  },
  {
@@ -52344,20 +52525,20 @@
   "repo": "seagle0128/grip-mode",
   "unstable": {
    "version": [
-    20230206,
-    323
+    20240817,
+    1013
    ],
-   "commit": "bdee160db6ab8c988bb0de95ad306ff8b793ec67",
-   "sha256": "0mnwpng1zhq4piaxnbrqpn6di4jhnh7dhf2vrgmqiw66c16vz9hx"
+   "commit": "378de9609614448ca29e2add91f2d0059f963d8c",
+   "sha256": "0valpvbklqzc48f9m1rysjh24323cykpz39dk6avx6vj3y70lnaq"
   },
   "stable": {
    "version": [
     2,
     3,
-    0
+    3
    ],
-   "commit": "0ef2a3566f76e1c03ec64ac64cbb916530e40e32",
-   "sha256": "1p15b41bdzg8819hnq6js62486mwdqcwxns5mnqb21bn6m7pizpm"
+   "commit": "378de9609614448ca29e2add91f2d0059f963d8c",
+   "sha256": "0valpvbklqzc48f9m1rysjh24323cykpz39dk6avx6vj3y70lnaq"
   }
  },
  {
@@ -53076,11 +53257,11 @@
   "repo": "idlip/haki",
   "unstable": {
    "version": [
-    20240501,
-    1610
+    20240801,
+    1217
    ],
-   "commit": "e076785ca936b723751b8957c5d5eab8dde12346",
-   "sha256": "17ypcl68d2f3m0nqma80g1mrbj50wbf4ljl02xl518y0i9cix50a"
+   "commit": "6b3f555cbf038cf4ad4fd296554467137892776c",
+   "sha256": "1l0wb1v3x3ngg3x0mv2pfa97qfxblm3ff6r2d7b5y5767ifmbn6j"
   }
  },
  {
@@ -53885,6 +54066,21 @@
    "sha256": "0yi3z59sc2ah2173ffpw2l033pmwg5km3id53mpry36pgki02ajn"
   }
  },
+ {
+  "ename": "helix-theme",
+  "commit": "80c21c8b511b2fdf7948c37f0cfb81ca2a138404",
+  "sha256": "1wkrfr5d79h847g44y5gxw0lr9vfy2nxnm68pqlvzgps4wc9l9h8",
+  "fetcher": "github",
+  "repo": "ibakepunk/helix-theme",
+  "unstable": {
+   "version": [
+    20240814,
+    1212
+   ],
+   "commit": "8c70b48fe5fbb392d237b6be2ae9da7b84236320",
+   "sha256": "1v2il312ly6rv5gxg5lvv74zaazhbra9agx66c975p5nqva2vvzz"
+  }
+ },
  {
   "ename": "helm",
   "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
@@ -53893,15 +54089,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20240710,
-    509
+    20240818,
+    1231
    ],
    "deps": [
     "helm-core",
     "wfnames"
    ],
-   "commit": "568f104747876a675aad5f2ded395f487a5e6492",
-   "sha256": "1kgkvx6ys43awv6vryr6k0n8z70svn5i3pdx0lcwzc51sysy3zil"
+   "commit": "eb5edc60be7294f9fa623c208bfdb681fbe2a3f1",
+   "sha256": "062i9i8vg83i49k2w6qis6yd1annksf54whn7mxyfs15jikl43gh"
   },
   "stable": {
    "version": [
@@ -54266,23 +54462,22 @@
  },
  {
   "ename": "helm-bm",
-  "commit": "115033d7b02d3ca42902195de933f62c5f927ae4",
-  "sha256": "1dnlcvn0zv4qv4ii4j0h9r8w6vhi3l0c5aa768kblh5r2rf4bjjh",
+  "commit": "ae45333491f24e0ecb5945db6e929b56e737e260",
+  "sha256": "1bh0c863a5p7zqhm656a2wqgmw4gpk3qr61l25wy4gd1ymmfhx91",
   "fetcher": "github",
-  "repo": "yasuyk/helm-bm",
+  "repo": "emacs-helm/helm-bm",
   "unstable": {
    "version": [
-    20160321,
-    1331
+    20240812,
+    1738
    ],
    "deps": [
     "bm",
     "cl-lib",
-    "helm",
-    "s"
+    "helm"
    ],
-   "commit": "d66341f5646c23178d4d8bffb6cfebe3fb73f1d7",
-   "sha256": "011k37p4vnzm1x8vyairllanvjfknskl20bdfv0glf64xgbdpfil"
+   "commit": "4744b5784df5800f36c3c54de5269034191155f5",
+   "sha256": "0fwv4aw6ha0dj9g5paxrp2kwb89hw5daybqvlzfjs8zkyypdbcbh"
   },
   "stable": {
    "version": [
@@ -54784,14 +54979,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20240712,
-    1822
+    20240818,
+    528
    ],
    "deps": [
     "async"
    ],
-   "commit": "0b3a41934051ae9be4b97f92115c121f9fb0352a",
-   "sha256": "0w0h8j4m6prxyhqznprwnzdqlqfqmcpvry2f6cb4fx2c4rxvv5sn"
+   "commit": "36a6b50f325be94f30c6cf699ede042fa907c6b1",
+   "sha256": "0cf5q1lwd6ca5hi62cwvz4lfbxbs79403qs96p6bkajg4q4g186h"
   },
   "stable": {
    "version": [
@@ -55430,20 +55625,20 @@
  },
  {
   "ename": "helm-flymake",
-  "commit": "d8547036dceaa466957f4c5a07eb0461f313b924",
-  "sha256": "0h87yd56nhxpahrcpk6hin142hzv3sdr5bvz0injbv8a2lwnny3b",
+  "commit": "07799dc4acea7123ab1021b6be9bab9a37f5a6c1",
+  "sha256": "18hy2qvxaxvw58crzj41kqjdmnqc6fdnhp9klfy1j3751vfs9ik7",
   "fetcher": "github",
-  "repo": "tam17aki/helm-flymake",
+  "repo": "emacs-helm/helm-flymake",
   "unstable": {
    "version": [
-    20160610,
-    2
+    20240727,
+    617
    ],
    "deps": [
     "helm"
    ],
-   "commit": "72cf18a1a1f843db9bb5d58301739ea9ccb1655b",
-   "sha256": "05wpclg4ibp0ida692m3s8nknx4aizfcdgxgfzlwczgdgw0922kn"
+   "commit": "748193359c26d466b4ef4ff59d733a5edfcd0c48",
+   "sha256": "1ilrw99krmn086spv0lpdqc9dcp5c3m4i3xpg42pyifmhhck050h"
   }
  },
  {
@@ -56245,10 +56440,10 @@
  },
  {
   "ename": "helm-lean",
-  "commit": "42f4d6438c8aeb94ebc1782f2f5e2abd17f0ffde",
-  "sha256": "0j5ax14lhlyd9mpqk1jwh7nfp090kj71r045v2qjfaw2fa23b7si",
+  "commit": "0bad7f91094d96d387bf0b121d6223afdc0f236c",
+  "sha256": "0aszjrv08n8lzpzsj694kldnmmx9b9qh9xmwnb6d7qxygzmbw1dj",
   "fetcher": "github",
-  "repo": "leanprover/lean-mode",
+  "repo": "leanprover/lean3-mode",
   "unstable": {
    "version": [
     20210305,
@@ -56340,14 +56535,14 @@
   "repo": "emacs-helm/helm-ls-git",
   "unstable": {
    "version": [
-    20240702,
-    811
+    20240811,
+    1739
    ],
    "deps": [
     "helm"
    ],
-   "commit": "1cf4e5caf8f18ae323764015496b13d0e85c716f",
-   "sha256": "1nixr1si7zgrdpprxr3wrm89fl4g8dnnaq21wr217f9wf3gp7nkr"
+   "commit": "244b6854c1c118e41c8fac0201eff03ba034ddc6",
+   "sha256": "02ckp8s9649kanawl662acl4vd5d5q9cfzvfkfh07xm3x03d44az"
   },
   "stable": {
    "version": [
@@ -56610,14 +56805,14 @@
   "repo": "emacs-helm/helm-mu",
   "unstable": {
    "version": [
-    20240421,
-    1656
+    20240726,
+    608
    ],
    "deps": [
     "helm"
    ],
-   "commit": "36bb948e239f21478939a6848c2b0a3985b27680",
-   "sha256": "18vr00vvra4sb91948h761k30bi9gm2vadyvsyk7r3jxmcyy1ixb"
+   "commit": "4a45bb87215a47c8638034a06bf6529369779c5c",
+   "sha256": "0344rmwl6g9wy2vf919idm0fnrplyw112sfb39h533y0sy2244sy"
   }
  },
  {
@@ -57513,6 +57708,40 @@
    "sha256": "1ng73dmligj38xbfdfr8sb69czppks7wfvh5q5xcm2pha828kcwm"
   }
  },
+ {
+  "ename": "helm-roam",
+  "commit": "3dc5cbec2474de49fd9f92ba5273981aa14ed14d",
+  "sha256": "08wvnx31i8r1gg3sirlxxh1w1bd1v97aw834qk82cxz1ikn2qhq8",
+  "fetcher": "github",
+  "repo": "vhqr0/helm-roam",
+  "unstable": {
+   "version": [
+    20240723,
+    1443
+   ],
+   "deps": [
+    "helm",
+    "org",
+    "org-roam"
+   ],
+   "commit": "85222a9ea50c69b18c1e31a66cc70adb851967d5",
+   "sha256": "1853p09zn61m1bgyawn2lq96ls1ylxgsqz36q4x7hq7k1fpfzvj3"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    2
+   ],
+   "deps": [
+    "helm",
+    "org",
+    "org-roam"
+   ],
+   "commit": "85222a9ea50c69b18c1e31a66cc70adb851967d5",
+   "sha256": "1853p09zn61m1bgyawn2lq96ls1ylxgsqz36q4x7hq7k1fpfzvj3"
+  }
+ },
  {
   "ename": "helm-robe",
   "commit": "2a2670edb1155f02d1cbe2600db84a82c8f3398b",
@@ -59715,26 +59944,26 @@
   "repo": "tarsius/hl-todo",
   "unstable": {
    "version": [
-    20240707,
-    1351
+    20240805,
+    1444
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2e50b16a9cb263706ecea7e0e54bb7f131b65c8d",
-   "sha256": "13qwh736srkrqiim1xpfkc5hjk1c77i9y6a71nv5iqaffykizkx0"
+   "commit": "82eba6b8f7b5a4cbcf22436d5c5b88fb3134f57e",
+   "sha256": "00x17bcpdp7xa49jf2np77s8rxk6q8wb0rhfwmbg52z5y61gl7f8"
   },
   "stable": {
    "version": [
     3,
     8,
-    0
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2e50b16a9cb263706ecea7e0e54bb7f131b65c8d",
-   "sha256": "13qwh736srkrqiim1xpfkc5hjk1c77i9y6a71nv5iqaffykizkx0"
+   "commit": "82eba6b8f7b5a4cbcf22436d5c5b88fb3134f57e",
+   "sha256": "00x17bcpdp7xa49jf2np77s8rxk6q8wb0rhfwmbg52z5y61gl7f8"
   }
  },
  {
@@ -60736,11 +60965,11 @@
   "url": "https://git.savannah.gnu.org/git/hyperbole.git",
   "unstable": {
    "version": [
-    20240713,
-    827
+    20240819,
+    504
    ],
-   "commit": "e0504916079e982025ca3d260f53dba2ef122679",
-   "sha256": "10r5dhlq3djw1xiz1i21h5a1va5p0wc2q8rbxl9phcgvkph6mmij"
+   "commit": "8fa9e4e19880b6270c138c634855edab8779c2f8",
+   "sha256": "1cr09q8ihjn7fycrz0k9957g8d9isq1lgy4fa5aifm3w3wxz9x9b"
   }
  },
  {
@@ -60751,8 +60980,8 @@
   "repo": "ushin/hyperdrive.el",
   "unstable": {
    "version": [
-    20240713,
-    434
+    20240818,
+    2123
    ],
    "deps": [
     "compat",
@@ -60763,8 +60992,8 @@
     "taxy-magit-section",
     "transient"
    ],
-   "commit": "5afca563c757a7c3ced908f9193beee0cc0b013c",
-   "sha256": "1asaky1r47p1brybjjlcrf6lnwrhxc13m43xq9y08d10r1fvx4ch"
+   "commit": "0af765ab019912b5a0bbdd91529bc51745d48f42",
+   "sha256": "19yp0dyrnsh68px546rz2nxz0kmiwz690w5fvmcknicgh2w9vyl3"
   },
   "stable": {
    "version": [
@@ -60891,14 +61120,14 @@
   "repo": "zzkt/i-ching",
   "unstable": {
    "version": [
-    20230530,
-    937
+    20240729,
+    1054
    ],
    "deps": [
     "request"
    ],
-   "commit": "2f1e8393b09f926188eb640604f5bc637707315e",
-   "sha256": "1g1j0yb6x9bmlz3ld5w7wwgaxn7dw3nfba5jmlhg83q6m6h168qi"
+   "commit": "0870cb1fa5bca0b7848e3f4e902e6d58445eab09",
+   "sha256": "19prq2kmzk33i2w4bargls7zad41rvmdflbw7f1gyz4lyh7spgzg"
   }
  },
  {
@@ -62068,26 +62297,26 @@
   "repo": "tarsius/imake",
   "unstable": {
    "version": [
-    20240618,
-    1725
+    20240805,
+    1321
    ],
    "deps": [
     "compat"
    ],
-   "commit": "fa1e9d8885158f9bd4776e3529b26994dcdba43d",
-   "sha256": "0mqpm1j2wdib58rn80jhxkhzc45vcyq1nzbhjv4jp35kcdi23qvz"
+   "commit": "f3765f893e74e63ccb15a577d6bdf5be5f0da788",
+   "sha256": "1ajg2vpxky8qbbfkv74as61c6g9g0bc3xry16vxk8g2fq62fm303"
   },
   "stable": {
    "version": [
     1,
     2,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "fa1e9d8885158f9bd4776e3529b26994dcdba43d",
-   "sha256": "0mqpm1j2wdib58rn80jhxkhzc45vcyq1nzbhjv4jp35kcdi23qvz"
+   "commit": "f3765f893e74e63ccb15a577d6bdf5be5f0da788",
+   "sha256": "1ajg2vpxky8qbbfkv74as61c6g9g0bc3xry16vxk8g2fq62fm303"
   }
  },
  {
@@ -63849,11 +64078,11 @@
   "repo": "a13/iqa.el",
   "unstable": {
    "version": [
-    20200520,
-    1137
+    20201113,
+    849
    ],
-   "commit": "03f90a2f68b2f05d8a2509bf3612a337d3d5b67f",
-   "sha256": "0vri1i5lxgp8rcj6gr9sxkmfv2s3qkia3aw6cjm4dyp3q91m2vp1"
+   "commit": "eed962679783133e1ff6ae63d19efaeae4dadb6b",
+   "sha256": "0v5d51rzcx500rz3k0jqqssgiwfzl0m7sxkxz2xl8dpnjmkvsvym"
   }
  },
  {
@@ -64860,27 +65089,28 @@
   "repo": "radian-software/prescient.el",
   "unstable": {
    "version": [
-    20240226,
-    204
+    20240803,
+    2320
    ],
    "deps": [
     "ivy",
     "prescient"
    ],
-   "commit": "c39bf07c56b427bf41aafd7d20eaef5cf3c312b5",
-   "sha256": "0pfc0ycp4cr9zwkjv3rqfkwkx8p52ad7aq2c60j0qwp3yd0cghc4"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   },
   "stable": {
    "version": [
     6,
-    3
+    3,
+    1
    ],
    "deps": [
     "ivy",
     "prescient"
    ],
-   "commit": "c39bf07c56b427bf41aafd7d20eaef5cf3c312b5",
-   "sha256": "0pfc0ycp4cr9zwkjv3rqfkwkx8p52ad7aq2c60j0qwp3yd0cghc4"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   }
  },
  {
@@ -65889,26 +66119,26 @@
   "repo": "ericdallo/jet.el",
   "unstable": {
    "version": [
-    20230525,
-    1334
+    20240730,
+    1228
    ],
    "deps": [
     "transient"
    ],
-   "commit": "7a3821c2f351a3770ae23e143f286e6c3a868d38",
-   "sha256": "0r1wsz6zk3n67wl7bq7s9jwh38r2n1nr5jsq0hsln6f3jidpy3js"
+   "commit": "67ded216a0a6af0bb8d6874a7faea538912c0345",
+   "sha256": "0vsa8mhqi702fc9izza68maxqh0g80cv62y7vjasnvg3yq64hygm"
   },
   "stable": {
    "version": [
     1,
-    1,
-    1
+    2,
+    0
    ],
    "deps": [
     "transient"
    ],
-   "commit": "7a3821c2f351a3770ae23e143f286e6c3a868d38",
-   "sha256": "0r1wsz6zk3n67wl7bq7s9jwh38r2n1nr5jsq0hsln6f3jidpy3js"
+   "commit": "67ded216a0a6af0bb8d6874a7faea538912c0345",
+   "sha256": "0vsa8mhqi702fc9izza68maxqh0g80cv62y7vjasnvg3yq64hygm"
   }
  },
  {
@@ -66017,25 +66247,25 @@
   "repo": "minad/jinx",
   "unstable": {
    "version": [
-    20240708,
-    2122
+    20240724,
+    917
    ],
    "deps": [
     "compat"
    ],
-   "commit": "e39f2682ea902a1d06bd118d5899b2bbadfb6dce",
-   "sha256": "0cy2qsgcg4xbivr5qz573xz00mp34igw5kv01h81n98a17cafga4"
+   "commit": "4c89699db3851c3ecfa5d007ab56c810e8e3ffeb",
+   "sha256": "1m5895c1vlrma0kpakx6s3q9kbjihss57kwjcx66pr342kjaklvm"
   },
   "stable": {
    "version": [
     1,
-    9
+    10
    ],
    "deps": [
     "compat"
    ],
-   "commit": "4580aad8a0267bf30c98d210b6bdc1a08b1aad75",
-   "sha256": "17bygyvllmmnngmbp8grs5nrngiy61c2kbyxykf1hgvmj4hqwkv8"
+   "commit": "4c89699db3851c3ecfa5d007ab56c810e8e3ffeb",
+   "sha256": "1m5895c1vlrma0kpakx6s3q9kbjihss57kwjcx66pr342kjaklvm"
   }
  },
  {
@@ -67077,20 +67307,20 @@
   "repo": "llemaitre19/jtsx",
   "unstable": {
    "version": [
-    20240603,
-    1609
+    20240715,
+    2002
    ],
-   "commit": "2b50a2e0d4c59ec465ba3bd8848743eeea13fc09",
-   "sha256": "0yf44n933k772gmav72l5svbl06pss3hnqqni8mi3vff0cy3sdva"
+   "commit": "e81259a7584619ce3266a2d532f674ef45ee4274",
+   "sha256": "0z8z41hy4ssyyb4skzzysayw72jc441bffhbw1mgmgpjr7412b94"
   },
   "stable": {
    "version": [
     0,
     5,
-    0
+    1
    ],
-   "commit": "2ad20cef1b2a6fc1e8b282f34127de82f6e463b1",
-   "sha256": "1kia04cs3xm2f3dvas9i6r9vz62xdlx6g5a0pz995gyxw91f7q3g"
+   "commit": "e81259a7584619ce3266a2d532f674ef45ee4274",
+   "sha256": "0z8z41hy4ssyyb4skzzysayw72jc441bffhbw1mgmgpjr7412b94"
   }
  },
  {
@@ -67190,8 +67420,8 @@
   "repo": "gcv/julia-snail",
   "unstable": {
    "version": [
-    20240521,
-    22
+    20240812,
+    840
    ],
    "deps": [
     "dash",
@@ -67200,8 +67430,8 @@
     "s",
     "spinner"
    ],
-   "commit": "f7784c50078332aeeb8e388bf5b8f13042b7406b",
-   "sha256": "0cds08nyr7px5mbna2gbmv6a82hc1my45illdgswf7k67jby46zr"
+   "commit": "dff92c4250e40a6cc106f0ea993f9631ad55eb7c",
+   "sha256": "1s2382n7bf741hnyxafx4f323f66xbfnpp3nky629s4sy8r4x0hr"
   },
   "stable": {
    "version": [
@@ -67411,8 +67641,8 @@
   "repo": "emacs-jupyter/jupyter",
   "unstable": {
    "version": [
-    20240420,
-    1918
+    20240716,
+    2028
    ],
    "deps": [
     "cl-lib",
@@ -67421,8 +67651,8 @@
     "websocket",
     "zmq"
    ],
-   "commit": "aec436af541549ccd02e23c066a6c497d1365f6b",
-   "sha256": "1cssm3jrj20n9wjcqq4sz74rx0sm6yg5dbskn9d5h86df00af2zh"
+   "commit": "f97f4b5d8c83e0b901020f835183dde8a2bf649e",
+   "sha256": "0jmhh9ncnf4ai8rr2g474n6dv9m7v983s2w0smy0h7l07sp43klq"
   },
   "stable": {
    "version": [
@@ -67681,25 +67911,27 @@
   "repo": "bram85/kagi.el",
   "unstable": {
    "version": [
-    20240629,
-    557
+    20240811,
+    2130
    ],
    "deps": [
+    "markdown-mode",
     "shell-maker"
    ],
-   "commit": "eb767d1e0dc56b14ebc8f4362890b7fd2be7a542",
-   "sha256": "0gs7lngj5ng6caiafh2hzjjwb3zm95j9kzslxis20lyqmpp64r1l"
+   "commit": "013749218495e2c1bf2bb203c6b61976963817b5",
+   "sha256": "094yip5xp36lyfbj17f46jjvzr8g5c0pqqdm1fhhx3ivahb3jx9x"
   },
   "stable": {
    "version": [
     0,
-    5
+    6
    ],
    "deps": [
+    "markdown-mode",
     "shell-maker"
    ],
-   "commit": "a0e06cb928c2def572b4be0a19686e6997c83d92",
-   "sha256": "1x5nrdb2qvy66cbdvk0fc9bq8if3jqzlfnnqfc9y2ifgvh8hg1z5"
+   "commit": "9e48fc96d513f863acde3689077197306e3d205c",
+   "sha256": "1j7z607dxqmyn4cscsv5a8f1n8pmr9nv7fyi7z04nvnpgpg08h05"
   }
  },
  {
@@ -67815,11 +68047,11 @@
   "repo": "Fabiokleis/emacs-kanagawa-theme",
   "unstable": {
    "version": [
-    20240709,
-    1230
+    20240721,
+    1720
    ],
-   "commit": "2cad3191be7c574d0fc933a8566468fa520862e0",
-   "sha256": "0pmy0vjd05vvciryjkscpnmknd5kvjm61pybz4nbzckkzqd6r9g2"
+   "commit": "e1cf4ddb7245031fb214baae95ebbffce27dec06",
+   "sha256": "107p3x02680ndfss9dfczj95yfj5j0xgqjbl6ldwmzjc8vf0j96s"
   }
  },
  {
@@ -68296,26 +68528,26 @@
   "repo": "tarsius/keycast",
   "unstable": {
    "version": [
-    20240618,
-    1727
+    20240805,
+    1322
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f04466cd8f8226715f113635204dc978171f63b7",
-   "sha256": "0ibg746xvy96rmzbh4bsgg2ifmrab6w0figz3ag3wyibcg2frdml"
+   "commit": "c44618d2867fc2410e5061fef2a805e974198cf2",
+   "sha256": "02h6dq1hq2k3x1gqcx5lafsl94wqq63jx1avf91dc6r0s6byb0sm"
   },
   "stable": {
    "version": [
     1,
     4,
-    0
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f04466cd8f8226715f113635204dc978171f63b7",
-   "sha256": "0ibg746xvy96rmzbh4bsgg2ifmrab6w0figz3ag3wyibcg2frdml"
+   "commit": "c44618d2867fc2410e5061fef2a805e974198cf2",
+   "sha256": "02h6dq1hq2k3x1gqcx5lafsl94wqq63jx1avf91dc6r0s6byb0sm"
   }
  },
  {
@@ -68399,26 +68631,26 @@
   "repo": "tarsius/keymap-utils",
   "unstable": {
    "version": [
-    20240628,
-    1857
+    20240805,
+    1326
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6605cc638e22865f2c9b98345db4f9f52a2c3d2e",
-   "sha256": "012yhg74r52yx8ma8cid75i4hhqphx63lvjasrszkqmaxlqq2g5i"
+   "commit": "a1ea60ce0adfbb4b47cdd7f29943e5ee362b71ce",
+   "sha256": "1va7dsh0c2xf234lfkkmw63c9p0m9h8aiikrlf361nllrzz77497"
   },
   "stable": {
    "version": [
     4,
     0,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ff539a421f750e6e06ea38a6757461598f857a65",
-   "sha256": "1nb9s5v00r4kx39pa7z7b419xzlv108ilp6b9drx6wzsb1lil6fn"
+   "commit": "a1ea60ce0adfbb4b47cdd7f29943e5ee362b71ce",
+   "sha256": "1va7dsh0c2xf234lfkkmw63c9p0m9h8aiikrlf361nllrzz77497"
   }
  },
  {
@@ -68519,11 +68751,11 @@
   "repo": "hardenedapple/keyswap.el",
   "unstable": {
    "version": [
-    20160813,
-    957
+    20240717,
+    1440
    ],
-   "commit": "cd682a7c4a8d64d6bae6a005db5045232e5e7b95",
-   "sha256": "191i2b2xx6180sly0dd6b1z6npsrzjqhxrbak9wm6yblx7alsgn2"
+   "commit": "d4f9f56a0e6e1365fc7c8ea8d953b8fdffad27fe",
+   "sha256": "1h229qpfhvfr47kbvip6a452czhjh3cnihsayrx4qkj42id0q2vr"
   }
  },
  {
@@ -68645,28 +68877,28 @@
   "repo": "khoj-ai/khoj",
   "unstable": {
    "version": [
-    20240707,
-    1256
+    20240816,
+    1432
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "9e31ebff936c4aa5e504aefc2f5fd88f1f9d2112",
-   "sha256": "1wvffkk2qs7kl518iws326ifim092rismz89gk49qv7nl2j2yn0w"
+   "commit": "2b1482d2b44efeface0aff6b7479e4c46aca72b1",
+   "sha256": "0lr0v08c468m4i8w80xgpqzpfj621igff5c2xr0v5nn2phmi05rn"
   },
   "stable": {
    "version": [
     1,
-    16,
-    0
+    20,
+    4
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "9e31ebff936c4aa5e504aefc2f5fd88f1f9d2112",
-   "sha256": "1wvffkk2qs7kl518iws326ifim092rismz89gk49qv7nl2j2yn0w"
+   "commit": "7815e02dd421b705461df6a97033dafd61ba6419",
+   "sha256": "0rdnar6d85cdf5vligxxnxbsawmdmkxlq1niadk4mg6fmfb7akrz"
   }
  },
  {
@@ -68909,11 +69141,11 @@
   "repo": "WammKD/emacs-klere-theme",
   "unstable": {
    "version": [
-    20240123,
-    124
+    20240815,
+    454
    ],
-   "commit": "e73a01e69bf80f753a1603337fdc4b89e685219a",
-   "sha256": "1kyx1r0hwb1d16mw6y39gl7a3x32wsl0z3riki87c139z66zy8hn"
+   "commit": "fec81fb9925cbcc4472f34ca9625ee310802cbf3",
+   "sha256": "04kv6mca1j1h90l1jg7abwnwn6q5a193d4r51jv2j8cs9pi6rrfy"
   }
  },
  {
@@ -68948,11 +69180,11 @@
   "repo": "vifon/kmacro-x.el",
   "unstable": {
    "version": [
-    20230502,
-    1253
+    20240721,
+    1103
    ],
-   "commit": "b5f6b408a9134f3db14c0516c5ba48d68178a175",
-   "sha256": "1qcs1pn2mkgfxs3975c95xflzl45zkf66kslp9c2lvlw668xyg9i"
+   "commit": "3f58f5421b98b436122dba2514cf559a7359904d",
+   "sha256": "0l3qrxgb8d67vwny7gpjjwnz367pbrj1qhy29cj9bbl9bbnlnkp8"
   }
  },
  {
@@ -68963,20 +69195,20 @@
   "repo": "for-GET/know-your-http-well",
   "unstable": {
    "version": [
-    20160208,
-    2305
+    20240726,
+    1649
    ],
-   "commit": "c381a9735f3ea86ebc9667e35cdfeab0b67fefb7",
-   "sha256": "1lppggnii2r9fvlhh33gbdrwb50za8lnalavlq9s86ngndn4n94k"
+   "commit": "2ff1548a6d59f2b59cfbdd2697fcf202625cc248",
+   "sha256": "1p4ibx0qgznv8ard4a9m7345ay8ij2qzmqdqiqlllndqq6mz62x5"
   },
   "stable": {
    "version": [
     0,
-    5,
+    6,
     0
    ],
-   "commit": "c381a9735f3ea86ebc9667e35cdfeab0b67fefb7",
-   "sha256": "1lppggnii2r9fvlhh33gbdrwb50za8lnalavlq9s86ngndn4n94k"
+   "commit": "2ff1548a6d59f2b59cfbdd2697fcf202625cc248",
+   "sha256": "1p4ibx0qgznv8ard4a9m7345ay8ij2qzmqdqiqlllndqq6mz62x5"
   }
  },
  {
@@ -69239,8 +69471,8 @@
   "repo": "abrochard/kubel",
   "unstable": {
    "version": [
-    20240419,
-    1521
+    20240807,
+    905
    ],
    "deps": [
     "dash",
@@ -69248,8 +69480,8 @@
     "transient",
     "yaml-mode"
    ],
-   "commit": "eb41a6420d20142e5cd33cd34e17654294c99c86",
-   "sha256": "1zqm65vng1fiwfra21hz0xqnbiqh97av8jr981rczxin0byic66a"
+   "commit": "68da30c647e16307dff71e1614015ba9877cd621",
+   "sha256": "0mzrnzr23fva3kbkinn4a5m2lms415a2c71gwicbb02kxxwl1f7h"
   },
   "stable": {
    "version": [
@@ -69530,8 +69762,8 @@
   "repo": "isamert/lab.el",
   "unstable": {
    "version": [
-    20240712,
-    2254
+    20240724,
+    2233
    ],
    "deps": [
     "async-await",
@@ -69542,8 +69774,8 @@
     "request",
     "s"
    ],
-   "commit": "0528ca5c9e445700d7361b4263e85f618686fb38",
-   "sha256": "14qaz5grvkhy4sa6743qblg6b1r17zy5cpwsq1qxqml1kaliiv9q"
+   "commit": "8ecca9a5200b322ffb3aef1f690689dd35764ef1",
+   "sha256": "11nl7r8g8vcvcwmrc07lblbzs9fn6ydyk9jc8grij7h73gia5yxd"
   },
   "stable": {
    "version": [
@@ -69650,30 +69882,30 @@
   "repo": "Deducteam/lambdapi",
   "unstable": {
    "version": [
-    20240425,
-    941
+    20240729,
+    1656
    ],
    "deps": [
     "eglot",
     "highlight",
     "math-symbol-lists"
    ],
-   "commit": "a4bc3a492ff542be2989b545362cd98ed38412e1",
-   "sha256": "1968s3bmwhjrvp2lrwbjkjij0xl3s6isxy1fhdkhrpin0iyfizy9"
+   "commit": "230d5726b91d11d4b356235f37445ead0a99f3f5",
+   "sha256": "0azizlidvjxs9dhl5g669cbf13w7i17n5hjk1s41kys1jvc48faa"
   },
   "stable": {
    "version": [
     2,
     5,
-    0
+    1
    ],
    "deps": [
     "eglot",
     "highlight",
     "math-symbol-lists"
    ],
-   "commit": "3730715c845c0732b912e10e14391350c327b6d3",
-   "sha256": "0cbs4nhj4lk6sj454vf6kfsljidchhh9h2ayn611kn9xd95hr082"
+   "commit": "230d5726b91d11d4b356235f37445ead0a99f3f5",
+   "sha256": "0azizlidvjxs9dhl5g669cbf13w7i17n5hjk1s41kys1jvc48faa"
   }
  },
  {
@@ -69990,20 +70222,20 @@
   "repo": "X9hRRDys/latex-labeler",
   "unstable": {
    "version": [
-    20231231,
-    1909
+    20240730,
+    634
    ],
-   "commit": "c2df4c9d0a41a36de893925a91445ea65d504222",
-   "sha256": "0ar6yr7z4vans1hmhwsz1n19sx90kpnydhr3v0bjh6d8xzv31q9r"
+   "commit": "9912f11ac683baa2336726d22ba1942c0c159106",
+   "sha256": "004bwy0hg9wrm4a2mkh511318h05v5a5dzk38pni2iy7lh1sa67j"
   },
   "stable": {
    "version": [
     2,
     1,
-    0
+    1
    ],
-   "commit": "c2df4c9d0a41a36de893925a91445ea65d504222",
-   "sha256": "0ar6yr7z4vans1hmhwsz1n19sx90kpnydhr3v0bjh6d8xzv31q9r"
+   "commit": "9912f11ac683baa2336726d22ba1942c0c159106",
+   "sha256": "004bwy0hg9wrm4a2mkh511318h05v5a5dzk38pni2iy7lh1sa67j"
   }
  },
  {
@@ -70431,14 +70663,14 @@
   "repo": "conao3/leaf-keywords.el",
   "unstable": {
    "version": [
-    20240618,
-    10
+    20240808,
+    2302
    ],
    "deps": [
     "leaf"
    ],
-   "commit": "febda9969046019aae3bf3b7d1f042e9dbef2af9",
-   "sha256": "0d2va4hj66kq0v60caxvl20fpqvz5z9wv1rw54vp765ccslv7y05"
+   "commit": "82ec27e3441900daedeaaebca509181f964da81f",
+   "sha256": "0nsa01d35z3dvvb6dnc43ii461c15pp35ji92k15x8z9nyr25wrd"
   },
   "stable": {
    "version": [
@@ -70516,10 +70748,10 @@
  },
  {
   "ename": "lean-mode",
-  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
-  "sha256": "0rwb4ca079myvipzq938mry5d0fvq5p7cj40fnjfx1cflwwfxbj8",
+  "commit": "95d2d051c47697fa09c37a64ce9070aded61503d",
+  "sha256": "1sgi79s2d511gb448cjd5sxrxrm2k0kv4ic7a27izm24vgfy77x4",
   "fetcher": "github",
-  "repo": "leanprover/lean-mode",
+  "repo": "leanprover/lean3-mode",
   "unstable": {
    "version": [
     20230611,
@@ -70625,11 +70857,11 @@
   "repo": "ledger/ledger-mode",
   "unstable": {
    "version": [
-    20240709,
-    1803
+    20240804,
+    1623
    ],
-   "commit": "17983be9e9de42eadccd50709ccc1d3c147e85ca",
-   "sha256": "008hb5d9xyq16mfgxg1hll4szf12q4r1i4p6kc3l7xc7ancb7vr6"
+   "commit": "a6be7a2d79281a442ce5abd3f073b6c20d7d11d8",
+   "sha256": "0faj0q9amfisrjzf7cb0idnsyiw1sf4ravgjlh0k24y0mx25j1xw"
   },
   "stable": {
    "version": [
@@ -70664,18 +70896,17 @@
   "repo": "kaiwk/leetcode.el",
   "unstable": {
    "version": [
-    20230524,
-    1851
+    20240807,
+    1731
    ],
    "deps": [
     "aio",
     "dash",
-    "graphql",
     "log4e",
-    "spinner"
+    "s"
    ],
-   "commit": "e5701191a98d043acdc7112f28d67e3d5c848228",
-   "sha256": "0wdqr5lwgzq5rx47dhilcmldnvmrw16rlbaklbnyn3lfbsj8p18w"
+   "commit": "064a03d3407d67391fd8c0f6494d0e0f0d867edc",
+   "sha256": "0k0mqaj65sq6h45wh9y7qqv434n292r81iyam2ybxyxn99rzjmvh"
   },
   "stable": {
    "version": [
@@ -71317,16 +71548,16 @@
   "repo": "emacs-vs/line-reminder",
   "unstable": {
    "version": [
-    20240707,
-    730
+    20240715,
+    2304
    ],
    "deps": [
     "fringe-helper",
     "ht",
     "ov"
    ],
-   "commit": "9c9248aff4aca8ae09fdcf391a315569d9ed4c65",
-   "sha256": "1xhlrb2wxm9pny79bs6cclmn72bhm1xh4brvqbxk4wannj3w4zkc"
+   "commit": "76677e48451b77508673a52dcc0845b87e5f81fe",
+   "sha256": "1zr4fvw286gdibf642hv7jnsyyvw81mxk7695g7wqb7q582lkm3h"
   },
   "stable": {
    "version": [
@@ -71475,14 +71706,14 @@
   "repo": "noctuid/link-hint.el",
   "unstable": {
    "version": [
-    20240626,
-    1159
+    20240803,
+    1223
    ],
    "deps": [
     "avy"
    ],
-   "commit": "391930f2010014b9b5bc16bb431db01dd21ca7bd",
-   "sha256": "05arbdh5z3hk9z1h0yyafx51hakm9xgsdf8l1ha4bw686r83zxh6"
+   "commit": "eade470b2fe35b36b2ab3cc1c5f87792954063a2",
+   "sha256": "1mkishny6agg02ilshl6apz80hvwibs22yhn8394jpi0iwp8y7yk"
   }
  },
  {
@@ -71982,24 +72213,6 @@
    "sha256": "1gzpvl7pgawikkhprja6p94ymsjbsbklqjgdvhzca835mx1g4aw4"
   }
  },
- {
-  "ename": "litecoin-ticker",
-  "commit": "4976446a8ae40980d502186615902fc05c15ec7c",
-  "sha256": "14pjizgdckqhm31ihbz35j8g95jdpmf1rd4l5zz38fyx12zbcpx5",
-  "fetcher": "github",
-  "repo": "llcc/btcbox-ticker",
-  "unstable": {
-   "version": [
-    20160612,
-    11
-   ],
-   "deps": [
-    "json"
-   ],
-   "commit": "3d8047c736e4ee0b8638953f8cc63eaefad34106",
-   "sha256": "03iggfi3r5xjh9yhhpr1pgyayriycyybf8qnrhqkqcamh77kq21f"
-  }
- },
  {
   "ename": "literal-string",
   "commit": "6519bb53f409eeb0d557809b338849e473c193c4",
@@ -72197,11 +72410,11 @@
   "repo": "donkirkby/live-py-plugin",
   "unstable": {
    "version": [
-    20240602,
-    513
+    20240720,
+    1532
    ],
-   "commit": "65eb99ca34c306c9f495ac199b9365f46f50ff03",
-   "sha256": "13d657gdviw6k61ivq8gd8hmapp968bq3vk82giih703isx065md"
+   "commit": "86f27626ca3c1350cb459aa2b72c12219962e8d8",
+   "sha256": "1i97jfmzq7q4xrp0h87s7kv2wszhjxa0z30sl4mxyqmv8q9qcc4x"
   },
   "stable": {
    "version": [
@@ -72305,17 +72518,17 @@
  },
  {
   "ename": "llama",
-  "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
-  "sha256": "0v9np9vzdzb9l1w915fw7impxqraiq8k464pgan3bc38r6gw40z2",
-  "fetcher": "sourcehut",
+  "commit": "572e92d1737bf72a1b8d399ef847d9c34862a680",
+  "sha256": "0gw02dcpwm1v4qz123d7p1sifcjgvg1wf8zw6si91hslrskkicw0",
+  "fetcher": "github",
   "repo": "tarsius/llama",
   "unstable": {
    "version": [
-    20240609,
-    1445
+    20240817,
+    1039
    ],
-   "commit": "485949eb0122203b388a2de3a46a7a770a2cb622",
-   "sha256": "1rh3nm9s10pq3l4nyz89f79l5nzrsp6k7p5hlkjqxbk5f6sgcmii"
+   "commit": "732389e3886b510c2661d7d4fd65e01837211e8a",
+   "sha256": "0c5dbslbfyj6aa8pssxwkbzdgsajhrjfm5hsy1qlhb3iasapslfc"
   },
   "stable": {
    "version": [
@@ -72519,20 +72732,20 @@
   "repo": "csmclaren/loco",
   "unstable": {
    "version": [
-    20240712,
-    1721
+    20240718,
+    125
    ],
-   "commit": "f55b0a59eb0528d3f086cc82cf71178efc6d3a63",
-   "sha256": "1gxbwmjcy5fbhdhqgj5p3p0iys5n59gc7f23z0v1d3098h2zqxnm"
+   "commit": "fc590068204ae27eef0addfe89071bff2cfe117c",
+   "sha256": "1ds9bvz6rq7vkw3vgl77arawkcf854sb5a57c77h849mgypj43wz"
   },
   "stable": {
    "version": [
     0,
     1,
-    12
+    15
    ],
-   "commit": "f55b0a59eb0528d3f086cc82cf71178efc6d3a63",
-   "sha256": "1gxbwmjcy5fbhdhqgj5p3p0iys5n59gc7f23z0v1d3098h2zqxnm"
+   "commit": "fc590068204ae27eef0addfe89071bff2cfe117c",
+   "sha256": "1ds9bvz6rq7vkw3vgl77arawkcf854sb5a57c77h849mgypj43wz"
   }
  },
  {
@@ -72912,8 +73125,8 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20240708,
-    156
+    20240818,
+    245
    ],
    "deps": [
     "compat",
@@ -72921,22 +73134,23 @@
     "seq",
     "stream"
    ],
-   "commit": "1c2a2164f24174a87194649f0286e0432594c84d",
-   "sha256": "1hrzyh6lzxl4pl8sg4lkqz3840pw3ngm3zlpq66qnwxqkq11dcsk"
+   "commit": "80a30903628bc8de36c51c966e6cf5b114001e47",
+   "sha256": "1yxgv2g42q3nqn24mnrk329jx0d0h2igc499xskfc46a5dqfxjym"
   },
   "stable": {
    "version": [
     0,
-    12,
-    1
+    13,
+    0
    ],
    "deps": [
     "compat",
     "map",
-    "seq"
+    "seq",
+    "stream"
    ],
-   "commit": "c7a9660df036ca3ba947fb877c0a05589d95f658",
-   "sha256": "02g4ic394jwbaskyy2knahf2x2jig1y98cpgfasf3gvl6gkhsk2p"
+   "commit": "80a30903628bc8de36c51c966e6cf5b114001e47",
+   "sha256": "1yxgv2g42q3nqn24mnrk329jx0d0h2igc499xskfc46a5dqfxjym"
   }
  },
  {
@@ -72947,28 +73161,28 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20240225,
-    1740
+    20240818,
+    245
    ],
    "deps": [
     "dash",
     "loopy"
    ],
-   "commit": "eeebd2713d636b3cf08c6af22f46d23b9aa06592",
-   "sha256": "104vwcxcypib6w8706x27szdc2a40mcbz7kakkpk8qhvg5an6gq3"
+   "commit": "80a30903628bc8de36c51c966e6cf5b114001e47",
+   "sha256": "1yxgv2g42q3nqn24mnrk329jx0d0h2igc499xskfc46a5dqfxjym"
   },
   "stable": {
    "version": [
     0,
-    12,
-    1
+    13,
+    0
    ],
    "deps": [
     "dash",
     "loopy"
    ],
-   "commit": "c7a9660df036ca3ba947fb877c0a05589d95f658",
-   "sha256": "02g4ic394jwbaskyy2knahf2x2jig1y98cpgfasf3gvl6gkhsk2p"
+   "commit": "80a30903628bc8de36c51c966e6cf5b114001e47",
+   "sha256": "1yxgv2g42q3nqn24mnrk329jx0d0h2igc499xskfc46a5dqfxjym"
   }
  },
  {
@@ -73191,15 +73405,15 @@
   "repo": "emacs-lsp/lsp-haskell",
   "unstable": {
    "version": [
-    20240705,
-    832
+    20240729,
+    1637
    ],
    "deps": [
     "haskell-mode",
     "lsp-mode"
    ],
-   "commit": "1d15706321ac86ce2275442fe67c2778ecb567a6",
-   "sha256": "0y56l4ln8l5cg2jidr2vvr3ri729si88yfpfv72zf5dmzvyhlgar"
+   "commit": "85a82c9cf4a7ed4be339e80a98cf41cbf2c999d3",
+   "sha256": "1r4dvmhl7hq841l0iil2q2rjyzqipkk3sp9lrdb0f04p2wl3pzx4"
   }
  },
  {
@@ -73386,15 +73600,15 @@
   "repo": "ROCKTAKEY/lsp-latex",
   "unstable": {
    "version": [
-    20240324,
-    1218
+    20240803,
+    1436
    ],
    "deps": [
     "consult",
     "lsp-mode"
    ],
-   "commit": "30e5ee2a387bee7b320564d402b3e587cdae536c",
-   "sha256": "0zfg35mq3a1550l2ds6wg5flxc04fq600apz3z5zfq58qqdiah8k"
+   "commit": "2f45606dce911ebc45a42cbbaa01973b8caff4ec",
+   "sha256": "1wslncvjrcvw7xjjpiyfy8avn30xa2n7jv01lqp66s0jmg7f9pln"
   },
   "stable": {
    "version": [
@@ -73495,8 +73709,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20240711,
-    212
+    20240817,
+    1400
    ],
    "deps": [
     "dash",
@@ -73507,8 +73721,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "52987755175042b9569e32d72ae29eba119020d6",
-   "sha256": "0sj9by3xnpc8xdj7df3x2lfkv32hwq9bakcdyyjhzaydkivsqd6s"
+   "commit": "12befaabe4a1bf8a548bc820faa192be8ee89533",
+   "sha256": "1p0sbcip9vzds2cpcq5r6zqnfn5g84gl9dmmkpgaws403cwz9fia"
   },
   "stable": {
    "version": [
@@ -73801,16 +74015,16 @@
   "repo": "emacs-lsp/lsp-sonarlint",
   "unstable": {
    "version": [
-    20240628,
-    2255
+    20240806,
+    305
    ],
    "deps": [
     "dash",
     "ht",
     "lsp-mode"
    ],
-   "commit": "043bda7b2210440169a4a551e16ae9a093a14589",
-   "sha256": "00f6sm8z54jl2vka5nyx73qh7lq3d1j565w1jxy98jfvxfjw8jq1"
+   "commit": "ad668f7451664c901f798878534d85dd5e09a4a8",
+   "sha256": "15hsgbansrl08i6rbw5hkl3jqva4jwhlj1rlv33vxfkhkamv0krs"
   },
   "stable": {
    "version": [
@@ -73988,10 +74202,10 @@
  },
  {
   "ename": "lurk-mode",
-  "commit": "4d2e408fe6728027e9b54e944c5c252e3fa5c25e",
-  "sha256": "1khsl69wm3b90ydxks1rc1rii9yzpj8b7ms1lpf0g1d6a6grkfx6",
+  "commit": "8399712211a0fb927970917aec906a97488d00fb",
+  "sha256": "09djfy6d0929csx6f32klm4p41rc6gvr01g60wjiyg7yycw1r4fr",
   "fetcher": "github",
-  "repo": "lurk-lab/lurk-emacs",
+  "repo": "argumentcomputer/lurk-emacs",
   "unstable": {
    "version": [
     20230120,
@@ -74279,14 +74493,14 @@
   "repo": "amake/macports.el",
   "unstable": {
    "version": [
-    20240321,
-    2352
+    20240814,
+    1020
    ],
    "deps": [
     "transient"
    ],
-   "commit": "a5ef9d69ff04f5dc62c5a48c5119d96ab3e4d62a",
-   "sha256": "1qwpj4qmq31270r0n17dfkwskxcyd5ysg78f2yggb9zfk5vvdn1d"
+   "commit": "594b0dcd596464270d5e954d7c78015df2132c33",
+   "sha256": "1i6kh84z7cifyb5h0a0p2sajbq6xyqm4pbf9pspqxphgmaspi2mp"
   }
  },
  {
@@ -74451,38 +74665,38 @@
   "repo": "roadrunner1776/magik",
   "unstable": {
    "version": [
-    20240521,
-    1419
+    20240814,
+    914
    ],
    "deps": [
     "compat"
    ],
-   "commit": "51ec2d21e4d68fc549d2022f86a882e090541ec3",
-   "sha256": "1mxpwx1n537gjhb09h8d8mnf8ra5qlcnn13260447xk7z620sh8l"
+   "commit": "e4b0ab1e97095973e7c40fed20e3acbfa1172823",
+   "sha256": "1mkikn2wx32c1q7dbdnrr8r2sd02k4id5803lv7lbgc4h6q0n424"
   },
   "stable": {
    "version": [
     0,
     3,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6ac83927a6c294619bb99cb1ceb2ecf352498599",
-   "sha256": "0x70dd12w0p44c7b5273fwi51sr2giqcl230170v8vk9rn73p12i"
+   "commit": "dfbb5482b18633adf9790599f415aa5c507228ca",
+   "sha256": "15kshz11g2h6d13vpayhl9p3d95qm253s5knhhlwxm8yykw94pp4"
   }
  },
  {
   "ename": "magit",
-  "commit": "40dc61c315a69179487aa14e93acd48aa24d0008",
-  "sha256": "0c3gkp4l3y10gj6231w3x6zg5ybkfal4dp7hvjynaspgq5qkfsx5",
+  "commit": "3126dac37def07fcaa667a325ee79349fb80d285",
+  "sha256": "1fk4h891k1w6q0v6bbwlisfb0wc0pmyh2jxdf23v7crd2fc36wcc",
   "fetcher": "github",
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20240711,
-    2313
+    20240819,
+    2250
    ],
    "deps": [
     "compat",
@@ -74493,24 +74707,26 @@
     "transient",
     "with-editor"
    ],
-   "commit": "7b4ab4348ea9ab1022a2717c2bcada62575bf091",
-   "sha256": "1192369nkxb42mfv0bwbjmdmbyg4k624kw6xsycihm0xs7691kzz"
+   "commit": "6234c35d80e994ce93a98a958be99c367dc10171",
+   "sha256": "16qm1lmy0qw05nmwz7c0ymg9753wsp1yy7hwha918gy48m1j4ild"
   },
   "stable": {
    "version": [
-    3,
-    3,
+    4,
+    0,
     0
    ],
    "deps": [
+    "compat",
     "dash",
     "git-commit",
     "magit-section",
+    "seq",
     "transient",
     "with-editor"
    ],
-   "commit": "f44f6c14500476d918e9c01de8449edb20af4113",
-   "sha256": "0cxyvp2aav27znc7mf6c83q5pddpdniaqkrxn1r8dbgr540qmnpn"
+   "commit": "020aca7c9c4154dbc4a72acbd56165ecccea1bf1",
+   "sha256": "0xfwli031hk2c0f6gj6f5f7bd9awyq70dl2a1z8k2a1j9msg1s6k"
   }
  },
  {
@@ -74521,28 +74737,26 @@
   "repo": "magit/magit-annex",
   "unstable": {
    "version": [
-    20231210,
-    2140
+    20240811,
+    1850
    ],
    "deps": [
-    "cl-lib",
     "magit"
    ],
-   "commit": "056f0d4462cdccbd7bb7589994da7fef9de766da",
-   "sha256": "1fwy7q03d8q1hnwnd86pygpf9l4lgfgslp6claxsyp840ibrxq5z"
+   "commit": "9db0bc61461f222106c7ae3d8cd6d3de1f1b143f",
+   "sha256": "0gbrn80xcwhfav962hjv6lhx444b81jknzj22zb8d5piqfpg8rvc"
   },
   "stable": {
    "version": [
     1,
-    8,
-    1
+    9,
+    0
    ],
    "deps": [
-    "cl-lib",
     "magit"
    ],
-   "commit": "018e8eebd2b1e56e9e8c152c6fb249f4de52e2d8",
-   "sha256": "1amr2c08mq1nnn6k66mgz4rzyni4np7gxm96g4qyla2cbfbachgk"
+   "commit": "9db0bc61461f222106c7ae3d8cd6d3de1f1b143f",
+   "sha256": "0gbrn80xcwhfav962hjv6lhx444b81jknzj22zb8d5piqfpg8rvc"
   }
  },
  {
@@ -74858,26 +75072,26 @@
   "repo": "magit/magit-imerge",
   "unstable": {
    "version": [
-    20230522,
-    1054
+    20240811,
+    1933
    ],
    "deps": [
     "magit"
    ],
-   "commit": "b7cfe49a197c2cf5948109921e053711b156389d",
-   "sha256": "0hh73aq6afixq3wqc7fcrbj9jxvwllwyfxnd0k1b5dx2q02nrxyv"
+   "commit": "e9955c3b4dac2661f67d9882ed3367471e529cfc",
+   "sha256": "0wv37c6rjnmvba14p1zw2fvs698fxj3ka9nhlk1d7bg6wsyscr99"
   },
   "stable": {
    "version": [
     1,
-    2,
+    3,
     0
    ],
    "deps": [
     "magit"
    ],
-   "commit": "1ee213d7fa1536c86c128d09946b44ededbfac9c",
-   "sha256": "1virc4ps25nwv8jkyvlb4ylxpcz676bfw449izaly97f2f2a91hk"
+   "commit": "a4981f6944ff341c1b60b7b47babea625ec37d99",
+   "sha256": "15a66fv53wls4jldbgh6gycpabx7wnpg7x2dpllv3x1qv2159nnz"
   }
  },
  {
@@ -75066,33 +75280,36 @@
  },
  {
   "ename": "magit-section",
-  "commit": "2133b10c735ce47fc8d8ff8c51f29ec4b13982a3",
-  "sha256": "0p7x5s6sr9d7v633hqkp36iq601323vkr07402c563rs3a7anarx",
+  "commit": "3126dac37def07fcaa667a325ee79349fb80d285",
+  "sha256": "0jagkxhk7yr5hl6gfxknhk86nghyxm2wp89252r3d0mzf0p6gpsf",
   "fetcher": "github",
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20240710,
-    2125
+    20240819,
+    2250
    ],
    "deps": [
     "compat",
-    "dash"
+    "dash",
+    "seq"
    ],
-   "commit": "804c623cf6fa50a291273f582e3355fde408239b",
-   "sha256": "0ml7vg70c7yqn3qy4zjx17psk0cfxp8nj8ck90y9piq6a1kpxwdg"
+   "commit": "6234c35d80e994ce93a98a958be99c367dc10171",
+   "sha256": "16qm1lmy0qw05nmwz7c0ymg9753wsp1yy7hwha918gy48m1j4ild"
   },
   "stable": {
    "version": [
-    3,
-    3,
+    4,
+    0,
     0
    ],
    "deps": [
-    "dash"
+    "compat",
+    "dash",
+    "seq"
    ],
-   "commit": "f44f6c14500476d918e9c01de8449edb20af4113",
-   "sha256": "0cxyvp2aav27znc7mf6c83q5pddpdniaqkrxn1r8dbgr540qmnpn"
+   "commit": "020aca7c9c4154dbc4a72acbd56165ecccea1bf1",
+   "sha256": "0xfwli031hk2c0f6gj6f5f7bd9awyq70dl2a1z8k2a1j9msg1s6k"
   }
  },
  {
@@ -75182,26 +75399,26 @@
   "repo": "magit/magit-tbdiff",
   "unstable": {
    "version": [
-    20220527,
-    2213
+    20240811,
+    1938
    ],
    "deps": [
     "magit"
    ],
-   "commit": "55e6443710def357f3f78eea27d5bbe023d868f5",
-   "sha256": "0ypkawcp964r9rx8bl3hppcvkkngljyhy1kpfvfxmqalgy2wr9ig"
+   "commit": "03cb872f00dd7fc868de0c8d7661803b5d011aa0",
+   "sha256": "1xmkdd8fg3rw5xhxhrilll5fqzhb2xr15qrjrcbblpnzn9zl5rvk"
   },
   "stable": {
    "version": [
     1,
-    1,
-    1
+    2,
+    0
    ],
    "deps": [
     "magit"
    ],
-   "commit": "ae9345d867539a4c5c635be04df2e26468444da8",
-   "sha256": "1klns192jlp0ba9gklkkjjhl33k7dha0ircpm4d11y8vcy3c3zh3"
+   "commit": "e8219d2db176bfccb1aa485c9ae91743c33ada0e",
+   "sha256": "1jh6wspb6ijmkqvyaswqj60ixpgjj2ijcf0b53q48pfs5dwc97p4"
   }
  },
  {
@@ -75900,25 +76117,25 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20240710,
-    953
+    20240813,
+    701
    ],
    "deps": [
     "compat"
    ],
-   "commit": "40534231fd2805aa17ba3c59fd57e6a34b5a526b",
-   "sha256": "0jvd8vjhwvjv9f2h16dqc3c8ax3mdcfak5lik0p8m8kfzrb4grl1"
+   "commit": "c34fdacce64168cb20d710a87e66cc9d1f795a82",
+   "sha256": "11d1rf0yanknf85vrn0qp6flfrscx82zz3j0czypbgdqxcqjj08y"
   },
   "stable": {
    "version": [
     1,
-    6
+    7
    ],
    "deps": [
     "compat"
    ],
-   "commit": "58eb5fd6e5cc21b12c5455ae69e7ae93579647bc",
-   "sha256": "196gjpmzra9azhrnvlhx50dlc59390hq4wxn0f9m4n86ig4i5dr0"
+   "commit": "7a7f3363d042d1bf43ae697f4401638ed18230a5",
+   "sha256": "1y79fhki7wbfaw24n5n5w80yvchj1ncz74yvfbgf7sna2ngz4yih"
   }
  },
  {
@@ -76042,11 +76259,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20240626,
-    826
+    20240716,
+    249
    ],
-   "commit": "8aab017f4790f7a1e0d8403239cce989c88412f6",
-   "sha256": "11922fkzsglvmfqzz0vzkg6w7q83qb0fkv2q7xlp1xi995041wqp"
+   "commit": "8a7773f87733866a961ea4c518a4a2f283f21970",
+   "sha256": "0nm6s8bw390zynwx4agc11gzqj515sxpzjqyih22lxlf4mmwmqqy"
   },
   "stable": {
    "version": [
@@ -76387,28 +76604,28 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20240701,
-    1604
+    20240816,
+    709
    ],
    "deps": [
     "persist",
     "request"
    ],
-   "commit": "a191fb5f3fb118892845792fe34ab41d98ccdf53",
-   "sha256": "1365n7nswh7f6py82hkb5qd9fhl6mdr0jcpnbzsx0mc75vpyjvl8"
+   "commit": "3443b49c55f65ae8e0b07e93e1e0299ce1bf8ed6",
+   "sha256": "0564nylzj5ysjma3vnphga6ngds2s9x4410qg3yqgy5caxkpz321"
   },
   "stable": {
    "version": [
     1,
     0,
-    24
+    25
    ],
    "deps": [
     "persist",
     "request"
    ],
-   "commit": "a191fb5f3fb118892845792fe34ab41d98ccdf53",
-   "sha256": "1365n7nswh7f6py82hkb5qd9fhl6mdr0jcpnbzsx0mc75vpyjvl8"
+   "commit": "45903de823d3c6b46c4aa694112e9f5429e1a3f9",
+   "sha256": "02ykj4hyddd5p0idl8gvgl9q770vni69xsza99y3rpyilc2a8r66"
   }
  },
  {
@@ -76442,16 +76659,16 @@
   "repo": "matsievskiysv/math-preview",
   "unstable": {
    "version": [
-    20240519,
-    740
+    20240801,
+    513
    ],
    "deps": [
     "dash",
     "json",
     "s"
    ],
-   "commit": "7c12235c7f8bb1af0e712a8bfa77f1f2635d964a",
-   "sha256": "0ia9ca9nlq7wjzwk7h1q0kw00avifmc86v0yimn04p21zv3bg45n"
+   "commit": "a2ca3c175468ceaf02bab6cdfd8ef016bda2b98d",
+   "sha256": "0hdd8fdgmnz3lyy1kfycb5lsy9pzdw3zp8z9arw6n7cwlzcz9fd3"
   },
   "stable": {
    "version": [
@@ -76898,11 +77115,11 @@
   "repo": "jojojames/media-thumbnail",
   "unstable": {
    "version": [
-    20220827,
-    2325
+    20240816,
+    458
    ],
-   "commit": "14e626fe7ee714ab45c9e636d00a26e89aa2832a",
-   "sha256": "09h491hkpisk8nsi96v58glfxi1iidv1ajfy86fx7zrbwcwkfh9g"
+   "commit": "190632c1d6cc2ab94031d57e0c24412a4698faf0",
+   "sha256": "1bj4l8yb383m2b43i514044yjpgh27v69gvm71a08n7r4hhdhbpr"
   }
  },
  {
@@ -77132,11 +77349,11 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20240712,
-    2221
+    20240809,
+    1843
    ],
-   "commit": "369014fd92e44f4cec54a78fa9be11d35b44f277",
-   "sha256": "0aj3hhdff5vbp97j09ch5ajdhdmnvr0gbj0f2xibqxyb8k1pp9jk"
+   "commit": "0611eba87ae3e86d19e2c4f50988ff2ec935f830",
+   "sha256": "1my99kfidqvdnd4b2jckwsrwh7lx513zbd8g06lqy6gfqf5qxksg"
   },
   "stable": {
    "version": [
@@ -77682,8 +77899,8 @@
   "repo": "danielsz/meyvn-el",
   "unstable": {
    "version": [
-    20240628,
-    2350
+    20240818,
+    2247
    ],
    "deps": [
     "cider",
@@ -77694,13 +77911,13 @@
     "projectile",
     "s"
    ],
-   "commit": "f2b809da1d1bf66f1a215a0e5c64f95d10118b76",
-   "sha256": "1zcckiqk046lbc059jxkh94sjicpvpsf1xkgi8i73rds2xxjyvpk"
+   "commit": "c72e41cff7b03e263fc2b850b7e0b6ddbf2267b0",
+   "sha256": "13b3nvw1f7cb2cxbp94f8il7j01kkjh4jmv0hz0p26zzqabn8x8g"
   },
   "stable": {
    "version": [
     1,
-    3
+    4
    ],
    "deps": [
     "cider",
@@ -77711,8 +77928,8 @@
     "projectile",
     "s"
    ],
-   "commit": "f2b809da1d1bf66f1a215a0e5c64f95d10118b76",
-   "sha256": "1zcckiqk046lbc059jxkh94sjicpvpsf1xkgi8i73rds2xxjyvpk"
+   "commit": "62802ab42ee021f89f980bd3de3e1336ad760944",
+   "sha256": "0821sk0mq1602mk3hp7igcafp8fpfg586nk41iz9syc06xbh0if7"
   }
  },
  {
@@ -77777,11 +77994,11 @@
   "repo": "ROCKTAKEY/mic",
   "unstable": {
    "version": [
-    20230725,
-    1139
+    20240806,
+    1655
    ],
-   "commit": "95dcc9fa306f579e8de6e417839841efe88ae1fc",
-   "sha256": "19v6q0knrkzchis3bax4h9szbiqxfk0fm83sy0zvd1gqh8jlpfh7"
+   "commit": "f552ddf397e899e9c2b96ef4e56a08cc8804a1c5",
+   "sha256": "0j8dpsj5i519i5imsg5s4bs25r050ha5b1db3r8rx7d6xa4325dn"
   },
   "stable": {
    "version": [
@@ -77935,14 +78152,14 @@
   "repo": "countvajhula/mindstream",
   "unstable": {
    "version": [
-    20240519,
-    1715
+    20240803,
+    126
    ],
    "deps": [
     "magit"
    ],
-   "commit": "ae8b10b077d71de5e8ad966e03527e8d55b3e18d",
-   "sha256": "17f68h5ibn3klcfj570fprx7n9q59x8wjwdbzzhry2c7g9ay94nl"
+   "commit": "6a7d7b4fe496ff6bec27d52addd23947f81cb843",
+   "sha256": "05gpmaqb54xxy38lxaarh6l6i2hnyg1mh2ycsh8bxaiklslavzm6"
   },
   "stable": {
    "version": [
@@ -77997,15 +78214,15 @@
   "repo": "liuyinz/mini-echo.el",
   "unstable": {
    "version": [
-    20240612,
-    1328
+    20240816,
+    2131
    ],
    "deps": [
     "dash",
     "hide-mode-line"
    ],
-   "commit": "802321f0658b364d4e9d90a4ac43959d46048015",
-   "sha256": "1jkv1bhgiznxaj1jy8si505k86179wdnwipcqr2bgqckpr5dg7rk"
+   "commit": "3f97d443554a7e98b68e541e2886f8a64f54d8b2",
+   "sha256": "0pjpa7cf372ps680isrqpnfz0ayzp88gikgm4a8grsx6wf9qgd3s"
   },
   "stable": {
    "version": [
@@ -78228,26 +78445,26 @@
   "repo": "tarsius/minions",
   "unstable": {
    "version": [
-    20240618,
-    1732
+    20240805,
+    1422
    ],
    "deps": [
     "compat"
    ],
-   "commit": "4566325917791b878430526f42349a644b03089d",
-   "sha256": "1m51amzflq3l8x02azwjri721zf6aj0q4sld266j7fcyp24wwk1g"
+   "commit": "413b95a0d1c7c10d0f8d440d1982062b73d5ea4a",
+   "sha256": "10pxhsl9yr1nkbkhhvz5iq1q2dbcl315b6q02v23wmns66a9akya"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "4566325917791b878430526f42349a644b03089d",
-   "sha256": "1m51amzflq3l8x02azwjri721zf6aj0q4sld266j7fcyp24wwk1g"
+   "commit": "413b95a0d1c7c10d0f8d440d1982062b73d5ea4a",
+   "sha256": "10pxhsl9yr1nkbkhhvz5iq1q2dbcl315b6q02v23wmns66a9akya"
   }
  },
  {
@@ -78750,20 +78967,20 @@
   "repo": "DCsunset/modaled",
   "unstable": {
    "version": [
-    20240511,
-    1540
+    20240728,
+    1414
    ],
-   "commit": "c7259e3e91fc8de4f17b2de9c83a12e855ae7932",
-   "sha256": "1vqfz3dcwlcmla8smwwn9r3kp859d10946zgab9y2x8zzidz7702"
+   "commit": "9a60234760b937728ebdec42b378edf99f29a484",
+   "sha256": "15s7brlab3whfsn1rj057q4626shlkss3bz3369yj1g0wzjb5waj"
   },
   "stable": {
    "version": [
     0,
-    8,
-    4
+    9,
+    1
    ],
-   "commit": "c7259e3e91fc8de4f17b2de9c83a12e855ae7932",
-   "sha256": "1vqfz3dcwlcmla8smwwn9r3kp859d10946zgab9y2x8zzidz7702"
+   "commit": "9a60234760b937728ebdec42b378edf99f29a484",
+   "sha256": "15s7brlab3whfsn1rj057q4626shlkss3bz3369yj1g0wzjb5waj"
   }
  },
  {
@@ -78851,26 +79068,26 @@
   "repo": "tarsius/mode-line-debug",
   "unstable": {
    "version": [
-    20240618,
-    1733
+    20240805,
+    1423
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b6d2821a84646d484a34b45c10bb1630bf001d0b",
-   "sha256": "1d9glgap2si4llgxl2hrbs2hbp34n11l9j076kfx73adznyyxjpj"
+   "commit": "a88406d1a999107610a765550c3bc4d64850f8a0",
+   "sha256": "07mbq8psd5mzsqigdvjk5hdc8kbppfghg976p5nqq4xfy3p6n0v9"
   },
   "stable": {
    "version": [
     1,
     4,
-    3
+    4
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b6d2821a84646d484a34b45c10bb1630bf001d0b",
-   "sha256": "1d9glgap2si4llgxl2hrbs2hbp34n11l9j076kfx73adznyyxjpj"
+   "commit": "a88406d1a999107610a765550c3bc4d64850f8a0",
+   "sha256": "07mbq8psd5mzsqigdvjk5hdc8kbppfghg976p5nqq4xfy3p6n0v9"
   }
  },
  {
@@ -78881,11 +79098,11 @@
   "repo": "ideasman42/emacs-mode-line-idle",
   "unstable": {
    "version": [
-    20240421,
-    623
+    20240801,
+    1318
    ],
-   "commit": "3bc67905ea3349ec20d4c537a0c5f2e833b9e905",
-   "sha256": "03z1940h3p5hlmgl0n82im4hn04rcmw4xwq3ygmqg999l10dcr2c"
+   "commit": "f1224688be854183ebe939876f6ac8372d3e9679",
+   "sha256": "1042ma7c6hbb2shi2m834c7aajk2qbygxdl4fhnp20ipf1gqchbw"
   }
  },
  {
@@ -79025,11 +79242,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20240709,
-    638
+    20240811,
+    502
    ],
-   "commit": "a9f709e3448ff3def66328db74f5ca41366da957",
-   "sha256": "1ybhq9xpm3p7h9nk2a9069b7sw8v0qvwjjk1447gf26p5ah39dgl"
+   "commit": "3002f6fb64e147ece4284880ffa93c6c3baa0e75",
+   "sha256": "15sv711y34h6w5lzbkyvvbyh5j02288p5iqj3jngl1qsdz7xb79m"
   },
   "stable": {
    "version": [
@@ -79049,11 +79266,11 @@
   "repo": "kuanyui/moe-theme.el",
   "unstable": {
    "version": [
-    20240430,
-    1601
+    20240716,
+    854
    ],
-   "commit": "6df0d99a1a2006b218282f15d84609b88478ca7a",
-   "sha256": "1rshp0n9nhnapp2glds6zrnp2l4nv93s0kxb8iqjr5n6a9x6m68y"
+   "commit": "4b3642157bfe9a9268310d321cfe67c8c236b5e1",
+   "sha256": "1smhp76aimy192s930d5pxpz4awbp1y0400vdzhqd5ii3q69ssb3"
   },
   "stable": {
    "version": [
@@ -79387,26 +79604,26 @@
   "repo": "tarsius/moody",
   "unstable": {
    "version": [
-    20240618,
-    1736
+    20240805,
+    1425
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7f7d390bd082c0786cc52618866905f28e31ec98",
-   "sha256": "1pj1gpwmwl5affnvwb8ckx4xl9vm7xs8bn1xncsr0m8aamv2rh03"
+   "commit": "2f249978531ff1ec9f601c1e8f2ce83a1b50520e",
+   "sha256": "1dgamndly8lbjwzb4435v99izabdir9fbx31sm9bh1c5yqdka6cp"
   },
   "stable": {
    "version": [
     1,
     1,
-    0
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7f7d390bd082c0786cc52618866905f28e31ec98",
-   "sha256": "1pj1gpwmwl5affnvwb8ckx4xl9vm7xs8bn1xncsr0m8aamv2rh03"
+   "commit": "2f249978531ff1ec9f601c1e8f2ce83a1b50520e",
+   "sha256": "1dgamndly8lbjwzb4435v99izabdir9fbx31sm9bh1c5yqdka6cp"
   }
  },
  {
@@ -79417,11 +79634,11 @@
   "repo": "takaxp/moom",
   "unstable": {
    "version": [
-    20230722,
-    2037
+    20240802,
+    800
    ],
-   "commit": "54750aa2e3e9476375a32ef94714e22ece6e4039",
-   "sha256": "119jzkf3ccqrxrjxx5x32rgpl7nip9c333ypmssy4pmylpcqls73"
+   "commit": "b90adeff532b39568a84f04f72a1eb60dbe4b175",
+   "sha256": "1flsbrw431jd2gqnhw3hddgy5vgp1vm7vqr4617rr6hdiscgx6kd"
   },
   "stable": {
    "version": [
@@ -79514,26 +79731,26 @@
   "repo": "tarsius/morlock",
   "unstable": {
    "version": [
-    20240618,
-    1737
+    20240805,
+    1424
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c9b6fff41e72f27f5c93230e4f3649a2cfb447f0",
-   "sha256": "1jyh1yd1vkpma4wszaic0bxvqhzqxqdddj3ykr6pgw906l2iydxf"
+   "commit": "b75fe54906eaf70143526c3d74930c811c819aa0",
+   "sha256": "16hxkva618fy7kyvnkawbkfds80dd433nld18kb1m0pvzs4dv2ga"
   },
   "stable": {
    "version": [
     1,
     1,
-    0
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c9b6fff41e72f27f5c93230e4f3649a2cfb447f0",
-   "sha256": "1jyh1yd1vkpma4wszaic0bxvqhzqxqdddj3ykr6pgw906l2iydxf"
+   "commit": "b75fe54906eaf70143526c3d74930c811c819aa0",
+   "sha256": "16hxkva618fy7kyvnkawbkfds80dd433nld18kb1m0pvzs4dv2ga"
   }
  },
  {
@@ -79806,21 +80023,21 @@
   "repo": "google/mozc",
   "unstable": {
    "version": [
-    20240209,
-    1327
+    20240729,
+    1542
    ],
-   "commit": "c2fcbf6515c5884437977de46187c16a8cb7bb50",
-   "sha256": "0jggi6bnvl0xl82nvspszmagprcc6k2wqczmp5v1fax0kd7qxdnj"
+   "commit": "5e6abfe1853b080766def432b746a9bed79e54b0",
+   "sha256": "0r37j85xh1nf3279c7v6bafp82g4sxav7bfzw1lw8v67kg1l4flf"
   },
   "stable": {
    "version": [
     2,
-    29,
-    5374,
+    30,
+    5544,
     102
    ],
-   "commit": "c2fcbf6515c5884437977de46187c16a8cb7bb50",
-   "sha256": "0jggi6bnvl0xl82nvspszmagprcc6k2wqczmp5v1fax0kd7qxdnj"
+   "commit": "5e6abfe1853b080766def432b746a9bed79e54b0",
+   "sha256": "0r37j85xh1nf3279c7v6bafp82g4sxav7bfzw1lw8v67kg1l4flf"
   }
  },
  {
@@ -81268,11 +81485,11 @@
   "repo": "kenranunderscore/emacs-naga-theme",
   "unstable": {
    "version": [
-    20240607,
-    1946
+    20240715,
+    1925
    ],
-   "commit": "84b28f3f5dcdd03205d5ff4764704806019ff332",
-   "sha256": "14816rkx6xws5gx9az4g3dk06cg8wpa3zc2iixyr4q6qc9xbp6yq"
+   "commit": "cca6f1913cc899efaa59df52b8f09dd1a0768e20",
+   "sha256": "0a3fyzrv34k0q8df9iq4wqjsyqqxpvswndslakki6mkg3xl35f64"
   }
  },
  {
@@ -81940,14 +82157,14 @@
   "repo": "jaypei/emacs-neotree",
   "unstable": {
    "version": [
-    20230815,
-    219
+    20240721,
+    233
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "2b0cb8285352202c62b1e46a8aa265a5e4f9d966",
-   "sha256": "1ar32yv9mrvg2q0wdi3da9hzk70ml5jj7wjrcnnmhdmi4sigzjpg"
+   "commit": "599bd049a5d9cfab8a0d7ab7bec99d58b4581751",
+   "sha256": "0xa9kz5rhqidhfcpjp9m7l4pgprhwd3wfps0y9wfgddb61rh5klp"
   },
   "stable": {
    "version": [
@@ -81970,11 +82187,11 @@
   "repo": "rainstormstudio/nerd-icons.el",
   "unstable": {
    "version": [
-    20240524,
-    311
+    20240816,
+    1555
    ],
-   "commit": "3dac80b712fb3043ec2bd7510f587548074484a3",
-   "sha256": "1nf6hjjkp6r9cnf6gzb2hsxp1z638b04h4yl5gsl0knby3zpip1x"
+   "commit": "c3d641d8e14bd11b5f98372da34ee5313636e363",
+   "sha256": "0dmi01x8vk165i8161scqg3vmaspfih6pblr3iaw8ksp5ps1hnlf"
   },
   "stable": {
    "version": [
@@ -81994,14 +82211,15 @@
   "repo": "rainstormstudio/nerd-icons-completion",
   "unstable": {
    "version": [
-    20230430,
-    1611
+    20240731,
+    1213
    ],
    "deps": [
+    "compat",
     "nerd-icons"
    ],
-   "commit": "5cfee6ff1b9647c783bae944402d60440ce04cbb",
-   "sha256": "1kqjd2yvcnhivr0daj78ppxnz5cxb9cgrmnlxy1fighqp715g78d"
+   "commit": "426a1d7c29a04ae8e6ae9b55b0559f11a1e8b420",
+   "sha256": "03kkyxc9v38v1fc69xqc70gwvsq4pr8bgsk8f6is9z2w7p4y08sm"
   }
  },
  {
@@ -82581,11 +82799,11 @@
   "repo": "mrcnski/nimbus-theme",
   "unstable": {
    "version": [
-    20231227,
-    1644
+    20240819,
+    14
    ],
-   "commit": "09e6dcdd491c7aa5aa355e441a03492991830ad1",
-   "sha256": "1zi90ixnmgiwzclgji5l1w4qh9ib3lv2qkmjh2p2xrkivlq553b3"
+   "commit": "f184a3eaf61616a23c27147700bac883c4237fc4",
+   "sha256": "01711zjyfj21gjb7l9vwypfzk8gvkf1lx86ay2mkpb2r6xv8xnxm"
   },
   "stable": {
    "version": [
@@ -82804,6 +83022,24 @@
    "sha256": "01cc86wvlwl5sy758vcjhwwh1has4ng6sqyrsd5y610qahs8cbib"
   }
  },
+ {
+  "ename": "nixfmt",
+  "commit": "acc471786956d364ffd04630161e8c05e5cb98c5",
+  "sha256": "1b901cyn2q3zmgzldjwm0ymw7491kcdakbqp6lvhczyd4v2ww05p",
+  "fetcher": "github",
+  "repo": "purcell/emacs-nixfmt",
+  "unstable": {
+   "version": [
+    20240724,
+    1531
+   ],
+   "deps": [
+    "reformatter"
+   ],
+   "commit": "9c8a1c12320247a3fe643191b7574a3674fba317",
+   "sha256": "0jmficjx9hl7048pjwz72lj8344amlhndd1d6c3hjbjs6w19jl8i"
+  }
+ },
  {
   "ename": "nixos-options",
   "commit": "6846c7d86e70a9dd8300b89b61435aa7e146be96",
@@ -83017,14 +83253,14 @@
   "repo": "ranmaru22/no-clown-fiesta-theme.el",
   "unstable": {
    "version": [
-    20240708,
-    1611
+    20240725,
+    2030
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "857c6261b6047855c9ccb4e9af3ba6b456566fd5",
-   "sha256": "12d7fzax3nkn2mnhaq980zkfmwzy5spa2shgam7pq5y5ay0bi754"
+   "commit": "d97f521d4e29181af59412ac32de34ca487345d8",
+   "sha256": "0nf57jasppbnp0df968ikdqyk094qaxlsxwkcinq4572175lgq9h"
   }
  },
  {
@@ -83050,26 +83286,26 @@
   "repo": "emacscollective/no-littering",
   "unstable": {
    "version": [
-    20240624,
-    1447
+    20240812,
+    1522
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f45335ede7c1246f922816610139face112e236b",
-   "sha256": "010ldsn75xrbjj82115gxib150knj9q76k1jwpz1rd1alx0l16qj"
+   "commit": "d80f442c15a1e81ce939891bbb4497a0559831b9",
+   "sha256": "0mxy4gz53885kz4z4irni7hjigcmw16672fwwha33lyrd3822a4g"
   },
   "stable": {
    "version": [
     1,
     7,
-    0
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "9078334e44393696c78c6acb4484480fd4cf4b5d",
-   "sha256": "062fdryl8yhk6qcj1x98qa732d9lfn8x9dsa25ss11c5x3sywjv4"
+   "commit": "8658ff9a6f27512218fdbf7bba328917a27d5a47",
+   "sha256": "1ldsyzdnc79byg07j2fckh6m48iq8ffp19y6chhhi2dci35zard7"
   }
  },
  {
@@ -83519,11 +83755,11 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20240619,
-    1038
+    20240816,
+    2039
    ],
-   "commit": "b526c5ef0e1ae78380e68e5a24170542b884cbe3",
-   "sha256": "0is93vccnhz1gliiz6xh35xxwr2ginvgr094dkz5r920lhvc5s61"
+   "commit": "2355ff274d3694fc79c655bb45c61245fb9a9302",
+   "sha256": "0xipy48rpalnqp24dh424xl6d8vh8f6r5b31rwq5n5f23m9hz300"
   },
   "stable": {
    "version": [
@@ -83537,34 +83773,34 @@
  },
  {
   "ename": "notmuch-addr",
-  "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
-  "sha256": "1whfz41z60jw0v1kfg73b6myjqknff76i1ialqc1schpgm9lgnkc",
-  "fetcher": "sourcehut",
+  "commit": "a4d051294c52a3648e5555d007fafb166c8cb60b",
+  "sha256": "03h4ij4nqvlzmr72zzzx3sb7ckn24bgip056p7p3gs3f3n1icfr8",
+  "fetcher": "github",
   "repo": "tarsius/notmuch-addr",
   "unstable": {
    "version": [
-    20240618,
-    1830
+    20240805,
+    1915
    ],
    "deps": [
     "compat",
     "notmuch"
    ],
-   "commit": "fee2fbe426edad380104f8ef13e4e36f974c11d4",
-   "sha256": "025ggci10crs2gnkbp08ihfc9msybwspa767xisi6llnwl4i682y"
+   "commit": "0d07e6fc9aff0f632a0d8aa9bd91ffccbef34e3b",
+   "sha256": "19bln0zyzixzibd94m3fhpjdi1yg81hhzchlb12dr4qqllq2wrb7"
   },
   "stable": {
    "version": [
+    1,
     0,
-    2,
-    3
+    0
    ],
    "deps": [
     "compat",
     "notmuch"
    ],
-   "commit": "fee2fbe426edad380104f8ef13e4e36f974c11d4",
-   "sha256": "025ggci10crs2gnkbp08ihfc9msybwspa767xisi6llnwl4i682y"
+   "commit": "0d07e6fc9aff0f632a0d8aa9bd91ffccbef34e3b",
+   "sha256": "19bln0zyzixzibd94m3fhpjdi1yg81hhzchlb12dr4qqllq2wrb7"
   }
  },
  {
@@ -83629,68 +83865,68 @@
  },
  {
   "ename": "notmuch-maildir",
-  "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
-  "sha256": "0jl89a7524mn15m59z8hiblwxwly3k5l0vjrqh015qschm89cf46",
-  "fetcher": "sourcehut",
+  "commit": "763ce547a4d60099f9e0ba770e47c1b4e6e49389",
+  "sha256": "0v43r5820s8vgjinaicgxwy9vrbykap42nkbixiwp1rbjdmb8grr",
+  "fetcher": "github",
   "repo": "tarsius/notmuch-maildir",
   "unstable": {
    "version": [
-    20240618,
-    1831
+    20240805,
+    1916
    ],
    "deps": [
     "compat",
     "notmuch"
    ],
-   "commit": "b7183378f4a47c4717746c1f000f75a94c299ae6",
-   "sha256": "00b0jzb6k629bwnrci36wmi2s48cddqva3v8b0bwz2ik43ba8d0n"
+   "commit": "f723dd29c836e1288abb99958376a086b9f6197a",
+   "sha256": "1pk0fwz0jbxcfal0jfa73swpdlbg4y4gc1l7na9qk3c7zi6fid4j"
   },
   "stable": {
    "version": [
+    1,
     0,
-    2,
-    3
+    0
    ],
    "deps": [
     "compat",
     "notmuch"
    ],
-   "commit": "b7183378f4a47c4717746c1f000f75a94c299ae6",
-   "sha256": "00b0jzb6k629bwnrci36wmi2s48cddqva3v8b0bwz2ik43ba8d0n"
+   "commit": "f723dd29c836e1288abb99958376a086b9f6197a",
+   "sha256": "1pk0fwz0jbxcfal0jfa73swpdlbg4y4gc1l7na9qk3c7zi6fid4j"
   }
  },
  {
   "ename": "notmuch-transient",
-  "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
-  "sha256": "1xxwj8awlsdw05dr9x4vcvp5yw88dghb55frgrx7682zfr44z8h8",
-  "fetcher": "sourcehut",
+  "commit": "1cb71793a8fe81abd7c50155468494a361fa33fd",
+  "sha256": "1lwx95vvk0c25228xc5szzmcm65fwvybw3j2cjsjc056n6nmx2as",
+  "fetcher": "github",
   "repo": "tarsius/notmuch-transient",
   "unstable": {
    "version": [
-    20240618,
-    1832
+    20240805,
+    1916
    ],
    "deps": [
     "compat",
     "notmuch",
     "transient"
    ],
-   "commit": "c161fb66cfe148c046274f8efea23bdf7ccfc2f3",
-   "sha256": "0dchjhjfy7zfwap2k7bqp9rb5yiq14a8i1kbdxnlbbx38kywvpym"
+   "commit": "ee365ca56140ab9c4c2324cb3c42e9037b6fa240",
+   "sha256": "0rzxzp0zzh5j61gwn2sj26gnqdch2jnfqd7m179840h0ap46jl2l"
   },
   "stable": {
    "version": [
+    1,
     0,
-    2,
-    2
+    0
    ],
    "deps": [
     "compat",
     "notmuch",
     "transient"
    ],
-   "commit": "c161fb66cfe148c046274f8efea23bdf7ccfc2f3",
-   "sha256": "0dchjhjfy7zfwap2k7bqp9rb5yiq14a8i1kbdxnlbbx38kywvpym"
+   "commit": "ee365ca56140ab9c4c2324cb3c42e9037b6fa240",
+   "sha256": "0rzxzp0zzh5j61gwn2sj26gnqdch2jnfqd7m179840h0ap46jl2l"
   }
  },
  {
@@ -83701,14 +83937,14 @@
   "url": "https://depp.brause.cc/nov.el.git",
   "unstable": {
    "version": [
-    20240407,
-    1219
+    20240421,
+    2149
    ],
    "deps": [
     "esxml"
    ],
-   "commit": "9b7bef950d68c2518710c480729d6bb6026e9489",
-   "sha256": "10lxy18zs8bkld0ql75kdxdmbmr8h68lsk8a960iy3j1jg1rz1sn"
+   "commit": "66820c2c5bec54b080c9d7ed9e777611bae70776",
+   "sha256": "0vjpq9z7xckrgrwxzidhzy8y7kprc9x7m9fdj5gj3ygp86hhxs2c"
   },
   "stable": {
    "version": [
@@ -84488,14 +84724,26 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20240213,
-    1729
+    20240814,
+    938
    ],
    "deps": [
     "chatgpt-shell"
    ],
-   "commit": "2657079cb4d83d4fdcc0de4d5d225ed7e960ac9b",
-   "sha256": "0rm4mvd08vijw61ambbs9k0gc334iy5n2iaw886zpkyj5g4gngp5"
+   "commit": "6fb85746bd0d316c97e375dcc14eb5314778e74d",
+   "sha256": "1kkq4wxkhv7cgksjpbdzm0r9x17y3sra1zk6h0213w4fi20z06lc"
+  },
+  "stable": {
+   "version": [
+    1,
+    3,
+    1
+   ],
+   "deps": [
+    "chatgpt-shell"
+   ],
+   "commit": "6fb85746bd0d316c97e375dcc14eb5314778e74d",
+   "sha256": "1kkq4wxkhv7cgksjpbdzm0r9x17y3sra1zk6h0213w4fi20z06lc"
   }
  },
  {
@@ -84649,14 +84897,26 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20231129,
-    130
+    20240814,
+    938
+   ],
+   "deps": [
+    "dall-e-shell"
+   ],
+   "commit": "6fb85746bd0d316c97e375dcc14eb5314778e74d",
+   "sha256": "1kkq4wxkhv7cgksjpbdzm0r9x17y3sra1zk6h0213w4fi20z06lc"
+  },
+  "stable": {
+   "version": [
+    1,
+    3,
+    1
    ],
    "deps": [
     "dall-e-shell"
    ],
-   "commit": "f27fc3ff5d01db4bae3e5c22c4ec208e387b7af1",
-   "sha256": "17jra66ffa8slzm0y6n64nxxns6a1m3sbd4azrzrlyqx81qh26dz"
+   "commit": "6fb85746bd0d316c97e375dcc14eb5314778e74d",
+   "sha256": "1kkq4wxkhv7cgksjpbdzm0r9x17y3sra1zk6h0213w4fi20z06lc"
   }
  },
  {
@@ -85159,10 +85419,10 @@
  },
  {
   "ename": "ob-lurk",
-  "commit": "cda18b6b3759d6cb39fd83782635f6380d04ec0a",
-  "sha256": "19x4ajjamql1w483lwvim47rr5mpimyiv81m22mknly3piw9z8l9",
+  "commit": "8399712211a0fb927970917aec906a97488d00fb",
+  "sha256": "0ajy98lzgq2k4dz4m03qlxndy38xqyr4whhd33v97mqwgzsdrf7c",
   "fetcher": "github",
-  "repo": "lurk-lab/lurk-emacs",
+  "repo": "argumentcomputer/lurk-emacs",
   "unstable": {
    "version": [
     20221122,
@@ -85329,11 +85589,11 @@
   "repo": "rkiggen/ob-powershell",
   "unstable": {
    "version": [
-    20221227,
-    1106
+    20240718,
+    1429
    ],
-   "commit": "e514efa7fbbdac80082761580ed23fd5ae3abc5d",
-   "sha256": "1rkgrylcz07y1b5iyp0xh3bmckacwkm4x399lzl97i4cnpfl67s0"
+   "commit": "3f00ffdca27e52e0bac64d6616a4a3054f74a711",
+   "sha256": "154jmhdfnb1wwzxdp30ln3xza2cqq6y4j7cvchgs1banp36ddgnd"
   }
  },
  {
@@ -86157,26 +86417,26 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20240513,
-    956
+    20240808,
+    1328
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "08c44d4fd212a7433ad2f863299b5c1bdd87e23f",
-   "sha256": "19c7qx8lyiysm59fnlvzgj53phs8x0k36wwyvm845h42azrhha9k"
+   "commit": "3d6e504e13002c2eea12199fdbdd976650ed20a9",
+   "sha256": "1hp10aayvpyirfcvc3hq2s4srcgscnh3zhb8cvwc6qymm64grsy6"
   },
   "stable": {
    "version": [
     4,
-    24,
-    7
+    25,
+    0
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "08c44d4fd212a7433ad2f863299b5c1bdd87e23f",
-   "sha256": "19c7qx8lyiysm59fnlvzgj53phs8x0k36wwyvm845h42azrhha9k"
+   "commit": "3d6e504e13002c2eea12199fdbdd976650ed20a9",
+   "sha256": "1hp10aayvpyirfcvc3hq2s4srcgscnh3zhb8cvwc6qymm64grsy6"
   }
  },
  {
@@ -86221,36 +86481,36 @@
  },
  {
   "ename": "ol-notmuch",
-  "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
-  "sha256": "0hfqkx1mwszrk8ak27igh830hkcb47z12zghzzary7mi15fq9vbp",
-  "fetcher": "sourcehut",
+  "commit": "c13d67c87248b9af8f9d6265a8626a330f9d478c",
+  "sha256": "1vxi5i2pmvbdqzpa1ksavp7ngpnki0x6svah686k528h1rky8zlv",
+  "fetcher": "github",
   "repo": "tarsius/ol-notmuch",
   "unstable": {
    "version": [
-    20240618,
-    1833
+    20240805,
+    1917
    ],
    "deps": [
     "compat",
     "notmuch",
     "org"
    ],
-   "commit": "f58197816a6c7e2576696415aefad93bd778a224",
-   "sha256": "1hqppr7z3b9wwlsh5ahv3n3snqll6ipdczk47g72bihzjvg9fxyn"
+   "commit": "437aab56192ea86a52738fa5e9216c006df80bd0",
+   "sha256": "08anmfnk019d8xgmhxi1jhz3wlraz25f66k7rq3knn0lk8dgfm4w"
   },
   "stable": {
    "version": [
     2,
     0,
-    2
+    3
    ],
    "deps": [
     "compat",
     "notmuch",
     "org"
    ],
-   "commit": "f58197816a6c7e2576696415aefad93bd778a224",
-   "sha256": "1hqppr7z3b9wwlsh5ahv3n3snqll6ipdczk47g72bihzjvg9fxyn"
+   "commit": "437aab56192ea86a52738fa5e9216c006df80bd0",
+   "sha256": "08anmfnk019d8xgmhxi1jhz3wlraz25f66k7rq3knn0lk8dgfm4w"
   }
  },
  {
@@ -86333,20 +86593,20 @@
   "repo": "rnkn/olivetti",
   "unstable": {
    "version": [
-    20240519,
-    914
+    20240727,
+    431
    ],
-   "commit": "683a13adc4197af632b35484d2b58bdb1d6c9b5e",
-   "sha256": "1hww0900rfvfj43bn86ybzyc745js1xabp2whqd6dxajiklynky1"
+   "commit": "1a6a521273e70173af6dcf34e3c9f8bb97dd7afc",
+   "sha256": "0ngafkirgfhcq8vkphwd9z4whxwlv62y17a9ihav8f31v5d4kbm1"
   },
   "stable": {
    "version": [
     2,
     0,
-    5
+    6
    ],
-   "commit": "c5ca99bcffd3f92444c182622ff2c7f161a01fcf",
-   "sha256": "1v5f0glp0ggmmzzhaxlijc58w4ip1nlik9lx7rcl6symsqcmqmq1"
+   "commit": "1a6a521273e70173af6dcf34e3c9f8bb97dd7afc",
+   "sha256": "0ngafkirgfhcq8vkphwd9z4whxwlv62y17a9ihav8f31v5d4kbm1"
   }
  },
  {
@@ -87048,11 +87308,14 @@
   "repo": "oantolin/orderless",
   "unstable": {
    "version": [
-    20240711,
-    2002
+    20240717,
+    758
+   ],
+   "deps": [
+    "compat"
    ],
-   "commit": "178b0c55f2cb49f27cd972f731ea45e5d3aea262",
-   "sha256": "1pm4xaf7394gbjg5g9vwdn99ii7swvna88g40h1safhbbbc60ga6"
+   "commit": "49d1fdfb80b55699a00b11bc916ad29c0447039b",
+   "sha256": "0i18n5s52c98z1gjy7hd403f5bkdykifzpvfnchh90rgi24harng"
   },
   "stable": {
    "version": [
@@ -87204,14 +87467,14 @@
   "repo": "rksm/org-ai",
   "unstable": {
    "version": [
-    20240710,
-    155
+    20240806,
+    1340
    ],
    "deps": [
     "websocket"
    ],
-   "commit": "812b59f88851536ed3ded199fb55d303c16c7c12",
-   "sha256": "00f6k2gcglcr5mwdr3ixy5gazn2p1dnw3cvzsvzz870pl855f8fk"
+   "commit": "0184f063484cfd8079aa9aa30fa171a7a47f465e",
+   "sha256": "18y9c86zj88kijl205h34ra6kqqb5bljshng6sfr51833yjd4vc7"
   },
   "stable": {
    "version": [
@@ -87324,26 +87587,26 @@
   "repo": "awth13/org-appear",
   "unstable": {
    "version": [
-    20231127,
-    1052
+    20240716,
+    1413
    ],
    "deps": [
     "org"
    ],
-   "commit": "81eba5d7a5b74cdb1bad091d85667e836f16b997",
-   "sha256": "1jh2rdp7rx1hnsfky5di1amz8rc5jf0qlc5ykr09m5f9fpz9m9x6"
+   "commit": "32ee50f8fdfa449bbc235617549c1bccb503cb09",
+   "sha256": "1hfhnzhmbxrw4kz977s48x4nbq86vda5dvj00s2ima2i22b8l2z4"
   },
   "stable": {
    "version": [
     0,
     3,
-    0
+    1
    ],
    "deps": [
     "org"
    ],
-   "commit": "303fcc8d5d85a4ebff2798dab50b2ccc0255ea5f",
-   "sha256": "1pdf16agcjfzpjvz8kv39abir35rip93nkawxcpjjh4ywsdsbnm6"
+   "commit": "32ee50f8fdfa449bbc235617549c1bccb503cb09",
+   "sha256": "1hfhnzhmbxrw4kz977s48x4nbq86vda5dvj00s2ima2i22b8l2z4"
   }
  },
  {
@@ -87469,6 +87732,24 @@
    "sha256": "1kn1jsbv97ps280lcdx19d6hs7pvz7q9ng67xlb1kwjb680pa7rl"
   }
  },
+ {
+  "ename": "org-autoexport",
+  "commit": "7945b20761a1cfaf35876825c505c26d42178a6d",
+  "sha256": "01s2a0l243wlg0gc2mmx8z2w2n0mjd06281w280qrg4xsqprdglj",
+  "fetcher": "sourcehut",
+  "repo": "zondo/org-autoexport",
+  "unstable": {
+   "version": [
+    20240817,
+    623
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "effe8d6a90e3ab26a7da65e21593e721784b1be7",
+   "sha256": "16h3rlyxlh09d0j42nk1p1kklb1kgi16767j86nz9xqamfjz90kl"
+  }
+ },
  {
   "ename": "org-autolist",
   "commit": "ca8e2cdb282674b20881bf6b4fc49af42a5d09a7",
@@ -87752,14 +88033,14 @@
   "repo": "dengste/org-caldav",
   "unstable": {
    "version": [
-    20240525,
-    2231
+    20240714,
+    1732
    ],
    "deps": [
     "org"
    ],
-   "commit": "f406828d3945c434de13e8aa9f7707d3466aee1b",
-   "sha256": "05j098b74zkkibhl4h5pplnqf584py90lccsg7alnx0isgld28bx"
+   "commit": "9f4db50f06e787737581e9134164837216848fa6",
+   "sha256": "14vnnnysnqacsfpd6288s8x4g9vr90giy00vfp03gfbq5ni43v2k"
   },
   "stable": {
    "version": [
@@ -88102,14 +88383,14 @@
   "url": "https://repo.or.cz/org-contacts.git",
   "unstable": {
    "version": [
-    20240609,
-    1058
+    20240807,
+    733
    ],
    "deps": [
     "org"
    ],
-   "commit": "d0cb221502c9e104b6e3c358128b28761ffddb55",
-   "sha256": "12a5lmmblx644sav0jbhffqhw0ylqjwvy4p90wfy5ha4m4gkm279"
+   "commit": "f0a430442b2ae60035dcd74fc6a76299875694f3",
+   "sha256": "1xs8693dhji2fa8gn3j3fr4qvp1zad0g71f9qlrd3ynkhgdai2r3"
   }
  },
  {
@@ -88168,29 +88449,29 @@
   "url": "https://git.spwhitton.name/org-d20",
   "unstable": {
    "version": [
-    20230616,
-    754
+    20240726,
+    255
    ],
    "deps": [
     "dash",
     "s",
     "seq"
    ],
-   "commit": "5993e2b83831c1937eb70ef23629008218210d22",
-   "sha256": "131p7641n8v237nwvs84agvfl1h5nz53smq89k6fpl3ifkkicl6f"
+   "commit": "ad399cde0ee21adc67ed0c95ae20900fa936f008",
+   "sha256": "0l3814b0f3s35cspyim5q639f0jp6mw3ri2hqb1in6r2igacaq7d"
   },
   "stable": {
    "version": [
     0,
-    5
+    6
    ],
    "deps": [
     "dash",
     "s",
     "seq"
    ],
-   "commit": "e6149dcfbb6302d10109dd792fd0ffae7bfe2595",
-   "sha256": "129zdnz97h6px0yz0f0if4gw96zxmsg24xc8vg51crsazqqz8l3b"
+   "commit": "ad399cde0ee21adc67ed0c95ae20900fa936f008",
+   "sha256": "0l3814b0f3s35cspyim5q639f0jp6mw3ri2hqb1in6r2igacaq7d"
   }
  },
  {
@@ -89341,16 +89622,16 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20240713,
-    844
+    20240818,
+    400
    ],
    "deps": [
     "fb2-reader",
     "nerd-icons",
     "qrencode"
    ],
-   "commit": "73b74b9e5006934f1ef302142512f51396ae2761",
-   "sha256": "0cm33d57hygwk4rlvvzaqkkz4hz35i1pgs8apsymsf482hx3w0az"
+   "commit": "950095639fdac279022464e1f1efc602e704d1f0",
+   "sha256": "18fl3l5b69ar5sgj2mds5wvy31jzl0wha10cwks1pg4zs0drw0m8"
   },
   "stable": {
    "version": [
@@ -89510,20 +89791,20 @@
   "repo": "org-mime/org-mime",
   "unstable": {
    "version": [
-    20240129,
-    2327
+    20240818,
+    243
    ],
-   "commit": "9d4584651d89806b79d5993b286d32d6f70499a9",
-   "sha256": "0zvzb6gbls3zv0qkm5x1vjx0mp4fpg0qy049lq35gqvdw1haxlsp"
+   "commit": "468604b8404d3c7d6148be83a4cf308ee95d2cfb",
+   "sha256": "1ynvyaxmv1pr6ivqrcghba55rmqgcl4ygci6ygm4mghg8am9cwvp"
   },
   "stable": {
    "version": [
     0,
     3,
-    2
+    3
    ],
-   "commit": "cc00afcf0291633324364c1c83bfe2833cfdc1bf",
-   "sha256": "1w5z9irzk918mj75z5m0j2h8mms8v27x50kp7r3b01wblf0jd2zc"
+   "commit": "468604b8404d3c7d6148be83a4cf308ee95d2cfb",
+   "sha256": "1ynvyaxmv1pr6ivqrcghba55rmqgcl4ygci6ygm4mghg8am9cwvp"
   }
  },
  {
@@ -89605,25 +89886,25 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20240708,
-    2157
+    20240803,
+    1952
    ],
    "deps": [
     "compat"
    ],
-   "commit": "bf2cec740dcf41fe8b4cc1ecc537c4fc4c7e9403",
-   "sha256": "15lh3hlf9hgc2xjzr6p5myp512a9arfma3p9hlh7m10bhfpabxgb"
+   "commit": "e306c7df4985f77e5c4e2146900259a23a76c974",
+   "sha256": "0zvg7jqfgaaayw8x3bi704ad47kpk4g8hxxfsd5p0xhyhxkq528m"
   },
   "stable": {
    "version": [
     1,
-    3
+    5
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0b7af08548e586c0d3b0ca4a683253da407220d1",
-   "sha256": "0bk8mz3va5vwkkvgvq761bnm9id8sb70rnf3ydq62ap27k0ab967"
+   "commit": "e306c7df4985f77e5c4e2146900259a23a76c974",
+   "sha256": "0zvg7jqfgaaayw8x3bi704ad47kpk4g8hxxfsd5p0xhyhxkq528m"
   }
  },
  {
@@ -90490,28 +90771,28 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20240430,
-    1155
+    20240808,
+    1244
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "ceb5420fd5200c3b4165ffc71360d5388dba7d29",
-   "sha256": "1ibdcjma6km680ckygd55plwjn5aagf1bfw1sa4374715k4r7722"
+   "commit": "99cf6fffe606a8461c2f057b67ee34408a75a072",
+   "sha256": "02na8jxnncq98gkh3cqsikwjmang26yd9jm8irhd9rjnb2y2yyjn"
   },
   "stable": {
    "version": [
     3,
-    28,
-    2
+    32,
+    0
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "81cf9dfd3be4480bbaa6d0b6452ea38e8d4e45c0",
-   "sha256": "1qbp198xg8pkd9zdvapq8bdsxilgqqync8m3r1csg8nz8lbpkk1b"
+   "commit": "99cf6fffe606a8461c2f057b67ee34408a75a072",
+   "sha256": "02na8jxnncq98gkh3cqsikwjmang26yd9jm8irhd9rjnb2y2yyjn"
   }
  },
  {
@@ -90669,8 +90950,8 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20240610,
-    1833
+    20240802,
+    1213
    ],
    "deps": [
     "avy",
@@ -90686,8 +90967,8 @@
     "request",
     "s"
    ],
-   "commit": "7ab51359954648c20753f66039a33d3b4993eeed",
-   "sha256": "08y302fb5xbcg5sfxsf8xk956lr8qrvwmj5kfvbn9x0mc7v1jgmp"
+   "commit": "fd178abf12a85f8e12005d1df683564bdc534124",
+   "sha256": "0rdi1n4vay93xs7gwxxmivg3lq13sk10f0g505z0hagzcv2f48w7"
   },
   "stable": {
    "version": [
@@ -90763,15 +91044,15 @@
   "repo": "akirak/org-reverse-datetree",
   "unstable": {
    "version": [
-    20240619,
-    1307
+    20240802,
+    1519
    ],
    "deps": [
     "dash",
     "org"
    ],
-   "commit": "3ac9b35ebe872f5a619f2e6abe281df66ebbcfe0",
-   "sha256": "0lfr88wb98yh9fi2hnvd5f3xdcb1d480shqrcyg7gyqcvx64shii"
+   "commit": "d029e2263de23b19ed89f9757ad69b7cb33bda32",
+   "sha256": "08fh2qmzig3zw5106hhq55847b5cz9l2pl82cqsqbwf93ndflygk"
   },
   "stable": {
    "version": [
@@ -90835,8 +91116,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20240703,
-    1856
+    20240715,
+    1750
    ],
    "deps": [
     "dash",
@@ -90844,8 +91125,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "6644cb27a902b2ceeca89e83fde31e6ad01be79e",
-   "sha256": "05l15xfv1cdyqmqw2y6m1rb68y4h0g8f6lv6qzqlxim7w17ja10c"
+   "commit": "3e186a85520f02c1672150f62eb921bcad5d2c2d",
+   "sha256": "1sih11zgfjvy61pgd8x8cjqkwxyarh1wpn2r5z18ii6a3fmjhpj7"
   },
   "stable": {
    "version": [
@@ -90904,8 +91185,8 @@
   "repo": "ahmed-shariff/org-roam-ql",
   "unstable": {
    "version": [
-    20240503,
-    1845
+    20240721,
+    306
    ],
    "deps": [
     "magit-section",
@@ -90914,8 +91195,8 @@
     "s",
     "transient"
    ],
-   "commit": "f628fef081394f159f196f4350132aecb3edb8cc",
-   "sha256": "1ssxvy6y79f035whk9b8jg1vqsy6vymgq9yrzbxv06g5vsggvlh5"
+   "commit": "f5c367fea8693491215ac61b211e98aef8dfaeec",
+   "sha256": "09pj272x1w3fys84xld8v7gpya5syh70irxd98sf0x2bpsrsqfry"
   },
   "stable": {
    "version": [
@@ -90941,8 +91222,8 @@
   "repo": "ahmed-shariff/org-roam-ql",
   "unstable": {
    "version": [
-    20240503,
-    1845
+    20240721,
+    306
    ],
    "deps": [
     "org-ql",
@@ -90951,8 +91232,8 @@
     "s",
     "transient"
    ],
-   "commit": "f628fef081394f159f196f4350132aecb3edb8cc",
-   "sha256": "1ssxvy6y79f035whk9b8jg1vqsy6vymgq9yrzbxv06g5vsggvlh5"
+   "commit": "f5c367fea8693491215ac61b211e98aef8dfaeec",
+   "sha256": "09pj272x1w3fys84xld8v7gpya5syh70irxd98sf0x2bpsrsqfry"
   },
   "stable": {
    "version": [
@@ -91266,8 +91547,8 @@
   "repo": "ndwarshuis/org-sql",
   "unstable": {
    "version": [
-    20220621,
-    2252
+    20240819,
+    2145
    ],
    "deps": [
     "dash",
@@ -91275,14 +91556,14 @@
     "org-ml",
     "s"
    ],
-   "commit": "43376abf46b897a9a862cfcc1c087f4b8688634c",
-   "sha256": "0v2bbwxblzpkf57p6d5i0isia90jxw17p9aaslizpcybqsp3c3ha"
+   "commit": "3dbf11d692cf0d5e64235ad4041ed0b5a6775064",
+   "sha256": "0vfjj0854csra816040ihhlrsnxlaqnw3aqc18448ga7wbirrxs5"
   },
   "stable": {
    "version": [
-    3,
+    4,
     0,
-    4
+    0
    ],
    "deps": [
     "dash",
@@ -91290,8 +91571,8 @@
     "org-ml",
     "s"
    ],
-   "commit": "ea000131a6bfe2e22f3d9a65c0b0aeeab34434e3",
-   "sha256": "0v2bbwxblzpkf57p6d5i0isia90jxw17p9aaslizpcybqsp3c3ha"
+   "commit": "80bea9996de7fa8bc7ff891a91cfaff91111dcd8",
+   "sha256": "0vfjj0854csra816040ihhlrsnxlaqnw3aqc18448ga7wbirrxs5"
   }
  },
  {
@@ -91364,11 +91645,11 @@
   "repo": "bastibe/org-static-blog",
   "unstable": {
    "version": [
-    20240124,
-    1550
+    20240727,
+    718
    ],
-   "commit": "6459a46bd40abbfe21095504d229db0f66494e86",
-   "sha256": "061xnx36j1bapq60vsvi47a1619ndg0kg0yvfqm9d8g4a1mvay1p"
+   "commit": "34c9a60a00bce7ad70e7c6b28696edec5affcf06",
+   "sha256": "0g0y8w2i0hs9dywdpxv307gkqnpgyibzmi1sbbqxqj9m8gcib90k"
   },
   "stable": {
    "version": [
@@ -91417,8 +91698,8 @@
   "repo": "alphapapa/org-super-agenda",
   "unstable": {
    "version": [
-    20240630,
-    18
+    20240715,
+    1639
    ],
    "deps": [
     "compat",
@@ -91428,8 +91709,8 @@
     "s",
     "ts"
    ],
-   "commit": "17954dc4b064d7fb09719222045d31feae8aa923",
-   "sha256": "0bha2mfvfyz57lv02pkn0lk92qq7vmvxdpd43jfmcynzipia1b9p"
+   "commit": "05a710065af5ee4b3982f9619f864f7af12ca1d3",
+   "sha256": "1cy82dqamjxfr8clwk3r3pimvvmn7gkhxvzrnqdkbypzm7hpyd30"
   },
   "stable": {
    "version": [
@@ -91607,13 +91888,13 @@
   "unstable": {
    "version": [
     20240712,
-    439
+    443
    ],
    "deps": [
     "nerd-icons"
    ],
-   "commit": "52f09a8c363b75dd8554285e61025aeb9c0d945c",
-   "sha256": "1146x53j9yl38w1j04q2zxyk8ca2q4v4z8akxgd0vcxcalicyg4l"
+   "commit": "cda8ffcfaa2619dd40cfd4dbe93a74a0f3326aae",
+   "sha256": "1y581d7cpyxm1s1za1619i2adz6pp4i21qgrzgjcw8rn3rzd4vi0"
   }
  },
  {
@@ -92265,28 +92546,28 @@
   "repo": "p-snow/org-web-track",
   "unstable": {
    "version": [
-    20240628,
-    1032
+    20240720,
+    904
    ],
    "deps": [
     "enlive",
     "request"
    ],
-   "commit": "bca3a6e159b1b939906f9fc033c7a93e6be3c41c",
-   "sha256": "0wgv5ikgdp7m6lx2y0p6cxb7zcqdflr99ymk9fz105f2adnv7c6c"
+   "commit": "bd96a755ff7c76142d27d6da319252dde9a4c7d6",
+   "sha256": "0f3n06s1nqw5fvms9xcq23m4s7wzwpklbh77lmbhrw6hg883lgi5"
   },
   "stable": {
    "version": [
     0,
     0,
-    2
+    3
    ],
    "deps": [
     "enlive",
     "request"
    ],
-   "commit": "ee15faf47c308f37bfcfffe38e8f4ee55661af3e",
-   "sha256": "0g86fqn08lgxz71snfnbgmyihnfl50m0zr7ysh25w4b4bla234jy"
+   "commit": "eff66fc207411d5a5265d4ee5232f13d268f252f",
+   "sha256": "18san6d7acfgz4fsjsv3w9bsbf41svf8p08jrc7rkqjp07h7hnwk"
   }
  },
  {
@@ -92402,14 +92683,14 @@
   "repo": "ymherklotz/org-zettelkasten",
   "unstable": {
    "version": [
-    20240708,
-    1242
+    20240716,
+    2114
    ],
    "deps": [
     "org"
    ],
-   "commit": "ab31cf4436fabc7e44addf60f383a2ee6a4558e3",
-   "sha256": "06hn6j3rk279ys9k7izvm2176xm82y3j6hl3r4dqfg7ak3k52amp"
+   "commit": "b6ee54071f9653fb95a33491e2c0152efc3c61c8",
+   "sha256": "1cw54bads6bfir5rslmq8bffx7ks6cdhhhhq7lrn1s0p1v2fnvx6"
   },
   "stable": {
    "version": [
@@ -92600,11 +92881,11 @@
   "repo": "kostafey/organic-green-theme",
   "unstable": {
    "version": [
-    20231225,
-    149
+    20240731,
+    2058
    ],
-   "commit": "9b669465c875edd86289d017731880172dc08b9d",
-   "sha256": "0s0bdghcqddgi3a4cldldgw8rqqsax6smpsk198g5gmfnyaj1yfb"
+   "commit": "8ea2fea0aea27d67448440f22b4ccdf6f9e6e8f6",
+   "sha256": "0fz3qp6yqsjdn16siw73vjgc3m9ld536yrn0l8j1s0bkhby13xil"
   }
  },
  {
@@ -92683,21 +92964,21 @@
   "repo": "magit/orgit",
   "unstable": {
    "version": [
-    20240415,
-    1546
+    20240808,
+    1945
    ],
    "deps": [
     "compat",
     "magit",
     "org"
    ],
-   "commit": "ca3bf7aa20074e25fee37b71cfef127b93a3dde7",
-   "sha256": "1ml64ddahk6szbynzrjm4zglkxhv9lgmaipm6fysalx48nxqvshh"
+   "commit": "59d21fdb21f84238c3172d37fdd2446b753e98dc",
+   "sha256": "0864y78kvcvha0rx0pzrxlyivr65zk21ji4md757alw1lr4zf408"
   },
   "stable": {
    "version": [
-    1,
-    9,
+    2,
+    0,
     0
    ],
    "deps": [
@@ -92705,8 +92986,8 @@
     "magit",
     "org"
    ],
-   "commit": "4a585029875a1dbbe96d8ac157bd2fd02875f289",
-   "sha256": "00fkj88yddan80q8zbx0jy66d958srkm06jiy1nraamxqr15mmyz"
+   "commit": "59d21fdb21f84238c3172d37fdd2446b753e98dc",
+   "sha256": "0864y78kvcvha0rx0pzrxlyivr65zk21ji4md757alw1lr4zf408"
   }
  },
  {
@@ -92717,8 +92998,8 @@
   "repo": "magit/orgit-forge",
   "unstable": {
    "version": [
-    20240415,
-    1546
+    20240808,
+    1947
    ],
    "deps": [
     "compat",
@@ -92727,14 +93008,14 @@
     "org",
     "orgit"
    ],
-   "commit": "7b010465ab96bea6d380ae1cfbd7999d528f1de9",
-   "sha256": "0xqwzb7jmh7mlq4b6wk7kkhgwjwb399bv215bx2n3iq9bi2x6mv8"
+   "commit": "2718a6aaf0f64cb52c64c419053fbc80eb358c8d",
+   "sha256": "1xcv7kqsrv39rk8fjd2sbl2wrr8mdb6y1xipifki4q7mry1c6v6w"
   },
   "stable": {
    "version": [
-    0,
     1,
-    4
+    0,
+    0
    ],
    "deps": [
     "compat",
@@ -92743,8 +93024,8 @@
     "org",
     "orgit"
    ],
-   "commit": "8ba92a54aee9693b1bf03baf14f83550a7c89b18",
-   "sha256": "0b7266k8n2wby5qc6kdi4b9850mnf646bp6q8n8wbsss1mnwaf6z"
+   "commit": "2718a6aaf0f64cb52c64c419053fbc80eb358c8d",
+   "sha256": "1xcv7kqsrv39rk8fjd2sbl2wrr8mdb6y1xipifki4q7mry1c6v6w"
   }
  },
  {
@@ -92755,30 +93036,30 @@
   "repo": "tarsius/orglink",
   "unstable": {
    "version": [
-    20240618,
-    1835
+    20240805,
+    1431
    ],
    "deps": [
     "compat",
     "org",
     "seq"
    ],
-   "commit": "6d482393c45f52c793b7ccfac871c87937a58640",
-   "sha256": "00lxfn78768kwp1sxcafzpycarqi7a9zsy4p22cjbp9vi6l8qx7j"
+   "commit": "bc6135ef091c871b40e9fecd3126a177aed93e17",
+   "sha256": "1mmaaacpiwzd63qi9f7xi0giqn411vj0330wyxh5kgi5kls360ba"
   },
   "stable": {
    "version": [
     1,
     2,
-    3
+    4
    ],
    "deps": [
     "compat",
     "org",
     "seq"
    ],
-   "commit": "6d482393c45f52c793b7ccfac871c87937a58640",
-   "sha256": "00lxfn78768kwp1sxcafzpycarqi7a9zsy4p22cjbp9vi6l8qx7j"
+   "commit": "bc6135ef091c871b40e9fecd3126a177aed93e17",
+   "sha256": "1mmaaacpiwzd63qi9f7xi0giqn411vj0330wyxh5kgi5kls360ba"
   }
  },
  {
@@ -92848,11 +93129,11 @@
   "repo": "Artawower/orgnote.el",
   "unstable": {
    "version": [
-    20240516,
-    1842
+    20240814,
+    2021
    ],
-   "commit": "0b6ab72bede2fa757758016ae69db2cc8332fa2d",
-   "sha256": "0g05x2ns54c4vyx1rxspi8x7b1q5z8cib4k7qlm5wnbblccmbvk3"
+   "commit": "d2d0c8d16ea2dbcc29b79f9d4a48e03e90c3f57d",
+   "sha256": "02i54x889714ma1r5pifb8pbcr850rd2vz0ssd923rip5iljs5xz"
   },
   "stable": {
    "version": [
@@ -93104,25 +93385,25 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20240708,
-    2157
+    20240723,
+    2207
    ],
    "deps": [
     "compat"
    ],
-   "commit": "17dfc017cdb0cf21325a9e636fd23e912aea84b3",
-   "sha256": "17zk9mrh7w1bj0z0a95rfa41zp2a1lygf6khls77z58gfvffqfjk"
+   "commit": "25eede7272bb2b4c0b009add264ebb45ab2f3691",
+   "sha256": "10l9nhxmshar4swf62rqgzyvpx0fn0dsyjvfg9dd78nmfkagfkh8"
   },
   "stable": {
    "version": [
     1,
-    3
+    4
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5dffbc00e4acfcddc13677f3b76a65dc3b6aee30",
-   "sha256": "1dr0415xr7a2h4y4zpjkh0hrrcfw4sa55y8y98131h2n5fzhd5sx"
+   "commit": "25eede7272bb2b4c0b009add264ebb45ab2f3691",
+   "sha256": "10l9nhxmshar4swf62rqgzyvpx0fn0dsyjvfg9dd78nmfkagfkh8"
   }
  },
  {
@@ -93386,6 +93667,30 @@
    "sha256": "09649ahqjp8kgi89s93qfqz3f27sf28qdmd8nyramz1yppklfia2"
   }
  },
+ {
+  "ename": "outline-indent",
+  "commit": "330f86638778f4f104808bddc3e4d09d2ab18372",
+  "sha256": "1lfz87hhfqrva2g4hbsc9n8783zbvq6m1w6jf6ll9wi3v32lva0z",
+  "fetcher": "github",
+  "repo": "jamescherti/outline-indent.el",
+  "unstable": {
+   "version": [
+    20240817,
+    1840
+   ],
+   "commit": "4cc2a57e1125104cd94430524d3b4e2b4701d78b",
+   "sha256": "17a2qgda5nv650hx9rf8zfj264aqnb1k3x80lgn7ks98pwjdgrh4"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    5
+   ],
+   "commit": "69de157db109b9af94241f6b15c67d834e944361",
+   "sha256": "1mnkspl01hqsb5x5z2frhvk632l63c27h8g8bdrlapf7h7r4h7kd"
+  }
+ },
  {
   "ename": "outline-magic",
   "commit": "a98ad2ef680eef541ee82e8a65ed73e524df98a1",
@@ -93409,26 +93714,26 @@
   "repo": "tarsius/outline-minor-faces",
   "unstable": {
    "version": [
-    20240628,
-    2016
+    20240809,
+    2322
    ],
    "deps": [
     "compat"
    ],
-   "commit": "8f1b8ab4c49b30d0a58b55666463ed2318150178",
-   "sha256": "0zw7qmrq2sh01av4871gkybn24nh5j64g04h5axvhls6znyv7pxq"
+   "commit": "5f227d165ca002d692fa80a71e727956b59568b6",
+   "sha256": "05gf4wvs3q0spjb5mw0dgqy234zgfc50s4z239d35r4nkal9ckwy"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "4a264ffed9dae7d04ce1c72b07c9566b4bb8b6a6",
-   "sha256": "14h7idc160w38h82r4q1cq9rcbaw73dpqrxmp905wvnkvbncwhdk"
+   "commit": "8884f1bc4c3f6fa4d40dd1ba728e84c8312391d6",
+   "sha256": "1g0l7c06gjb799h5whvh6y4wdalxs1261k7i8nhsacjjii1xzwwg"
   }
  },
  {
@@ -94237,24 +94542,6 @@
    "sha256": "0sh8l18lc2hngbmb1vv99xb8cp4sfy90j9cbf7b09l82jmnlqmk1"
   }
  },
- {
-  "ename": "ox-pukiwiki",
-  "commit": "cd4043336e54c6ae3976068a1af5cfe58713e408",
-  "sha256": "10sfbri5hv5hyx9jc1bzlk4qmzfmpfgfy8wkjkpv7lv2x0axqd8a",
-  "fetcher": "github",
-  "repo": "yashi/org-pukiwiki",
-  "unstable": {
-   "version": [
-    20150124,
-    1716
-   ],
-   "deps": [
-    "org"
-   ],
-   "commit": "b53920abf698fa6682623d671108393e92c68bd7",
-   "sha256": "031xl8wry4frbc3d5d0nq7bca6y4plij9v8v8p8rg5ms3sh2fhjq"
-  }
- },
  {
   "ename": "ox-qmd",
   "commit": "e71826e8a8c30b0eb535cce7a379740011b79534",
@@ -94826,14 +95113,14 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20240628,
-    1901
+    20240718,
+    1333
    ],
    "deps": [
     "compat"
    ],
-   "commit": "33221b6a0aaf4d7648b50afbc66b5691d90b6924",
-   "sha256": "0321sx2va3r3paivv72s45pnw26n02silhk8f43hkw0il46d07vl"
+   "commit": "6148407e9dfa6c92e067bcda86b25d15e3cbe8d3",
+   "sha256": "0zhbabja8rzqbnj9xbzg0xdvpndscxg1jd83y3gi72f85ajadys7"
   },
   "stable": {
    "version": [
@@ -95504,26 +95791,26 @@
   "repo": "tarsius/paren-face",
   "unstable": {
    "version": [
-    20240618,
-    1837
+    20240805,
+    1433
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b6b60ad39391cde91e36c127714f7658eb4151ff",
-   "sha256": "16rq4q4irzdxcnyhqbjcg7sy2n54wmbp9awn0dbz4w0yif80374v"
+   "commit": "9d369e6da2638702ce617a4ae4cf8d05cdc50d0b",
+   "sha256": "1zj99wz8649ixxvz3d0qg1sbi2sb54g42qwgi0ngqzr6qzdc03wa"
   },
   "stable": {
    "version": [
     1,
     1,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b6b60ad39391cde91e36c127714f7658eb4151ff",
-   "sha256": "16rq4q4irzdxcnyhqbjcg7sy2n54wmbp9awn0dbz4w0yif80374v"
+   "commit": "9d369e6da2638702ce617a4ae4cf8d05cdc50d0b",
+   "sha256": "1zj99wz8649ixxvz3d0qg1sbi2sb54g42qwgi0ngqzr6qzdc03wa"
   }
  },
  {
@@ -95558,14 +95845,14 @@
   "repo": "justinbarclay/parinfer-rust-mode",
   "unstable": {
    "version": [
-    20240625,
-    740
+    20240726,
+    1640
    ],
    "deps": [
     "track-changes"
    ],
-   "commit": "7f7fa030e3ca51eb0a060df2694cbab2eb3b27b7",
-   "sha256": "1rdwzsgwv50dy4rqnydwlaihvv6fdg2sysig571f0sh049in8iqq"
+   "commit": "0d16bd75ad36d881194b58c572562023aa04eb58",
+   "sha256": "1z6ghxbib7lx1iliv3zcn85frav1aay9nn8mf7c1akz49mm295q9"
   },
   "stable": {
    "version": [
@@ -95806,36 +96093,6 @@
    "sha256": "0jc8j421mlflspg24jvrqc2n3y5n3cpk3hjy560il8g36xi1049p"
   }
  },
- {
-  "ename": "passmm",
-  "commit": "1ae754064cd1f062bbdd6ecf9af03fa0c2798cf6",
-  "sha256": "17rd9pgi9p9w9m9grpnhn1d4mrx3bfrzl04z37mf4gd8qzzzqvqs",
-  "fetcher": "github",
-  "repo": "pjones/passmm",
-  "unstable": {
-   "version": [
-    20221204,
-    1927
-   ],
-   "deps": [
-    "password-store"
-   ],
-   "commit": "66691e301dff476eaff7c6e817ed9df96d4404c8",
-   "sha256": "1rk0yrjdkhvqms137rlfryfmlyzkavs2m5qmdx644l7w4v86jd2n"
-  },
-  "stable": {
-   "version": [
-    1,
-    0,
-    0
-   ],
-   "deps": [
-    "password-store"
-   ],
-   "commit": "66691e301dff476eaff7c6e817ed9df96d4404c8",
-   "sha256": "1rk0yrjdkhvqms137rlfryfmlyzkavs2m5qmdx644l7w4v86jd2n"
-  }
- },
  {
   "ename": "password-generator",
   "commit": "fd591276073bf87fd9debdffc396f650790d566a",
@@ -96677,11 +96934,11 @@
   "repo": "mpwang/perfect-margin",
   "unstable": {
    "version": [
-    20240512,
-    1120
+    20240731,
+    1133
    ],
-   "commit": "d2973b0dc44b086353a2920a66fec0fcc1b3b60a",
-   "sha256": "15m60851pzfm4kiql0w1l7h8y5cyhcxmfzan86wswcxhssyi7673"
+   "commit": "3281c5648d854f77450c1268dbb31f5a872900a5",
+   "sha256": "12zgzysljlq1vrl1c0s4bab5qf3ly257scby3fs56vnr4szhwla4"
   }
  },
  {
@@ -96726,19 +96983,19 @@
   "repo": "bram85/emacs-persist-state",
   "unstable": {
    "version": [
-    20240703,
-    2100
+    20240720,
+    1725
    ],
-   "commit": "2d3d81717fbb2fac26362e8308f33d589818d7f0",
-   "sha256": "0kv05j8zi8msnx9ibw923c03z9bx8ckhvxf7sxazdlmf2clxyfkz"
+   "commit": "99e22bd6dd7b768c617596da952a5b8e53d16ecb",
+   "sha256": "1lg1myxb5pqf9m19kza2iwbcdcdghkrcb7fbgk7jghn2ag0naasf"
   },
   "stable": {
    "version": [
     0,
-    3
+    4
    ],
-   "commit": "d57cc443cc0fd9f8a7418045be2387ee72955bd4",
-   "sha256": "16qph2j5gwn9d43sig22g604gmpk55sh0v2i4aqvzkn1cl3188br"
+   "commit": "99e22bd6dd7b768c617596da952a5b8e53d16ecb",
+   "sha256": "1lg1myxb5pqf9m19kza2iwbcdcdghkrcb7fbgk7jghn2ag0naasf"
   }
  },
  {
@@ -96852,20 +97109,20 @@
   "repo": "Bad-ptr/persp-mode.el",
   "unstable": {
    "version": [
-    20231010,
-    1804
+    20240730,
+    1353
    ],
-   "commit": "345baaa520ab2d62205f85cc5f29d57d6063c141",
-   "sha256": "0y29vyvqdfxcpmzkyv2c6msbshx2f680izk2r0djrqj08ii8zmpr"
+   "commit": "40e9993a9711cba5fb56dfec81a507fabeba9668",
+   "sha256": "0fi07h5q0srjasjxn7rzzd8zahl15agspm6q9hs2rzd0m8x3zp52"
   },
   "stable": {
    "version": [
-    2,
-    9,
+    3,
+    0,
     8
    ],
-   "commit": "391a7dc248c9c04b7ad424c696bdff578e14dd2c",
-   "sha256": "0b4y7a6j70s9lvr37riyy9k5kh3yvmx0m6nd9c0c8572ji4ij65g"
+   "commit": "345baaa520ab2d62205f85cc5f29d57d6063c141",
+   "sha256": "0y29vyvqdfxcpmzkyv2c6msbshx2f680izk2r0djrqj08ii8zmpr"
   }
  },
  {
@@ -97079,16 +97336,16 @@
   "repo": "wyuenho/emacs-pet",
   "unstable": {
    "version": [
-    20240713,
-    1406
+    20240715,
+    1616
    ],
    "deps": [
     "f",
     "map",
     "seq"
    ],
-   "commit": "a3c74988c2ae89695026e6d314b5eb27c35fbc3a",
-   "sha256": "0dsyr2w5md86w8kpf8y2qk5rgsy58abza4wm1fb6k7rxfbds16p2"
+   "commit": "e5e3f9f0326ea1cc6edef017f0ee34cc42754b08",
+   "sha256": "1xdlqsybzhjfbi8icp22438pc51ybxnxg11ixpvhbr4c8jdwiwva"
   },
   "stable": {
    "version": [
@@ -97137,25 +97394,25 @@
   "repo": "emarsden/pg-el",
   "unstable": {
    "version": [
-    20240710,
-    2114
+    20240814,
+    1214
    ],
    "deps": [
     "peg"
    ],
-   "commit": "614becd4182d2411e17acf4f88918d7c5df75548",
-   "sha256": "0bi2sh6901ylwgy9znv10j5vd3hgryvx3hc3yijs67n41qf4zryi"
+   "commit": "93e3fe31c0cd5d31a046fa7c4feb4e3371ac4a8a",
+   "sha256": "1pc3j0yqgiskr8hk3jagwsp8hc88qics9wh72q1iw8sjn2yalrgy"
   },
   "stable": {
    "version": [
     0,
-    37
+    39
    ],
    "deps": [
     "peg"
    ],
-   "commit": "3d16f2e30e3dc2ec5c283d80f58730bc8ef4d6cf",
-   "sha256": "04zhy0wp6rk5x55ja5danyf3rpb59k35lpw7b07bn25rngmqjmid"
+   "commit": "69ca40a4206eff0b1c40e423ea8b815fdbcd438d",
+   "sha256": "1b5dg04pd5s5pq71yc3isl312y1fw88pjvnk8bgjc1f06xhjlrj4"
   }
  },
  {
@@ -97464,26 +97721,26 @@
   "repo": "OVYA/php-cs-fixer",
   "unstable": {
    "version": [
-    20220516,
-    1008
+    20240814,
+    2249
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "efe4368d891f1eec6311363cfd6be3e9eadb5e0a",
-   "sha256": "1j0ivk4d8xd2r9ssdn9y4xl3lr2isg4sks5va7wjvk6h7jnf81bj"
+   "commit": "e9db0576da25f8ebbae87cb2677ab8f694e14a61",
+   "sha256": "0b4f232msh0b1mspl8x7m6hr3cdijhx0am33qxab7538vqiyy8lz"
   },
   "stable": {
    "version": [
     2,
     0,
-    0
+    1
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "efe4368d891f1eec6311363cfd6be3e9eadb5e0a",
-   "sha256": "1j0ivk4d8xd2r9ssdn9y4xl3lr2isg4sks5va7wjvk6h7jnf81bj"
+   "commit": "e9db0576da25f8ebbae87cb2677ab8f694e14a61",
+   "sha256": "0b4f232msh0b1mspl8x7m6hr3cdijhx0am33qxab7538vqiyy8lz"
   }
  },
  {
@@ -98026,11 +98283,11 @@
   "repo": "Anoncheg1/pinyin-isearch",
   "unstable": {
    "version": [
-    20240224,
-    709
+    20240328,
+    2110
    ],
-   "commit": "bb956213c6ccd3067d5e3c33d7695bdc5ba58133",
-   "sha256": "1yphxa4f7q2rlrgk3l9dr6yx2fha474phiz04cz863aqylwcxfw4"
+   "commit": "bc69e38e25e623a321c5c37959fb175334cf9e1a",
+   "sha256": "0vmsl4b8hv9hdass8w4j7gyrhp9acrnyyc30hqfflsb61p69h770"
   },
   "stable": {
    "version": [
@@ -98839,7 +99096,7 @@
   "unstable": {
    "version": [
     20240713,
-    1324
+    1529
    ],
    "deps": [
     "dash",
@@ -98847,8 +99104,8 @@
     "plz",
     "s"
    ],
-   "commit": "21f69179ad254ab64cb876115719e5d7d043f88d",
-   "sha256": "1hh987aflyjjddinx790g09c6l5yfd2wbihh83pvmrair6pj68rd"
+   "commit": "f05f80645d8101518eed13b2da81400fe9b50918",
+   "sha256": "141zrc4w1np3a4j5xb0q1fw4xygjj0qg3bgsmrk0mmbdhk3hj6f4"
   },
   "stable": {
    "version": [
@@ -99129,23 +99386,24 @@
   "repo": "mavit/poly-ansible",
   "unstable": {
    "version": [
-    20240626,
-    1320
+    20240803,
+    1612
    ],
    "deps": [
     "ansible",
     "ansible-doc",
     "jinja2-mode",
     "polymode",
+    "systemd",
     "yaml-mode"
    ],
-   "commit": "24a17c6b965a085c737bee857eff919dfd0f961d",
-   "sha256": "0k36pydhrrhzs46vcn5lsqxvz66j7nws5vfhwlh60vshkic2rfhx"
+   "commit": "6fcfbb7163f7a74db9da0d54a5ecaec2ac93b315",
+   "sha256": "17c0c2gsxw892hq1acxsvl3i1cgpwfkk76hszcr9ydw566478972"
   },
   "stable": {
    "version": [
     0,
-    4,
+    5,
     1
    ],
    "deps": [
@@ -99153,10 +99411,11 @@
     "ansible-doc",
     "jinja2-mode",
     "polymode",
+    "systemd",
     "yaml-mode"
    ],
-   "commit": "187ad18b7c03eb2b286b4d49eb36572bb7847d57",
-   "sha256": "0980z444419pk7xgic6g5vvi30yibxfimd0rp0zznrshmc9xxra8"
+   "commit": "6fcfbb7163f7a74db9da0d54a5ecaec2ac93b315",
+   "sha256": "17c0c2gsxw892hq1acxsvl3i1cgpwfkk76hszcr9ydw566478972"
   }
  },
  {
@@ -99189,6 +99448,25 @@
    "sha256": "118x9qrays54n6ksnln51ps5c298zs8ih7k49mn6aq6lpvwy5wjr"
   }
  },
+ {
+  "ename": "poly-gams",
+  "commit": "b9c2722629821642466fd0c29a5bea150b953793",
+  "sha256": "0fp9kwg6x97m277hq4haqi3qy894r59zbxv202dzvp8dgpd13g2b",
+  "fetcher": "github",
+  "repo": "ShiroTakeda/poly-gams",
+  "unstable": {
+   "version": [
+    20240812,
+    1540
+   ],
+   "deps": [
+    "gams-mode",
+    "polymode"
+   ],
+   "commit": "e3abb2a195077750c89146900607894ed6239cb4",
+   "sha256": "0bvjj2zdryxsacz8xmbi65psky3x0ni60pdigjwirl96kbyrb22m"
+  }
+ },
  {
   "ename": "poly-markdown",
   "commit": "3058351c4500fdcbe7f40b4c96ac8d6de9bbeb1d",
@@ -100223,15 +100501,15 @@
   "repo": "LaurenceWarne/prefab.el",
   "unstable": {
    "version": [
-    20220828,
-    2015
+    20240720,
+    1858
    ],
    "deps": [
     "f",
     "transient"
    ],
-   "commit": "328c763d67cd53875d729af0bcb89d412455cf60",
-   "sha256": "16kz5yvqbzdyxcwsic9sdjckgyb74cfb96f2kgp6zpf7k5bbx7ry"
+   "commit": "51da6c214f095a44f3d2223bcf079a3073923115",
+   "sha256": "0jns5xlrhhhpmy918l4w0z9qax34244qxcccr269lmfk6385hd19"
   },
   "stable": {
    "version": [
@@ -100270,19 +100548,20 @@
   "repo": "radian-software/prescient.el",
   "unstable": {
    "version": [
-    20240226,
-    204
+    20240803,
+    2320
    ],
-   "commit": "c39bf07c56b427bf41aafd7d20eaef5cf3c312b5",
-   "sha256": "0pfc0ycp4cr9zwkjv3rqfkwkx8p52ad7aq2c60j0qwp3yd0cghc4"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   },
   "stable": {
    "version": [
     6,
-    3
+    3,
+    1
    ],
-   "commit": "c39bf07c56b427bf41aafd7d20eaef5cf3c312b5",
-   "sha256": "0pfc0ycp4cr9zwkjv3rqfkwkx8p52ad7aq2c60j0qwp3yd0cghc4"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   }
  },
  {
@@ -100574,15 +100853,15 @@
   "repo": "alphapapa/prism.el",
   "unstable": {
    "version": [
-    20240611,
-    305
+    20240807,
+    147
    ],
    "deps": [
     "compat",
     "dash"
    ],
-   "commit": "73deba1a4a719f740827c000cf46bfecacb44adb",
-   "sha256": "1p0v2rd9wiz13ckwkj77v8bpzg01cjsgfqkqqyrf1hkv7b0ki2z9"
+   "commit": "25df8494ee92c65bf66194e0e2663de487f9296b",
+   "sha256": "0xy8xpwnskk5w9wgw2qlxcqxb360qq5ilib827h480xyf6qkkcri"
   },
   "stable": {
    "version": [
@@ -100915,20 +101194,20 @@
   "repo": "jabbo/project-butler",
   "unstable": {
    "version": [
-    20240520,
-    943
+    20240718,
+    1920
    ],
-   "commit": "1cf28f5e5e584bac2411662405c96f13d43179f9",
-   "sha256": "129m9mhpfsghk5gwvqjn7zblncj3wd2n3b46mcj0j20qqbkmbblr"
+   "commit": "7a20dd1e0672942ba971978baffa063b399151ef",
+   "sha256": "1a4d0m6gri04njm70xyc64nk8ypcvbywdhxpvvwa13sbaqq8af3p"
   },
   "stable": {
    "version": [
     0,
-    3,
+    4,
     0
    ],
-   "commit": "1cf28f5e5e584bac2411662405c96f13d43179f9",
-   "sha256": "129m9mhpfsghk5gwvqjn7zblncj3wd2n3b46mcj0j20qqbkmbblr"
+   "commit": "7a20dd1e0672942ba971978baffa063b399151ef",
+   "sha256": "1a4d0m6gri04njm70xyc64nk8ypcvbywdhxpvvwa13sbaqq8af3p"
   }
  },
  {
@@ -101138,11 +101417,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20240212,
-    1100
+    20240814,
+    1854
    ],
-   "commit": "0163b335a18af0f077a474d4dc6b36e22b5e3274",
-   "sha256": "0sy187ryln3jjnkwjxphdnfa20isv570js8ch3r3zrjl6c6d9xl8"
+   "commit": "01fb6a5ef023bcfc52b209586dcb4fd13db00218",
+   "sha256": "1frg36xicvivhlp3b4m86hg7gsg5b04lkkfymb18d1yzcwc40xwk"
   },
   "stable": {
    "version": [
@@ -101403,8 +101682,8 @@
   "repo": "mohkale/projection",
   "unstable": {
    "version": [
-    20240707,
-    1857
+    20240803,
+    1636
    ],
    "deps": [
     "compat",
@@ -101412,8 +101691,8 @@
     "project",
     "s"
    ],
-   "commit": "9ee93e65d987cfaecaf87e74a6716d84154a698c",
-   "sha256": "148gdrjv6swi8garawjb9w5mnif2agl4j5w3glrz13jmagxmmpb8"
+   "commit": "1ed2ff94ffbf5b619e34e02baca324a580751723",
+   "sha256": "0s8vp39y8kpavx2m7b92mz8p8fsmy7rhh3zbf4k5zha7chv6wjmy"
   }
  },
  {
@@ -101443,15 +101722,15 @@
   "repo": "mohkale/projection",
   "unstable": {
    "version": [
-    20240517,
-    2021
+    20240803,
+    1509
    ],
    "deps": [
     "compile-multi",
     "projection"
    ],
-   "commit": "68f2387219f2627506f5e345e9be04bd11aa0e65",
-   "sha256": "0785a47xirwk7q2159gmlibg3rkl54z211xykr0bld2jj73g0jyc"
+   "commit": "719be9e5cda7324eed0a82ce14a92f88c8608080",
+   "sha256": "0jjpx3ckm99yn4izn922dcpc42zfs5p5ji2b2qaxl6mnzrg86mpg"
   }
  },
  {
@@ -101462,15 +101741,15 @@
   "repo": "mohkale/projection",
   "unstable": {
    "version": [
-    20231008,
-    937
+    20240803,
+    1509
    ],
    "deps": [
     "compile-multi-embark",
     "projection"
    ],
-   "commit": "928602ddd3003913cfefe343b5f057bfa360c0fe",
-   "sha256": "08p8igrlbzvw6h8j066nh7yvxgqzi9csjzbjhv34csasfd14mznx"
+   "commit": "719be9e5cda7324eed0a82ce14a92f88c8608080",
+   "sha256": "0jjpx3ckm99yn4izn922dcpc42zfs5p5ji2b2qaxl6mnzrg86mpg"
   }
  },
  {
@@ -101750,10 +102029,10 @@
   "stable": {
    "version": [
     27,
-    2
+    3
    ],
-   "commit": "63def39e881afa496502d9c410f4ea948e59490d",
-   "sha256": "0rbbwydw97gxbbq9gm32lp9rn44safqzywk4jjdmbrq19asdxazm"
+   "commit": "7cc670c1809e704ebeba90fb430d50e009f36727",
+   "sha256": "14aywn2llf3vg7qp57n085183rl06d8dyg7d4xawv7n0d0s536r5"
   }
  },
  {
@@ -103302,11 +103581,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20240520,
-    1744
+    20240804,
+    1207
    ],
-   "commit": "5279a81ecaa9fc535915c58336c96baf3f2aa8b1",
-   "sha256": "0vhi7rlpd696244xl2kvlmqkq94cqwrhd6cvg8hfz6b4v1bbdf4r"
+   "commit": "6acfce561ed9b655c548d230eb990ad863a015ea",
+   "sha256": "1wyahxv1sckigwy4sd45lgpkdlhd0c90kwgffrl98xslh6ajlr3a"
   },
   "stable": {
    "version": [
@@ -103326,16 +103605,16 @@
   "repo": "wbolster/emacs-python-pytest",
   "unstable": {
    "version": [
-    20240704,
-    1054
+    20240810,
+    809
    ],
    "deps": [
     "dash",
     "s",
     "transient"
    ],
-   "commit": "1ecfb4461615374aac7786a07359c2d3d561f3c7",
-   "sha256": "1crdx42rdqyczccl5wqxnblqrs9ijskh5zj970800lk3xhsr4kql"
+   "commit": "bfcd28829076836904fed12a39c829970bcb6bb0",
+   "sha256": "07rrx6x8y58kah2h0imb4100qpwlmcnhsvm3dd49mbrs0827hddk"
   },
   "stable": {
    "version": [
@@ -103474,11 +103753,11 @@
   "repo": "erickgnavar/pythontest.el",
   "unstable": {
    "version": [
-    20240610,
-    2226
+    20240813,
+    1322
    ],
-   "commit": "5b46552a7afdd91070ac528909e032d0df5aa2da",
-   "sha256": "13x8gjc4zg7fwi8a7z3cwa1v5slwfw14wynkv1hdp8rmm4j5zvz3"
+   "commit": "4bb4f330c13ef82bb6e4a4b15c47cb3fede83523",
+   "sha256": "1ib8hlq2qhnvdi84qc03bl6la6h2xvz78qbzc8mj1lvgklk5zjap"
   }
  },
  {
@@ -104061,11 +104340,11 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20240621,
-    1647
+    20240813,
+    1641
    ],
-   "commit": "40ecb87f409a9ef9a4e58c1e51243cce948ab3d7",
-   "sha256": "0g57p95zqyxcryrzcc16q6w5xv9i9y4dncqb4h7ixdgw6bcvlhqk"
+   "commit": "3cb49c513d56cc615e4b932bb08406dec93471a7",
+   "sha256": "0ynah71mr8b6d9fnffz5k8d33jfdw14py6i01yc88c2m925jbk0d"
   }
  },
  {
@@ -104490,20 +104769,20 @@
   "repo": "ybiquitous/rbs-mode",
   "unstable": {
    "version": [
-    20210430,
-    135
+    20240806,
+    56
    ],
-   "commit": "ad36bb138cec7396f029821d0cf755a8bc663260",
-   "sha256": "143wz47446dahp5zx9vvhjrqjadzgz4apzlvwhdbs7dgs8bgs7r7"
+   "commit": "d382032cb276d452fdd512c1f1f1b9f95153b356",
+   "sha256": "1ibn8246q0yqdnf3qdww9rvzac9gla7gzjj0n5j5x08brgj5ll2h"
   },
   "stable": {
    "version": [
     0,
     3,
-    1
+    2
    ],
-   "commit": "ad36bb138cec7396f029821d0cf755a8bc663260",
-   "sha256": "143wz47446dahp5zx9vvhjrqjadzgz4apzlvwhdbs7dgs8bgs7r7"
+   "commit": "d382032cb276d452fdd512c1f1f1b9f95153b356",
+   "sha256": "1ibn8246q0yqdnf3qdww9rvzac9gla7gzjj0n5j5x08brgj5ll2h"
   }
  },
  {
@@ -104793,6 +105072,30 @@
    "sha256": "1j5b5xapflwzh8a297gva0l12ralwa9vl5z3bb75c9ksjkhi4nm6"
   }
  },
+ {
+  "ename": "ready-player",
+  "commit": "f715bbd2109d4d283c5ed0e57e15a158d6919c05",
+  "sha256": "18yk9grj1ahnci21kph0541m4xpnh7ndi9gss6gxpkpqcad0nm41",
+  "fetcher": "github",
+  "repo": "xenodium/ready-player",
+  "unstable": {
+   "version": [
+    20240818,
+    1104
+   ],
+   "commit": "4da641ef345bf03ad4e2bd4c6b45d134ed96d08b",
+   "sha256": "0m19diwp2cr4r2n93dgyfv7yq3h0drv93vypyg34jlvj0bpskzsl"
+  },
+  "stable": {
+   "version": [
+    0,
+    4,
+    4
+   ],
+   "commit": "9fa93956e2fbe57856081f91a3635a21c3f03e8d",
+   "sha256": "011ikdx8gafdgyf1mxnv599fhdda49wgrkyag1l9qgyj0a9c4xnp"
+  }
+ },
  {
   "ename": "real-auto-save",
   "commit": "ad320d60e2c95881f31628c19ad3b9ece7e3d165",
@@ -105459,17 +105762,16 @@
   "repo": "thanhvg/emacs-reddigg",
   "unstable": {
    "version": [
-    20240107,
-    235
+    20240730,
+    2339
    ],
    "deps": [
     "ht",
     "org",
-    "promise",
-    "request"
+    "promise"
    ],
-   "commit": "633c628d4544616cd023ca540819b784a6986426",
-   "sha256": "1lrb8fn31wc51yf8znaf51r2771jsv89qbjankwpnsf78yfb57b7"
+   "commit": "4d22e06a6e2523fe6d83c0280847d3bde19fabb5",
+   "sha256": "05i5nh2hr4janlhj4vqjnkabfq2y6py1vs5s1x9wpb8aaknhiww6"
   }
  },
  {
@@ -106627,14 +106929,14 @@
   "repo": "a13/reverse-im.el",
   "unstable": {
    "version": [
-    20240315,
-    1320
+    20240815,
+    1055
    ],
    "deps": [
     "seq"
    ],
-   "commit": "bcd70b49b16abab53165cb464d0a9a5f95bf946b",
-   "sha256": "17br84xaxy1am01fdqi6742wwfp9aig1a71fmhvncpdi1plsxkca"
+   "commit": "dfb169b08e09be6ab113a7d423f79b1775a9334f",
+   "sha256": "1r4pvpn7fzj9w5d28mh8v80ml22cx6zpywb77sbnaq8lfb0jssfc"
   },
   "stable": {
    "version": [
@@ -106926,17 +107228,17 @@
  },
  {
   "ename": "ride-mode",
-  "commit": "07536aeb9581da1ffbe25cc4e7d6d5d056062cf7",
-  "sha256": "0yhqg5qnkl4rz2b524md7z8x5b80ck2mgcdhwh5dr5wfqc72sbnl",
-  "fetcher": "github",
+  "commit": "e0713d480f6c5932561217f5fe9f48f189d4d534",
+  "sha256": "0v25w3snpq7p56ivkh71vvqrlhlyg2nfhhmfy6qdlz98hl955wli",
+  "fetcher": "codeberg",
   "repo": "deadblackclover/ride-mode",
   "unstable": {
    "version": [
-    20240511,
-    1623
+    20240727,
+    456
    ],
-   "commit": "b693e5c33090530d2ea9d792fa148ea983f8607f",
-   "sha256": "1iwb941ld1rfshdq11km561xr75a3n63cw70h6x8wyb6iqdwbwk3"
+   "commit": "f1b826fc9b14007aefca8d5748549b9a720b0684",
+   "sha256": "1p5zz63ifgvb08gb8p0jx52sqh42mh0cpkj2gd64h6g7vlrj8zsb"
   }
  },
  {
@@ -107310,11 +107612,11 @@
   "repo": "kopoli/robot-mode",
   "unstable": {
    "version": [
-    20240711,
-    2007
+    20240721,
+    1023
    ],
-   "commit": "03bd436ff88c41e9c4d6b1df865d5abb062f5e37",
-   "sha256": "056n3jwpnb3fgczn38hsg0vs6969rjz11dma38mip8icr20ysllb"
+   "commit": "7c8d7adfa37b7bd15d61cbb78a02e0e1596c453c",
+   "sha256": "05pngpaq0ap8v85axvslzknvxg5dcws82jjdvb3b17rz9iyi4a5l"
   },
   "stable": {
    "version": [
@@ -108291,8 +108593,8 @@
   "repo": "emacs-rustic/rustic",
   "unstable": {
    "version": [
-    20240708,
-    2105
+    20240819,
+    1214
    ],
    "deps": [
     "dash",
@@ -108306,8 +108608,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "c1893528ad6b8e8ca795b547f326ec52dacf8728",
-   "sha256": "001iv1ymiz0bgq14nzysyzamw46zgiap0vgkj9a3rfi68cky524w"
+   "commit": "319a4ace84ae59bca44224eb93f440acfb105197",
+   "sha256": "0cm80y8s2qn7wsidn8jq4qv2ni5agrv5m5zqcvrismvqv4x0d6l7"
   },
   "stable": {
    "version": [
@@ -108381,11 +108683,11 @@
   "repo": "Kungsgeten/ryo-modal",
   "unstable": {
    "version": [
-    20221221,
-    1355
+    20240819,
+    1740
    ],
-   "commit": "b9e6a0f33b9e2aeb6088accd23ed312083d8f707",
-   "sha256": "1kk3szdiqk3860wfjdfzv8l0fc303gr8gqnj2ynplpq0jp16lviw"
+   "commit": "b47b953811b4f18f8f11f2e247d947d0c4c72785",
+   "sha256": "0nr513gsq5ihxiw6hrv7scdk5v8r60wrz6gnz8kmqklxaan9jrn8"
   }
  },
  {
@@ -108631,14 +108933,15 @@
   "repo": "thapakrish/samskritam.el",
   "unstable": {
    "version": [
-    20220912,
-    255
+    20240723,
+    1609
    ],
    "deps": [
-    "google-translate"
+    "google-translate",
+    "popper"
    ],
-   "commit": "93566481023b2645ca1f1dfcc5440712c2ec843b",
-   "sha256": "1sd6gq0sjjz3ym6p4avjfmw480yk6ww3rghq8i1aycfna7z1bz96"
+   "commit": "c1ff0ff27d37312549c7345b58593ab0a6083e31",
+   "sha256": "0rr8snrmgr1vadr6ivczz3zk0h2zyxrqqq9fs3kps3hwidpi6gcf"
   }
  },
  {
@@ -108781,11 +109084,11 @@
   "repo": "nicolaisingh/saveplace-pdf-view",
   "unstable": {
    "version": [
-    20240209,
-    505
+    20240816,
+    1351
    ],
-   "commit": "ee95460cd934080338f03a16f95b549577425216",
-   "sha256": "00cqk1qvmdw07vmmyxc843m2qgx1n9ivwzp73r27v4jxx1i38vx2"
+   "commit": "70e9ec40565021f4b5d51e4523f4c716183a8eef",
+   "sha256": "000xhr0f2hbdykycm7d5l1nc9knhh65dfnm307y39k236nwy4msc"
   }
  },
  {
@@ -108920,11 +109223,11 @@
   "repo": "hvesalai/emacs-scala-mode",
   "unstable": {
    "version": [
-    20240113,
-    1743
+    20240729,
+    420
    ],
-   "commit": "4c6d636b86e3bb1d95de819dc48dda92abdfbcf4",
-   "sha256": "0d3x0fk09a2bl2f7sy6k28164r8s2hvshh20p5kp1rg75y0syksa"
+   "commit": "bd0638c32ab0f2eadacf2809329abf5388211760",
+   "sha256": "1cn16cgh51am3skd081xz2di6fybn4c589f0g3qi5w73c5fmzq1d"
   },
   "stable": {
    "version": [
@@ -108959,11 +109262,11 @@
   "repo": "KaranAhlawat/scala-ts-mode",
   "unstable": {
    "version": [
-    20240630,
-    1733
+    20240812,
+    1639
    ],
-   "commit": "8c4ace721fb525d1a790121a8625bc2623c9f207",
-   "sha256": "100zx8f57f8gdi8wmkcj38nannyzgpybc63jzs466c61f7li5wjg"
+   "commit": "3580c0c724df06af23dff986f0a7a400cbc58cb8",
+   "sha256": "02rm7gmlgxrpidvbj1s3gkqby5jrwvw8gfxg2i4fa9n1m00yyikg"
   }
  },
  {
@@ -109479,15 +109782,28 @@
   "repo": "sdm-lang/emacs-sdml-mode",
   "unstable": {
    "version": [
-    20240708,
-    1403
+    20240801,
+    1458
+   ],
+   "deps": [
+    "tree-sitter",
+    "tree-sitter-indent"
+   ],
+   "commit": "65e5bbd6e2e1a7c1e5795e20839a83ec9ddf48f5",
+   "sha256": "11avwv4nny33sdzj789ypkzgq06xangskr0s6k2zpfwpg7bq5d1y"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    8
    ],
    "deps": [
     "tree-sitter",
     "tree-sitter-indent"
    ],
-   "commit": "33e44bfe8fddefc16538407d55da3ca85cfc1a6d",
-   "sha256": "1nv97ffwvaqgh2vycm0cgn1nra6qyajl25fwx1kl0psfb3k7kfiv"
+   "commit": "105c0fd42269ba8a5c29fa71e617644fa385f68f",
+   "sha256": "1axpf0cs4sk9aa23dhpxal1vwfpff2k10fg54iiqqbw4yvlckp8y"
   }
  },
  {
@@ -109750,11 +110066,14 @@
   "repo": "captainflasmr/selected-window-accent-mode",
   "unstable": {
    "version": [
-    20240709,
-    1942
+    20240815,
+    1934
+   ],
+   "deps": [
+    "transient"
    ],
-   "commit": "0c09d2aeb778ac3a03f2c3d99dfada9ba67e40ae",
-   "sha256": "0mqjgdym0nqlzrjwjmm6qzbmd51kv0z7mxxacsl3fzbwyj364g19"
+   "commit": "8a49af37909779cb47d53ea41922deec2d87fe29",
+   "sha256": "1r09mchbqdq0rc3kxynl3djaf8v2w9wgid8br4sw3x1x5m9c73ix"
   },
   "stable": {
    "version": [
@@ -109824,27 +110143,28 @@
   "repo": "radian-software/prescient.el",
   "unstable": {
    "version": [
-    20240226,
-    204
+    20240803,
+    2320
    ],
    "deps": [
     "prescient",
     "selectrum"
    ],
-   "commit": "c39bf07c56b427bf41aafd7d20eaef5cf3c312b5",
-   "sha256": "0pfc0ycp4cr9zwkjv3rqfkwkx8p52ad7aq2c60j0qwp3yd0cghc4"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   },
   "stable": {
    "version": [
     6,
-    3
+    3,
+    1
    ],
    "deps": [
     "prescient",
     "selectrum"
    ],
-   "commit": "c39bf07c56b427bf41aafd7d20eaef5cf3c312b5",
-   "sha256": "0pfc0ycp4cr9zwkjv3rqfkwkx8p52ad7aq2c60j0qwp3yd0cghc4"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   }
  },
  {
@@ -110074,15 +110394,15 @@
   "repo": "twlz0ne/separedit.el",
   "unstable": {
    "version": [
-    20240119,
-    633
+    20240727,
+    848
    ],
    "deps": [
     "dash",
     "edit-indirect"
    ],
-   "commit": "bfd0902d771f9f0160e4f16a7b6e8c29ce3447fe",
-   "sha256": "0qripg4hzyfldb39w44sp1iyg9c0nys9bny83rswxmqkha1f3904"
+   "commit": "89bfc60c9ed2a606643f9966df39998c973694ec",
+   "sha256": "11rzga8zbkzy0jx6w3maqian9nn7ijn0sxkq6qc5896yasg8zwbs"
   },
   "stable": {
    "version": [
@@ -110684,11 +111004,20 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20240623,
-    1713
+    20240814,
+    938
+   ],
+   "commit": "6fb85746bd0d316c97e375dcc14eb5314778e74d",
+   "sha256": "1kkq4wxkhv7cgksjpbdzm0r9x17y3sra1zk6h0213w4fi20z06lc"
+  },
+  "stable": {
+   "version": [
+    1,
+    3,
+    1
    ],
-   "commit": "f3307e7ffac399e36cb70d7663181dd53caf712a",
-   "sha256": "1i0w4izfzggnhr99wy6nb9zkc5p31pfxn2s962kkba6r2zvv435y"
+   "commit": "6fb85746bd0d316c97e375dcc14eb5314778e74d",
+   "sha256": "1kkq4wxkhv7cgksjpbdzm0r9x17y3sra1zk6h0213w4fi20z06lc"
   }
  },
  {
@@ -111011,11 +111340,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20240712,
-    215
+    20240819,
+    38
    ],
-   "commit": "3c8530d29e54b64023d8c038e5046e085b052fa8",
-   "sha256": "1160a99djlixcxx1sh3jhpxxx96k9v2jnx7b67ar1rn5s2qc7dzb"
+   "commit": "7a669b232cbb840ef8c8a893e7ea672e7eacf3f9",
+   "sha256": "07hqw5w5h767kdf07wyqjgscsf1vw63l0apl13b5l69jaizrbx6i"
   }
  },
  {
@@ -111216,15 +111545,15 @@
   "repo": "chenyanming/shrface",
   "unstable": {
    "version": [
-    20240622,
-    712
+    20240812,
+    653
    ],
    "deps": [
     "language-detection",
     "org"
    ],
-   "commit": "a684fda3485684714a87b637c76b843fc15cecbb",
-   "sha256": "0x0x4plkmphz2qwxsv3vrgvhy2hcqbgs0aa03iqvxnyg22ih6pjk"
+   "commit": "71b17066edc8b49d11571ec94e339a93ab2f189c",
+   "sha256": "0yqwjjmzc0vv1x12vjffciwqzr1birpkr5nfihvaynwcc9z2iskp"
   },
   "stable": {
    "version": [
@@ -112101,8 +112430,8 @@
   "repo": "magit/sisyphus",
   "unstable": {
    "version": [
-    20240506,
-    1558
+    20240713,
+    1929
    ],
    "deps": [
     "compat",
@@ -112110,8 +112439,8 @@
     "llama",
     "magit"
    ],
-   "commit": "db9b36065faf149fef214248bdba1d90492cd2e9",
-   "sha256": "0czzvnchviwszgdpq1s3j2m9881a7dxh7hdd7hg7ay9ab18j0f1i"
+   "commit": "3caff966ef5cdaf4ee4ecfb36d0fc87e8840ce73",
+   "sha256": "0v2ipikqpwfvylmix8wm82qmjkcvq0diqjcr8y0ly2zagdg6hkwp"
   },
   "stable": {
    "version": [
@@ -112425,14 +112754,14 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20240705,
-    2255
+    20240731,
+    1518
    ],
    "deps": [
     "macrostep"
    ],
-   "commit": "eb30f9f7bae4f8eed27a060390ff8aadcf69174e",
-   "sha256": "09wz5pdgdq2md0m1z6c47sab3xxvwl897mci1axw44ny8g914f9z"
+   "commit": "3fca003ac639df989af3cfbfc8112bd34ea1a042",
+   "sha256": "0n8lj44c5s9c1x7xydc8mfz46pzfm4kabl342ipqs53ppvhd715l"
   },
   "stable": {
    "version": [
@@ -112573,14 +112902,11 @@
   "repo": "nilclass/slint-mode",
   "unstable": {
    "version": [
-    20230922,
-    1143
-   ],
-   "deps": [
-    "lsp-mode"
+    20240429,
+    1333
    ],
-   "commit": "1ef68ca9cf0cffd2c863c3135f96202a19cf8182",
-   "sha256": "17gz8yw7sqz1lh79v9nqqz0c3p4hbmrh532rkxbbljz58y2fip7i"
+   "commit": "168a6cfb90b5e36360074c83f80d5bbac2f0287e",
+   "sha256": "1bshm2rim7jifpy5xl42xdwzgrnkiq1jdjwpfzgzd0ljq7kw1vv8"
   }
  },
  {
@@ -112672,6 +112998,21 @@
    "sha256": "16cdrmwz0drydfyx9ghsm714x3zi3rsvzrajyv6xl789464q72n8"
   }
  },
+ {
+  "ename": "slurpbarf",
+  "commit": "f04f3351fde50e02dbf673c84c2b90a45afa6b05",
+  "sha256": "07d52g9iaxlr7bs833fc5z3qwajxdzqlpbp5hran9gy0dcdk530k",
+  "fetcher": "codeberg",
+  "repo": "vilij/slurpbarf-elcute",
+  "unstable": {
+   "version": [
+    20240717,
+    2213
+   ],
+   "commit": "e85451da4a73e461f3ee2f62200cd241a72638ca",
+   "sha256": "0cjbx14f01fl0akc6xqf6cmvc8j4i4j1fy0j58avd04c3dxq62f2"
+  }
+ },
  {
   "ename": "sly",
   "commit": "28d1f6bc44ef8ab731b37c3eb6bdc29b68465e50",
@@ -112680,11 +113021,11 @@
   "repo": "joaotavora/sly",
   "unstable": {
    "version": [
-    20240501,
-    1118
+    20240809,
+    2119
    ],
-   "commit": "ba40c8f054ec3b7040a6c36a1ef3e9596b936421",
-   "sha256": "0qhnn09pinrdjbkgl89xhgbrji2gagq05rrknklybklyvik851l6"
+   "commit": "742355f7554ab6c46e5c1c9bdb89068f55359eaa",
+   "sha256": "1mxkcgh7g76mqn148zm2mhsh09whwh89wldlyfhq0d9h96zch451"
   },
   "stable": {
    "version": [
@@ -113536,20 +113877,20 @@
   "repo": "microamp/smmry.el",
   "unstable": {
    "version": [
-    20161024,
-    901
+    20240718,
+    947
    ],
-   "commit": "b7ee765337fa627a6c59eb4f2a91df5d280ac6df",
-   "sha256": "0hzs8xi7n3bsqwm3nlm3vk8p2p33ydwxpwk9wp3325g03jl921in"
+   "commit": "d3473b139430d221b4c4587dae685cd67a02c099",
+   "sha256": "0f9in9sx7nvxhzlwib6fasdcv3xdipcan00anz1ak26yw0sc7yhk"
   },
   "stable": {
    "version": [
     0,
     0,
-    3
+    4
    ],
-   "commit": "b7ee765337fa627a6c59eb4f2a91df5d280ac6df",
-   "sha256": "0hzs8xi7n3bsqwm3nlm3vk8p2p33ydwxpwk9wp3325g03jl921in"
+   "commit": "d3473b139430d221b4c4587dae685cd67a02c099",
+   "sha256": "0f9in9sx7nvxhzlwib6fasdcv3xdipcan00anz1ak26yw0sc7yhk"
   }
  },
  {
@@ -113810,15 +114151,15 @@
   "repo": "SpringHan/sniem",
   "unstable": {
    "version": [
-    20240423,
-    858
+    20240814,
+    931
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "1791011310fe8d48fc8c5b79b32cb5cf586fb081",
-   "sha256": "0jdsyfj83y1i9dfc7d8d840brgz5q02cyxp4iqkq3a065gsajrwr"
+   "commit": "e57e3b2afdabfa3ed02307f2f8839c822d680f92",
+   "sha256": "1nk6q0a2ssbdqcidfbbq54alhpb7w1i4l00c8y3690n1i2q1r2rx"
   }
  },
  {
@@ -114024,14 +114365,14 @@
   "repo": "hlissner/emacs-solaire-mode",
   "unstable": {
    "version": [
-    20240407,
-    1751
+    20240716,
+    1852
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "8ccdceeb9298b3c4e35f630914f467bf164f39ad",
-   "sha256": "164qqzmj1321rkvpiwpr5xnm1nbniibjkymfw5az32m2acdwk52j"
+   "commit": "c9334666bd208f3322e6118d30eba1b2438e2bb9",
+   "sha256": "05a1m2ljczj5fayr2kncfi8p55j2gwa2qpzjmzg63admdr87yp5g"
   },
   "stable": {
    "version": [
@@ -114054,11 +114395,11 @@
   "repo": "bbatsov/solarized-emacs",
   "unstable": {
    "version": [
-    20231204,
-    713
+    20240725,
+    1617
    ],
-   "commit": "922b5956a9e2e474f1595bad7b2b35f148b4df3f",
-   "sha256": "18z36nzyh4dsd8igys37x0r3lnav77fvjrkxv48v3yjsrwli19gl"
+   "commit": "80ee6b99b022b20c27ffb44fb146f5878c9b5776",
+   "sha256": "0cb12zwndvlilhfnhq0yh0ygp86xhb04fgb807a1rwf3mgzrw57n"
   },
   "stable": {
    "version": [
@@ -114700,11 +115041,11 @@
   "repo": "nashamri/spacemacs-theme",
   "unstable": {
    "version": [
-    20240623,
-    2202
+    20240815,
+    2134
    ],
-   "commit": "7b06ef8fb26825e0035c70c81ac130b930d81bbc",
-   "sha256": "0idlbwnf4zk1sf0jqbx9r1m3j9bjsl1gzxmbsziz4xjp769y1z5b"
+   "commit": "d02edec79404e807445b62d0d2fc1a6fbcc10c71",
+   "sha256": "15ychqqc05ajwd4nq5w360ayravbywdlm9lxbv6kchn2lm8y0fqp"
   },
   "stable": {
    "version": [
@@ -114843,11 +115184,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20240629,
-    106
+    20240815,
+    107
    ],
-   "commit": "70aa416c65bb8487f3cee6dd170b451fc489e902",
-   "sha256": "1kzvav066mp5i4f5y8wc6c1zy6aa3zfhhamzlw7d26j378wcb5vv"
+   "commit": "65f4459dc2368d037417247b380d03708f7b8fc0",
+   "sha256": "1pmbfmmwd2vzxswlv1984c2qxi5fjdzzmzy018n25dyfkx552nvn"
   }
  },
  {
@@ -115327,20 +115668,20 @@
   "repo": "sequoia-pgp/sqel",
   "unstable": {
    "version": [
-    20220717,
-    2039
+    20240721,
+    933
    ],
-   "commit": "bb0d1756bb9c62bb999fa21e15949e28650c663e",
-   "sha256": "1ih91f58spn1225x6a8mlpikxqg2ga4xbln6aalrcjk6pk84s69d"
+   "commit": "096c641fe2ac1efeb8ba09d1244ef95bf25ae1bb",
+   "sha256": "19qgyd45kpgd79ilc9r6pjndn70qymrwz8zk4niv6gqd5hfxv7fa"
   },
   "stable": {
    "version": [
     0,
-    1,
-    2
+    2,
+    0
    ],
-   "commit": "bb0d1756bb9c62bb999fa21e15949e28650c663e",
-   "sha256": "1ih91f58spn1225x6a8mlpikxqg2ga4xbln6aalrcjk6pk84s69d"
+   "commit": "096c641fe2ac1efeb8ba09d1244ef95bf25ae1bb",
+   "sha256": "19qgyd45kpgd79ilc9r6pjndn70qymrwz8zk4niv6gqd5hfxv7fa"
   }
  },
  {
@@ -115464,29 +115805,6 @@
    "sha256": "07ka6fqcbvbvzsdmwris89cj3dpg3qcfhmww2h6qs69za3h7mify"
   }
  },
- {
-  "ename": "sqlite",
-  "commit": "949556b57cea0fbbfc98b95d894de95257dfe1e5",
-  "sha256": "1c5dprdl8q09yd0kvpkm19z60m9rhkilj5zmj938wlj5bmdlydv8",
-  "fetcher": "gitlab",
-  "repo": "cnngimenez/sqlite.el",
-  "unstable": {
-   "version": [
-    20201227,
-    1822
-   ],
-   "commit": "f3da716302c929b9df4ba0c281968f72a9d1d188",
-   "sha256": "00fkjsc01fymhjrzlx3anl9vj85yw4jlxvh77d0mvchwzym8wi8l"
-  },
-  "stable": {
-   "version": [
-    1,
-    0
-   ],
-   "commit": "f3da716302c929b9df4ba0c281968f72a9d1d188",
-   "sha256": "00fkjsc01fymhjrzlx3anl9vj85yw4jlxvh77d0mvchwzym8wi8l"
-  }
- },
  {
   "ename": "sqlite-mode-extras",
   "commit": "5c109bdc19547ac1483b07c54a81934458b525f5",
@@ -115633,11 +115951,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20240507,
-    58
+    20240813,
+    1909
    ],
-   "commit": "7d3584b0b887a3bedebe5fd829fa7623c1d730fc",
-   "sha256": "13652cn287d17jfvj37a14iy3awisibmrm7dglivm8hcjlkaj9fg"
+   "commit": "3dac6e04eb2ed797a617abf6b3288808e83d66b4",
+   "sha256": "1xd2dib5xhx0z3cdf0p21swialwaz4wc1vswy0mnpicvj9hrnqbz"
   },
   "stable": {
    "version": [
@@ -115910,32 +116228,34 @@
   "repo": "daanturo/starhugger.el",
   "unstable": {
    "version": [
-    20240523,
-    326
+    20240731,
+    347
    ],
    "deps": [
     "compat",
     "dash",
+    "request",
     "s",
     "spinner"
    ],
-   "commit": "17c3847566447e2a860d5837d35380160276bed6",
-   "sha256": "0cx256mxn6s0nz7cgmc7iadqshj3flmhzc78v61ci21r999j3kpz"
+   "commit": "22eceb806947edc1ad35e10fb99bdfc65fe26ca3",
+   "sha256": "1c0xc5sbpgp4nfs4rr1zrzqpxd4jl3cjjpkp43zifahal3gm0am7"
   },
   "stable": {
    "version": [
     0,
-    4,
-    2
+    5,
+    0
    ],
    "deps": [
     "compat",
     "dash",
+    "request",
     "s",
     "spinner"
    ],
-   "commit": "1bb3464c3a198a4f5f2155817d6505c4bab7dc79",
-   "sha256": "1f6ixs708j9s1vcnw1xgl89xmsmv5c4lg8qlazk7cbrg034m9l9d"
+   "commit": "22eceb806947edc1ad35e10fb99bdfc65fe26ca3",
+   "sha256": "1c0xc5sbpgp4nfs4rr1zrzqpxd4jl3cjjpkp43zifahal3gm0am7"
   }
  },
  {
@@ -116105,20 +116425,20 @@
   "repo": "stacked-git/stgit",
   "unstable": {
    "version": [
-    20240505,
-    2218
+    20240817,
+    2126
    ],
-   "commit": "e2b799d7bd39f69b66b54d556e345699dee740d6",
-   "sha256": "1x1f0qrwk5nxcqlyk6ga0mh919pa5fgs72dpr86fh778vraadw2d"
+   "commit": "e666bf88cff0706166dd6b086414913ecc1a8f21",
+   "sha256": "0h14fc7whqfraspsb83c5z71cmd2hd0kjzxdb0p33yivl710qgfz"
   },
   "stable": {
    "version": [
     2,
     4,
-    7
+    10
    ],
-   "commit": "e2b799d7bd39f69b66b54d556e345699dee740d6",
-   "sha256": "1x1f0qrwk5nxcqlyk6ga0mh919pa5fgs72dpr86fh778vraadw2d"
+   "commit": "e666bf88cff0706166dd6b086414913ecc1a8f21",
+   "sha256": "0h14fc7whqfraspsb83c5z71cmd2hd0kjzxdb0p33yivl710qgfz"
   }
  },
  {
@@ -116345,11 +116665,11 @@
   "repo": "akicho8/string-inflection",
   "unstable": {
    "version": [
-    20220910,
-    1306
+    20240816,
+    523
    ],
-   "commit": "50ad54970b3cc79b6b83979bde9889ad9a9e1a9c",
-   "sha256": "1xjm3m929wigycv8z7859l4pyb363hbqff8si6xig7p5ya4ksal5"
+   "commit": "4cc92e1ecd3d165b55235b51ae65ac09a0364958",
+   "sha256": "10jiabaxzvcpnqskai0jacj5n9h4ni5yr0rc8j2w0q35wfi78vmn"
   },
   "stable": {
    "version": [
@@ -117362,11 +117682,11 @@
   "repo": "rechsteiner/swift-ts-mode",
   "unstable": {
    "version": [
-    20240603,
-    735
+    20240811,
+    853
    ],
-   "commit": "5e198d306bd4d49e4dddab39195fe99e1caf8892",
-   "sha256": "1amxdcy7f8ixs7wq5jrmd8kca5a5vdijfv9jlz6ffvl3wqb01c3k"
+   "commit": "e094c17022e5a3fc27cc504fef6138cdde14ad00",
+   "sha256": "1qrlxw0v9skj318vfllnalz7013bxdmmqp4cdv2hmdl6jnmzcz13"
   }
  },
  {
@@ -117753,8 +118073,8 @@
   "repo": "drym-org/symex.el",
   "unstable": {
    "version": [
-    20240627,
-    419
+    20240721,
+    2333
    ],
    "deps": [
     "evil",
@@ -117767,8 +118087,8 @@
     "tree-sitter",
     "tsc"
    ],
-   "commit": "6ef879ca83c111a0863c71dea29461138ae6331d",
-   "sha256": "0ypsk3k3s3y302zygm0im2g2cr7l753yn5ymr99rkzli629framz"
+   "commit": "fe45b0bb13a6a906cc6ac7d836a4021ee4a82421",
+   "sha256": "170nz5938bv3908lp6wqfh7bn1kj0f8aj45fqrlnabnwy06p6x1y"
   },
   "stable": {
    "version": [
@@ -118055,16 +118375,16 @@
   "repo": "vapniks/syslog-mode",
   "unstable": {
    "version": [
-    20210910,
-    1952
+    20240818,
+    2215
    ],
    "deps": [
     "hide-lines",
     "hsluv",
     "ov"
    ],
-   "commit": "072664784dae41a573a9de8d178bf577b7526b82",
-   "sha256": "04ddpn6il6mh1f992x3fxl6yljryghi51q4845lx08cbc74wnfz0"
+   "commit": "3972f7e6697c052b293a8b090f08a94bf7296729",
+   "sha256": "1bhksmfrbzq2mirx8rqh3ccp0946rj53lh4218vg88pbvb9dh1v2"
   },
   "stable": {
    "version": [
@@ -118216,11 +118536,11 @@
   "repo": "fritzgrabo/tab-bar-echo-area",
   "unstable": {
    "version": [
-    20221115,
-    1953
+    20240809,
+    1442
    ],
-   "commit": "3ab62ca7db3c1d83f96b7971ea4b3b0101b51ae9",
-   "sha256": "0grapqwfqjbi9yzcirgd8gmkg4zkplagwvdyal4jd4aajnnx6sh8"
+   "commit": "9ccff3b93385796bec1cd435674807c3907436dd",
+   "sha256": "0kn9ccsmqf10v3vnvdp0dh9qiqryrgkwly879z7v5mkzd6jp4ngr"
   }
  },
  {
@@ -118448,14 +118768,14 @@
   "repo": "mclear-tools/tabspaces",
   "unstable": {
    "version": [
-    20240415,
-    1838
+    20240713,
+    2215
    ],
    "deps": [
     "project"
    ],
-   "commit": "c21f28b96b63926a530babe50d2c4de81ebaaa18",
-   "sha256": "0pxmhh0pga7cq8pkbyj0hjmpbabhb3322gy33z9nahy3m616m6hy"
+   "commit": "7ca3131835da6eae52af723ec8a951801b2376f5",
+   "sha256": "1zfk9h82hlh46gzi02wgm3alpcympzjapx8kjrma41yd0nmdpi21"
   }
  },
  {
@@ -118845,16 +119165,16 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20240527,
-    606
+    20240818,
+    929
    ],
    "deps": [
     "rainbow-identifiers",
     "transient",
     "visual-fill-column"
    ],
-   "commit": "58b4963b292ceb723d665df100b519eb5a99c676",
-   "sha256": "1q3ydbm0jhrsyvvdn0mpmxvskq0l53jkh40a5hlx7i3qkinbhbry"
+   "commit": "d86d943beca37b9270060e9acca65e8fe3f322f3",
+   "sha256": "0jwdv8pi7g1s44jvasq0apkmdfi2x8vk3ffznp3pm5mmrch661vn"
   },
   "stable": {
    "version": [
@@ -118934,14 +119254,14 @@
   "repo": "caramelhooves/teleport.el",
   "unstable": {
    "version": [
-    20240712,
-    1820
+    20240718,
+    652
    ],
    "deps": [
     "dash"
    ],
-   "commit": "bfdeb5c5e89665cbce24a1d04fc6cf62835bd18f",
-   "sha256": "1as20k8fg4wspa4icfpx1mc76j9lgqdh7qvb0jwaikq9cm7s8ls7"
+   "commit": "929f87990a6ee83dfcb7ebf9f8580828f1281ebb",
+   "sha256": "03l7g5cjsi6cnmd119fpkvhnc2arid467s9f7i4sh36l6xw5q5li"
   }
  },
  {
@@ -118985,25 +119305,25 @@
   "repo": "minad/tempel",
   "unstable": {
    "version": [
-    20240708,
-    2120
+    20240723,
+    2206
    ],
    "deps": [
     "compat"
    ],
-   "commit": "51eff558b986aa80e816bb00fbaf310f03f017c0",
-   "sha256": "18rbkzvd0c6dnbgggy6lvgv0baznkzviz2738ixa3y3b8mws4333"
+   "commit": "317c0e41d542721db11a7a8a1c6b78762959259b",
+   "sha256": "1yyq59rkcqlqm6ra6wp98sqn823a7f2r8nabd1kffqq38rgfj1hr"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "bcc3185202edce67c7f7fc74287cc2ecbeef10c6",
-   "sha256": "004jwmfj7ymdaml8rdzn8fhki8x8n4d0ziq52wn4nqm5y8n90pz5"
+   "commit": "317c0e41d542721db11a7a8a1c6b78762959259b",
+   "sha256": "1yyq59rkcqlqm6ra6wp98sqn823a7f2r8nabd1kffqq38rgfj1hr"
   }
  },
  {
@@ -119286,14 +119606,14 @@
   "repo": "colonelpanic8/term-manager",
   "unstable": {
    "version": [
-    20240602,
-    2356
+    20240811,
+    2337
    ],
    "deps": [
     "dash"
    ],
-   "commit": "25353734c65cd5cc952e4893b552629ca1d0d37f",
-   "sha256": "1mik1cjy1mwqngawky3yp4jsl1d59bmvfaj1s2rg4gismjcg3n96"
+   "commit": "fbf64768902cded6d75261515bd4aafe7cf56111",
+   "sha256": "05awn9fmm29jrrf8jflr0xy2c983lhx2r8xw7dkaimf4655pcy41"
   },
   "stable": {
    "version": [
@@ -119417,21 +119737,6 @@
    "sha256": "0gfsqpza8phvma5y3ck0n6p197x1i33w39m3c7jmja4ml121n73d"
   }
  },
- {
-  "ename": "terminal-focus-reporting",
-  "commit": "19e7149a0a2db7df7f890a2c1ad22266e97694d7",
-  "sha256": "0iwq0rabq0sdn4apa5ibfp912j76w7hzg3q5lbxp7fspfwwynvg2",
-  "fetcher": "github",
-  "repo": "veelenga/terminal-focus-reporting.el",
-  "unstable": {
-   "version": [
-    20180830,
-    719
-   ],
-   "commit": "8b84bf18f4c5f1b59a11692eb706f13c3598d9a5",
-   "sha256": "0bbcl0mq62f22n2aipgzx93164x81bgybfd0x7gvsfva76qs8pc4"
-  }
- },
  {
   "ename": "terminal-here",
   "commit": "f8df6f7e23476eb52e7fdfbf9de277d3b44db978",
@@ -119579,25 +119884,30 @@
   "repo": "TxGVNN/terraform-doc",
   "unstable": {
    "version": [
-    20240328,
-    802
+    20240714,
+    418
    ],
    "deps": [
     "org",
     "promise",
     "request"
    ],
-   "commit": "32e65a46d1c31d1524002cc50b33082a84045173",
-   "sha256": "0bvd1drvgfkz8as134f0xdwvsa56l0hl59i66d77yryix3mmlg1f"
+   "commit": "26a6674fcf6f16e4865ff5e6600bb273fdc77779",
+   "sha256": "1180kaj9cc16n2glpc04pnzbia17daxk7dawc7l1hba7mk9vq1wm"
   },
   "stable": {
    "version": [
-    1,
     2,
-    0
+    0,
+    1
+   ],
+   "deps": [
+    "org",
+    "promise",
+    "request"
    ],
-   "commit": "16179e57ce290190c222b27961900657a1981330",
-   "sha256": "1p77m2babfw544cl9vpfjlnmga79hxfwv13hhczywapfqxzki8y6"
+   "commit": "26a6674fcf6f16e4865ff5e6600bb273fdc77779",
+   "sha256": "1180kaj9cc16n2glpc04pnzbia17daxk7dawc7l1hba7mk9vq1wm"
   }
  },
  {
@@ -119608,15 +119918,15 @@
   "repo": "hcl-emacs/terraform-mode",
   "unstable": {
    "version": [
-    20240321,
-    2136
+    20240801,
+    921
    ],
    "deps": [
     "dash",
     "hcl-mode"
    ],
-   "commit": "a645c32a8f0f0d04034262ae5fea330d5c7a33c6",
-   "sha256": "17zb4adh8j333nc4w4ywnw4kvljbanrnkmf0k7m6nv71rp1v56fr"
+   "commit": "abfc10f5e313c4bb99de136a14636e9bc6df74f6",
+   "sha256": "0rlzx80dx1gv0hcpkjnlvabhf124l442pfish1vii1jaqm5b07ps"
   },
   "stable": {
    "version": [
@@ -119713,30 +120023,6 @@
    "sha256": "1dhnvymy00f2h039v1cp4fq8fxhybswwsx4qnpvdjilf1lbcvxiw"
   }
  },
- {
-  "ename": "test-kitchen",
-  "commit": "420d18c76f593338fb28807fcbe3b884be5b1634",
-  "sha256": "1bl3yvj56dq147yplrcwphcxiwvmx5n97y4qpkm9imiv8cnjm1g0",
-  "fetcher": "github",
-  "repo": "jjasghar/test-kitchen-el",
-  "unstable": {
-   "version": [
-    20171129,
-    2035
-   ],
-   "commit": "0fc0ca4808425f03fbeb8125246043723e2a179a",
-   "sha256": "1pip15ysya8nsk1xgz6k6gcjm6g60922r0im2anq4j2gjzdja79k"
-  },
-  "stable": {
-   "version": [
-    0,
-    3,
-    0
-   ],
-   "commit": "ddbcb964ac4700973eaf30ae366f086e3319e51f",
-   "sha256": "004rd6jkaklsbgka9mf2zi5qzxsl2shwl1kw0vgb963xkmk9zaz8"
-  }
- },
  {
   "ename": "test-simple",
   "commit": "a4b76e053faee299f5b770a0e41aa615bf5fbf10",
@@ -120195,21 +120481,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20240707,
-    1631
+    20240818,
+    2324
    ],
-   "commit": "537ed3d61b1aa7f93b5c890eed8f7f73cf59e003",
-   "sha256": "071hg88h5dvw0ksf0xiv5j97s212ybh1jy6v38qqjp746px465w2"
+   "commit": "a591631fe1e77459e71fab018f0c1b326a2f4c26",
+   "sha256": "0d9s46k0h8c7c3pcynlqyjy7bzff9884y8pi0yka6b5gvvn005xf"
   },
   "stable": {
    "version": [
     2024,
-    7,
     8,
+    19,
     0
    ],
-   "commit": "537ed3d61b1aa7f93b5c890eed8f7f73cf59e003",
-   "sha256": "071hg88h5dvw0ksf0xiv5j97s212ybh1jy6v38qqjp746px465w2"
+   "commit": "a591631fe1e77459e71fab018f0c1b326a2f4c26",
+   "sha256": "0d9s46k0h8c7c3pcynlqyjy7bzff9884y8pi0yka6b5gvvn005xf"
   }
  },
  {
@@ -120987,11 +121273,11 @@
   "repo": "avillafiorita/todotxt-mode",
   "unstable": {
    "version": [
-    20200228,
-    952
+    20240802,
+    604
    ],
-   "commit": "8b616ce1cf3e18a60757450a0acf22996abb9b79",
-   "sha256": "1frvksra8s004xknlizs5gz5rhy9xbis5r353pzsybmn1bxa40wk"
+   "commit": "ca4310cfcce4d1f3a6670b31412a9b56462e5b5d",
+   "sha256": "0pjjc9saa08f0xmb06bisg03pmv0nbgsnqmdjz6pph8ilwc1x3hx"
   }
  },
  {
@@ -121035,11 +121321,11 @@
   "repo": "justinlime/toggle-term.el",
   "unstable": {
    "version": [
-    20240616,
-    722
+    20240804,
+    117
    ],
-   "commit": "d17596b8ed52e6a2f0c7f6754ee6fa233d28c146",
-   "sha256": "041p36p0g0qpdfhwh9b1zy0lp2m1w8f3zk9z7m8cpdj87ddqva45"
+   "commit": "54605ed1d03dbfd324d9bec4ee314ab764a2a8dd",
+   "sha256": "15cmn2zwcypx17zxii3m39a7jwb4fsxm9ix8ykbmnxnjfl7kzxha"
   }
  },
  {
@@ -121196,11 +121482,11 @@
   "repo": "jamescherti/tomorrow-night-deepblue-theme.el",
   "unstable": {
    "version": [
-    20240712,
-    1635
+    20240727,
+    51
    ],
-   "commit": "5359e32f641ba4f2d596999d32a702182a1add73",
-   "sha256": "166a7ch6xcl4sw7wj541y7vg962yzjwf8p4c3bajf6r24l6hnllp"
+   "commit": "6e970e273ca3e4228145e968401497b38f0c9760",
+   "sha256": "0cpb8blskri1347csi29vicxiim5lzqdz5q8dndi111vv0i4lz9h"
   },
   "stable": {
    "version": [
@@ -121668,34 +121954,34 @@
  },
  {
   "ename": "transient",
-  "commit": "af5c1593052d63146e850683c461a760ab166033",
-  "sha256": "11a2m4vdccn2yfn5aj2g5smiml69vidir9ss8c70pld17z1wzx07",
+  "commit": "6a9de9fbe3147c9816ac909cfe365e66e888f9b7",
+  "sha256": "1a7q41wn950nj3l19mrlp415svix0v1794f4dx3aja4f8shkzvb1",
   "fetcher": "github",
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20240629,
-    1508
+    20240819,
+    1250
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "32b7a99bf25fbf43fcc6efb9712a2c0888edd3eb",
-   "sha256": "0xjasyipbw1sx1yy81ywdqmz8pmngmyc50n1pacyys771zd96dxq"
+   "commit": "042291c530f71ea778b40a43552ec7263da24e8a",
+   "sha256": "0iddjpzw9hbhpzq81fyc5qsgbiky93acz2gm57hfr9jj54807s1w"
   },
   "stable": {
    "version": [
     0,
     7,
-    2
+    4
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "2d6fae0ca232c2423facbbbf8ece18c856e7d31d",
-   "sha256": "0fkgl374jxar2fhpjn4j67r7qc71xlg15r968lk1bny3aj3wf989"
+   "commit": "b2cb4e578f2362a0354c4a31a6bd89d6c4b63d63",
+   "sha256": "0ad0qkcvc9w6ry8f4b6xrdy52vlxm8nrp67k2p97w6prhyfxbp7p"
   }
  },
  {
@@ -121965,34 +122251,34 @@
  },
  {
   "ename": "tray",
-  "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
-  "sha256": "1zr6v7kypm9icjgxj6hn0gw44cxbnx1w3lfgyr1zjngvj9n94h36",
-  "fetcher": "sourcehut",
+  "commit": "e11a2781aeca4a66c715913872406160ef535d0a",
+  "sha256": "0w9jhi55ya7ggsajghd61b7lzf962zafm2lqc5vk3jhd53iqf0rc",
+  "fetcher": "github",
   "repo": "tarsius/tray",
   "unstable": {
    "version": [
-    20240618,
-    1838
+    20240811,
+    29
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "90fd785e418c6ef95adce5491597f6af2c30b8ea",
-   "sha256": "18ykbcjmdqjrhzg2gg58njl1314hac2dwm0g30cbp72kfwpbwgqw"
+   "commit": "fca0ed0010473a61be135b2791426ae5463fe9ea",
+   "sha256": "14kasydd09aff3jn5zkyk4wp4q97741slin1389673l3l04hha1q"
   },
   "stable": {
    "version": [
     0,
     1,
-    3
+    4
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "90fd785e418c6ef95adce5491597f6af2c30b8ea",
-   "sha256": "18ykbcjmdqjrhzg2gg58njl1314hac2dwm0g30cbp72kfwpbwgqw"
+   "commit": "988afc5967237ed9acfd6d9a53c631e476fccc62",
+   "sha256": "117ddayip71gmn62v179jkqd28d4zjrdl2pz8cnfwmlxaf7236pi"
   }
  },
  {
@@ -122150,26 +122436,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20240707,
-    727
+    20240818,
+    1702
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "b2739d07fadf45520a25862342a1790cd905cff9",
-   "sha256": "0fffai402f3s1zficblaavfchwi6y0bikkkf41gsm417myic91pk"
+   "commit": "1c3d95d018c6ab09dbe0b31530bfb1865fac2e5f",
+   "sha256": "0y34dvfnc1mp4z750mqk1i6f4526x430j0s6wk8cy630vj90p42n"
   },
   "stable": {
    "version": [
     0,
     12,
-    204
+    212
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "b2739d07fadf45520a25862342a1790cd905cff9",
-   "sha256": "0fffai402f3s1zficblaavfchwi6y0bikkkf41gsm417myic91pk"
+   "commit": "1c3d95d018c6ab09dbe0b31530bfb1865fac2e5f",
+   "sha256": "0y34dvfnc1mp4z750mqk1i6f4526x430j0s6wk8cy630vj90p42n"
   }
  },
  {
@@ -122246,8 +122532,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20240613,
-    2014
+    20240815,
+    1227
    ],
    "deps": [
     "ace-window",
@@ -122259,8 +122545,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "54ef590b7621032a76f8f3e307032fc13c802371",
-   "sha256": "116qwsyvb105in31f62an3zvsfah8ncl8bwh2hw0kwbvnrm387vk"
+   "commit": "488dfc0a3aa7c1d35802d4f89be058e761578663",
+   "sha256": "01gljyihn9wyishd39vxav8rdzy19wsp0jyd0kr7w7xv83rbm57n"
   },
   "stable": {
    "version": [
@@ -122608,11 +122894,11 @@
   "repo": "erickgnavar/treesit-ispell.el",
   "unstable": {
    "version": [
-    20240611,
-    117
+    20240816,
+    145
    ],
-   "commit": "56740dccd5a72277fa05f19491e032e0c4701ad2",
-   "sha256": "162q3i1c8v6k8zzbwfm7h6yn4w0r1xvw9039pn3z7widpcz5mczw"
+   "commit": "9e06b5a37945f3ff96a5cfbb79ea3e4c2986bd6a",
+   "sha256": "1fq5j8rx1crwdjxsg18i8l83m0fql9z2rnkfjgjxwc75p83b77hi"
   }
  },
  {
@@ -123219,20 +123505,20 @@
  },
  {
   "ename": "twtxt",
-  "commit": "5490cd1e9008185e1c587fccf70f796e5a4da296",
-  "sha256": "0fpq3nz30v0g355xq0pcwf8iqykvn9af1wdx76v5fgzimlrpwy7l",
-  "fetcher": "github",
+  "commit": "32ad9cfa9ce6471b368488c3048052668c48a616",
+  "sha256": "08001bdqa3q6klirad26skqigp6dv04w9992m1my1smvbbvjyppq",
+  "fetcher": "codeberg",
   "repo": "deadblackclover/twtxt-el",
   "unstable": {
    "version": [
-    20220628,
-    309
+    20240730,
+    151
    ],
    "deps": [
     "request"
    ],
-   "commit": "eb9efa19086fcae343353f6a5e88c3377fd06dd4",
-   "sha256": "142kjwh5ya237j10hj6kvm28d22l8vmhbaahpn87bl70lcpqv3fb"
+   "commit": "d6a0fc57bcc7dd4a4a76a0836beb33900878ea0b",
+   "sha256": "1s5xzi1zqvl6395ynyrlq89d8cisnwzsdj1hgyw6zzd2vz4xy65z"
   }
  },
  {
@@ -123266,20 +123552,20 @@
   "repo": "KeyWeeUsr/typewriter-roll-mode",
   "unstable": {
    "version": [
-    20240225,
-    1412
+    20240817,
+    928
    ],
-   "commit": "99afeb13bd0340a23176c4ebfdabc93117c04069",
-   "sha256": "0xz7b1bgrlqp4bprr3gsgq3vxvh17lk0jgwdxkfsxv6vffqrzc0a"
+   "commit": "9ce34ea14616e478f10abc49727d9e9cee6c5dc3",
+   "sha256": "0kjqimpgm8awjav0m796w3bb0qrbvm2i85cn6b37fxbxa6dsxhql"
   },
   "stable": {
    "version": [
     1,
-    1,
+    2,
     0
    ],
-   "commit": "99afeb13bd0340a23176c4ebfdabc93117c04069",
-   "sha256": "0xz7b1bgrlqp4bprr3gsgq3vxvh17lk0jgwdxkfsxv6vffqrzc0a"
+   "commit": "9ce34ea14616e478f10abc49727d9e9cee6c5dc3",
+   "sha256": "0kjqimpgm8awjav0m796w3bb0qrbvm2i85cn6b37fxbxa6dsxhql"
   }
  },
  {
@@ -123635,6 +123921,21 @@
    "sha256": "033v4ck979lhkpwblci5clacfc1xnkq03p5d1m566wff8dp5flwz"
   }
  },
+ {
+  "ename": "ulisp-mode",
+  "commit": "569af2df55b728a965bcc27f81c777917d1e7b4a",
+  "sha256": "0h6x4lsy0vd8dk6j32yzx2v4v7bnz5x9ph5rklhz628jnq8npjmp",
+  "fetcher": "codeberg",
+  "repo": "deadblackclover/ulisp-mode",
+  "unstable": {
+   "version": [
+    20240807,
+    1000
+   ],
+   "commit": "7f52f030e5bf6e98ba9eee75631a6e2b95f90583",
+   "sha256": "0iqkwrqmbcblnh00w0lsgnf79mcqdb52wrdx41mvq6hx31zgrcjp"
+  }
+ },
  {
   "ename": "uml-mode",
   "commit": "d2dbf909ca733aef6a3da6c48165aa3d2e9dc186",
@@ -123794,11 +124095,11 @@
   "repo": "ideasman42/emacs-undo-fu-session",
   "unstable": {
    "version": [
-    20240709,
-    1418
+    20240713,
+    1427
    ],
-   "commit": "ae94c87b3f6f0ac0639005f506762866e65dcf9a",
-   "sha256": "1irqs9sl0lsjkwxknv54nkwcrq788hz1h4jmh2xx1xn25gfh7nmw"
+   "commit": "beb0e285d074145eaf481a959c903b77c19ae91e",
+   "sha256": "02wvdnzc229aga5pjb5sqbpi22afjqn6q5v8qay901bgc6r6f9pl"
   }
  },
  {
@@ -124664,20 +124965,20 @@
   "repo": "ursalang/ursa-ts-mode",
   "unstable": {
    "version": [
-    20231119,
-    1545
+    20240721,
+    732
    ],
-   "commit": "8a2a6011ff68852c0714a9ef17b25efc519fdd64",
-   "sha256": "0m515zx8k1gh5lji7fs97wcj8r0w488lzid7jrp1s7m3a6cd27hr"
+   "commit": "3ef802532520c31ba7a4101748bac516325890b5",
+   "sha256": "1hqqibzf2nz5apj4m41hilfwwp6i34bkw9mna63c90hy191kk8yq"
   },
   "stable": {
    "version": [
     1,
     3,
-    5
+    6
    ],
-   "commit": "8a2a6011ff68852c0714a9ef17b25efc519fdd64",
-   "sha256": "0m515zx8k1gh5lji7fs97wcj8r0w488lzid7jrp1s7m3a6cd27hr"
+   "commit": "3ef802532520c31ba7a4101748bac516325890b5",
+   "sha256": "1hqqibzf2nz5apj4m41hilfwwp6i34bkw9mna63c90hy191kk8yq"
   }
  },
  {
@@ -125743,11 +126044,11 @@
   "repo": "federicotdn/verb",
   "unstable": {
    "version": [
-    20240708,
-    2311
+    20240808,
+    2150
    ],
-   "commit": "8a2d425ea7b2287090d6464c05f24b8894cfd09b",
-   "sha256": "1v9hsqnfah87zgxpl21867k1lh9ljazjsrdid60qr6s4hxjjn97m"
+   "commit": "ae0c111ab00eb3bc2657fa0f0e1ffb455103ceb0",
+   "sha256": "08dp2j1mdm5gz2s652w4lca3v7pqavv5qfp2vlgp2iv0dzs0na30"
   },
   "stable": {
    "version": [
@@ -125804,8 +126105,8 @@
   "repo": "gmlarumbe/verilog-ext",
   "unstable": {
    "version": [
-    20240407,
-    1352
+    20240729,
+    1502
    ],
    "deps": [
     "ag",
@@ -125820,8 +126121,8 @@
     "verilog-ts-mode",
     "yasnippet"
    ],
-   "commit": "1454457a85c9fb10145f45f80e1d3baa065017e5",
-   "sha256": "1rngn0w88a18hy1cba8qlc71zh3k5611rx4zgvnx8n0b8n6j1758"
+   "commit": "de2f4af5ff669d2006eb84ef4bbf9f6a30cfb478",
+   "sha256": "0lvklhrwx66i4snr50daiadlpmp2ip798l8jap7v11z6zbmr681q"
   },
   "stable": {
    "version": [
@@ -125854,11 +126155,11 @@
   "repo": "gmlarumbe/verilog-ts-mode",
   "unstable": {
    "version": [
-    20240406,
-    2147
+    20240729,
+    1918
    ],
-   "commit": "f2dda1b25a06661569e393b04902be6a8e992b90",
-   "sha256": "18bmp1al4wsz7pcal39qbgb0q2zmib1xvjxz78ylwimpd8x81i7l"
+   "commit": "aa2dd2217006d414e4637cf69515508978fb8bc0",
+   "sha256": "17ff6j9a5qpccjfwvq6mz8l0jkz1pid70x8f4xmbc2zfrbpajk8g"
   },
   "stable": {
    "version": [
@@ -125956,25 +126257,25 @@
   "repo": "minad/vertico",
   "unstable": {
    "version": [
-    20240708,
-    2157
+    20240726,
+    2131
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c971c5106b2ce001b0d263683aa51eaaf7606e10",
-   "sha256": "0pllcx67l5wmb8iyj6ilam3m26qdm9x7cpb7qygsdda3am3grn6h"
+   "commit": "d70fdeb67be9ecc88c438039eefa9ef0e2104005",
+   "sha256": "1jszk3dlw6r9h7i858paby341zh1rbbrxafjg1sp890a0cjdd50p"
   },
   "stable": {
    "version": [
     1,
-    8
+    9
    ],
    "deps": [
     "compat"
    ],
-   "commit": "1def56a1e678ff9a8eeafafda9c474a5fbb097c4",
-   "sha256": "0cxaqlg0mllrnf7zx7j6rdmx3x42s9b2marisi7zwfiymsnbgarr"
+   "commit": "d70fdeb67be9ecc88c438039eefa9ef0e2104005",
+   "sha256": "1jszk3dlw6r9h7i858paby341zh1rbbrxafjg1sp890a0cjdd50p"
   }
  },
  {
@@ -125985,29 +126286,30 @@
   "repo": "radian-software/prescient.el",
   "unstable": {
    "version": [
-    20240505,
-    2249
+    20240803,
+    2320
    ],
    "deps": [
     "compat",
     "prescient",
     "vertico"
    ],
-   "commit": "0765418e4362099db8788fcb745ce9b7602aa001",
-   "sha256": "1194racjqb6m2npsdyzbyf77ajrw8qkaq87ciy2z9fxxmzgwj84w"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   },
   "stable": {
    "version": [
     6,
-    3
+    3,
+    1
    ],
    "deps": [
     "compat",
     "prescient",
     "vertico"
    ],
-   "commit": "c39bf07c56b427bf41aafd7d20eaef5cf3c312b5",
-   "sha256": "0pfc0ycp4cr9zwkjv3rqfkwkx8p52ad7aq2c60j0qwp3yd0cghc4"
+   "commit": "2b8a8b41228bddb2e11eb1c200e98a9edd04797c",
+   "sha256": "0qz3xv38vazxqsl7lan7fshj3gmb0qagkrvl5xzwqhdg0rir981j"
   }
  },
  {
@@ -126062,8 +126364,8 @@
   "repo": "gmlarumbe/vhdl-ext",
   "unstable": {
    "version": [
-    20240407,
-    1353
+    20240808,
+    1543
    ],
    "deps": [
     "ag",
@@ -126075,14 +126377,14 @@
     "ripgrep",
     "vhdl-ts-mode"
    ],
-   "commit": "bd5f97d811f4444ab523a5faace8e599a90d972d",
-   "sha256": "1x72kmwzyhwkxrqx4ijajz8wsxm389mj48ba2y9z1vpsiijvp7i6"
+   "commit": "ead58dc7615b8d923aab6e72c842be336ae3cf92",
+   "sha256": "0b77qwkqgyf9s3zwxnyln67nf9q2k2jlymgi0rp5bfn799z4yjhb"
   },
   "stable": {
    "version": [
     0,
     5,
-    0
+    1
    ],
    "deps": [
     "ag",
@@ -126094,8 +126396,8 @@
     "ripgrep",
     "vhdl-ts-mode"
    ],
-   "commit": "08fc11c16c1e4425fe1dcc352e005c193112c1d7",
-   "sha256": "1q474h728zf6fv7zkh6fhfb81icqmyn48g6df79106z28vvfqdz7"
+   "commit": "ead58dc7615b8d923aab6e72c842be336ae3cf92",
+   "sha256": "0b77qwkqgyf9s3zwxnyln67nf9q2k2jlymgi0rp5bfn799z4yjhb"
   }
  },
  {
@@ -126139,20 +126441,20 @@
   "repo": "gmlarumbe/vhdl-ts-mode",
   "unstable": {
    "version": [
-    20240406,
-    2155
+    20240808,
+    1032
    ],
-   "commit": "eaeefce408085159cacf1ee9424fee20f20b6c39",
-   "sha256": "0p7qw4b8p1rgxd6zh9gpgxvhx7cr0xb9sjykmz74mscl4nfg7wck"
+   "commit": "807fdb43151edcf5bd91399246fc3f6da1326d27",
+   "sha256": "1wfsx9258j20il6b11s7lilmnk4dmriznsb6b3w29mp2xkn9hpkz"
   },
   "stable": {
    "version": [
     0,
     1,
-    2
+    3
    ],
-   "commit": "eaeefce408085159cacf1ee9424fee20f20b6c39",
-   "sha256": "0p7qw4b8p1rgxd6zh9gpgxvhx7cr0xb9sjykmz74mscl4nfg7wck"
+   "commit": "807fdb43151edcf5bd91399246fc3f6da1326d27",
+   "sha256": "1wfsx9258j20il6b11s7lilmnk4dmriznsb6b3w29mp2xkn9hpkz"
   }
  },
  {
@@ -126253,20 +126555,20 @@
   "repo": "jamescherti/vim-tab-bar.el",
   "unstable": {
    "version": [
-    20240710,
-    1928
+    20240714,
+    2213
    ],
-   "commit": "1fec194e7890135c5e06b61a31c78612eec3b546",
-   "sha256": "0gg6wc4cz6g49h356l3ks3hgx3pvlbf976gvl0585c88f4rwvg4p"
+   "commit": "b0846f214602a96a0c812029b10494749eb373a2",
+   "sha256": "0jk5qly6l85q6k5b7y6rbxqcqqd8bhw7fs2wa91bpsy1hv0qbwir"
   },
   "stable": {
    "version": [
     1,
     0,
-    5
+    6
    ],
-   "commit": "ba0d914f725db86c67ddf0469d3f34fdd0f4f2aa",
-   "sha256": "0nahsm1pynsipq0ym2p73rxc90i0sxsj86an207h8d2ag7j37kc6"
+   "commit": "b0846f214602a96a0c812029b10494749eb373a2",
+   "sha256": "0jk5qly6l85q6k5b7y6rbxqcqqd8bhw7fs2wa91bpsy1hv0qbwir"
   }
  },
  {
@@ -126703,11 +127005,11 @@
   "repo": "emacs-vs/vs-dark-theme",
   "unstable": {
    "version": [
-    20240605,
-    134
+    20240729,
+    2203
    ],
-   "commit": "351300bad1a28f5e86f39f6fae9ca5d8a0cfb24d",
-   "sha256": "1jhczlfnw00iqkyb0952fj330wn0ipa9hiyhjc7a3g1c2swp9mql"
+   "commit": "54f887bea8a5846b96febd1faf93c5910b8ac10b",
+   "sha256": "0rs1ppx82bhvnjakn4k12ycfxlia8v0gzbv8wgmyxr4gkl8c1n2g"
   },
   "stable": {
    "version": [
@@ -126726,11 +127028,11 @@
   "repo": "emacs-vs/vs-light-theme",
   "unstable": {
    "version": [
-    20240605,
-    133
+    20240729,
+    2203
    ],
-   "commit": "5eeb6e5df24172497c844da750697b2ca3b750fe",
-   "sha256": "19kizkrqpw7m18pmfr4gi3pzxmkf9vc900z10079crrdw90lqjs4"
+   "commit": "e07fdeb808763b65dd918d7ae936744bc60d49fa",
+   "sha256": "0c4djxj5wzp394rdn3q425qcdpgzm5qla7s4dykpn9ysj0dsj71w"
   },
   "stable": {
    "version": [
@@ -126795,6 +127097,21 @@
    "sha256": "168hvmj3nlbi1p7w5m424sn6shn12kbgjd9spyj60pj1867jq7r1"
   }
  },
+ {
+  "ename": "vsh-mode",
+  "commit": "9a1a2389ac6878bda016186a6741f4296b845615",
+  "sha256": "1wkcl9shpzvgzqpbs9wqjwhf0y8nbysyimq3wwiinxxmvpxybgnd",
+  "fetcher": "github",
+  "repo": "hardenedapple/vsh",
+  "unstable": {
+   "version": [
+    20240730,
+    2036
+   ],
+   "commit": "0d98be666ccc59f9b31521d20dda8d0e07dd53cd",
+   "sha256": "0l7m8i40hfhnd4jrvkjn4n18nfbigmh4sdbc0086mgn9xn23shv5"
+  }
+ },
  {
   "ename": "vterm",
   "commit": "a560fc2dbcfd37485890faf5243fbdb653ecaf99",
@@ -126965,8 +127282,8 @@
   "repo": "d12frosted/vulpea",
   "unstable": {
    "version": [
-    20240712,
-    1635
+    20240716,
+    1704
    ],
    "deps": [
     "dash",
@@ -126974,8 +127291,8 @@
     "org-roam",
     "s"
    ],
-   "commit": "c9eadce7fc85eb170d6319088d021a07f1218521",
-   "sha256": "14c2dkwh3q4nkdk8g22hs0ija22546gx9gwi13mj6nmrc34dyba6"
+   "commit": "f10da46d16af259aba7d703551b4aea42be8bad9",
+   "sha256": "085cqrx7w4lcx6m1bgwkgy3g2zhwyfpwm131c6qwg07v3ryilhp7"
   },
   "stable": {
    "version": [
@@ -127645,11 +127962,11 @@
   "repo": "fxbois/web-mode",
   "unstable": {
    "version": [
-    20240413,
-    1455
+    20240804,
+    821
    ],
-   "commit": "005aa62d6f41fbf9bc045cac3b3b772716ee8ba7",
-   "sha256": "15bd89dwpvsfgc2m0jnnmmwqfqzrd2z9nv2qjdac339ddivm2lp8"
+   "commit": "0c83581d1e93d1d802c730a1d5e90cd1c740e1b2",
+   "sha256": "0lvixg4c5apwrpqljj11b3yrq8nklz4ky4njnh8y6h1j5bisx40p"
   },
   "stable": {
    "version": [
@@ -128276,15 +128593,14 @@
   "repo": "SalOrak/whaler.el",
   "unstable": {
    "version": [
-    20240609,
-    1850
+    20240714,
+    1833
    ],
    "deps": [
-    "f",
-    "ivy"
+    "f"
    ],
-   "commit": "18791f9b5cfa05f7eabd686d572fa37f210ebe85",
-   "sha256": "0gjc9hqq1wz2npk2gw8nfkg2ikfhl3bcmlc0d3jzlpizc9mk6w7f"
+   "commit": "6909cc2280b9c0846255ca98b9f6420ec37efbc3",
+   "sha256": "1nrdyxfh7jidl9826gx20xvawmk63hqla80vgkyw0ab212sbv9k8"
   }
  },
  {
@@ -129128,32 +129444,32 @@
  },
  {
   "ename": "with-editor",
-  "commit": "af5c1593052d63146e850683c461a760ab166033",
-  "sha256": "1wsl1vwvywlc32r5pcc9jqd0pbzq1sn4fppxk3vwl0s5h40v8rnb",
+  "commit": "6a9de9fbe3147c9816ac909cfe365e66e888f9b7",
+  "sha256": "10vj9b0m52k0f89mbmlgzx7y04k6g5zjp6i143vb6h3y66b0qpax",
   "fetcher": "github",
   "repo": "magit/with-editor",
   "unstable": {
    "version": [
-    20240702,
-    1952
+    20240817,
+    1959
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6c9a51b72fa7f454a5a123f738a6a067972eca4e",
-   "sha256": "0y7k3qb53mcy24z3hdmkvnmy0fhnkmsli1b686bx605w2ilqqdif"
+   "commit": "8c550d9e799a0baedb2164471e7ed19fc15d9196",
+   "sha256": "1k9g1hrf6bdslbj1hkc71brj4sh45n837g1a128prxb70lkf6g2m"
   },
   "stable": {
    "version": [
     3,
-    3,
-    4
+    4,
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "322ee26d3a7d3d67840293041837b7e70cffa8d1",
-   "sha256": "1jnjd2pzx03vzimsfdcaa3d11fiqiv6hi5nrk6wj2m9qz8alnj2b"
+   "commit": "78c303a0181f2132e2254f965176b549044d74f2",
+   "sha256": "1hnc0jbjdpjr7xzh8gmhxkcbpw6mbla9vg8vy6py6mdk7ap1zqj8"
   }
  },
  {
@@ -129967,14 +130283,14 @@
   "repo": "jobbflykt/x509-mode",
   "unstable": {
    "version": [
-    20231215,
-    850
+    20240801,
+    719
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b19260d9863f1f7e310154fef71b1f3bd0871241",
-   "sha256": "1angyjpr28zjsw5blsjrqn7vfvlz02pkqxx9ckrjjq14mx2yi125"
+   "commit": "d62e83f1041680df8de7bbfe19aaaa0f2dfa79b6",
+   "sha256": "0dbi5fwid24ilrvagj0s9v9gn1737889swycm20vggkdcij8fzh8"
   }
  },
  {
@@ -130191,15 +130507,28 @@
   "repo": "akirak/xmind-org-el",
   "unstable": {
    "version": [
-    20220907,
-    1310
+    20240723,
+    1455
+   ],
+   "deps": [
+    "dash",
+    "org-ml"
+   ],
+   "commit": "01055f0b9a53d40c9ce6a7b1c259a3a73b4ff413",
+   "sha256": "0z2fchg19jqjalhkd64yx7l3s5rpgb04kvbgcg6s9ld70w8y94gr"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    1
    ],
    "deps": [
     "dash",
     "org-ml"
    ],
-   "commit": "79f0b1d95af2a1b8436cee2d3d6c6115d9c6483d",
-   "sha256": "0khq7zm04pgj7a9alr2yl5s4q6xxyg5zyr90gkixbbc1g3xg59qh"
+   "commit": "01055f0b9a53d40c9ce6a7b1c259a3a73b4ff413",
+   "sha256": "0z2fchg19jqjalhkd64yx7l3s5rpgb04kvbgcg6s9ld70w8y94gr"
   }
  },
  {
@@ -131109,14 +131438,14 @@
   "repo": "elken/yasnippet-capf",
   "unstable": {
    "version": [
-    20240420,
-    1531
+    20240716,
+    1054
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "ea2bbf4f1c5c133ca7105a5cda2bc01c8e378ef5",
-   "sha256": "07aqjni44hick55mphz4xq6rap7m3p5nbbc7x63984r0aa25ckac"
+   "commit": "4c2e33d70cd1d95cf1e08d134b058a6dd90a99c9",
+   "sha256": "0zqwrk1sssivjl9mjj9wm8s8c83hn23r3gxv13hg6dzh97rxllk8"
   }
  },
  {
@@ -132260,19 +132589,19 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20240704,
-    910
+    20240812,
+    1148
    ],
-   "commit": "225d2628025195283170908e81341e3a8d49b022",
-   "sha256": "0x0cc42r56mfwi9cbyaxlnjpjv7hpkhcvn4whx545hzyr51hr53v"
+   "commit": "930e6904d8d14bff80a689ffe93c6b1dc15828ca",
+   "sha256": "1chrymrpl1szk6zbnfd375vj9a1c2xxapdv4ivkmz6cymsr8mbm7"
   },
   "stable": {
    "version": [
     0,
-    6
+    7
    ],
-   "commit": "5be59ca972f3f624d444b7b7d7ca75a06bcd2ce5",
-   "sha256": "0hijdi10l44ky8j66qz6bxmg1vnfhikkd65iqfb3ycg1kwzd4r9p"
+   "commit": "599be69ae1c1283935f98f9aca4ccda47063d82c",
+   "sha256": "0449zsahyzvjlhv27lkj33ybnq86j47paww779zd0qhq550hdnjs"
   }
  },
  {
@@ -132283,27 +132612,27 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20240102,
-    1405
+    20240812,
+    1148
    ],
    "deps": [
     "zk",
     "zk-index"
    ],
-   "commit": "82f636c1edda416794c7115757ecded64f22afbf",
-   "sha256": "1rxrasmhk28h3z9iyssvnhf3a57y2xmfjbl4il3mfd98gg6mhb8i"
+   "commit": "930e6904d8d14bff80a689ffe93c6b1dc15828ca",
+   "sha256": "1chrymrpl1szk6zbnfd375vj9a1c2xxapdv4ivkmz6cymsr8mbm7"
   },
   "stable": {
    "version": [
     0,
-    6
+    7
    ],
    "deps": [
     "zk",
     "zk-index"
    ],
-   "commit": "5be59ca972f3f624d444b7b7d7ca75a06bcd2ce5",
-   "sha256": "0hijdi10l44ky8j66qz6bxmg1vnfhikkd65iqfb3ycg1kwzd4r9p"
+   "commit": "599be69ae1c1283935f98f9aca4ccda47063d82c",
+   "sha256": "0449zsahyzvjlhv27lkj33ybnq86j47paww779zd0qhq550hdnjs"
   }
  },
  {
@@ -132314,25 +132643,25 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20240704,
-    1102
+    20240819,
+    1355
    ],
    "deps": [
     "zk"
    ],
-   "commit": "9a2ece35d2ecec20cc11e2888413a86d03beb40b",
-   "sha256": "14lxs2r8awp92k5ijsvw1fwiz95vc3p5md913cqka4l7hvw9x2cv"
+   "commit": "7d3ef8524d35d0e431ef91b14f1a1af5ca08e36d",
+   "sha256": "06cjr1nkbj667rwx3pp8cq7nd677h0v6i48b206dmpnghckj63gz"
   },
   "stable": {
    "version": [
     0,
-    6
+    7
    ],
    "deps": [
     "zk"
    ],
-   "commit": "5be59ca972f3f624d444b7b7d7ca75a06bcd2ce5",
-   "sha256": "0hijdi10l44ky8j66qz6bxmg1vnfhikkd65iqfb3ycg1kwzd4r9p"
+   "commit": "599be69ae1c1283935f98f9aca4ccda47063d82c",
+   "sha256": "0449zsahyzvjlhv27lkj33ybnq86j47paww779zd0qhq550hdnjs"
   }
  },
  {
@@ -132343,15 +132672,15 @@
   "repo": "localauthor/zk-luhmann",
   "unstable": {
    "version": [
-    20240102,
-    1406
+    20240812,
+    1143
    ],
    "deps": [
     "zk",
     "zk-index"
    ],
-   "commit": "836943c5f6c6cdb932762385bbdf79e8bcfef3d7",
-   "sha256": "14wcqq6p7m1gq382y638fjcdvpd7206lrcrh5abnrprsyjxlr3l7"
+   "commit": "55eef9712984deab320fb1a952c0624af2988128",
+   "sha256": "11dj42pvfyqa0i6a31n2iicxrrh0psvvsiqq0pbrwk90hz7map34"
   }
  },
  {
@@ -132377,26 +132706,26 @@
   "repo": "nnicandro/emacs-zmq",
   "unstable": {
    "version": [
-    20230608,
-    1856
+    20240716,
+    2000
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "9d5679c54f361f518a426586b51686674fd3b0fa",
-   "sha256": "1bg4c26f8n1jy6z9dr2c9fz79myy9lbb5z67797qp1cbx8k6p3n7"
+   "commit": "1d9d5a3b46cfd1a90a45ff777f200eb4d5d6fd9e",
+   "sha256": "0brdnp5fp4gxiq2dz3szb9fdmbs88i1qfqzv03lqzr7arqwn9svk"
   },
   "stable": {
    "version": [
     1,
     0,
-    0
+    1
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "9d5679c54f361f518a426586b51686674fd3b0fa",
-   "sha256": "1bg4c26f8n1jy6z9dr2c9fz79myy9lbb5z67797qp1cbx8k6p3n7"
+   "commit": "37d42dc37506234aa4b35bec6c98500e6f648363",
+   "sha256": "171cm487jbdqi73lk7vc9dsrzhxqic0yvy1vvxwk3b9qx1m2ab6v"
   }
  },
  {
@@ -132882,21 +133211,6 @@
    "sha256": "1kav7xiarm0dgvgxf49qqcy2jp388b51x3qb92dyd3i73n6bk09j"
   }
  },
- {
-  "ename": "zweilight-theme",
-  "commit": "0dccf5900100571b3a17003dd471991463137c38",
-  "sha256": "1caqjq1ijjbnpa1jjs5am1vp9kpcfg17dbyswdfw64q698c50j3x",
-  "fetcher": "github",
-  "repo": "vexx9/Zweilight-Theme-for-Emacs",
-  "unstable": {
-   "version": [
-    20170113,
-    605
-   ],
-   "commit": "890f27c939d8a358c9ef0f402fc3314f475ec874",
-   "sha256": "0pl254c61405n6sgr01qj4z42vqdvbmf59nz55cl23l2q7kdbfdv"
-  }
- },
  {
   "ename": "zygospore",
   "commit": "7fabdb05de9b8ec18a3a566f99688b50443b6b44",
