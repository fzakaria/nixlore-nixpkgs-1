From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] melpa-packages: updated 2025-05-31 (from overlay)
Date: Sat, 31 May 2025 04:48:34 +0000
Message-ID: <412569.patch.7d80183ba618@nixpkgs.nixlore.dev>
In-Reply-To: <412569@nixpkgs.nixlore.dev>
References: <412569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412569/commits/7d80183ba61887340d6dbceab4fada3daa3b3c76
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 1891 +++++++++--------
 1 file changed, 1017 insertions(+), 874 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index a3a38ff0c828..eb439c583b69 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -2130,11 +2130,11 @@
   "repo": "vietor/agtags",
   "unstable": {
    "version": [
-    20240701,
-    1433
+    20250523,
+    1654
    ],
-   "commit": "d47e58d024007d629b5a73c98c7c7e79f64be4d8",
-   "sha256": "13a9j56nnjh1zbglbd844wxr1zyw6jbdpmnmxcvhi9h5vksdxsgl"
+   "commit": "afb45864557fe08570ee26b7bc7bf9197a6a7538",
+   "sha256": "0rmp27yxcrvmdm5dgr0ds8cph6v2x0z2ykqp479k30v6lbwgng6z"
   }
  },
  {
@@ -2223,8 +2223,8 @@
   "repo": "tninja/aider.el",
   "unstable": {
    "version": [
-    20250514,
-    1549
+    20250530,
+    438
    ],
    "deps": [
     "magit",
@@ -2232,13 +2232,13 @@
     "s",
     "transient"
    ],
-   "commit": "0b57024e1bb49e2329d8803e63454a6392499c31",
-   "sha256": "0wa9ivdbi8gc1cdhy9f8m8vrdc5d3n066gjvx0y5ysk4y175jc21"
+   "commit": "b470775e17075693d98591fedaf2feee530ade38",
+   "sha256": "0jsz21jd1v89d1cda81ldwnygpgsfy0g1z73yhjvljvzi9kasqnm"
   },
   "stable": {
    "version": [
     0,
-    9,
+    10,
     0
    ],
    "deps": [
@@ -2247,8 +2247,8 @@
     "s",
     "transient"
    ],
-   "commit": "a86111360cc9d1fd69c7082923feac67ce8743cd",
-   "sha256": "0r2axp6nx1wrc84z6mby4ixabwcq52n5q4lwfwllzgig85flx56x"
+   "commit": "ddaa748907764694f4a83a35b67bf6584a73e961",
+   "sha256": "10vkd9ykk2kjvb0dqgz2z0n337zbh55d1vgq8nmavz6j6x7773di"
   }
  },
  {
@@ -2259,29 +2259,47 @@
   "repo": "MatthewZMD/aidermacs",
   "unstable": {
    "version": [
-    20250515,
-    1727
+    20250529,
+    531
    ],
    "deps": [
     "compat",
     "markdown-mode",
     "transient"
    ],
-   "commit": "e829b9e2964a41aa1b1754c44dd46031fb2d5d0d",
-   "sha256": "1842wh65b69zabm3vgqwbq9jacz9wnh6klmskk92dayxd6aqdb32"
+   "commit": "1f4fe4e8ac05c12c310e6c32893b4ab519efbd47",
+   "sha256": "1j6g6yf9ckarpmalckakfr3h2ligqinq1ybnxy1z5wn37i00nc21"
   },
   "stable": {
    "version": [
     1,
-    3
+    4
    ],
    "deps": [
     "compat",
     "markdown-mode",
     "transient"
    ],
-   "commit": "9eef7a26e50669b5fea16ede7bbf9a11848dba4d",
-   "sha256": "15p10im3rv0yv33ygq4kzxrqakdq240mazxhj5sms6m361kgr83z"
+   "commit": "727498e375e8320723f8adb3814163ce22e23c34",
+   "sha256": "11mmr222gk3g09rz4852yirxgrp0p7n7aa0x0hy7rfah7h2xy2vv"
+  }
+ },
+ {
+  "ename": "aidev-mode",
+  "commit": "991fa7d6c169868a9212507c372ec4b4209544ce",
+  "sha256": "0387im3jprqshrgpmw3wqj1mi88max9xvbm2mf3lpkdsi7s4pi98",
+  "fetcher": "github",
+  "repo": "inaimathi/aidev-mode",
+  "unstable": {
+   "version": [
+    20250318,
+    2144
+   ],
+   "deps": [
+    "request"
+   ],
+   "commit": "5a71b7ddc43be3629e2c2928e349fee78099989f",
+   "sha256": "1vyfvsb8abh1v8sqnlb4hgcycgqs1xa0parjwmqyax5kz6zimd99"
   }
  },
  {
@@ -2675,11 +2693,11 @@
   "repo": "domtronn/all-the-icons.el",
   "unstable": {
    "version": [
-    20240623,
-    1800
+    20250527,
+    927
    ],
-   "commit": "39ef44f810c34e8900978788467cc675870bcd19",
-   "sha256": "00d7z43xxbgfi0yms57qj5yksd6wfri186fq26fjrdn5xbqqjnja"
+   "commit": "4778632b29c8c8d2b7cd9ce69535d0be01d846f9",
+   "sha256": "1917pig6zqxl1c57q2rj9jn5w61ks2xnvy4jpkjq009ks7wlrs6w"
   },
   "stable": {
    "version": [
@@ -3879,11 +3897,11 @@
   "repo": "emacsmirror/apel",
   "unstable": {
    "version": [
-    20241127,
-    1623
+    20250519,
+    1829
    ],
-   "commit": "c58622cc6d2f6b503d3a930a2c48050be8e695cf",
-   "sha256": "0whqwnmd97gam65hc5pbk1li8v2jfi7ncjnps528gk8sx9zp8963"
+   "commit": "bfd3ca11343ef5839dd1247622959891c740294b",
+   "sha256": "1lpqpzikvyk7681nky6pmmx4q6mwcg7zfp0qnyvf4n9ifrhf43kp"
   }
  },
  {
@@ -3894,11 +3912,11 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20250514,
-    109
+    20250519,
+    2342
    ],
-   "commit": "82cbb665bc6a62de59e00aa76dcef29ef3a6c3a2",
-   "sha256": "06zbl4syvk05qh57mlzwyw9avyag26yirw99b9l3z0fxcmyn8l39"
+   "commit": "7eaaf3f45703d49e494f6dd0555633cf6b355817",
+   "sha256": "0iaid0b0z9wf9djcxlib85f26lms7j0fv1l1wwgk77v261pvch00"
   },
   "stable": {
    "version": [
@@ -4182,11 +4200,11 @@
   "repo": "motform/arduino-cli-mode",
   "unstable": {
    "version": [
-    20250412,
-    2204
+    20250524,
+    901
    ],
-   "commit": "15c3e0a7fa766cbb05c7fc4cb3696c18353e1817",
-   "sha256": "1wvzim8anrxd34ynvp6v7qi0gq27wcp09xywcwfrkbc37f7lmjv2"
+   "commit": "aa93d49dc90c54e61b70f40fe88967fc0ae04927",
+   "sha256": "1b84gaz8libqfapkgxfbbsbn5pvzxnm6b7c96vbxa0ry3jc0bd34"
   }
  },
  {
@@ -4499,10 +4517,10 @@
  },
  {
   "ename": "astro-ts-mode",
-  "commit": "62d86658814385cef1905f7e2b1919c4ddce86b9",
-  "sha256": "1jsg49wq5h686c7ncvslsm4fnvidqjf6gqjv3d7m1pn7f3rwd63p",
-  "fetcher": "github",
-  "repo": "Sorixelle/astro-ts-mode",
+  "commit": "184b376054d773db97c5b961620c713b3ba2d180",
+  "sha256": "1dj5qvbcprbcz188m2r3jy7kv606nri1ayc0vnp3vnrfja0qgfm8",
+  "fetcher": "git",
+  "url": "https://git.isincredibly.gay/srxl/astro-ts-mode.git",
   "unstable": {
    "version": [
     20250308,
@@ -4859,16 +4877,16 @@
   "repo": "jyp/attrap",
   "unstable": {
    "version": [
-    20230810,
-    808
+    20250524,
+    1343
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "bb61a4bc3d85a76e807f1ecede17031b51c8caed",
-   "sha256": "01jf1rp1inwig72j4n752cvk29c9zi5kc68mqnsj51cqga3w42xi"
+   "commit": "610c4cead025d9569bd0b4a465be93b9c5ee3a39",
+   "sha256": "0awz0smvkhg4fbji7sgl9x3kcg15cygzxxx6fwrm8wmm6gcaazs9"
   },
   "stable": {
    "version": [
@@ -6774,14 +6792,14 @@
   "repo": "captainflasmr/bank-buddy",
   "unstable": {
    "version": [
-    20250509,
-    734
+    20250526,
+    1515
    ],
    "deps": [
     "async"
    ],
-   "commit": "b30c04b375e71a01430d85146630a514870d4e9b",
-   "sha256": "1aizbkvs99swig8zr3xinrvfh3ijiaf4ddpw84dn535vxl4v3hj9"
+   "commit": "762ad9e24fa2fe38991513b6b5166c0df8fdd689",
+   "sha256": "1ibj2zxh98l7qck9nw4k9zpx025pbilr1b584f2690q2bwbizkrd"
   },
   "stable": {
    "version": [
@@ -6873,11 +6891,11 @@
   "repo": "tinted-theming/base16-emacs",
   "unstable": {
    "version": [
-    20250420,
-    126
+    20250525,
+    140
    ],
-   "commit": "71e1ccc7bbc7a12b20b230944d91128f380e82db",
-   "sha256": "180q3jb1l2gyl2vpygf3vjr87zljmncxkb18gbshbxsbyrzb3cph"
+   "commit": "178d602a5433ce7268f9d27a684622e16df442ef",
+   "sha256": "0wffxnnlwqkfd6hi87wlw0pqdaj5aq6rapibn0wv1a6cdmr94cz4"
   },
   "stable": {
    "version": [
@@ -8039,15 +8057,16 @@
   "repo": "lorniu/bilibili.el",
   "unstable": {
    "version": [
-    20250312,
-    743
+    20250527,
+    850
    ],
    "deps": [
     "mpvi",
-    "org"
+    "org",
+    "pdd"
    ],
-   "commit": "7b4c735e9f69d9d67b9cc772452991a71069bd9f",
-   "sha256": "02xzlswpgiqmn7yb0k05jicg6n3r0wji12xl12g92nni4yjr923x"
+   "commit": "ccc8cabe4b6d724782edccbf6cf09af5371b26fb",
+   "sha256": "0jqbgc642mw5ahkpd6yzq13lqdp4d4qwzbfapxz4ln1lzkcjda0l"
   }
  },
  {
@@ -8251,8 +8270,8 @@
   "repo": "SqrtMinusOne/biome",
   "unstable": {
    "version": [
-    20240519,
-    1037
+    20250527,
+    1523
    ],
    "deps": [
     "compat",
@@ -8260,8 +8279,8 @@
     "request",
     "transient"
    ],
-   "commit": "6c5d786219741e10332304566d4a18db3eddae2b",
-   "sha256": "0jr2zwzddf6hhmarj9z9dhfcpa7dkid36qy5fms0ncin8bdccl28"
+   "commit": "ddefc33ef572978f84e0abc7aa1d49aa02b24b6a",
+   "sha256": "1xq8hjz765kgrsn00bag4mx908f093ca2l0i7ij42wdzrlpj6nh8"
   }
  },
  {
@@ -9089,16 +9108,16 @@
   "repo": "jyp/boon",
   "unstable": {
    "version": [
-    20250101,
-    2055
+    20250527,
+    1749
    ],
    "deps": [
     "dash",
     "expand-region",
     "multiple-cursors"
    ],
-   "commit": "237b963231eeb820b5024191ebdf2a4353851bbb",
-   "sha256": "1c38yh3ar3wxsk77qwaf8db8ckjmvdb5wf559dpq1201hfda93l6"
+   "commit": "b562e2dbcb089e37ff5a1276f6a5663af6dc15e1",
+   "sha256": "0qyxh8p9nc28gp1r76mazs383cg5mfhyxkcxm0ssfxqv8svvyrcp"
   },
   "stable": {
    "version": [
@@ -9122,15 +9141,15 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20250428,
-    1247
+    20250527,
+    2129
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "a9a7ad9746a2b759d183e39166739f15da34604b",
-   "sha256": "12xd36ai6d177m750pn7aflwf3b1n9h0m3gyf0m0fasg2mr6944b"
+   "commit": "746d6cc25f8f42ef07ce911f2252c614cc5ffc77",
+   "sha256": "1ls0yxc971f7gdxl4mrnzmr8q2mg055id09hx9j1lf8s8269w5x3"
   },
   "stable": {
    "version": [
@@ -10948,8 +10967,8 @@
   "repo": "chenyanming/calibredb.el",
   "unstable": {
    "version": [
-    20250509,
-    1401
+    20250527,
+    44
    ],
    "deps": [
     "dash",
@@ -10959,8 +10978,8 @@
     "s",
     "transient"
    ],
-   "commit": "689ea5157e62947c149aee32fdee0ae8cad13b44",
-   "sha256": "180y11p69pvyfy2nvn52cics4knw50gza5njjyzidwb76xpqyc8z"
+   "commit": "7d33947462c77f9e87e8078fa7b7b398feeef0f7",
+   "sha256": "1270nx2kjpbs6avq97lbaghl4kp2mycq267nc937g2z01gcjjllf"
   },
   "stable": {
    "version": [
@@ -11150,25 +11169,25 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20250509,
-    2032
+    20250521,
+    645
    ],
    "deps": [
     "compat"
    ],
-   "commit": "4b5be758515cf06cf22de2d1b5de459491f7197b",
-   "sha256": "106b179y26y93zd897dx3clglqnvw2xz2f3k3siv9nb4ggcjsvhj"
+   "commit": "c9191ee9e13e86a7b40c3d25c8bf7907c085a1cf",
+   "sha256": "0jdlk2i4mksp7dh71hvz93125z9y1vrfq78jiazzmwyimnawq5zh"
   },
   "stable": {
    "version": [
     2,
-    0
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2e86b6deed2844fc1345ff01bc92c3a849a33778",
-   "sha256": "0wm0y982zrfzzbdizpvr39c55bhp9y7l7w1sp8ps1b4ijbmgd0r9"
+   "commit": "c9191ee9e13e86a7b40c3d25c8bf7907c085a1cf",
+   "sha256": "0jdlk2i4mksp7dh71hvz93125z9y1vrfq78jiazzmwyimnawq5zh"
   }
  },
  {
@@ -11263,20 +11282,20 @@
   "repo": "ayrat555/cargo-mode",
   "unstable": {
    "version": [
-    20250106,
-    718
+    20250529,
+    1140
    ],
-   "commit": "944323be2fec761555dc2952fe18b7c71f1c5d9a",
-   "sha256": "1ilnh7ab9zscd1ivfk925xcaih8r6bj42fkl3xi27c6ppgy7g9ky"
+   "commit": "b1fb87c17fcd22d798bb04115e65ecf83e8c929a",
+   "sha256": "0nprja97788hsrm5p168ib7mzyqn0n37kz4cl857nbb372r1gvm5"
   },
   "stable": {
    "version": [
     0,
     0,
-    8
+    9
    ],
-   "commit": "944323be2fec761555dc2952fe18b7c71f1c5d9a",
-   "sha256": "1ilnh7ab9zscd1ivfk925xcaih8r6bj42fkl3xi27c6ppgy7g9ky"
+   "commit": "b1fb87c17fcd22d798bb04115e65ecf83e8c929a",
+   "sha256": "0nprja97788hsrm5p168ib7mzyqn0n37kz4cl857nbb372r1gvm5"
   }
  },
  {
@@ -11478,26 +11497,26 @@
   "repo": "kickingvegas/casual",
   "unstable": {
    "version": [
-    20250509,
-    1838
+    20250519,
+    1616
    ],
    "deps": [
     "transient"
    ],
-   "commit": "f478f82a9cf11402688186181ca8e96a60476261",
-   "sha256": "0ndl3fzdy3352f3vddl26qwqjh5lk492knk0qqd2v1xs40bcwa4f"
+   "commit": "006b3d4ba15969946c9aa9255c8ac6b1ac82a409",
+   "sha256": "11bghffxrs9r2m9hv5xdxqs6hcqrvz7g55ry60mcdcak19jr08gi"
   },
   "stable": {
    "version": [
     2,
     4,
-    2
+    3
    ],
    "deps": [
     "transient"
    ],
-   "commit": "f478f82a9cf11402688186181ca8e96a60476261",
-   "sha256": "0ndl3fzdy3352f3vddl26qwqjh5lk492knk0qqd2v1xs40bcwa4f"
+   "commit": "006b3d4ba15969946c9aa9255c8ac6b1ac82a409",
+   "sha256": "11bghffxrs9r2m9hv5xdxqs6hcqrvz7g55ry60mcdcak19jr08gi"
   }
  },
  {
@@ -12392,26 +12411,26 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20250513,
-    904
+    20250530,
+    1148
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "80c75e0775f171d537ea4fd3d44ce9cdcf6b28a7",
-   "sha256": "0ir6xvw2l6y1z38dcwbyhpp73k2z7dfgg089a2gpqpf2w5jl1bmn"
+   "commit": "052973946b8cf556ff36e3a360628175c50fce5d",
+   "sha256": "1scm9xi6zn26xiks2x1vxjfqsj6hg8d1nq9q2495z9jjk2j62h0i"
   },
   "stable": {
    "version": [
     2,
-    19,
+    22,
     1
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "3c8d95d9a550d2fb278bdf32e8446fed1974af03",
-   "sha256": "1fdav9jj06nav696xlqq4shmqshchsxyankmbllz6hlsjyxgfwvm"
+   "commit": "052973946b8cf556ff36e3a360628175c50fce5d",
+   "sha256": "1scm9xi6zn26xiks2x1vxjfqsj6hg8d1nq9q2495z9jjk2j62h0i"
   }
  },
  {
@@ -13077,8 +13096,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20250505,
-    1711
+    20250529,
+    1006
    ],
    "deps": [
     "clojure-mode",
@@ -13089,8 +13108,8 @@
     "spinner",
     "transient"
    ],
-   "commit": "42e3cbac961a1d5f3b6cc1f8de3ce912ad73a6ee",
-   "sha256": "1yr19khh7ackr5zlkj4bff9rij53d00n24djkg7cymx355ss4322"
+   "commit": "187a7e80b103fa706905ac7f43b8a25bbf6cebbf",
+   "sha256": "1am8dz59lxhbwx27lv4gj5wf4lnw9n4mb4aj27waid7jwa4cmqam"
   },
   "stable": {
    "version": [
@@ -13438,16 +13457,16 @@
   "repo": "pprevos/citar-denote",
   "unstable": {
    "version": [
-    20250225,
-    927
+    20250528,
+    209
    ],
    "deps": [
     "citar",
     "dash",
     "denote"
    ],
-   "commit": "ee33058fbce47b9874af6928b202223e6b12700b",
-   "sha256": "1l9dss6j7pwm625ggn0r6qqpxwwfsdrh5ngn9vibglvz2yi507wx"
+   "commit": "6bff8e830dcbf5a57384d065b4e127349841251d",
+   "sha256": "10z4yvb06s6yi5bvhz06lfp89ggfdwczv1vvx420rxcgig8r7h0f"
   },
   "stable": {
    "version": [
@@ -13504,30 +13523,30 @@
   "repo": "krisbalintona/citar-org-node",
   "unstable": {
    "version": [
-    20250422,
-    839
+    20250527,
+    2252
    ],
    "deps": [
     "citar",
     "ht",
     "org-node"
    ],
-   "commit": "ba832ea2c5a774d4dc5bcb66f321a030c6380600",
-   "sha256": "00k4h1qxcpwyglajxvycqafsibck9314bm7a12zq7pm4pa4ikjbz"
+   "commit": "edc3e7e7abfd8dc5ad029df79d28b0c317ff8ac7",
+   "sha256": "1qjhz09p55w36rr59jr38pwphsszb227ymcmbssx815h0n6g2n86"
   },
   "stable": {
    "version": [
     0,
     2,
-    5
+    6
    ],
    "deps": [
     "citar",
     "ht",
     "org-node"
    ],
-   "commit": "26979a7226e0149167c48e24dc43f72b8d12f798",
-   "sha256": "11hzn7gyh6vdcpbvy5l3v9b3ja5n4kr8xxd8nq43xvdggp6gj6v4"
+   "commit": "edc3e7e7abfd8dc5ad029df79d28b0c317ff8ac7",
+   "sha256": "1qjhz09p55w36rr59jr38pwphsszb227ymcmbssx815h0n6g2n86"
   }
  },
  {
@@ -13570,8 +13589,8 @@
   "repo": "andras-simonyi/citeproc-el",
   "unstable": {
    "version": [
-    20240722,
-    1110
+    20250525,
+    1011
    ],
    "deps": [
     "compat",
@@ -13583,8 +13602,8 @@
     "s",
     "string-inflection"
    ],
-   "commit": "54184baaff555b5c7993d566d75dd04ed485b5c0",
-   "sha256": "003c8xjdz69irdgi58yibkgai4is0ffbavvkl370n214rwhhhib9"
+   "commit": "e3bf1f80bcd64edf4afef564c0d94d38aa567d61",
+   "sha256": "1158cqchq5zprxwbf1ayjh0i0wl907jkcdj97f3skrbdj9rx4pcn"
   },
   "stable": {
    "version": [
@@ -14481,20 +14500,20 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20241211,
-    1522
+    20250527,
+    840
    ],
-   "commit": "76630045fb5b1660c91e2ab960f5636f4d567c47",
-   "sha256": "1zgi9vd753af3zipxhj5b4v3b8j8bhs0hbgz8ng8i9dqd92xh6pp"
+   "commit": "d336db623e7ae8cffff50aaaea3f1b05cc4ccecb",
+   "sha256": "123x8rwv4nb30h1rz7avshvr00xjfjjsmzrqsyxhgdm3f0rhac5w"
   },
   "stable": {
    "version": [
     5,
-    19,
+    20,
     0
    ],
-   "commit": "4afdd3539036bbd6b1c01b2e00559676c4d40085",
-   "sha256": "0kv7jw1cg145zcy0pffjk9n2kkcgdn46nb2ny06ynadbivk2l4ds"
+   "commit": "d336db623e7ae8cffff50aaaea3f1b05cc4ccecb",
+   "sha256": "123x8rwv4nb30h1rz7avshvr00xjfjjsmzrqsyxhgdm3f0rhac5w"
   }
  },
  {
@@ -14505,26 +14524,26 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20240526,
-    1824
+    20250527,
+    840
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "4afdd3539036bbd6b1c01b2e00559676c4d40085",
-   "sha256": "0kv7jw1cg145zcy0pffjk9n2kkcgdn46nb2ny06ynadbivk2l4ds"
+   "commit": "d336db623e7ae8cffff50aaaea3f1b05cc4ccecb",
+   "sha256": "123x8rwv4nb30h1rz7avshvr00xjfjjsmzrqsyxhgdm3f0rhac5w"
   },
   "stable": {
    "version": [
     5,
-    19,
+    20,
     0
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "4afdd3539036bbd6b1c01b2e00559676c4d40085",
-   "sha256": "0kv7jw1cg145zcy0pffjk9n2kkcgdn46nb2ny06ynadbivk2l4ds"
+   "commit": "d336db623e7ae8cffff50aaaea3f1b05cc4ccecb",
+   "sha256": "123x8rwv4nb30h1rz7avshvr00xjfjjsmzrqsyxhgdm3f0rhac5w"
   }
  },
  {
@@ -14598,11 +14617,11 @@
   "repo": "clojure-emacs/clojure-ts-mode",
   "unstable": {
    "version": [
-    20250515,
-    732
+    20250530,
+    857
    ],
-   "commit": "c2269ea10a9129113a98eb58fc8abd8888a07e94",
-   "sha256": "0xd2gdny14x43d553bxn63nmscgkcqhy30196fzyn7m7imfv6hkx"
+   "commit": "a16c6b46f7af693b19f4b9ac712134fcf738fbf3",
+   "sha256": "06w3ma1f8ws587jynj6qdbvac124x31myafwpx85ris9fy1arb9g"
   },
   "stable": {
    "version": [
@@ -16530,15 +16549,15 @@
   "repo": "pkryger/company-forge.el",
   "unstable": {
    "version": [
-    20250402,
-    735
+    20250522,
+    541
    ],
    "deps": [
     "company",
     "forge"
    ],
-   "commit": "535139ed9f0fa92f5e53d9c1b89cb4194e5f2cff",
-   "sha256": "0prpblvckpxrdlvgsnrlvmr1265mvrnn5pp7xk4c00c91m5nmg5q"
+   "commit": "fa185e94f453046ae3e1a89ff5412d4be1f26efb",
+   "sha256": "1301wxjnr4fzism4yd0rh623551hjlsic1w7fdr6vd1nc7i6jnma"
   }
  },
  {
@@ -18414,25 +18433,25 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20250512,
-    1410
+    20250530,
+    1248
    ],
    "deps": [
     "compat"
    ],
-   "commit": "eae64815fbfa74327dcda9de3cb1b9a725d59b2d",
-   "sha256": "16cx1qzwylaar3lxi7f6507pv5vz4skjk40ghw0h6njgra13af4j"
+   "commit": "efad758b85b9b8af6d92e8c8d896eaba0623b8c3",
+   "sha256": "1jrjb0vl4yl928hi7mh6pdk0faancbrab1m1lcnfra7izbjwlbgf"
   },
   "stable": {
    "version": [
     2,
-    3
+    4
    ],
    "deps": [
     "compat"
    ],
-   "commit": "48d09c200c683ffb09ad5863d5496e230b9fe3f9",
-   "sha256": "01aiq5325xpxd0j88kjapryp44c1brifcks2s655w1fyhippmr9w"
+   "commit": "e57fbb65584f3160f98a2569b1674c8065ec8df8",
+   "sha256": "1yppysk6jqgpqlrvid4h0vdw1sbg09a0rp966m8k2klpjxd1ihml"
   }
  },
  {
@@ -18716,16 +18735,16 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250415,
-    214
+    20250522,
+    523
    ],
    "deps": [
     "consult",
     "markdown-mode",
     "ox-gfm"
    ],
-   "commit": "3a352593aa1da234c8fb9df335bb1ec6f509fc23",
-   "sha256": "188ac5vl3mspp8dp78hfizpjj3v4cmqd0i5sjxvavgby244rxmi8"
+   "commit": "c3513c6e66fe2871d54a32b4c469c26aa5db4da5",
+   "sha256": "109dapd54ywl62avr0xrwsxa11y6idlypw3qcq72fxxa7dw64qam"
   },
   "stable": {
    "version": [
@@ -18737,8 +18756,8 @@
     "markdown-mode",
     "ox-gfm"
    ],
-   "commit": "3a352593aa1da234c8fb9df335bb1ec6f509fc23",
-   "sha256": "188ac5vl3mspp8dp78hfizpjj3v4cmqd0i5sjxvavgby244rxmi8"
+   "commit": "c3513c6e66fe2871d54a32b4c469c26aa5db4da5",
+   "sha256": "109dapd54ywl62avr0xrwsxa11y6idlypw3qcq72fxxa7dw64qam"
   }
  },
  {
@@ -18749,16 +18768,16 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250415,
-    214
+    20250522,
+    523
    ],
    "deps": [
     "consult",
     "consult-gh",
     "embark-consult"
    ],
-   "commit": "3a352593aa1da234c8fb9df335bb1ec6f509fc23",
-   "sha256": "188ac5vl3mspp8dp78hfizpjj3v4cmqd0i5sjxvavgby244rxmi8"
+   "commit": "c3513c6e66fe2871d54a32b4c469c26aa5db4da5",
+   "sha256": "109dapd54ywl62avr0xrwsxa11y6idlypw3qcq72fxxa7dw64qam"
   },
   "stable": {
    "version": [
@@ -18770,8 +18789,8 @@
     "consult-gh",
     "embark-consult"
    ],
-   "commit": "3a352593aa1da234c8fb9df335bb1ec6f509fc23",
-   "sha256": "188ac5vl3mspp8dp78hfizpjj3v4cmqd0i5sjxvavgby244rxmi8"
+   "commit": "c3513c6e66fe2871d54a32b4c469c26aa5db4da5",
+   "sha256": "109dapd54ywl62avr0xrwsxa11y6idlypw3qcq72fxxa7dw64qam"
   }
  },
  {
@@ -18782,16 +18801,16 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250415,
-    214
+    20250522,
+    523
    ],
    "deps": [
     "consult",
     "consult-gh",
     "forge"
    ],
-   "commit": "3a352593aa1da234c8fb9df335bb1ec6f509fc23",
-   "sha256": "188ac5vl3mspp8dp78hfizpjj3v4cmqd0i5sjxvavgby244rxmi8"
+   "commit": "c3513c6e66fe2871d54a32b4c469c26aa5db4da5",
+   "sha256": "109dapd54ywl62avr0xrwsxa11y6idlypw3qcq72fxxa7dw64qam"
   },
   "stable": {
    "version": [
@@ -18803,8 +18822,8 @@
     "consult-gh",
     "forge"
    ],
-   "commit": "3a352593aa1da234c8fb9df335bb1ec6f509fc23",
-   "sha256": "188ac5vl3mspp8dp78hfizpjj3v4cmqd0i5sjxvavgby244rxmi8"
+   "commit": "c3513c6e66fe2871d54a32b4c469c26aa5db4da5",
+   "sha256": "109dapd54ywl62avr0xrwsxa11y6idlypw3qcq72fxxa7dw64qam"
   }
  },
  {
@@ -18815,16 +18834,16 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250415,
-    214
+    20250522,
+    523
    ],
    "deps": [
     "consult",
     "consult-gh",
     "pr-review"
    ],
-   "commit": "3a352593aa1da234c8fb9df335bb1ec6f509fc23",
-   "sha256": "188ac5vl3mspp8dp78hfizpjj3v4cmqd0i5sjxvavgby244rxmi8"
+   "commit": "c3513c6e66fe2871d54a32b4c469c26aa5db4da5",
+   "sha256": "109dapd54ywl62avr0xrwsxa11y6idlypw3qcq72fxxa7dw64qam"
   },
   "stable": {
    "version": [
@@ -18836,8 +18855,8 @@
     "consult-gh",
     "pr-review"
    ],
-   "commit": "3a352593aa1da234c8fb9df335bb1ec6f509fc23",
-   "sha256": "188ac5vl3mspp8dp78hfizpjj3v4cmqd0i5sjxvavgby244rxmi8"
+   "commit": "c3513c6e66fe2871d54a32b4c469c26aa5db4da5",
+   "sha256": "109dapd54ywl62avr0xrwsxa11y6idlypw3qcq72fxxa7dw64qam"
   }
  },
  {
@@ -19419,8 +19438,8 @@
   "repo": "chep/copilot-chat.el",
   "unstable": {
    "version": [
-    20250515,
-    514
+    20250529,
+    1744
    ],
    "deps": [
     "aio",
@@ -19431,8 +19450,8 @@
     "shell-maker",
     "transient"
    ],
-   "commit": "e9c8a480d8a518a1a069afff1f1bc51ff2b0a2fc",
-   "sha256": "1zs9ypz4b8idfhkrm7laj5fw3hgfxg3ckbl9g40jyckiiajf7w98"
+   "commit": "a2a920966a85e5bef5c36f5996cdda23030f6ef2",
+   "sha256": "0vdpbd98wdlhlg5pcjnj9nnb3p4fd6j0vcpkp91qvrpipl7wj9zr"
   },
   "stable": {
    "version": [
@@ -19603,25 +19622,25 @@
   "repo": "minad/corfu",
   "unstable": {
    "version": [
-    20250516,
-    1841
+    20250528,
+    1945
    ],
    "deps": [
     "compat"
    ],
-   "commit": "10e24c8bdbdd4e6d3145878f3ce4357c3753b0a1",
-   "sha256": "0rqvnmv566ncppm4k2m5pi03llcvrxqs0piax1yp672cp4g77fpk"
+   "commit": "52045e7168dadb00d374db557c44e6fcbcf8c762",
+   "sha256": "1i9855120bn9y8wzr2m165i16pw7ky8dh5acskb550illbc8avl2"
   },
   "stable": {
    "version": [
     2,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6db826974963f8fb5d8b9832e7c09da2fea3296a",
-   "sha256": "0l6hyj8nywvqrjzy0mnp0g5al9qrcvgrbj3xxx33474s719gk405"
+   "commit": "77e639bc6b982be09f355390beef6f200936109a",
+   "sha256": "1zyjix22jinbnvc90kv31gzlvpqicfx5iyrwsjmbjcxm1cwpb59y"
   }
  },
  {
@@ -20579,6 +20598,21 @@
    "sha256": "0yspf51h5b7wbqvi9lbd22chyw799n5d05xdzl5axg0i33lzk7bq"
   }
  },
+ {
+  "ename": "cppinsights",
+  "commit": "b7c4c978d3b82366911488e27d64af7cf864e7e2",
+  "sha256": "03pmjw3kjykmxrf71vs1hrnb9qzmmwacqbwnxb25a2gpwzx110hj",
+  "fetcher": "github",
+  "repo": "chrischen3121/cppinsights.el",
+  "unstable": {
+   "version": [
+    20250519,
+    101
+   ],
+   "commit": "941e48a0d5c4a6aed865d8be30ebca006b5a6e3f",
+   "sha256": "0sz6bgk2i7jgr1g31pyxr1b4sknipiic3li1k5fwrfx35gs92hnm"
+  }
+ },
  {
   "ename": "cpputils-cmake",
   "commit": "9b84a159e97f7161d0705da5dd5e8c34ae5cb848",
@@ -22560,11 +22594,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20250509,
-    2153
+    20250521,
+    900
    ],
-   "commit": "300f87567df7b177bb5a2f2b757983e80c596547",
-   "sha256": "0kl2pmcfiiflgfhxq7mh5psc4aqrfgaydm4icr0c7s3xpvpvk5nm"
+   "commit": "f07661b39bec3683cf9edb7b1c58f6e658b6f764",
+   "sha256": "0nc9sq12pppnl0yqgyczlrf8qqnxqnr942hbwg50wiqx57fkki0s"
   },
   "stable": {
    "version": [
@@ -24254,14 +24288,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20250507,
-    2037
+    20250519,
+    214
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "c2852b0e4b9d8b3b499b5df72d1fc549838a646e",
-   "sha256": "0irx9r5qs04n8m4fprbbdy3azmcjc72hf1qzffai5vi41rk4d2sh"
+   "commit": "b5547efdd4196cc12109dee92c67ec8a804d92b1",
+   "sha256": "13zi6dy0zmd742liappmjyvbs99647spl7nr7myqik63lrfby7k0"
   },
   "stable": {
    "version": [
@@ -24377,16 +24411,16 @@
   "repo": "pkryger/difftastic.el",
   "unstable": {
    "version": [
-    20250516,
-    1623
+    20250527,
+    2100
    ],
    "deps": [
     "compat",
     "magit",
     "transient"
    ],
-   "commit": "77166b5b7230684e1764d0799d0a96ea79fb06cb",
-   "sha256": "0nvxc8mxi6al5a79z16x3d9fvb14pi9xwxp19kwakwjcy7h0xmah"
+   "commit": "239faba53f6d86cab4038e78fd13d4a33de0dddb",
+   "sha256": "0wrbsldz8c2xgckiwhvga725ji7xnz7g2kihnbb9sjvhxhmpmxxp"
   }
  },
  {
@@ -25672,25 +25706,25 @@
   "repo": "Boruch-Baum/emacs-diredc",
   "unstable": {
    "version": [
-    20250318,
-    2252
+    20250526,
+    1647
    ],
    "deps": [
     "key-assist"
    ],
-   "commit": "44c8acfef3701dd358a876c7af62caf5556d414b",
-   "sha256": "0rha0jsw05nvda5zk608x4p3g1c4nk3w71x1c58jcbqpawn395kj"
+   "commit": "6072d009712f31ec58a49140ffa9da05f0f2b2c1",
+   "sha256": "11l09gmw1j7rn1y0y4rp53h5q2smrj3gxqdm55nq86anqpr3p325"
   },
   "stable": {
    "version": [
     1,
-    4
+    5
    ],
    "deps": [
     "key-assist"
    ],
-   "commit": "0ff2424aa226228c72e47a635f3b5379c424c891",
-   "sha256": "01pxm6n7pcp11zbqrhv8hcr44wb1s08zw1gwpfqd3grdkmyqql8j"
+   "commit": "6072d009712f31ec58a49140ffa9da05f0f2b2c1",
+   "sha256": "11l09gmw1j7rn1y0y4rp53h5q2smrj3gxqdm55nq86anqpr3p325"
   }
  },
  {
@@ -26166,26 +26200,26 @@
   "repo": "aurtzy/disproject",
   "unstable": {
    "version": [
-    20250327,
-    433
+    20250529,
+    1432
    ],
    "deps": [
     "transient"
    ],
-   "commit": "a27b70e7beaa74a8fcebfe8fb1ce4b42c065664f",
-   "sha256": "0k9icpygqkqx0lwncll4spyaw048mkvwhnhfkha0pkn3krnpmbf8"
+   "commit": "4cd9d4041f17826dd577bf777e5226c0b55f0f35",
+   "sha256": "17691mi013pp1l39dmgzil6kq3nl0dqnqmwsba5j1j3dbfzm9i42"
   },
   "stable": {
    "version": [
     2,
-    0,
+    1,
     0
    ],
    "deps": [
     "transient"
    ],
-   "commit": "d665f9f72f3736f3059db55496966b9c4b343d25",
-   "sha256": "0550bfqbprbr9s36xgyrwdg2mrry28j5cbd7fms980ixn6a4vcx5"
+   "commit": "4cd9d4041f17826dd577bf777e5226c0b55f0f35",
+   "sha256": "17691mi013pp1l39dmgzil6kq3nl0dqnqmwsba5j1j3dbfzm9i42"
   }
  },
  {
@@ -27120,14 +27154,14 @@
   "repo": "doomemacs/themes",
   "unstable": {
    "version": [
-    20250225,
-    429
+    20250521,
+    1746
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "88126db5e63d816533d0372cb99246b842cac74e",
-   "sha256": "1wrl83iczlzdnig4gmpw5g7c54h2j4lpdgm8yxkb8dnp9ksv806v"
+   "commit": "729ad034631cba41602ad9191275ece472c21941",
+   "sha256": "0g9p206mf9panfpln6linhkrcwv0mk9qdr51bs8czcq516z3qmhz"
   },
   "stable": {
    "version": [
@@ -27876,11 +27910,11 @@
   "stable": {
    "version": [
     3,
-    18,
-    2
+    19,
+    0
    ],
-   "commit": "7b971c877d1403da3d536cc180cdd384c7b26341",
-   "sha256": "0i8ihn3wwkkkcd39g5zwk832rgrgwcbn58smdr8nigshf16p6rqh"
+   "commit": "645a7897e4b9540cc4d79ffbd59f9be259cd6317",
+   "sha256": "1cxv2wycppxi01616bp01qhyjhkzjcf3n0ji4gciz998lbbdg60w"
   }
  },
  {
@@ -28547,20 +28581,20 @@
   "repo": "emacs-eask/eask",
   "unstable": {
    "version": [
-    20250514,
-    232
+    20250530,
+    308
    ],
-   "commit": "db438a5e09a8a026cc66af09ca409d14ef322633",
-   "sha256": "0lx1ilc6rvfm4bv1dbvmhg93vxps7wx4qph16230fiqdh8j9bkrw"
+   "commit": "2a94f252d69df007385ed4e65870e5d557113db9",
+   "sha256": "17vwhx2pf5pqymjjq0cdm17b6445ijiks1cnh6hvf2valhy2dp8g"
   },
   "stable": {
    "version": [
     0,
     11,
-    4
+    5
    ],
-   "commit": "c9942846da64f4f2806eb071239cf6de60e3fd4b",
-   "sha256": "0g1kzfxy0qn27j3xfcjrggf7vvxic8hxvddfa49165l3w54ibc8b"
+   "commit": "16f67c8eb1a6f53b361b608d129282dbd5f62a21",
+   "sha256": "0f2571i9gbgcl3h1x4876xgh32zklmnhk0457iq0hjdq0gq7fwvz"
   }
  },
  {
@@ -28902,27 +28936,28 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20250508,
-    1426
+    20250526,
+    1211
    ],
    "deps": [
     "compat",
     "parsebib"
    ],
-   "commit": "95c9b970f0b3e20dcf650726c4928cae6461c776",
-   "sha256": "0g9cwd9jv9p0m9a488f34fw8vlxhyasdjbcv36hfiyzzls93r2rp"
+   "commit": "9503463cf1928b2d0bc46e45ea7c1cf498d3c577",
+   "sha256": "1xdzq5lyyfbg54pnlzgi777n3nviifllqfkppqgcdw6hvxdna45l"
   },
   "stable": {
    "version": [
     2,
-    50
+    50,
+    1
    ],
    "deps": [
     "compat",
     "parsebib"
    ],
-   "commit": "95c9b970f0b3e20dcf650726c4928cae6461c776",
-   "sha256": "0g9cwd9jv9p0m9a488f34fw8vlxhyasdjbcv36hfiyzzls93r2rp"
+   "commit": "ef4acb957c7580b4c34ad6fa9a7209df5839af3d",
+   "sha256": "01wkvnfs81aj85nc9zcb60q9cg5sja98x1cip79mks5srbs1nf71"
   }
  },
  {
@@ -29885,15 +29920,15 @@
   "repo": "yveszoundi/eglot-java",
   "unstable": {
    "version": [
-    20240501,
-    922
+    20250527,
+    1232
    ],
    "deps": [
     "eglot",
     "jsonrpc"
    ],
-   "commit": "492282d653c91b07ec10b30eb8a05cbfdc4017c7",
-   "sha256": "1h1psfx2pjx8jhxi86s0qwqk5prvn9s8nz4adxyvb5nx0329d351"
+   "commit": "b42b5190f3f59976d330fcec5fd27fc8e2701336",
+   "sha256": "0224qm3fhw7avl8npsrm32iwzbnwv4kihiyrkh5ps459mpawbjg3"
   },
   "stable": {
    "version": [
@@ -30207,15 +30242,15 @@
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20250516,
-    1438
+    20250524,
+    2305
    ],
    "deps": [
     "llm",
     "triples"
    ],
-   "commit": "d3b7766e524de4b354d8f5dc961b796ac5a282c7",
-   "sha256": "0byyc6gq99n5kj7q973q8w0xr7qsyz9d9nm5h0sfndjnhf37xnim"
+   "commit": "8c48c05ff174786f68e781a564dc0dd0d1dd136a",
+   "sha256": "0f0kaxzpyzvk1p4vxclap7ld8i2majc3anax6kxyd93a3zk6zjj8"
   },
   "stable": {
    "version": [
@@ -30394,11 +30429,11 @@
   "repo": "meedstrom/el-job",
   "unstable": {
    "version": [
-    20250516,
-    1908
+    20250524,
+    2004
    ],
-   "commit": "9258e707ad154170a8beae3f84b25161f42aa200",
-   "sha256": "0gspy2yvi7pyzvw73p49s42a3w104xlrwwvwykw93rf277kq4i6d"
+   "commit": "24016a05bd5bf61a20a88ea79f63b0fb1881b55b",
+   "sha256": "087dsmij7jy2bfhcp2h72kl3p6cpv7y7wjwaji5d3af6prkd1cm6"
   },
   "stable": {
    "version": [
@@ -30472,8 +30507,8 @@
     "hercules",
     "org-ql"
    ],
-   "commit": "0c728c3bdd1d19356c192ba333a945d732bd16b8",
-   "sha256": "075dvn7mr0wxbbghkz3lhw777wfgp4ppzkjcp46dwcpqmdgy2h4i"
+   "commit": "cb62184ee740df345665ba091267ca41f5895b04",
+   "sha256": "0vm8ncflax11ak9kb3iv4j77pjq3ckhbyjnk2lfrbyimdm6b09jy"
   }
  },
  {
@@ -30541,16 +30576,16 @@
   "repo": "zetagon/el-secretario",
   "unstable": {
    "version": [
-    20250407,
-    1946
+    20250411,
+    1608
    ],
    "deps": [
     "dash",
     "el-secretario",
     "org-ql"
    ],
-   "commit": "0c728c3bdd1d19356c192ba333a945d732bd16b8",
-   "sha256": "075dvn7mr0wxbbghkz3lhw777wfgp4ppzkjcp46dwcpqmdgy2h4i"
+   "commit": "70dee3593e63384d536b59958d9765751c8065b9",
+   "sha256": "1aykwcqihsy0ak46wsn889yk3xnd3nmx5kgnj9h7r840b2fxwizs"
   }
  },
  {
@@ -31030,14 +31065,14 @@
   "repo": "davidshepherd7/electric-operator",
   "unstable": {
    "version": [
-    20250120,
-    734
+    20250524,
+    1712
    ],
    "deps": [
     "dash"
    ],
-   "commit": "c5201bd5a70847ebb37b4962264c12e1bac05c43",
-   "sha256": "05iw2jhqcblbrxm6vyp2smk3gnaa909q1y4nyi8qq3wv977qxpca"
+   "commit": "7caf4955a6470cb61c743ab0fd9d4a8d8b15367b",
+   "sha256": "0vq1x8r9cbpk3wicpjyf6bqx7v0asdh80xr68mirwihkmx1fd6zf"
   },
   "stable": {
    "version": [
@@ -31928,8 +31963,8 @@
   "repo": "s-kostyaev/ellama",
   "unstable": {
    "version": [
-    20250402,
-    1649
+    20250526,
+    1732
    ],
    "deps": [
     "compat",
@@ -31937,8 +31972,8 @@
     "plz",
     "transient"
    ],
-   "commit": "3b8cb569409ccbef7e9e955aefcd550c4be3e607",
-   "sha256": "1019vwrm95ck2gi29mvwd7sy753zgwa3addw2x0qbhvb3r53620v"
+   "commit": "8281a9847b1a35df5433d93a8e7569bbe7ef1215",
+   "sha256": "1abvrxa3np8aqkhfq8g7k7flavc5p70q2za1q9lsp5my1amnjy6p"
   },
   "stable": {
    "version": [
@@ -32930,14 +32965,14 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20250423,
-    1650
+    20250530,
+    1948
    ],
    "deps": [
     "compat"
    ],
-   "commit": "923d0ec52e2e3e0ae44e497c31c7888e87d08a8f",
-   "sha256": "133fwgaddsm72r7mgk85zbjwii6fs9ld9vsdvyly50mb7zn6bl00"
+   "commit": "2941f2ea36d61c1a84c3f79ebe47d604c9a92b5d",
+   "sha256": "14f2vn4g8iz9sfzd6bfb2kk3bjih397z7ij148wzi709kdr59pk9"
   },
   "stable": {
    "version": [
@@ -33782,28 +33817,28 @@
   "repo": "jamescherti/enhanced-evil-paredit.el",
   "unstable": {
    "version": [
-    20250121,
-    2019
+    20250526,
+    1717
    ],
    "deps": [
     "evil",
     "paredit"
    ],
-   "commit": "5dc0dc6eb98f5d598cdce25ec674e57ad546a720",
-   "sha256": "12qa2y7xzl36i3n0zl29jah7gfb3asiisns0s4i5kcsk7v9i619g"
+   "commit": "5cef5a157e2223552742a16335841e713cf0b277",
+   "sha256": "142sx7c0j7f9i19bb87lcdsqanhhqqcg863zw9lqslnndsnypczg"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
    "deps": [
     "evil",
     "paredit"
    ],
-   "commit": "3e43209270bcce1141a13bbffd7b3b372cc3d31c",
-   "sha256": "0m7i10a43acps9fb83clncbif5xndajdimmhxp35r5hh8qq4n9si"
+   "commit": "5cef5a157e2223552742a16335841e713cf0b277",
+   "sha256": "142sx7c0j7f9i19bb87lcdsqanhhqqcg863zw9lqslnndsnypczg"
   }
  },
  {
@@ -34260,6 +34295,30 @@
    "sha256": "110b8gn47m5kafmvxr8q9zzrj0pdn6ikw9xsx4z1rc58i02jy307"
   }
  },
+ {
+  "ename": "epx",
+  "commit": "e98d7fb55fcee5601fd8639879c667effda2aaf4",
+  "sha256": "0fg45wmmcbspsb9wx43s7wb26mrh2hghlzljxskb7r8j9i17jcv9",
+  "fetcher": "sourcehut",
+  "repo": "alex-iam/epx",
+  "unstable": {
+   "version": [
+    20250520,
+    1527
+   ],
+   "commit": "d0e5884ee6e75c90a214050d0b6ca42394a39797",
+   "sha256": "1fbkbgia6ibsb46c319bqd1p77n5n7q7kbl9gv7f18di7l2cfqpr"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    0
+   ],
+   "commit": "e4b4d0cd5d772f14d2284a83b8b32f24e09e717b",
+   "sha256": "1jnbgwmz23aga40rml7i8f4kafyxgzf9lvr8im96js3f2ngs1cad"
+  }
+ },
  {
   "ename": "equake",
   "commit": "7408152ad61656aee13c94678c76eb0a07baae37",
@@ -34823,20 +34882,19 @@
   "repo": "erlang/otp",
   "unstable": {
    "version": [
-    20250416,
-    708
+    20250520,
+    1119
    ],
-   "commit": "a87183f1eb847119b6ecc83054bf13c26b8ccfaa",
-   "sha256": "1zq43jaw99vdzlj48dbm72aiyimq5gbxvs0amaqn2dal0nry1q5d"
+   "commit": "9e6f6742c4d9e9915ee8af0dcb7d97cf1f836116",
+   "sha256": "06294x2y8x245v78xp6z035crpdhy248drxc0hjgblm9nghl78v6"
   },
   "stable": {
    "version": [
-    27,
-    3,
-    4
+    28,
+    0
    ],
-   "commit": "c388a2d1b3f9918652276d4798692dd4d8ef97fc",
-   "sha256": "0aadwh3mqn0y2h8wsg18p2hvyb76dh5s0klca4824z9rp7bqv625"
+   "commit": "9e6f6742c4d9e9915ee8af0dcb7d97cf1f836116",
+   "sha256": "06294x2y8x245v78xp6z035crpdhy248drxc0hjgblm9nghl78v6"
   }
  },
  {
@@ -36749,8 +36807,8 @@
   "repo": "emacs-evil/evil-cleverparens",
   "unstable": {
    "version": [
-    20250402,
-    1612
+    20250518,
+    1741
    ],
    "deps": [
     "dash",
@@ -36758,8 +36816,8 @@
     "paredit",
     "smartparens"
    ],
-   "commit": "01150d7a70169179969ef257f7ab92a93aee9e05",
-   "sha256": "124di9wvsv19z9xj5j8m2p12xp6hq20czyx5bdh1fqhi46wmm7fy"
+   "commit": "4c413a132934695b975004d429b0b0a6e3d8ca38",
+   "sha256": "0qajd2v0vbima8g1602l0hp26j4sl7v7bx9cfk81g03gaciad1h7"
   }
  },
  {
@@ -37124,6 +37182,38 @@
    "sha256": "1cv24qnxxf6n1grf4n5969v8y9xll5zb9mbfdnq9iavdvhnndk2h"
   }
  },
+ {
+  "ename": "evil-god-toggle",
+  "commit": "4e9145db13bdf837557f0491780fa90cbdab8ba7",
+  "sha256": "1qa7166w1v3d9njhb299mhg7vj2d3mp5vp9vlpwyq2vzcq0vz3m9",
+  "fetcher": "github",
+  "repo": "jam1015/evil-god-toggle",
+  "unstable": {
+   "version": [
+    20250529,
+    2015
+   ],
+   "deps": [
+    "evil",
+    "god-mode"
+   ],
+   "commit": "2c381a3ee82e41a787944992ae11a8b52e6a6d87",
+   "sha256": "0qmfv8g5yz19qsxss9bjg1snc989h69slsk5x6vfdpv3kwl3k72y"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "deps": [
+    "evil",
+    "god-mode"
+   ],
+   "commit": "a2e240e8ffdfff16ffa2be2517a7c60d3cc3ced9",
+   "sha256": "19j9ip27va0m6sjm67mffyzz00fy1bxj09jlsvhxisd3c30300gk"
+  }
+ },
  {
   "ename": "evil-goggles",
   "commit": "811b1261705b4c525e165fa9ee23ae191727a623",
@@ -40218,11 +40308,11 @@
   "repo": "technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20250419,
-    1823
+    20250518,
+    1250
    ],
-   "commit": "df8e83d6e2bb1e447dc1b426348883f3dc87cd35",
-   "sha256": "0jxiiv1v8sl5hj357z9h2lhs6ymygsq135n1ckdpj87wj7nssf28"
+   "commit": "2f61376ad6c92acbb264a37678609c213a6cecfe",
+   "sha256": "0kqp32yppbln2506scx757vji9zgk5iabhl5xycyc60i8shrxb8z"
   },
   "stable": {
    "version": [
@@ -41382,15 +41472,15 @@
   "repo": "emacsmirror/flim",
   "unstable": {
    "version": [
-    20250330,
-    1802
+    20250519,
+    1729
    ],
    "deps": [
     "apel",
     "oauth2"
    ],
-   "commit": "4d715b2c846efffe4eb3e8c53940b86c6e703005",
-   "sha256": "1607w38s14jixqyn4yg9q0jwxbi33d17ary4zqj5254slx7zw8c2"
+   "commit": "83d053d10e835664d978a21533ae182bf4bae245",
+   "sha256": "0vvswabzpvrpalbqy12rlfn19h970xirvdxkdbl2fihzcgldf182"
   }
  },
  {
@@ -41683,11 +41773,11 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20250423,
-    1305
+    20250527,
+    907
    ],
-   "commit": "2842e237f6abe6602ac3b3bb1ce45bc130e0a1ec",
-   "sha256": "0j6vqnq4xxbv61k8da3n7rndpvxm3sf7050k5xrc4nyynwxh5522"
+   "commit": "a4d782e7af12e20037c0cecf0d4386cd2676c085",
+   "sha256": "0vhilah2gnmifv9hk7whcdcbcfzw0yxhfhwa8xka1fdlr0g23hws"
   },
   "stable": {
    "version": [
@@ -43653,28 +43743,28 @@
   "repo": "emacs-php/phpstan.el",
   "unstable": {
    "version": [
-    20250408,
-    1205
+    20250522,
+    350
    ],
    "deps": [
     "flycheck",
     "phpstan"
    ],
-   "commit": "a91ef35cee18141d48f30148018555152cd1e6d1",
-   "sha256": "10kjszbcafyqs4dv3mpyrchy0zb51l2fnxhnbazcbwr731lm4cnm"
+   "commit": "206573c8de58654384823765dcca636c9e35e909",
+   "sha256": "12qzjy3zz0lk439y0y9gl5pirzlf52li3lbyjjmq7lq6yg30qzxm"
   },
   "stable": {
    "version": [
     0,
-    8,
-    2
+    9,
+    0
    ],
    "deps": [
     "flycheck",
     "phpstan"
    ],
-   "commit": "e1aa8b269c0e3281c323bc1fad509edabb668441",
-   "sha256": "1nqsf9bh8pd3pjmpmsiqazy8639h8938jm37qqcmdn13n69n0pxm"
+   "commit": "206573c8de58654384823765dcca636c9e35e909",
+   "sha256": "12qzjy3zz0lk439y0y9gl5pirzlf52li3lbyjjmq7lq6yg30qzxm"
   }
  },
  {
@@ -45599,26 +45689,26 @@
   "repo": "emacs-php/phpstan.el",
   "unstable": {
    "version": [
-    20250331,
-    1920
+    20250522,
+    350
    ],
    "deps": [
     "phpstan"
    ],
-   "commit": "e1aa8b269c0e3281c323bc1fad509edabb668441",
-   "sha256": "1nqsf9bh8pd3pjmpmsiqazy8639h8938jm37qqcmdn13n69n0pxm"
+   "commit": "206573c8de58654384823765dcca636c9e35e909",
+   "sha256": "12qzjy3zz0lk439y0y9gl5pirzlf52li3lbyjjmq7lq6yg30qzxm"
   },
   "stable": {
    "version": [
     0,
-    8,
-    2
+    9,
+    0
    ],
    "deps": [
     "phpstan"
    ],
-   "commit": "e1aa8b269c0e3281c323bc1fad509edabb668441",
-   "sha256": "1nqsf9bh8pd3pjmpmsiqazy8639h8938jm37qqcmdn13n69n0pxm"
+   "commit": "206573c8de58654384823765dcca636c9e35e909",
+   "sha256": "12qzjy3zz0lk439y0y9gl5pirzlf52li3lbyjjmq7lq6yg30qzxm"
   }
  },
  {
@@ -46745,8 +46835,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20250516,
-    1009
+    20250528,
+    957
    ],
    "deps": [
     "closql",
@@ -46761,8 +46851,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "8e4dd7ed05212abb3f5318d1f2de5ef880d0d848",
-   "sha256": "1c5659s0crj0qcp1ibprbapnib0rrmgf37vjjr6fkbz5npw7mgjq"
+   "commit": "d139e9ecae6df514dfb3c3ae06115df96a1b8392",
+   "sha256": "1wwr70rrrc0q8l9mgxh7xnx8v66rpd5jxwrf9hiksinc3jnhbnla"
   },
   "stable": {
    "version": [
@@ -48971,24 +49061,6 @@
    "sha256": "1bv76q574gpfnqzmb3z99xzfbkpndkvmq0fyd80y07ply9w9mb95"
   }
  },
- {
-  "ename": "gerrit-download",
-  "commit": "18725e799efd1694ff2397b6c877f926ac5f4ce8",
-  "sha256": "1rlz0iqgvr8yxnv5qmk29xs1jwf0g0ckzanlyldcxvs7n6mhkjjp",
-  "fetcher": "github",
-  "repo": "chmouel/gerrit-download.el",
-  "unstable": {
-   "version": [
-    20150714,
-    1408
-   ],
-   "deps": [
-    "magit"
-   ],
-   "commit": "d568acc7c5935188c9bc19ba72719a6092d9f6fd",
-   "sha256": "1ch8yp0mgk57x0pny9bvkknsqj27fd1rcmpm9s7qpryrwqkp1ix4"
-  }
- },
  {
   "ename": "gf",
   "commit": "35763febad20f29320d459394f810668db6c3353",
@@ -51222,20 +51294,19 @@
   "repo": "emacs-gnuplot/gnuplot",
   "unstable": {
    "version": [
-    20240914,
-    1522
+    20250530,
+    2234
    ],
-   "commit": "235ba76c358d9db5b10f177552f5f8deeef74df5",
-   "sha256": "0p1rw0sms5akfr9lj3qlkhkkg6s66jhggfi71wrfa5s7vg0j7gcl"
+   "commit": "f78da5b3394439f8f4f30a4aa30637eaf2bec63b",
+   "sha256": "1yk63x0z4k9y01s10k4xq5jsw3i99h7r39qmm20iyj16xw5m373v"
   },
   "stable": {
    "version": [
     0,
-    8,
-    1
+    9
    ],
-   "commit": "663a89d263d4f26b996796d01b6a3b783449e0f5",
-   "sha256": "0s0k18ibi4b2vn6l7rwdk79g6ck6xafxzzbja8a8y0r8ljfssfgb"
+   "commit": "dad0462cd04190da3ec2603fba601260fa5e8a72",
+   "sha256": "1xig4nn22k62jfq7nrr67kny4d5pfg06xshmn8j501l0arxxgkyg"
   }
  },
  {
@@ -52711,7 +52782,7 @@
   "stable": {
    "version": [
     0,
-    50,
+    51,
     0
    ],
    "deps": [
@@ -52720,8 +52791,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "6ed9b22e62347bc66a9d2d1c8d220700f3da4e98",
-   "sha256": "025lfaafwbxxiyx5lmvf5995kyc6zf3s7z4fs69q5xwvvxgv1lg1"
+   "commit": "50196949631d35948bcd81e34ae33e9118886e41",
+   "sha256": "0yb8nbjdd85xl5c8br7x8kgb8gyvkcyy83fv8hrj4bkzd58kflmb"
   }
  },
  {
@@ -52804,11 +52875,11 @@
   "repo": "stuhlmueller/gpt.el",
   "unstable": {
    "version": [
-    20250517,
-    149
+    20250525,
+    2325
    ],
-   "commit": "be8cce1b79c250b661c074f976e02e0c826be151",
-   "sha256": "05gi42qwy55ac27f94978i3jgb7pfvfp75j26v6b5gci9rpb7k4j"
+   "commit": "fea2e77ff1488a716878880f125f59287e7e26b0",
+   "sha256": "0vid7s1g1v0hv33qs0yx2ac2d26i4mmkwrflrkmda1amn75vmg51"
   }
  },
  {
@@ -52875,15 +52946,15 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20250516,
-    555
+    20250530,
+    2314
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "fcdbe074140bf7b9c027a3478902edafe8ec76f8",
-   "sha256": "0079lg68d81j76cm7jr710gdj3b9vrn08ws9cgv6anldvlqqvqkj"
+   "commit": "45814df5dca127cc2b0ec6d4e3daa1b7e57d8a5b",
+   "sha256": "0y4qxrb96v63dlizj75as7s4asfpg8idbqvvk4swpppr4gaya0z5"
   },
   "stable": {
    "version": [
@@ -52907,14 +52978,14 @@
   "repo": "dolmens/gptel-aibo",
   "unstable": {
    "version": [
-    20250318,
-    546
+    20250524,
+    822
    ],
    "deps": [
     "gptel"
    ],
-   "commit": "42be3102de37ec988fde513f6fd0768c164d3b99",
-   "sha256": "0sd04s44p7zll3axgv8pg064yq4cls7p8xiddvyya5m0y6gcvq6i"
+   "commit": "4289d563273c5f48db41f8057a81ea2a9f2ea156",
+   "sha256": "0v5x531h5hrvnb02n86b3hliww1zfdjkr3hgxwwmilh03nfp7h94"
   }
  },
  {
@@ -52955,15 +53026,15 @@
   "repo": "ragnard/gptel-magit",
   "unstable": {
    "version": [
-    20250504,
-    1238
+    20250520,
+    833
    ],
    "deps": [
     "gptel",
     "magit"
    ],
-   "commit": "7f586943040bbb6885adafaf3e61fb5137c64558",
-   "sha256": "18q32k48syasil6sj829wlk97qhk6pqy9kxqsml1wj5yd94p3ay0"
+   "commit": "f27c01821b67ed99ddf705c2b995f78b71394d8b",
+   "sha256": "1jsq6jjka0visrm0fdvxd05p78d3n4gkl4i0pc1g825swcfqd182"
   }
  },
  {
@@ -53437,15 +53508,15 @@
   "repo": "michelangelo-rodriguez/greader",
   "unstable": {
    "version": [
-    20250304,
-    1722
+    20250526,
+    835
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "e78251009a55efec7ef8f4012e3b4ea87768d882",
-   "sha256": "04i3jl08l32b5pcmjpddjna18qksr8njdnv6y8q2919j6j7aq041"
+   "commit": "a0bc3fa176f30193d06e54d137aa8d41fa02377b",
+   "sha256": "1y2i2rqg00fkmnavkzrvb28i91azkcq0x1cvd65d849h09gg0xph"
   }
  },
  {
@@ -54058,8 +54129,8 @@
   "repo": "guix/emacs-guix",
   "unstable": {
    "version": [
-    20250513,
-    652
+    20250525,
+    1711
    ],
    "deps": [
     "bui",
@@ -54068,8 +54139,8 @@
     "geiser",
     "transient"
    ],
-   "commit": "cabfa2f3b5a98cdee0fd7c1f334b235b2e54af30",
-   "sha256": "0cp0m5v7fi95lrl6v5pbavp628zi05cv0511ixwcdm4h9fcazd09"
+   "commit": "66b935020d93cdbbff0b0ed3b1d2195724a46821",
+   "sha256": "1pm1nyy1r704wjg4hfdrrxlf1mn327wk0vkghwy8wsp4f84j5j7d"
   }
  },
  {
@@ -54839,11 +54910,11 @@
   "repo": "haskell/haskell-mode",
   "unstable": {
    "version": [
-    20250401,
-    1742
+    20250519,
+    1154
    ],
-   "commit": "e9c356739310332afe59b10ffa2e6c3e76f124e3",
-   "sha256": "1mkp9b31ai1z6sccx8cff40viryamw7dm85acig3q82dwlbmxx98"
+   "commit": "2e08ba771ffdc46d082b2285c534afdb12efb941",
+   "sha256": "13fkwdapnl1fcpvgjc725y1sdyg1dqmhjbs0hb9j60givdwq2m29"
   },
   "stable": {
    "version": [
@@ -55182,15 +55253,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20250515,
-    548
+    20250529,
+    400
    ],
    "deps": [
     "helm-core",
     "wfnames"
    ],
-   "commit": "387b8c8c5ae83150151672979d432e9cd790b79a",
-   "sha256": "0s6sx1akr7pbbj8h944xwbbrb418ybns45ik5v8xdcpi4ak7qz5m"
+   "commit": "7634902a5f7cb3a2b081721b06fe1355e58f94f7",
+   "sha256": "18dncnf5v8fqf817i2sqvvrvr273kl3qv67zcaxhm8k8f827qz4i"
   },
   "stable": {
    "version": [
@@ -56072,14 +56143,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20250514,
-    1025
+    20250516,
+    408
    ],
    "deps": [
     "async"
    ],
-   "commit": "e03edf775af41053c8a4de98f370689d4525077b",
-   "sha256": "1amm4n5v2v5z2ln1qzhf0n2rj4v89flhk9dip3kbngdwy2a8q2h4"
+   "commit": "fe4ecf4187ade81fbf6c8284dd1cb7257cbed8b2",
+   "sha256": "0vydrfd73lr853radzriz35ffj74gj2chljzy79al1xrgph7j0fg"
   },
   "stable": {
    "version": [
@@ -57608,14 +57679,14 @@
   "repo": "emacs-helm/helm-ls-git",
   "unstable": {
    "version": [
-    20250418,
-    356
+    20250528,
+    629
    ],
    "deps": [
     "helm"
    ],
-   "commit": "754c0c27a11a416a1589ea67be7cd57ce5017d02",
-   "sha256": "0mx9mwgldmky4alyk0rc0908cih2ndpd4lxqrfj7m291dyxik458"
+   "commit": "f7dfed1bad4243dad3f92b791ee6bd613f016447",
+   "sha256": "1n7vz7rg417qsnf86fbcfpa6cldil9kfv3c04gxwwxwfzihfr80k"
   },
   "stable": {
    "version": [
@@ -60158,11 +60229,11 @@
   "repo": "vapniks/hide-lines",
   "unstable": {
    "version": [
-    20210513,
-    1636
+    20250523,
+    2205
    ],
-   "commit": "f0828c15e50db5eddb905de783e7683b04d1eca3",
-   "sha256": "1pw0wp1pzy6snycvz12nj0q7jxxj07h3lqas184w44nhrira7qhj"
+   "commit": "803443035c7feb85ea1ad83e49629c54dfc48e8d",
+   "sha256": "1nbjcb1b8li0avr2jvgnsaigc0qnwg9vkx0w32vwmr2qan6c5v3n"
   }
  },
  {
@@ -62064,11 +62135,11 @@
   "url": "https://git.savannah.gnu.org/git/hyperbole.git",
   "unstable": {
    "version": [
-    20250509,
-    1325
+    20250528,
+    240
    ],
-   "commit": "f2220314dd02c8766c436e0dc365957a75f62c7a",
-   "sha256": "1y169fa35gp7wij5lwkxbm4mvpvjx666gjr77f06hkkypx6i1ifw"
+   "commit": "b8d3e67c58a01f22b5a9a376472944d983279469",
+   "sha256": "11x434zjwmsjaf2iys4qlc6858ly2hyimv3hmms7qs2ka1c2aga8"
   },
   "stable": {
    "version": [
@@ -64145,26 +64216,26 @@
   "repo": "clojure-emacs/inf-clojure",
   "unstable": {
    "version": [
-    20230909,
-    445
+    20250525,
+    2054
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "9aea5012bf9047781a21a3b62cea134b126f7709",
-   "sha256": "0c72yjqlxcc6qniz2aa0q55cq3dvfmmydji8jjd9r9dd67wv0fvc"
+   "commit": "bdef6110a3d051c08179503207eadc43b1dd4d09",
+   "sha256": "0jcp8w4k37cfivwp1486znf7pz24fikic9qcc05ik0a31iqwna0h"
   },
   "stable": {
    "version": [
     3,
-    2,
-    1
+    3,
+    0
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "151b20ba9d3ae39b88f91aecbab98bd5a5215f1a",
-   "sha256": "179k3w67v1sx8dg5fjg6pf2pg9qdg48slbihcax033bm494kydq5"
+   "commit": "bdef6110a3d051c08179503207eadc43b1dd4d09",
+   "sha256": "0jcp8w4k37cfivwp1486znf7pz24fikic9qcc05ik0a31iqwna0h"
   }
  },
  {
@@ -65128,11 +65199,11 @@
   "repo": "srdja/iodine-theme",
   "unstable": {
    "version": [
-    20250418,
-    2328
+    20250521,
+    1145
    ],
-   "commit": "f8f8a446c82e61100519a5ab3f979953b008ce41",
-   "sha256": "16izpmxxpch06h5imqia9kckjvrsc3ybkkb7b7bpd9dx1a08gp6p"
+   "commit": "305691881ddf9ba0ad698979f133394bd132f180",
+   "sha256": "0lizhxxxmklc422r5cqn92p044gbxdcdpab7d6wq58cr5zgifv0p"
   }
  },
  {
@@ -67496,25 +67567,25 @@
   "repo": "minad/jinx",
   "unstable": {
    "version": [
-    20250510,
-    1639
+    20250526,
+    330
    ],
    "deps": [
     "compat"
    ],
-   "commit": "1c9be6c3293a5f34c205042c326ac3617ccab7fe",
-   "sha256": "1abdgjh1mfrcq6h4vh7r7bba1p0l62xibzghgv4qmhc039y7kydr"
+   "commit": "1e143deb27ff9906bf93bd17bbf07e244cc7ca58",
+   "sha256": "1cindzj43vnhmfxn2kx2920fv2pgmrl2p7qv4gsbbb6cqnm8c3zx"
   },
   "stable": {
    "version": [
     2,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "84fc35aedddfbf24de144245fe9d1c8a61852f7a",
-   "sha256": "1kfxx9657zn4sy463gxwsqqh4bcdxxaf3x7jkgasl4v18mrvid1i"
+   "commit": "1e143deb27ff9906bf93bd17bbf07e244cc7ca58",
+   "sha256": "1cindzj43vnhmfxn2kx2920fv2pgmrl2p7qv4gsbbb6cqnm8c3zx"
   }
  },
  {
@@ -67525,8 +67596,8 @@
   "repo": "unmonoqueteclea/jira.el",
   "unstable": {
    "version": [
-    20250419,
-    1812
+    20250526,
+    717
    ],
    "deps": [
     "magit-section",
@@ -67534,14 +67605,14 @@
     "tablist",
     "transient"
    ],
-   "commit": "961ef56406980958f345a9265970b7100b0e92a4",
-   "sha256": "0nhjs1mmv63gpvmy08bm76vd1n6hy5m2r9ncjiv0xdl0x5vmpna3"
+   "commit": "99b894b70739aa336324fc45f9453cbe80006301",
+   "sha256": "1cmj4w4pxj13hlwh8wshpr6fz9av6ghipbxvys9kzkbmxn8d0s4p"
   },
   "stable": {
    "version": [
+    1,
     0,
-    9,
-    1
+    3
    ],
    "deps": [
     "magit-section",
@@ -67549,8 +67620,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "961ef56406980958f345a9265970b7100b0e92a4",
-   "sha256": "0nhjs1mmv63gpvmy08bm76vd1n6hy5m2r9ncjiv0xdl0x5vmpna3"
+   "commit": "99b894b70739aa336324fc45f9453cbe80006301",
+   "sha256": "1cmj4w4pxj13hlwh8wshpr6fz9av6ghipbxvys9kzkbmxn8d0s4p"
   }
  },
  {
@@ -68677,14 +68748,14 @@
   "repo": "FelipeLema/julia-formatter.el",
   "unstable": {
    "version": [
-    20250320,
-    2047
+    20250524,
+    2338
    ],
    "deps": [
     "session-async"
    ],
-   "commit": "a94b9ff00af3d64a08d447c90bcc2a4499eae55d",
-   "sha256": "0llhazgwjnypdkfy2yipr4k1w3zrpv4xnpsnlmpm6375gw5s7yp4"
+   "commit": "a2d86565b1d74a7fa1667468fe17e20aa0dfc0b9",
+   "sha256": "176kf4q8k64mm4pqiy8pq30ifrsizr642cf8di38swa8mjv8bh7h"
   }
  },
  {
@@ -69447,11 +69518,11 @@
   "repo": "Fabiokleis/kanagawa-emacs",
   "unstable": {
    "version": [
-    20250101,
-    420
+    20250521,
+    1706
    ],
-   "commit": "1d34a95c0f639b035481b5506089bc209769bab6",
-   "sha256": "1gqj62hw442021bjbx7bfqlbk38gvczjd3cfgwycnydia6pgnjxy"
+   "commit": "84e82ddb6ea13c84a06e8314583d1aa3f6ba2308",
+   "sha256": "18sxkwkwqj8abla9c36pzcbkmqky9maz9p9szjh6xj01is9gh39i"
   }
  },
  {
@@ -69663,6 +69734,21 @@
    "sha256": "1qfy9hav2gzp4p1ahf0lvxig047wk9z9jnnka198w8ii78il1r8l"
   }
  },
+ {
+  "ename": "kdl-mode",
+  "commit": "c1c83da3652a9c9b6b4817ad2aced1820625ee83",
+  "sha256": "13k5l4qxflyviy6vq6vbcwjalyh123150cwq78prswqpncczlbjr",
+  "fetcher": "github",
+  "repo": "taquangtrung/emacs-kdl-mode",
+  "unstable": {
+   "version": [
+    20250522,
+    1339
+   ],
+   "commit": "ff291d0ef0caa260b07d5b3d7736d32b046a04c8",
+   "sha256": "0i4hgsgv53qnwnfbgsnw4bklywm3ixyg1biksj3ayxs1lv1d749g"
+  }
+ },
  {
   "ename": "keepass-mode",
   "commit": "e23574693f33478edad5363e2a754204069c1685",
@@ -70491,11 +70577,11 @@
   "repo": "kivy/kivy",
   "unstable": {
    "version": [
-    20210318,
-    2106
+    20250528,
+    2123
    ],
-   "commit": "db86b06b9b72e514c122e3f54a0bce74adad44c5",
-   "sha256": "1v14gsk1fal8xqpy8myk02n7s0f0yzpcmgf8a0mizh858y1sbxxv"
+   "commit": "42a3d0a62eaa54890a1e6461ecfc6199ac26a1b0",
+   "sha256": "1a7sa6ci50pqnlmx37k8a631lgv712fq16h3wqw6759a6mqamq19"
   },
   "stable": {
    "version": [
@@ -70620,11 +70706,11 @@
   "repo": "vifon/kmacro-x.el",
   "unstable": {
    "version": [
-    20250514,
-    1246
+    20250521,
+    1530
    ],
-   "commit": "6250d4d6e49b8708ac640e3d9b5ab4c072993067",
-   "sha256": "19nk9j8jfgmrxywbc3433sr81mb533n9zkdp3r0qjpplwf2ax48i"
+   "commit": "da859b6b8b31c4fdfd3028996a02e5a70d9fff6b",
+   "sha256": "1nsiiijm8h5swahsrrr53rkwbpjy1s6n7g52fhxyxqf0c86pvq0r"
   }
  },
  {
@@ -73509,6 +73595,21 @@
    "sha256": "197cqkiwxgamhfwbc8h492cmjll3fypkwzcphj26dfnr22v63kwq"
   }
  },
+ {
+  "ename": "list-projects",
+  "commit": "e7228504c0d767e9fb260455a0708e690a92865e",
+  "sha256": "0c7ksi3kwfy53fy0w7kl7fpjirx2944rhsy5ka648a90v0kr2lwq",
+  "fetcher": "github",
+  "repo": "MatthewTromp/list-projects",
+  "unstable": {
+   "version": [
+    20250428,
+    1646
+   ],
+   "commit": "8f07faf991f201593388fb85fc7c70320755b71a",
+   "sha256": "0ln3yf9w9qm1x23jymyxphbhczgbsgdkl03d89b56awlyndw70g7"
+  }
+ },
  {
   "ename": "list-unicode-display",
   "commit": "0c8e2a974a56665b97d7622b0428994edadc88a0",
@@ -73815,11 +73916,11 @@
   "repo": "countvajhula/lithium",
   "unstable": {
    "version": [
-    20250430,
-    2353
+    20250521,
+    2255
    ],
-   "commit": "0be5e40a508ed053b0da13ec655b3aa498434cc1",
-   "sha256": "1fppbhynky3vqw4pg7f229w4grv15s0my3qd4nxxinb53p0x979n"
+   "commit": "fb278a9fbc6c20f21250e1c38ab20edc7736abf3",
+   "sha256": "02ja601b3bkfsi9b858gfs6sxfw3wzfs1nyp877b2k2104lf7hi5"
   },
   "stable": {
    "version": [
@@ -75247,8 +75348,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20250516,
-    1008
+    20250529,
+    838
    ],
    "deps": [
     "dash",
@@ -75259,8 +75360,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "8a266b83ea0fb880ef697771893c41f8745a04de",
-   "sha256": "15acxx01qk1bijg6j8j3nnjlmxmdxhkjfdlvvgdwc9jflvpnj894"
+   "commit": "dc75f2ad9fb7e516be30585653fd40452e752441",
+   "sha256": "1anfziv5zvfnmr2nf6nfk0yd94jsa6c5ag09qdbz89lbci1wrlli"
   },
   "stable": {
    "version": [
@@ -76033,14 +76134,14 @@
   "repo": "amake/macports.el",
   "unstable": {
    "version": [
-    20250320,
-    2309
+    20250529,
+    2306
    ],
    "deps": [
     "transient"
    ],
-   "commit": "e29f7ac8c17cfa04bb81c9f721f4a713709fe865",
-   "sha256": "13axnbqm2qdcldhz9mhvqfy3b5k6mg31jr0w63h3sxpm41ig8xcy"
+   "commit": "f1a4a103ca6a0c32669b3f9e689889e6ccec2bc1",
+   "sha256": "0a7grxadi9vyyndb30j7zvrbqyrpn9n72a92n2j9xddmvqalf8hj"
   }
  },
  {
@@ -76237,8 +76338,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20250516,
-    742
+    20250528,
+    1146
    ],
    "deps": [
     "compat",
@@ -76248,8 +76349,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "cfe4faaaf6791e6f0aa64108b16b9b0074251fb8",
-   "sha256": "1wqriq06lkii3sbwjl5y4c12sjf0krfkl82ws0c78nv54p5y4j92"
+   "commit": "479c4670806dda3589853fa8054c227b89506be1",
+   "sha256": "154nl7klx5ybnr0h63p4bknmgp4944r6yqynaizadsla0f6jcvic"
   },
   "stable": {
    "version": [
@@ -76702,8 +76803,8 @@
   "repo": "emacsorphanage/magit-p4",
   "unstable": {
    "version": [
-    20250323,
-    2202
+    20250519,
+    522
    ],
    "deps": [
     "cl-lib",
@@ -76712,8 +76813,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "3a26854f60293d85501d2ee99a54d42ae2e16f98",
-   "sha256": "0kn7l90bwkj3a7jjfwl1wqm3y7008bpagyi98p4q7x2adgybdwwr"
+   "commit": "53b077672b05216c7f164b86514c3ee0d6dd7e90",
+   "sha256": "10iwm6wk3fpbvjsjji8ppyjsvgxdhd0fniw969clyv15kfb554d2"
   },
   "stable": {
    "version": [
@@ -76825,16 +76926,16 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20250514,
-    1738
+    20250518,
+    653
    ],
    "deps": [
     "compat",
     "llama",
     "seq"
    ],
-   "commit": "04ee83d93fabbfbe202e9e7dc781b0dcd4d5b502",
-   "sha256": "0g0ji4m39z8mcq1krj8v3kdhb2a8v2w0m00dqq3z925ibq0lv01r"
+   "commit": "c556fee1bd3ccc44da9f2322ec17dc5c3f0ef5be",
+   "sha256": "0kpq59fqglisxxk6wq5cnqlwk1aq0jfw4rm69bb7q1adcbqmqar3"
   },
   "stable": {
    "version": [
@@ -77606,14 +77707,14 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20250317,
-    1632
+    20250527,
+    1629
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c51fd9e4d4258543e0cd8dedda941789163bec5a",
-   "sha256": "00dzckksfzvwjdy3v1g71nvkxnnpw2bmh8bmhf56qn3nzfj2yr89"
+   "commit": "ea65ac9d5dccae5183a2f52e21f5545225a86e28",
+   "sha256": "1vqzmrrr7wbw8fgq058fyzi45r5gacn5sc4pxyrwibxqkhdx1dc9"
   },
   "stable": {
    "version": [
@@ -78267,11 +78368,11 @@
   "repo": "mathworks/Emacs-MATLAB-Mode",
   "unstable": {
    "version": [
-    20250512,
-    1603
+    20250529,
+    1756
    ],
-   "commit": "3bbd36c45f7057b99131352d6d534fdb091b38e9",
-   "sha256": "12mci2micy2ac4i6czpnkklxx8nfs1mwh5xdfxbaw1ga7wqd784q"
+   "commit": "3e1d826e3a4981c8c6fc2b051569abc03c191863",
+   "sha256": "0w2mcccfnkmm3bbihy9j8297jm6yxl4zlyqwksnpllms1wid3pdm"
   },
   "stable": {
    "version": [
@@ -79750,14 +79851,14 @@
   "repo": "eki3z/mini-echo.el",
   "unstable": {
    "version": [
-    20250517,
-    401
+    20250525,
+    1515
    ],
    "deps": [
     "hide-mode-line"
    ],
-   "commit": "94a7747cba5e57169647f2013a95a6868b755fc7",
-   "sha256": "1lwn18pw0369viyw87fqssxyv2m3ribqyqzlw0g9dw101hmna3s7"
+   "commit": "d3d39ae892e9facce8fb2ab96f8f7303bcd162a6",
+   "sha256": "13wmr29xckaj0ycmamdd0xspcf8x6mjv7mnl6558zlp3mw3l85yh"
   },
   "stable": {
    "version": [
@@ -80124,15 +80225,15 @@
   "repo": "milanglacier/minuet-ai.el",
   "unstable": {
    "version": [
-    20250510,
-    439
+    20250523,
+    447
    ],
    "deps": [
     "dash",
     "plz"
    ],
-   "commit": "9ad630acdce77a86eb8e4457f09c1cf547bcb186",
-   "sha256": "1sv7br0ixzq18m54jrg1gsgqpj373lgia64j56hy2z721q7hgqwj"
+   "commit": "b77fe73ace89e7bb9d7fd662c57dee9acffa0709",
+   "sha256": "1g5a533gay571f0mv1ya29b59378jlqfnpa7pmscqqwgax96a9l3"
   },
   "stable": {
    "version": [
@@ -80227,11 +80328,11 @@
   "repo": "szermatt/mistty",
   "unstable": {
    "version": [
-    20250509,
-    1801
+    20250528,
+    1516
    ],
-   "commit": "248ad94b6285ddf092f9e4156221ac4acc1ff712",
-   "sha256": "1c2rl9bqql0fh4rcjazzk06lx8kg5gqil7awjhvzq9h1dqnvx21d"
+   "commit": "8f4ca3224fca36179e8182b9d3e19ebbf58b6d62",
+   "sha256": "199n25qgmq26mas1njfzhp742svdz2rd6234hhypj4m38y8xq999"
   },
   "stable": {
    "version": [
@@ -80880,11 +80981,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20250428,
-    456
+    20250527,
+    1039
    ],
-   "commit": "847311bf740a043deff3124492d5c53141e5701c",
-   "sha256": "0qsy1hf11hzh9abnz4sgnkf5p8am9fyf3mxsy2hfmg20lhdk4wam"
+   "commit": "3576d14f06f245c3111496bfb035bb0926f48089",
+   "sha256": "1s4cndz36vmv66zn96r59gfyni556hm5gzfwa8cj3w32cgvaxw6m"
   },
   "stable": {
    "version": [
@@ -80904,11 +81005,11 @@
   "repo": "kuanyui/moe-theme.el",
   "unstable": {
    "version": [
-    20250203,
-    1808
+    20250527,
+    611
    ],
-   "commit": "19a20cf08c0c72db97b8e1382a0ceba59f5f27c5",
-   "sha256": "0j07sxcb6mrdwl1w2jf117m3asvzlm8ld8bgvw82vx7lzh9aijpv"
+   "commit": "212d05cf64ac7b8387c7a66b0630cc027c7da7b5",
+   "sha256": "09hlh2ldjw2q324791rkck92fccxq7wj9g6d9l0jda31vwm2vd5v"
   },
   "stable": {
    "version": [
@@ -81957,14 +82058,14 @@
   "repo": "lorniu/mpvi",
   "unstable": {
    "version": [
-    20250308,
-    438
+    20250523,
+    947
    ],
    "deps": [
     "emms"
    ],
-   "commit": "29b9c378cbcf668b3e67a2d896af5530d2b6f342",
-   "sha256": "059sawgmdk8rhm7jrsgb952r05377im88922q0b1sxvh2jy671lb"
+   "commit": "5c71ec5c870a12fef2fea1b33fbd27d1fc761756",
+   "sha256": "0inhz7rkc350y6nj0mp1jb4pxa47hc0l5vc13pzbw4mdjllyjp9y"
   }
  },
  {
@@ -83133,11 +83234,11 @@
   "repo": "kenranunderscore/emacs-naga-theme",
   "unstable": {
    "version": [
-    20241216,
-    1955
+    20250523,
+    1259
    ],
-   "commit": "ae7496d54bf279f8fd82ba0a35504b4d6e3a5099",
-   "sha256": "097h3dpx9shnknwrp47w6s7nh11vk83x3yzi9bwb8dn0pz5pwihj"
+   "commit": "99fcebef1619466bd30f5c35939c232891fa0cc4",
+   "sha256": "0l3aq04z3hbbdddr6dn18l5hs08yjsxs8d7y3wvdy1gw3z5fkck5"
   }
  },
  {
@@ -88296,11 +88397,11 @@
   "repo": "captainflasmr/ollama-buddy",
   "unstable": {
    "version": [
-    20250515,
-    1327
+    20250525,
+    1925
    ],
-   "commit": "88f72aa80c59eef3fd85629408e31e252db3e657",
-   "sha256": "1jmdkc1y3i55lkg8jqafx73p50gdzqhlz2vgcllacycbh3vhkfd4"
+   "commit": "3d2e0ae084036c57799003d36b5e8dc19aa9cc25",
+   "sha256": "0x1xxpi97xbgpfsg7wdb7kchbiryn6hpg538l4i9ggaa70gq9a4z"
   },
   "stable": {
    "version": [
@@ -88867,21 +88968,6 @@
    "sha256": "1rjf78vki4xp8y856v95877093p3zgfc9mx92npscsi1g93dxn80"
   }
  },
- {
-  "ename": "openstack-cgit-browse-file",
-  "commit": "bd7035e1ea63d7d8378f8bfda6a5402a5b6bb9e4",
-  "sha256": "05dl28a4npnnzzipypfcqb21sdww715lwji2xnsabx3fb1h1w5jl",
-  "fetcher": "github",
-  "repo": "chmouel/openstack-cgit-browse-file",
-  "unstable": {
-   "version": [
-    20130819,
-    927
-   ],
-   "commit": "244219288b9aef41155044697bb114b7af83ab8f",
-   "sha256": "0086pfk4pq6xmknk7a42fihcjgzkcplqqc1rk9fhwmn9j7djbq70"
-  }
- },
  {
   "ename": "opensub",
   "commit": "fe5773c823bd5c15af8761a51cec41e8de52d6d0",
@@ -89255,30 +89341,30 @@
   "repo": "eyeinsky/org-anki",
   "unstable": {
    "version": [
-    20250509,
-    1552
+    20250518,
+    1737
    ],
    "deps": [
     "dash",
     "promise",
     "request"
    ],
-   "commit": "02832230e514f5d8e001ce8986ae11fca8f7dad0",
-   "sha256": "0l6vlsf2jhr7l020n8yc9qf0yb7kb9dahf4abcr7dw9kynh8mrwf"
+   "commit": "9482845bac5c8d563e2022ad884f05d1b3d6fb2d",
+   "sha256": "0y0mh0nqhrqi9bw4kpdnwx0v4j61zrs3kac1g939iy3jl3hsm6sf"
   },
   "stable": {
    "version": [
-    3,
-    5,
-    2
+    4,
+    0,
+    0
    ],
    "deps": [
     "dash",
     "promise",
     "request"
    ],
-   "commit": "02832230e514f5d8e001ce8986ae11fca8f7dad0",
-   "sha256": "0l6vlsf2jhr7l020n8yc9qf0yb7kb9dahf4abcr7dw9kynh8mrwf"
+   "commit": "9482845bac5c8d563e2022ad884f05d1b3d6fb2d",
+   "sha256": "0y0mh0nqhrqi9bw4kpdnwx0v4j61zrs3kac1g939iy3jl3hsm6sf"
   }
  },
  {
@@ -89633,14 +89719,14 @@
   "url": "https://repo.or.cz/org-bookmarks.git",
   "unstable": {
    "version": [
-    20250428,
-    532
+    20250519,
+    659
    ],
    "deps": [
     "nerd-icons"
    ],
-   "commit": "ceb22cb1c316462b91e1606b9d89dd9656b1181d",
-   "sha256": "0kd4c9g2y239xf101awaqg55k9cfag4qm3qi4gf0v6bx2si4alrr"
+   "commit": "9376d6dd8e877c94e0c9e0cf4bbc9205d9acb6b6",
+   "sha256": "0fa9zbcl9zxzn7kdjz5q0ay5iihqq3nzxwsnw95hfhjkq1dai6b7"
   },
   "stable": {
    "version": [
@@ -90129,14 +90215,14 @@
   "url": "https://repo.or.cz/org-contacts.git",
   "unstable": {
    "version": [
-    20250513,
-    1001
+    20250528,
+    755
    ],
    "deps": [
     "org"
    ],
-   "commit": "3d9ef1d5a9df30c7135d7a4085a450bc2a1a2cf2",
-   "sha256": "0h32cwbam0z24igj8n2mv0r88zbf1lhbb1m86p4ff87rq4inxhr9"
+   "commit": "b668b76162314379d729eed628717d561034074e",
+   "sha256": "00r0q34ww790ifgl3khc6gp1nvfzrknb0429rc6zkzs2xk93qzwk"
   }
  },
  {
@@ -90663,11 +90749,11 @@
   "repo": "lorniu/org-expose-emphasis-markers",
   "unstable": {
    "version": [
-    20250512,
-    511
+    20250520,
+    205
    ],
-   "commit": "ca6b5a1057be8ecf73888345af732ad9dfd0f83c",
-   "sha256": "0n4s0g5p02ky0hj2m9ps5mzygg87ljkzabrgbih2dmbp0jv1b55w"
+   "commit": "eff78856b3ba3382d3dae46eabae02f0dd210213",
+   "sha256": "17szxnpp7b0f8rqfrg6pfcw288kfsj11s19x77bxbkzpnfxbj0pf"
   }
  },
  {
@@ -91027,16 +91113,16 @@
   "repo": "tinloaf/org-incoming",
   "unstable": {
    "version": [
-    20230209,
-    1509
+    20250522,
+    752
    ],
    "deps": [
     "dash",
     "datetime",
     "s"
    ],
-   "commit": "5c5a5cc034a0b9ed808e5cbbf4876d489a6c7d28",
-   "sha256": "0fr1q5i29irxdng3b3r854sap66mhdrccb7i5w6vdkgvqdnp8dwn"
+   "commit": "e702e208326a583e44e4e0c6bf7d9ce397a97453",
+   "sha256": "15in2wxw2rpgca50sy27r61dj8bszima2vzw86jgpbib4qh27xr1"
   },
   "stable": {
    "version": [
@@ -91304,14 +91390,14 @@
   "repo": "bastibe/org-journal",
   "unstable": {
    "version": [
-    20250425,
-    936
+    20250525,
+    951
    ],
    "deps": [
     "org"
    ],
-   "commit": "e581bf5530054a40f933fdcc41e65aa0eedbd7da",
-   "sha256": "1gnwb3p4lfn01hp5amwjgbdm57hgksn2nicb26yawjn39isj9018"
+   "commit": "8b9b46f988ed69baee0b3db4fde9ee5827587b1e",
+   "sha256": "0ch2g90zqmqk83y7gqdmppn577wksl817p62xa6xsp37raf4r2d7"
   },
   "stable": {
    "version": [
@@ -91477,15 +91563,15 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20250429,
-    353
+    20250526,
+    131
    ],
    "deps": [
     "nerd-icons",
     "qrencode"
    ],
-   "commit": "36a6a376689ce532723229d2a1064c80bb912e15",
-   "sha256": "1jzlli2pq92a1npjn2c5rzq2fnlqj5ikcvw5gqv8xcyf6rh3a04w"
+   "commit": "f410bb532754fa056f0157bc1232ebfae0a60f00",
+   "sha256": "053b13dsr0a7w6wpg537wpb2paja778phzzkkj7b2vmi6mhn0c0h"
   },
   "stable": {
    "version": [
@@ -91646,28 +91732,28 @@
   "repo": "meedstrom/org-mem",
   "unstable": {
    "version": [
-    20250516,
+    20250530,
     1743
    ],
    "deps": [
     "el-job",
     "llama"
    ],
-   "commit": "aa03c1872d49fe285b6fd87c8fbedac8045c72a2",
-   "sha256": "1sxvgrw6q8nkpzwhl9vhbjcpwl9p3ks79r9b8v79n7slbqb2lcnf"
+   "commit": "d777d0f162a88ff8c0d08996d8529e89add59ffa",
+   "sha256": "1id9484nvhfw8p4v4rap0z0w58416a7v1lsl2r4r86mj5izccya9"
   },
   "stable": {
    "version": [
     0,
-    9,
+    14,
     2
    ],
    "deps": [
     "el-job",
     "llama"
    ],
-   "commit": "aa03c1872d49fe285b6fd87c8fbedac8045c72a2",
-   "sha256": "1sxvgrw6q8nkpzwhl9vhbjcpwl9p3ks79r9b8v79n7slbqb2lcnf"
+   "commit": "d777d0f162a88ff8c0d08996d8529e89add59ffa",
+   "sha256": "1id9484nvhfw8p4v4rap0z0w58416a7v1lsl2r4r86mj5izccya9"
   }
  },
  {
@@ -91773,26 +91859,27 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20250427,
-    1402
+    20250526,
+    331
    ],
    "deps": [
     "compat",
     "org"
    ],
-   "commit": "032201b5916297f20e254e78993676d8bb41066d",
-   "sha256": "1zvhwszkhnd9ki118nlwnp4samcn1kmrqk48k0z9qzg0wl49flac"
+   "commit": "a58534475b4312b0920aa9d3824272470c8e3500",
+   "sha256": "1kkjha95zccnsmcdqcsx3hv3r16j8sf3c7a4d08pm7mg11bk6q4s"
   },
   "stable": {
    "version": [
     1,
-    7
+    8
    ],
    "deps": [
-    "compat"
+    "compat",
+    "org"
    ],
-   "commit": "e7a4c5e4a1d309895c60b3a3b3e62ab1f6a926b4",
-   "sha256": "04bmlwc81d8h8n10xb2nhwmcvn1701nr73hxajl6hasswzqqmh70"
+   "commit": "a58534475b4312b0920aa9d3824272470c8e3500",
+   "sha256": "1kkjha95zccnsmcdqcsx3hv3r16j8sf3c7a4d08pm7mg11bk6q4s"
   }
  },
  {
@@ -92008,30 +92095,30 @@
   "repo": "meedstrom/org-node",
   "unstable": {
    "version": [
-    20250516,
-    1658
+    20250530,
+    1205
    ],
    "deps": [
     "llama",
     "magit-section",
     "org-mem"
    ],
-   "commit": "219b0f93d7442df865cc4cf5cb64c21c78e106c7",
-   "sha256": "0z0qapg98wcd3jd9jqphr7550k0l9mpm5vjxyxv03p4jj8gxn43m"
+   "commit": "324e946c992207cd0839da1d55024b2155ef2da3",
+   "sha256": "05sqrf96fs9yx9fw7mwl6y2376rwxk97jd4zdh74f9w56hkf5y6p"
   },
   "stable": {
    "version": [
     3,
-    0,
-    4
+    4,
+    1
    ],
    "deps": [
     "llama",
     "magit-section",
     "org-mem"
    ],
-   "commit": "5c68e57e39eba38a8a278bf843facb08ba8f2f59",
-   "sha256": "0yjipjad14f5wf9mjggb0gkl449cw15vqhqvcdcv6i1k7mb4p544"
+   "commit": "324e946c992207cd0839da1d55024b2155ef2da3",
+   "sha256": "05sqrf96fs9yx9fw7mwl6y2376rwxk97jd4zdh74f9w56hkf5y6p"
   }
  },
  {
@@ -92042,30 +92129,30 @@
   "repo": "meedstrom/org-node-fakeroam",
   "unstable": {
    "version": [
-    20250515,
-    1314
+    20250519,
+    2339
    ],
    "deps": [
     "org-mem",
     "org-node",
     "org-roam"
    ],
-   "commit": "61617d6075923c6191fbac0f107e3abb14395e61",
-   "sha256": "00pfp1v0rp03xgp9yi5g0hfm38hf7jp0948r48y054nr89iksikw"
+   "commit": "449a5e841f8fe5dd389a390da79e21b696d3c7ac",
+   "sha256": "1pibsnpd9nw32ghdqvx63mkjhqsbzvkdfnp46p42jc49ic8yfl0y"
   },
   "stable": {
    "version": [
     3,
     0,
-    1
+    2
    ],
    "deps": [
     "org-mem",
     "org-node",
     "org-roam"
    ],
-   "commit": "61617d6075923c6191fbac0f107e3abb14395e61",
-   "sha256": "00pfp1v0rp03xgp9yi5g0hfm38hf7jp0948r48y054nr89iksikw"
+   "commit": "449a5e841f8fe5dd389a390da79e21b696d3c7ac",
+   "sha256": "1pibsnpd9nw32ghdqvx63mkjhqsbzvkdfnp46p42jc49ic8yfl0y"
   }
  },
  {
@@ -93064,8 +93151,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20250324,
-    2140
+    20250527,
+    1558
    ],
    "deps": [
     "dash",
@@ -93073,24 +93160,23 @@
     "magit-section",
     "org"
    ],
-   "commit": "046822b512ffecdee7d110f73dd3a511802ca590",
-   "sha256": "0jbj48glh0r6fkb0lk1xb9067x2myp3krkw2byycijwdq1nlqzv2"
+   "commit": "031ee63bee7ecffee2eebb0faae37a37e2b8a603",
+   "sha256": "17g2ynd40cxag5kayz72vqrfqlfr344pbrg0dlpkpsa6d15lg0l4"
   },
   "stable": {
    "version": [
     2,
-    2,
-    2
+    3,
+    0
    ],
    "deps": [
     "dash",
     "emacsql",
-    "emacsql-sqlite",
     "magit-section",
     "org"
    ],
-   "commit": "69116a4da49448e79ac03aedceeecd9f5ae9b2d4",
-   "sha256": "09wcqdqy2gcsyd1mbcm90b70y3qj921m4ky8l3avhzpdwgyw8wy5"
+   "commit": "2ff616fbd8277bd797254befe34d5036b35a7dbf",
+   "sha256": "00ijpvsghak5d9p703gnyaksfbniwj062qids0m8xkvvxbzqsdda"
   }
  },
  {
@@ -94930,16 +95016,16 @@
   "repo": "magit/orgit",
   "unstable": {
    "version": [
-    20250401,
-    1810
+    20250527,
+    1330
    ],
    "deps": [
     "compat",
     "magit",
     "org"
    ],
-   "commit": "efd98e5caaac1d08677dae95be40fab65dcda2c8",
-   "sha256": "0pzcmd4d82nmg98nrnk73qr02k1hy0qyagsbrxyjdpfzrg3ysmp9"
+   "commit": "85b074a3e7069a07f5c0bb042d544de9349a4ea0",
+   "sha256": "17arbw0qn76hb1l49kf2zs30ma09n8z23gg24c6w4jnzbby84m6w"
   },
   "stable": {
    "version": [
@@ -95157,11 +95243,11 @@
   "repo": "tbanel/orgaggregate",
   "unstable": {
    "version": [
-    20250505,
-    729
+    20250525,
+    621
    ],
-   "commit": "04f9b0f895fe2e29d5cb404b348b62ab02032333",
-   "sha256": "1ghdj1phw4pmi7nbbnkzqz5ni26i7ffda5x3pvzp6gj6ia0vy5py"
+   "commit": "988ea09d22a4a04e8ecf572e3ff13da4aa0db66c",
+   "sha256": "191kqizhjl5zvpqmi1iky6kdlij1713zcvgpqbvqfny9xs5ppbjv"
   }
  },
  {
@@ -95202,11 +95288,11 @@
   "repo": "tbanel/orgtbljoin",
   "unstable": {
    "version": [
-    20250505,
-    740
+    20250525,
+    2051
    ],
-   "commit": "332c7717045e06f6888a9cc1cd20729b6c8d9bf7",
-   "sha256": "02k6xfmq923vkry4bwdxbj8r64gaxcdlny666fmixalvdavy3nmp"
+   "commit": "78c6e31b2637dfdc7626f4d71f6805034971416e",
+   "sha256": "1pldbm6kdlsp5vz8hpc9ys077a25j1g45v16r826fx7izfzmjpgp"
   }
  },
  {
@@ -95727,14 +95813,14 @@
   "repo": "tarsius/outline-minor-faces",
   "unstable": {
    "version": [
-    20250514,
-    1243
+    20250529,
+    1604
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a1ef3834f9f643cf1f65c5424691514169f8bf31",
-   "sha256": "09s7a4jab5w7p9k5hirv6w2r9nqh365r5g2qa5569jjlq12r8bh3"
+   "commit": "4a67945e85f752c19ee6507d04dba4c12bae05a5",
+   "sha256": "0bwdgfj4g4sg87qvnnfmd4v92ka5vrvhf47va46nj2fqpg1y5h4w"
   },
   "stable": {
    "version": [
@@ -95905,6 +95991,42 @@
    "sha256": "044g4y8ykh41b3ybxsgsrqvnkq8i1q8q8livh64b2qqrrjzq6mxg"
   }
  },
+ {
+  "ename": "overleaf",
+  "commit": "31b2a648b9a67111726c3e66b573ebab15d93609",
+  "sha256": "0qavj0b24yxkmwbc3ypxc26ydpl2fg9fj8n99zji38r3fpi74wg6",
+  "fetcher": "github",
+  "repo": "vale981/overleaf.el",
+  "unstable": {
+   "version": [
+    20250528,
+    2048
+   ],
+   "deps": [
+    "plz",
+    "posframe",
+    "webdriver",
+    "websocket"
+   ],
+   "commit": "c401fb10fcea710e607d65c20e0e6820daa747d3",
+   "sha256": "0xcivmksrdvg9580d3gc8iafyl2jlahsnmsgdygwfr9gy3ng246i"
+  },
+  "stable": {
+   "version": [
+    1,
+    1,
+    1
+   ],
+   "deps": [
+    "plz",
+    "posframe",
+    "webdriver",
+    "websocket"
+   ],
+   "commit": "30ced16c971db1382a7a6486fd9835d28eebef27",
+   "sha256": "14gwcgmc9w1ffgjrz0bmrzv9xjd95jhjlk0rzpaxnd1yn75lwpzj"
+  }
+ },
  {
   "ename": "overseer",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -96920,14 +97042,14 @@
   "repo": "jmpunkt/ox-typst",
   "unstable": {
    "version": [
-    20250326,
-    1817
+    20250520,
+    1803
    ],
    "deps": [
     "org"
    ],
-   "commit": "0cb0aa7f0c54bb2239516a0a4b02ce5ff7458a84",
-   "sha256": "0qw2r32d3dld409k3806i56vcny7nnjmlcp11wgqdfx32vy6hz02"
+   "commit": "e7110b97401242a85449d05957a169b29642e89a",
+   "sha256": "0xk6pgmlyyj7wn3vig6l1y77qhq19l1l82h2s9pp1rc5gmh44nrq"
   }
  },
  {
@@ -97182,14 +97304,14 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20250224,
-    2129
+    20250520,
+    1504
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d1722503145facf96631ac118ec0213a73082b76",
-   "sha256": "0q14k0mgr7wg9r6y6cb5ig3ww3f0cvr5li8c9wjda5s8dwp1knxs"
+   "commit": "59f91ad5026eaf21db72973de89b56a5d1597fb3",
+   "sha256": "12jghjj40iccb4c1aj2aizsxmqd6aglf0008lh8i95s62r070qa5"
   },
   "stable": {
    "version": [
@@ -97224,14 +97346,14 @@
   "repo": "purcell/package-lint",
   "unstable": {
    "version": [
-    20250418,
-    1425
+    20250527,
+    1845
    ],
    "deps": [
     "let-alist"
    ],
-   "commit": "2dc48e5fb9c37390d9290d4f5ab371c39b7a3829",
-   "sha256": "10d75s3jk16rgd6ghdzcbpl7jak9ch42pgczj2wf4xs3g0z390yz"
+   "commit": "29ccfea319ee6bac4b80045aa473b3aa2b77d074",
+   "sha256": "02v53clzr8jaby5kjcqr9d5ry9v2v2dh3xagdw98j99wbicmi3yn"
   },
   "stable": {
    "version": [
@@ -98140,16 +98262,16 @@
   "repo": "NicolasPetton/pass",
   "unstable": {
    "version": [
-    20240928,
-    1836
+    20250525,
+    1239
    ],
    "deps": [
     "f",
     "password-store",
     "password-store-otp"
    ],
-   "commit": "1a9f6100153b07ac4f4d1d332501240e94c38f1e",
-   "sha256": "04iggbnh69b36rqi5b549l1l5ijmfja1im1pds0cc9hbndjqsaqr"
+   "commit": "896696999dde9b6ac950ab485cb09f8701ad7626",
+   "sha256": "0ss6haf66mygqi8zz8napyijcs7macqz9p7qz6zli60mm1yafbfa"
   },
   "stable": {
    "version": [
@@ -98802,6 +98924,21 @@
    "sha256": "1xkkyz7y08jr71rzdacb9v7gk95qsxlsshkdsxq8jp70irq51099"
   }
  },
+ {
+  "ename": "pdd",
+  "commit": "337c94f1ffe38b2da6fa548d98a344b9f75268bb",
+  "sha256": "14f6lgq1fgp6hzj09vih60m8bh4lb7wlgi657w4xz12fqzxf2x2d",
+  "fetcher": "github",
+  "repo": "lorniu/pdd.el",
+  "unstable": {
+   "version": [
+    20250530,
+    1619
+   ],
+   "commit": "34963a26443270fa0d409c3bd900ab7dae92523a",
+   "sha256": "0j6lj9jln14gmdfxd4zwpvah49jf1sr195ih6f1b2pvl059d9q6z"
+  }
+ },
  {
   "ename": "pdf-meta-edit",
   "commit": "1b7a7bd3968b75ab987dd67c3e90b713f4b608fc",
@@ -99360,25 +99497,25 @@
   "repo": "nex3/perspective-el",
   "unstable": {
    "version": [
-    20250221,
-    2026
+    20250523,
+    1316
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "81d790e7ddaf7212874eb8f49287f8880cc26d4c",
-   "sha256": "1l9qdzp54h1kp6xxrfp6hxdskzi1ihf50myq29shxd5dx2krw7nm"
+   "commit": "bdd14b96faa54807a4f822d4ddea1680f1bfd6c7",
+   "sha256": "108n8xgyxf0mxv6l0mbqb9s0v20bdnj4xcd2mi0zbl46r48cq6gp"
   },
   "stable": {
    "version": [
     2,
-    19
+    20
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "e32d3ea731f6bc551ce196527b3cb0dc19d71151",
-   "sha256": "1vpjc9mk96siabl5j0k023bag00cwb852cpc9f89jyqhavm6011b"
+   "commit": "bdd14b96faa54807a4f822d4ddea1680f1bfd6c7",
+   "sha256": "108n8xgyxf0mxv6l0mbqb9s0v20bdnj4xcd2mi0zbl46r48cq6gp"
   }
  },
  {
@@ -99491,16 +99628,16 @@
   "repo": "wyuenho/emacs-pet",
   "unstable": {
    "version": [
-    20250115,
-    422
+    20250519,
+    1203
    ],
    "deps": [
     "f",
     "map",
     "seq"
    ],
-   "commit": "f6b1be00c280419ac1d0edd18529c04aa6f8a6d1",
-   "sha256": "08lslcxa2sd0swn7jp4jyg5772gnma8d0afalcg3bprjlbnwqrrr"
+   "commit": "6d48c24d8e136dac41d9d96e7b10f36d2ae8d131",
+   "sha256": "1h182iz8zargbqjzqr0hz7ja306cxf0rwvdpspilv3z5zbvknvl0"
   },
   "stable": {
    "version": [
@@ -99894,11 +100031,11 @@
   "repo": "emacs-php/php-mode",
   "unstable": {
    "version": [
-    20250331,
-    1736
+    20250528,
+    1306
    ],
-   "commit": "df830a1894ad9e17f4cd9803c0353942179bfdcb",
-   "sha256": "0233y6gaqfryv6i91wygf9w67ssn73wwl50gcdsgyl7giw8nrf14"
+   "commit": "38d8adb17c5a7ffb5ff9f017e9ff8eb4b2ce2da1",
+   "sha256": "1jf9nwz60z64rhgi5a3qzmlr2vq2c688yn6xfybrr2kwcmr6qwwc"
   },
   "stable": {
    "version": [
@@ -100006,8 +100143,8 @@
   "repo": "emacs-php/phpactor.el",
   "unstable": {
    "version": [
-    20250510,
-    1951
+    20250519,
+    1806
    ],
    "deps": [
     "async",
@@ -100015,8 +100152,8 @@
     "f",
     "php-runtime"
    ],
-   "commit": "037187f9e204d3ed17017e7fb54236c005725fb7",
-   "sha256": "0vz9ckpkbqcf30aca7swizc1nx2jaghmyr4b1s64cncwr8z4jg5h"
+   "commit": "207366ad4d67921e4da68e1e97a98c7f03bb3ee3",
+   "sha256": "114fbxvakfpjlsylcvvbr39jsxaya4laf52zkm353d25k0icbprs"
   },
   "stable": {
    "version": [
@@ -100040,30 +100177,30 @@
   "repo": "emacs-php/phpstan.el",
   "unstable": {
    "version": [
-    20250407,
-    1727
+    20250522,
+    1315
    ],
    "deps": [
     "compat",
     "php-mode",
     "php-runtime"
    ],
-   "commit": "e224a90db19ded92d2a440f0654ce3a3ca65a4d9",
-   "sha256": "0g5vy761s4k0h7wn2k871697nnhp89ragch2hrb8ffc442465yrd"
+   "commit": "8a6720a58589cb5c9a1da2b96475440f472932c5",
+   "sha256": "146sw6i7dphk8mfmnf95wpfwi3yx2slkf1m2s9qhvlhvnj246b16"
   },
   "stable": {
    "version": [
     0,
-    8,
-    2
+    9,
+    0
    ],
    "deps": [
     "compat",
     "php-mode",
     "php-runtime"
    ],
-   "commit": "e1aa8b269c0e3281c323bc1fad509edabb668441",
-   "sha256": "1nqsf9bh8pd3pjmpmsiqazy8639h8938jm37qqcmdn13n69n0pxm"
+   "commit": "206573c8de58654384823765dcca636c9e35e909",
+   "sha256": "12qzjy3zz0lk439y0y9gl5pirzlf52li3lbyjjmq7lq6yg30qzxm"
   }
  },
  {
@@ -100402,11 +100539,11 @@
   "repo": "themkat/pink-bliss-uwu",
   "unstable": {
    "version": [
-    20250517,
-    645
+    20250521,
+    854
    ],
-   "commit": "9c5c39f4509315c69a58f5cffde351dc70613f6a",
-   "sha256": "0i1krkzwh5l2zba6hpg0l8n3bh9qfmspmhs1b4rfd4c61da56mwi"
+   "commit": "bfbdd43bb1616d74e4d4ca0ebf43d97053c4b45a",
+   "sha256": "02dhvnhjjfxh085wgxsl8vswrn5r9c8jqinw7xqzrmyhfscdbrx6"
   }
  },
  {
@@ -101883,11 +102020,11 @@
   "repo": "polymode/polymode",
   "unstable": {
    "version": [
-    20230317,
-    1218
+    20250525,
+    2122
    ],
-   "commit": "ca060e081a1f849a880732670dc15370ac987b89",
-   "sha256": "16zj1855ngnq7lqirr2qc1pmyg17241s6qsp7qhzc9kxf1k3r54i"
+   "commit": "14b3abc1e2467707398b6e7e5852b56f1463994b",
+   "sha256": "1ahy963yplh7bdxzjz204ynhmc7dm2b8sqvdb9s1dc0l1ppxfjjd"
   },
   "stable": {
    "version": [
@@ -102666,8 +102803,8 @@
   "repo": "blahgeek/emacs-pr-review",
   "unstable": {
    "version": [
-    20250413,
-    919
+    20250518,
+    311
    ],
    "deps": [
     "ghub",
@@ -102675,8 +102812,8 @@
     "magit-section",
     "markdown-mode"
    ],
-   "commit": "7c2ce9deafe5158b4b0fe7c1e70104d64727c15e",
-   "sha256": "0ryf2jk54iqg7q494qdghg2pkhw8ky3s53dpj55871x6p2m1387r"
+   "commit": "469e2e1f0f111773899627f81ae433f6ec14e5b5",
+   "sha256": "1z5qmdq7430mc5vnnjjsjbwj9jln03ym8nna6x019f49bs0v21pk"
   },
   "stable": {
    "version": [
@@ -103650,11 +103787,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20250402,
-    715
+    20250527,
+    446
    ],
-   "commit": "4dd84b02c9cd7b04616dc2d01ba7bc87f0d15be8",
-   "sha256": "1cjq9bdm13j6km1vvl1hsdpq86nlgv9wmf03ylfr85p0lwgy841w"
+   "commit": "4e1cfd5af2111643480f8b84aebb2f5266bf89fb",
+   "sha256": "0yl6smg4pk34f9spycplp1xkjbv7h3kslg61sm8xswv8m1ysdg9n"
   },
   "stable": {
    "version": [
@@ -104149,11 +104286,11 @@
   "repo": "ProofGeneral/PG",
   "unstable": {
    "version": [
-    20250516,
-    913
+    20250527,
+    1439
    ],
-   "commit": "f5d929ec447f3ad9cddba454e7c2dc6ca43cd732",
-   "sha256": "0qvvsagl5dicmfzmb7x73lfczbkqibd9zxsm0wps85ky93p8l0m2"
+   "commit": "964a5958e7c8ebdf1bf264342861f6644c34c6cd",
+   "sha256": "1p8z6pc6ag6p3gz6wnnal5fgffv4namnwd8yyya6q28h9bff0a30"
   },
   "stable": {
    "version": [
@@ -104262,10 +104399,10 @@
   "stable": {
    "version": [
     31,
-    0
+    1
    ],
-   "commit": "3d4adad5c4c4e6a6f9f038769b8c90716065b0e4",
-   "sha256": "1z2k6q0f1sifm1bm4zc8m7a5sbaizrmdwvnf49d8pi3xb4f96nk3"
+   "commit": "74211c0dfc2777318ab53c2cd2c317a2ef9012de",
+   "sha256": "1rdxm75bqwjj4qd3hz4vlydra6bw5dq391kwln2q0pjfx9gbrjhk"
   }
  },
  {
@@ -104374,8 +104511,8 @@
   "repo": "purescript-emacs/psc-ide-emacs",
   "unstable": {
    "version": [
-    20240113,
-    1224
+    20250523,
+    1854
    ],
    "deps": [
     "company",
@@ -104386,8 +104523,8 @@
     "s",
     "seq"
    ],
-   "commit": "4e614df553fb315d32ee9dac085109ee7786a3cf",
-   "sha256": "1qj50nfjqjm16h56g8basapa5fkxayrib1wzlxx2h8d1y1zn4nmv"
+   "commit": "c64b05d9011d7c87c6ff2b53be08c3374b6dab66",
+   "sha256": "0s1a5v8am169m8i7203l13717z8qv154kyq44iajcwjb92bz2k7d"
   }
  },
  {
@@ -104845,11 +104982,11 @@
   "repo": "purescript-emacs/purescript-mode",
   "unstable": {
    "version": [
-    20250513,
-    1922
+    20250529,
+    1902
    ],
-   "commit": "023cdf2a81c2f98ec77b4fe4b9c5b501d02ab4e9",
-   "sha256": "1zkmh44vfsw8h60qskqkgw2b6qdl1qjyrn3dggwsas5f33nzfkg4"
+   "commit": "530dc6d480567646f48e6424e45c2ab1cc1abf6d",
+   "sha256": "0xh4x9b5bhji2z7dn5n99j0y07zifva3ijcnpjz806c4hsjd0f2x"
   }
  },
  {
@@ -105860,11 +105997,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20250514,
-    727
+    20250520,
+    1831
    ],
-   "commit": "413e7b99bb1495aa00df6c84b21558ab81d36cdb",
-   "sha256": "1d8wfvr8766jfbhmzy6fhqdf6yn5qwddijf61jmd9wp1i891bx08"
+   "commit": "1d184822bdcdc1d41536597b29948bc5a12a583e",
+   "sha256": "000q538f16xvf348035mj5ygbi8bppf4gwpp57404v9mvg21r14z"
   },
   "stable": {
    "version": [
@@ -106643,14 +106780,14 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20250514,
-    1427
+    20250521,
+    1303
    ],
    "deps": [
     "compat"
    ],
-   "commit": "1ec8ac5341ba9f9b70de02a8397fa02297594c16",
-   "sha256": "19syc0xagsgl44j7lw00k6ma6y4s09ck4x9hynha6hwd1xdrr3np"
+   "commit": "7b4b77cd4ef9746538ad0bd386bebfe57a0043db",
+   "sha256": "0938bdryhnc2m6hyq52fk21y40p2dfpj8bg2p5l7p4hadvv2jaxq"
   }
  },
  {
@@ -107909,11 +108046,11 @@
   "repo": "ideasman42/emacs-recomplete",
   "unstable": {
    "version": [
-    20250119,
-    1158
+    20250528,
+    38
    ],
-   "commit": "9c4245bc1e8961c94e18519528f56c55de1561b2",
-   "sha256": "0akh1ksnziz311njdqgyb93rfnqmwx9ql0390vmc1awq4z7bl747"
+   "commit": "0e4a2bad35886e31742117eee3d610e13586ac5e",
+   "sha256": "1dasj12k9664s77cxnkbrszy2vkfwd6iz6mrj9xzsq7mjgg5gk58"
   }
  },
  {
@@ -109108,14 +109245,14 @@
   "repo": "swflint/retraction-viewer",
   "unstable": {
    "version": [
-    20250510,
-    1847
+    20250520,
+    1615
    ],
    "deps": [
     "plz"
    ],
-   "commit": "21fc8844a744b28153dff055cec6c6a3859b1529",
-   "sha256": "0fqsxzj45451sjzb2fhkangb891gzj2ccfbq0gxkr420av422fgv"
+   "commit": "8c913286dcb4bfdbb96c1e87770fae8ec644a966",
+   "sha256": "177xx9c1b7pgzgn7zqcbwpakjpb2004692rqqmvjnszn6g2hl2qm"
   },
   "stable": {
    "version": [
@@ -109264,14 +109401,14 @@
   "repo": "a13/reverse-im.el",
   "unstable": {
    "version": [
-    20240815,
-    1055
+    20250526,
+    1156
    ],
    "deps": [
     "seq"
    ],
-   "commit": "dfb169b08e09be6ab113a7d423f79b1775a9334f",
-   "sha256": "1r4pvpn7fzj9w5d28mh8v80ml22cx6zpywb77sbnaq8lfb0jssfc"
+   "commit": "20d5f0514a761f0a06284b2adf0baf4bf7b93db2",
+   "sha256": "11vx4j828i1dy0sg4cj8p649783491f13wrsn9dwfypa2hcr4wmm"
   },
   "stable": {
    "version": [
@@ -109452,11 +109589,11 @@
   "repo": "raegnald/rg-themes",
   "unstable": {
    "version": [
-    20250324,
-    1454
+    20250528,
+    1149
    ],
-   "commit": "e5bfe9b71587b0c247f433261419eafbf4e2c5a9",
-   "sha256": "1s2l9mwpgrvzfzznlwmfzi8k0zxdg5q1s78ybh3sc7jb6jpdcbyh"
+   "commit": "4765a3884da3c8ccd85945319a7152143e11404c",
+   "sha256": "15dprnhmn43183wwva28kzr6wq650mhp842ifjabskknxdfnzrm0"
   }
  },
  {
@@ -112159,20 +112296,20 @@
   "repo": "precompute/sculpture-themes",
   "unstable": {
    "version": [
-    20250416,
-    1506
+    20250530,
+    1425
    ],
-   "commit": "33a0309acba6e78f9fe5f5befa12904dd1390630",
-   "sha256": "15p9gqy425bg4gf2bxrb91gzl5n60ps553qj6jq5h9vibdfixvgw"
+   "commit": "a536e4a3e19b609a529cbb380aa0403e0afc4050",
+   "sha256": "0yssyc7w50kgl65wq9pckwmaxqf5n78114yfsilrvdz3hxa9wzra"
   },
   "stable": {
    "version": [
     1,
-    5,
+    7,
     1
    ],
-   "commit": "723a3b348e9970e3f85910bdf319925c4f241a7d",
-   "sha256": "1nr1zd651mjgqaqfbmmn8l06iylszcn5qcrfswq9l5p3znm0d1x9"
+   "commit": "a536e4a3e19b609a529cbb380aa0403e0afc4050",
+   "sha256": "0yssyc7w50kgl65wq9pckwmaxqf5n78114yfsilrvdz3hxa9wzra"
   }
  },
  {
@@ -112688,15 +112825,15 @@
   "repo": "emacsmirror/semi",
   "unstable": {
    "version": [
-    20241125,
-    2202
+    20250519,
+    1830
    ],
    "deps": [
     "apel",
     "flim"
    ],
-   "commit": "6cffd97241d80b73133c5daf8680adb7ce954dd0",
-   "sha256": "1azr2zp5ap5d9ln1qdmc1r2jpscrvi109dq8vgfd62qmbi7lddbz"
+   "commit": "e9e3282f40a6c1d0c71d62fe98a67cf6c83a66cb",
+   "sha256": "1qfzkly53d22dmw8y366yc1jqfqwqlc2yyah59cixvn2m7pshd3m"
   }
  },
  {
@@ -113480,11 +113617,11 @@
   "repo": "xenodium/shell-maker",
   "unstable": {
    "version": [
-    20250515,
-    1649
+    20250523,
+    1343
    ],
-   "commit": "9920a316bf59639c5a1a24d40e230100c78cf2ed",
-   "sha256": "0p6g61yc0nmmc713szwgackx1mnlrzl256infm73dhjcni6qn8bj"
+   "commit": "b55e2e8d28f1c0ecac1d45b4a299ddddc42f479f",
+   "sha256": "1qak305c7wxqshi6mfryqf3y2cnjwb35kvcnfgnfy8q3ya1q6y0i"
   },
   "stable": {
    "version": [
@@ -113771,11 +113908,11 @@
   "repo": "ideasman42/emacs-shift-number",
   "unstable": {
    "version": [
-    20250421,
-    1057
+    20250528,
+    143
    ],
-   "commit": "0538161aa693676d6ab662302250995fac3ebdf1",
-   "sha256": "0wvpiaxg78lxvfazhp4mh6v2dsg87nrkwwy08rym7z5yqfxs9bra"
+   "commit": "15166f36a6847a32fe2df7be6ce14449a7324c82",
+   "sha256": "0fz4grp3vs05g4rp1wm050njlimmi56gf7vspbxx57gxmkm90nqr"
   },
   "stable": {
    "version": [
@@ -115208,8 +115345,8 @@
   "repo": "emacs-slack/emacs-slack",
   "unstable": {
    "version": [
-    20250429,
-    13
+    20250528,
+    1400
    ],
    "deps": [
     "alert",
@@ -115221,8 +115358,8 @@
     "ts",
     "websocket"
    ],
-   "commit": "1cd67882054ca2dd22b312577fc4ea5b6af2edf0",
-   "sha256": "0s555sk2shz5rw5l2rq6rbql6dvv2nlp7h5j9h9w2287xm2n2d1d"
+   "commit": "8a3942671ac7c349377e84f43e9d8b959bf38e1c",
+   "sha256": "1s8mg4zwbf5zsqamn8zgadg6r4r7gwwag6vwlfc3v6k35jrwq7fb"
   }
  },
  {
@@ -115280,14 +115417,14 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20250417,
-    2015
+    20250520,
+    44
    ],
    "deps": [
     "macrostep"
    ],
-   "commit": "47c8249d56d6b10d3b680e9ebb18126541afb2af",
-   "sha256": "0a89k8710alf9a5jrf6p2rp2j6f5wc6rhjbsi119vphyrjpbh6p9"
+   "commit": "4ab2b36227c600b909bd03052d12a0713116515a",
+   "sha256": "0b0f9b5l550q75232r3ca65ahwinhz2m66ddjx1skvyhrsmi9cgg"
   },
   "stable": {
    "version": [
@@ -115547,11 +115684,11 @@
   "repo": "joaotavora/sly",
   "unstable": {
    "version": [
-    20250501,
-    1918
+    20250522,
+    2241
    ],
-   "commit": "ce17a568efd3673e9d6f41438acc4023379c198e",
-   "sha256": "17yydln76w4h3c2vwhp980x8r1wrswdj7hvcsf45440q59255ids"
+   "commit": "f13ceb762c306c77d5e87366713a2a1689bb5113",
+   "sha256": "1kvjazg7mgrraql346409hmf9pi9vf1sg206i7v2ghivqy8splxq"
   },
   "stable": {
    "version": [
@@ -116900,6 +117037,30 @@
    "sha256": "030mf8b0sf9mmzwhg85zh0ccvcg768kckwvbm0yzg7vmq1x46hjl"
   }
  },
+ {
+  "ename": "sol-mode",
+  "commit": "dd191adb618627038ce7aa0a6d9b6dd34e78ee8f",
+  "sha256": "0vxcq27shhnrawjd5f4wyljfb42v5wsqf0qgn3dnw0ii7yzgb725",
+  "fetcher": "codeberg",
+  "repo": "nlordell/sol-mode",
+  "unstable": {
+   "version": [
+    20250517,
+    1926
+   ],
+   "commit": "93d96af2b7d19edd9caaf35478ec88e1530785aa",
+   "sha256": "12xjmda0hiydmknpnw973kz318z3d68bppc9v2ff72sycgbkpzwg"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "commit": "93d96af2b7d19edd9caaf35478ec88e1530785aa",
+   "sha256": "12xjmda0hiydmknpnw973kz318z3d68bppc9v2ff72sycgbkpzwg"
+  }
+ },
  {
   "ename": "solaire-mode",
   "commit": "52c69070eef3003eb53e1436c538779c74670ce6",
@@ -117807,15 +117968,15 @@
   "repo": "dakra/speed-type",
   "unstable": {
    "version": [
-    20250402,
-    1911
+    20250518,
+    1325
    ],
    "deps": [
     "compat",
     "dash"
    ],
-   "commit": "2bf592aaf2b6d8109cef60c05ba4e5a06f9d0ee7",
-   "sha256": "1j4iqcgj6dm53lj2pc51qkmpmk149wzd2i81rmy306d6nj6sxh14"
+   "commit": "357e6abb2ccf41a09f80c3b1a7605540203a7626",
+   "sha256": "0xjnqdn4gkz1n48zsq2ad6z99kqlb1bymjjq79yj5mbjrmk7axpv"
   },
   "stable": {
    "version": [
@@ -118254,20 +118415,20 @@
   "repo": "sequoia-pgp/sqel",
   "unstable": {
    "version": [
-    20240721,
-    933
+    20250522,
+    1012
    ],
-   "commit": "096c641fe2ac1efeb8ba09d1244ef95bf25ae1bb",
-   "sha256": "19qgyd45kpgd79ilc9r6pjndn70qymrwz8zk4niv6gqd5hfxv7fa"
+   "commit": "2871a8d0680ceb1d8de28a52bd8b2241d0691c02",
+   "sha256": "0s7xx83w6w9nvja999fnl6gw132d01l3qvms87i5fcfrvd9czsbl"
   },
   "stable": {
    "version": [
     0,
-    2,
+    3,
     0
    ],
-   "commit": "096c641fe2ac1efeb8ba09d1244ef95bf25ae1bb",
-   "sha256": "19qgyd45kpgd79ilc9r6pjndn70qymrwz8zk4niv6gqd5hfxv7fa"
+   "commit": "2871a8d0680ceb1d8de28a52bd8b2241d0691c02",
+   "sha256": "0s7xx83w6w9nvja999fnl6gw132d01l3qvms87i5fcfrvd9czsbl"
   }
  },
  {
@@ -118499,11 +118660,11 @@
   "repo": "srcery-colors/srcery-emacs",
   "unstable": {
    "version": [
-    20240220,
-    805
+    20250523,
+    1304
    ],
-   "commit": "60028633c5722e6b8ea12844618be0e9b31be55a",
-   "sha256": "1ly311wfwafhbx1f3ml5hhy94iwqp3spz4filwyyp8hvsv8gb21j"
+   "commit": "55771c3190f2ed2fdcde3d6e6e94d4366830657c",
+   "sha256": "1pml61zxq0pzd60ppssxcr5mn44ckfg5c8x2wrf63fcbyfqy61xm"
   }
  },
  {
@@ -119771,21 +119932,21 @@
   "repo": "kiyoka/Sumibi",
   "unstable": {
    "version": [
-    20250516,
-    1007
+    20250530,
+    1422
    ],
    "deps": [
     "deferred",
     "popup",
     "unicode-escape"
    ],
-   "commit": "0db077ee319340b2ba9f9fdedb503047d84c3a6e",
-   "sha256": "1aimhfhhn9x0hy2rcfj6vaq0icbqv7smfr5bd7wrgzkdb07n821i"
+   "commit": "006e7e21d81ad3a4c4d3ff251e68bbc8fdc30eaa",
+   "sha256": "1jnmy5w19a1jdhc8dm9d2vv33dkvxzrhxpcsnpmqbr9xzfslqg5j"
   },
   "stable": {
    "version": [
     2,
-    3,
+    4,
     0
    ],
    "deps": [
@@ -119793,8 +119954,8 @@
     "popup",
     "unicode-escape"
    ],
-   "commit": "0db077ee319340b2ba9f9fdedb503047d84c3a6e",
-   "sha256": "1aimhfhhn9x0hy2rcfj6vaq0icbqv7smfr5bd7wrgzkdb07n821i"
+   "commit": "006e7e21d81ad3a4c4d3ff251e68bbc8fdc30eaa",
+   "sha256": "1jnmy5w19a1jdhc8dm9d2vv33dkvxzrhxpcsnpmqbr9xzfslqg5j"
   }
  },
  {
@@ -120302,14 +120463,14 @@
   "repo": "swift-emacs/swift-mode",
   "unstable": {
    "version": [
-    20250412,
-    624
+    20250524,
+    530
    ],
    "deps": [
     "seq"
    ],
-   "commit": "e30b9d46e031fd25e794f00f23b6427f44f7d221",
-   "sha256": "0m4w29fhpzraixqlz36z9b0nl5g5mrvq1iasv56gcjsi0g2m1irp"
+   "commit": "839e46d1621a60ed79e3cfe01266dc27721654bd",
+   "sha256": "18khhvs9r1wafh25y4l0i8frqw2nyg05xmzsgh4b00vvs77b3c86"
   },
   "stable": {
    "version": [
@@ -120841,20 +121002,20 @@
   "repo": "KeyWeeUsr/emacs-syncthing",
   "unstable": {
    "version": [
-    20241210,
-    2345
+    20250528,
+    2346
    ],
-   "commit": "5dbb9516f346c390bd9488da52cb4c4b6dda470d",
-   "sha256": "1q755rcmlmpz9zb1i3ic3a3svyqwavncnfzmx0bsg6229qg06d0l"
+   "commit": "c650aa6ce2c6f594deb7e89645f1de6295de953c",
+   "sha256": "1zbdv6gaklxi86f3ni5bhl8pnsx1jyi9zmb7rxkgjw46wdyi3c2d"
   },
   "stable": {
    "version": [
     3,
     0,
-    1
+    2
    ],
-   "commit": "5dbb9516f346c390bd9488da52cb4c4b6dda470d",
-   "sha256": "1q755rcmlmpz9zb1i3ic3a3svyqwavncnfzmx0bsg6229qg06d0l"
+   "commit": "c650aa6ce2c6f594deb7e89645f1de6295de953c",
+   "sha256": "1zbdv6gaklxi86f3ni5bhl8pnsx1jyi9zmb7rxkgjw46wdyi3c2d"
   }
  },
  {
@@ -120932,14 +121093,14 @@
   "repo": "emacs-berlin/syntactic-close",
   "unstable": {
    "version": [
-    20240328,
-    1753
+    20250530,
+    1921
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "271c3aeaa9523c8fec41d9127513c09262bad990",
-   "sha256": "0b47xsdh4wcdrcp6yrif5bqwhsp6bsgmjnp7wdghzqsimmqck5jr"
+   "commit": "2c7d5e1841937e13fd1a2a2cb41ef5b636f497e3",
+   "sha256": "0azr9xgqzl7v6gxwn27fslsfqbcvkjn3yxwdf1iqvwvv7pm7fdjn"
   }
  },
  {
@@ -122661,15 +122822,15 @@
   "repo": "hcl-emacs/terraform-mode",
   "unstable": {
    "version": [
-    20241217,
-    1628
+    20250528,
+    1335
    ],
    "deps": [
     "dash",
     "hcl-mode"
    ],
-   "commit": "5bdd734a87f67f6574664f63eb4d02a0bc74c0d0",
-   "sha256": "08zvcy8kqaz5zjrmaiqn9h9msx7p937mq58374cp29hrcns0jxb5"
+   "commit": "80383ff42bd0047cde6e3a1dfb87bdb9e0340da3",
+   "sha256": "15xgjyl864crx3vpalds68x0vn1qzibkqdcjlbp87xiq88dx2q1x"
   },
   "stable": {
    "version": [
@@ -123046,11 +123207,11 @@
   "repo": "GongYiLiao/theme-anchor",
   "unstable": {
    "version": [
-    20230924,
-    2041
+    20250530,
+    1449
    ],
-   "commit": "dd69fe04d901e771cafde3992042a212e4a62620",
-   "sha256": "0dbywc25v7gjh34mrx7kg6hvjk2gd86rf59vx185sb2q0ywfzwnk"
+   "commit": "dbe2263e797aa4d1d7c698afc7515c514390fef7",
+   "sha256": "12q2b4gdn9kzdjgvs6dwpfldbrvb69pbqlm0i71j8v4sv6r1ik6n"
   }
  },
  {
@@ -123255,21 +123416,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20250512,
-    1242
+    20250526,
+    125
    ],
-   "commit": "fb526469d6a6cd85fed2fea4a274479eeee1062a",
-   "sha256": "0n79yh3yh837d5lnj3f98ldg1rzvncqi07z3y7m15kl7361dz86k"
+   "commit": "f5ed8492bafa87cbf2c5d444bda1dd0dcf11af1e",
+   "sha256": "06f91bf1nfmzjdhkpsn2z3kvarlxfg1kgwmgjpfs9hx6r0qz79an"
   },
   "stable": {
    "version": [
     2025,
     5,
-    12,
+    26,
     0
    ],
-   "commit": "fb526469d6a6cd85fed2fea4a274479eeee1062a",
-   "sha256": "0n79yh3yh837d5lnj3f98ldg1rzvncqi07z3y7m15kl7361dz86k"
+   "commit": "f5ed8492bafa87cbf2c5d444bda1dd0dcf11af1e",
+   "sha256": "06f91bf1nfmzjdhkpsn2z3kvarlxfg1kgwmgjpfs9hx6r0qz79an"
   }
  },
  {
@@ -124199,11 +124360,11 @@
   "repo": "gongo/emacs-toml",
   "unstable": {
    "version": [
-    20230411,
-    1449
+    20250529,
+    1353
    ],
-   "commit": "ee4a12bfc8c890c5e8b4bfa35837ce672a882967",
-   "sha256": "0dql85xzzgyqjfqzmmdsmc1dly8z952rz81pnj8r7gjkah1slbvd"
+   "commit": "cf0e6c1675b67858588c43a68cc49fc45696771e",
+   "sha256": "1qay3y10bclfmqngq0if88kkkvp8p8khi7s9iy5s2ld3yq123r2f"
   },
   "stable": {
    "version": [
@@ -124314,6 +124475,21 @@
    "sha256": "05pg1qddsl0m4r73smrxpcvyiwa18d9jl6i8nfanlydwmmjqblb9"
   }
  },
+ {
+  "ename": "too-wide-minibuffer-mode",
+  "commit": "71c7941d356ce6e8a35a3fb719532884808ef6d8",
+  "sha256": "1ql7zw44b5jmj7n9r2vnw71hpjb0sqmd3bxwphz5qimk3jq183x0",
+  "fetcher": "github",
+  "repo": "hron/too-wide-minibuffer-mode",
+  "unstable": {
+   "version": [
+    20250525,
+    1932
+   ],
+   "commit": "cde6da647ecd980644c02bf676923cd952cfeaf3",
+   "sha256": "0fkj8mjq5m6b6gi0n4sychhr7n9016cgvzg0mmgipmrnq6d4jgj3"
+  }
+ },
  {
   "ename": "topspace",
   "commit": "c980427ea621340ed8a50c4fff310aa6bca23bfd",
@@ -124840,15 +125016,15 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20250516,
-    1031
+    20250530,
+    2040
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "41b6e06cf56c029465fae72dc4c6e16cfd304e47",
-   "sha256": "0kcpmldszriwlkrlspphnd06bhgmwj205pyzap624wa32g7hkn31"
+   "commit": "b710423225373bad8c2517d741d911a1b4468514",
+   "sha256": "075vl86jgg80c9vw8bw68m3j68hgm66h42sy4h690dvqjfbykkdv"
   },
   "stable": {
    "version": [
@@ -124984,14 +125160,14 @@
   "repo": "holomorph/transmission",
   "unstable": {
    "version": [
-    20221130,
-    212
+    20250524,
+    340
    ],
    "deps": [
     "let-alist"
    ],
-   "commit": "243d5dc15917df2611fd0c9f288faea17a00a396",
-   "sha256": "1dp1ypz0vwcggp09rwr1d7dh34d05vlxz0mvry9p44g58dc99cz0"
+   "commit": "ae36637fe63e530c7b8baa59bf566a99e40fbfe4",
+   "sha256": "0ilg549gsza7adfwmivw52z5533zirrv17h41xk3ij6igwg1fk8c"
   },
   "stable": {
    "version": [
@@ -125316,26 +125492,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20250511,
-    737
+    20250518,
+    1107
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "becd29c756a3272bc91d09de642df99a0fca6cee",
-   "sha256": "1zfzqmrims95zb8idw138m6zra6bqqc8mj8rxs2k25phbw20biy8"
+   "commit": "3aa35be257d8716d3614166fabdef12ef04e816e",
+   "sha256": "09jlpg96glzz554wngvr7f8vb6zzp1km1ii43zlab5fv7f5kc0sj"
   },
   "stable": {
    "version": [
     0,
     12,
-    277
+    280
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "becd29c756a3272bc91d09de642df99a0fca6cee",
-   "sha256": "1zfzqmrims95zb8idw138m6zra6bqqc8mj8rxs2k25phbw20biy8"
+   "commit": "78bf29e1959772b1f989e23cbd5de06c7e84149b",
+   "sha256": "1nwmw1ifphkliadaa3kjmpav2av434r497klhlriys7qbivd9r8m"
   }
  },
  {
@@ -125412,8 +125588,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20250423,
-    2024
+    20250529,
+    1243
    ],
    "deps": [
     "ace-window",
@@ -125425,8 +125601,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "820b09db106a48db76d95e3a266d1e67ae1b6bdb",
-   "sha256": "1gmp3dvji3ank0qh0fhygla2iy9pc2pg07d342wzs1mysgcdj2l8"
+   "commit": "2fbaa00e0eec392def549436552410ee6210f66d",
+   "sha256": "0x4ig7bsj3swlv495srnj9h2n99cxrsjf823fzx6lblzi7kdsl00"
   },
   "stable": {
    "version": [
@@ -127470,14 +127646,14 @@
   "repo": "tbanel/uniline",
   "unstable": {
    "version": [
-    20250515,
-    652
+    20250526,
+    811
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "1d95cda103cdb3eaba18c39598472b88d1792663",
-   "sha256": "1ab28yhqwp0w635swxl9n6n6bmknkzw49q8nddasyyaydmjslwgv"
+   "commit": "59c241853ef54c67634ab2cfb7e1ca94eaff65f8",
+   "sha256": "1r75xd460j6vcj4sxfl3l1dh97cdmwkr0shdkl7i8582x9066y45"
   }
  },
  {
@@ -129219,25 +129395,25 @@
   "repo": "minad/vertico",
   "unstable": {
    "version": [
-    20250516,
-    1842
+    20250527,
+    1813
    ],
    "deps": [
     "compat"
    ],
-   "commit": "54829f61034c9408cf620dac1e6af304f38d79ed",
-   "sha256": "1qh2hcddkv3cbc0wbynyk8jny43mkr2gwl7vl8dch3276w43iqri"
+   "commit": "f104ac4e2ae890555f6a77b1e741fc9b75914f43",
+   "sha256": "0lnqm2mdqimzlf2fa2q74mr9236spkxfayfpfasyxqh3bm3p68xl"
   },
   "stable": {
    "version": [
     2,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "3e1e55319fb377a59954ebce4acf772dbb5c9b10",
-   "sha256": "1cyqk67lxc7c8mzzbj9mxb10afq3ahbgpsyjdzz0hjf03qi8pbzd"
+   "commit": "bb6abf63cc439601cd65682cfd549e4b6d63d409",
+   "sha256": "15zf0kj12an9dmdi55ghpkxj053bqzm50fwlhpga4sjzx7qmv5q8"
   }
  },
  {
@@ -129362,39 +129538,6 @@
    "sha256": "0vgmhsgrh8x8br5grnh1jnf01r2q148xxyf028jgaq09wwjkdvkc"
   }
  },
- {
-  "ename": "vhdl-tools",
-  "commit": "b1a3336bff4d677b3bc7fbb8ef230ffc7b78e268",
-  "sha256": "0xdq9sicwpv3qzy833fqhvi4yllqmqgd4p9lbgq7dn1g8qz2gakn",
-  "fetcher": "gitlab",
-  "repo": "emacs-elisp/vhdl-tools",
-  "unstable": {
-   "version": [
-    20200330,
-    1819
-   ],
-   "deps": [
-    "ggtags",
-    "helm-rg",
-    "outshine"
-   ],
-   "commit": "9cb2354874608d971be407ad9299ed918a6c061a",
-   "sha256": "0gak3gvqw1pvall2rx82npil283z83aq79w5pw2a5rhi8a3imha4"
-  },
-  "stable": {
-   "version": [
-    6,
-    2
-   ],
-   "deps": [
-    "ggtags",
-    "helm-rg",
-    "outshine"
-   ],
-   "commit": "5202db4c6a511a90a950a723293d11d55ec05264",
-   "sha256": "1ygx8g9cxyyhhpcqan1ca4g741s3dd141bcmp6jjqbjfn2gqraz6"
-  }
- },
  {
   "ename": "vhdl-ts-mode",
   "commit": "f2be5e90dd3c2835b4305a6742abf1de6b06fb55",
@@ -129517,11 +129660,11 @@
   "repo": "jamescherti/vim-tab-bar.el",
   "unstable": {
    "version": [
-    20250121,
-    2019
+    20250522,
+    1315
    ],
-   "commit": "d2dbbd857ff65133a3f4a2c5bc38d6b2202d002f",
-   "sha256": "08cj5z85f5kbjphca16p46mj5468kzgprmmpv7bip07h0ws6vwlz"
+   "commit": "44b216ad4e48ef60e7b0e581f66e85082956ffed",
+   "sha256": "1air63q4wn4y54l9qjw46wvgpyzy4irnn6qw78xvmw6vfnfri5mz"
   },
   "stable": {
    "version": [
@@ -129821,11 +129964,11 @@
   "repo": "szermatt/visual-replace",
   "unstable": {
    "version": [
-    20250324,
-    1842
+    20250528,
+    1608
    ],
-   "commit": "2897c4b323cf38b58a23a78ecb5b081192dea3b7",
-   "sha256": "0xvdn4y5w5d49cmjkmd2s1jjc8kjm683i96x310k45hp7hvq11px"
+   "commit": "687a59a1e3438d20e413f50d5c773c06bf705e1f",
+   "sha256": "17wr6zyv2n4xmd0p7mgvrh0ma6kdkfvzyxns44hjfdk8x8rm1nzr"
   },
   "stable": {
    "version": [
@@ -130686,16 +130829,16 @@
   "repo": "emacsmirror/wanderlust",
   "unstable": {
    "version": [
-    20250422,
-    1943
+    20250519,
+    1830
    ],
    "deps": [
     "apel",
     "flim",
     "semi"
    ],
-   "commit": "7113fd9a8bf0aa1e9e489e8110e3b0313645e522",
-   "sha256": "0kh06cf5f6ld8nd869dsv9b58sajb179kwjg30n8vspqymnx51l5"
+   "commit": "4b11121dec2dd2928cfa4cddcd776c0b2ec4c7af",
+   "sha256": "1hxg5rsg1yq2jkvjnxy00hp5hj2a16ps6hd00s6kqyklsl0iimlv"
   }
  },
  {
@@ -132439,14 +132582,14 @@
   "repo": "magit/with-editor",
   "unstable": {
    "version": [
-    20250509,
-    1455
+    20250521,
+    1531
    ],
    "deps": [
     "compat"
    ],
-   "commit": "cc86ac08bdea5bbe2503ac1df3506b5e81330e16",
-   "sha256": "04sn4xk643q42xr8x6i5d36vh25rrvalsw6gdm1wq2cd4xwd4h7b"
+   "commit": "e39137ed0add2fb2cb7e4db1d9fab10ee1ebd682",
+   "sha256": "0dxmvifsxdbrsbwaag9r5brydx6dj0g2mncaw8b1czi533v2y2qf"
   },
   "stable": {
    "version": [
@@ -134072,11 +134215,11 @@
   "repo": "emacsorphanage/yafolding",
   "unstable": {
    "version": [
-    20200119,
-    1353
+    20250523,
+    1216
    ],
-   "commit": "4c1888ae45f9241516519ae0ae3a899f2efa05ba",
-   "sha256": "1bb763lx5cs5z06irjllip8z9c61brjsamfcjajibi24wcajkprx"
+   "commit": "7247f48503b116eb10a61de55afc0866716b2f87",
+   "sha256": "12fbpxlmjdykf1yyl8i67dg7q5zlphvvfxajavzw8c8fb3h210fj"
   },
   "stable": {
    "version": [
@@ -134234,14 +134377,14 @@
   "repo": "zkry/yaml-pro",
   "unstable": {
    "version": [
-    20250418,
-    447
+    20250529,
+    914
    ],
    "deps": [
     "yaml"
    ],
-   "commit": "dd3e14adc0f1bc9483ac32fccedceeefeb3533d9",
-   "sha256": "0pj5rnj77ia3g9bx2yhhwg971ma880j30gakdg8fx21396wx2h4v"
+   "commit": "8dce99ba3e5fcb5e2c3de360c4ee658055051f33",
+   "sha256": "0ylvyr5ymdkczcnmkbvs232008v7wh433qyjaq7hkn5h1xj8md7l"
   },
   "stable": {
    "version": [
@@ -134483,14 +134626,14 @@
   "repo": "elken/yasnippet-capf",
   "unstable": {
    "version": [
-    20240716,
-    1054
+    20250520,
+    1105
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "4c2e33d70cd1d95cf1e08d134b058a6dd90a99c9",
-   "sha256": "0zqwrk1sssivjl9mjj9wm8s8c83hn23r3gxv13hg6dzh97rxllk8"
+   "commit": "f53c42a996b86fc95b96bdc2deeb58581f48c666",
+   "sha256": "1hwsra5w150dfswkvw3jryhkg538nm3ig74xzfplzbg0n6v7qs19"
   }
  },
  {
