From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] melpa-packages: updated 2025-04-03 (from overlay)
Date: Thu, 03 Apr 2025 11:13:51 +0000
Message-ID: <395728.patch.368c07319843@nixpkgs.nixlore.dev>
In-Reply-To: <395728@nixpkgs.nixlore.dev>
References: <395728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395728/commits/368c0731984399ad0118159e60abff73d78ccf08
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 3192 +++++++++--------
 1 file changed, 1737 insertions(+), 1455 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 44e8c80f489b..32a85169d3e3 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -2246,6 +2246,40 @@
    "sha256": "03xypgq6vy7819r42g23kgn7p775bc0v9blzhi0zp5c61p4cw8v3"
   }
  },
+ {
+  "ename": "aider",
+  "commit": "940c15a73c1fe351cfb296da35c76a66f464a964",
+  "sha256": "0bkq4ag5zsbjs1ac4rvf2bz8pl0myfz4v43inj96lk0067rgi66b",
+  "fetcher": "github",
+  "repo": "tninja/aider.el",
+  "unstable": {
+   "version": [
+    20250402,
+    316
+   ],
+   "deps": [
+    "magit",
+    "markdown-mode",
+    "transient"
+   ],
+   "commit": "cc353a84b8c2f5c440077ce1d5109292115844da",
+   "sha256": "04ymmlw0m3a8za59j5k8yz7gsrx3421rf23j129cb72p81vf00pc"
+  },
+  "stable": {
+   "version": [
+    0,
+    6,
+    0
+   ],
+   "deps": [
+    "magit",
+    "markdown-mode",
+    "transient"
+   ],
+   "commit": "bf02bfeaf4453a984758b9b28c0f7a261bc3aafa",
+   "sha256": "0s0b9z7m9jji1khkagnnpgvzw12dy15ylyrh0bkcrlhyyapqplzy"
+  }
+ },
  {
   "ename": "aidermacs",
   "commit": "145b2843183e9db03ac1dbd90747e82b2a58e89a",
@@ -2254,11 +2288,27 @@
   "repo": "MatthewZMD/aidermacs",
   "unstable": {
    "version": [
-    20250313,
-    353
+    20250401,
+    2057
+   ],
+   "deps": [
+    "compat",
+    "transient"
    ],
-   "commit": "58b3fc29f5046c195951a6315651fa0fc14511ae",
-   "sha256": "1w0c4sxi1q7lfdpsy7dk20xwchx4aypgxl4ygq58s459qhclaiyz"
+   "commit": "38aa5bfa5c5a66664abb5bb9cd7f191d1ac3d915",
+   "sha256": "15l28149akn1xxcqbqzymyw2r84sr3dafdxil8x7m7cx3260p7ni"
+  },
+  "stable": {
+   "version": [
+    1,
+    2
+   ],
+   "deps": [
+    "compat",
+    "transient"
+   ],
+   "commit": "38aa5bfa5c5a66664abb5bb9cd7f191d1ac3d915",
+   "sha256": "15l28149akn1xxcqbqzymyw2r84sr3dafdxil8x7m7cx3260p7ni"
   }
  },
  {
@@ -3322,11 +3372,11 @@
   "repo": "lujun9972/anki-connect.el",
   "unstable": {
    "version": [
-    20191123,
-    1858
+    20250327,
+    621
    ],
-   "commit": "1324f0c248aa2c6e73d6cf93fad6119d699f7dae",
-   "sha256": "055nzb0dki4fmgmfhq83x7gciyp74r36a233hnl9lyd8wmb2hvqf"
+   "commit": "9cf0c546358690f66c4e4498c8f81011dd56b95e",
+   "sha256": "072fp2ikicydl51rprwlfdkxdr75nsq1nlwjzvqm4q1vgigprhk3"
   }
  },
  {
@@ -3452,11 +3502,11 @@
   "repo": "bastibe/annotate.el",
   "unstable": {
    "version": [
-    20250306,
-    1337
+    20250320,
+    1304
    ],
-   "commit": "f29c91db0b0d4e4be0013bfa7222797b2114d2a9",
-   "sha256": "154v0bljcg2s188sbnnxm56pv3pjzgg51akxjca62s0swqzqh96b"
+   "commit": "7b1c5aa531d30d60c5c1b5317e374b3eeaf123c3",
+   "sha256": "1qkp7qyr780xzi03572kidcsi0bj17jwgk1w9alayddpi98vbn27"
   },
   "stable": {
    "version": [
@@ -3491,11 +3541,11 @@
   "repo": "agda/agda",
   "unstable": {
    "version": [
-    20200914,
-    644
+    20250328,
+    1043
    ],
-   "commit": "aa5e3a127bf17a8c80d947f3c286758a36dadc36",
-   "sha256": "0nwriahnkyg1p0xn50c4h2bxg9idm6d9n8mfl7ddzm98j8gv1vwi"
+   "commit": "ad8ea74ccefd3507006a7ea9a7d9ff5b7a973603",
+   "sha256": "0qiqw69h9vpvwisqngkfdpfqibi5w5ddhxhwvbrv0ah2n29saswr"
   },
   "stable": {
    "version": [
@@ -3623,26 +3673,26 @@
  },
  {
   "ename": "ansible-vault",
-  "commit": "6417ac9acf7f4835d3a36c16cbe12113e46b3d79",
-  "sha256": "0ihnknkn30rm29k7zpr3558g1njwjm9wmw7q83dvamxsna69nwc1",
+  "commit": "7a805888f316a6e7d9b3a2a9dbe1e69f420930af",
+  "sha256": "1rc362a02nhywkccfg5v2sl2p7n9kbw6s96ba76si4ahqfl0b9g5",
   "fetcher": "github",
-  "repo": "zellio/ansible-vault-mode",
+  "repo": "freehck/ansible-vault-mode",
   "unstable": {
    "version": [
-    20211119,
-    1459
+    20250331,
+    2155
    ],
-   "commit": "9b3d82ee49d484a494f2d88927b37fcd6245d51e",
-   "sha256": "1382ks8nakanv864flk070haibk7841ygb3nm262i7414zqsyfrk"
+   "commit": "f0fab5d8d56e4c16f9fa85f22635cb0cec3637e1",
+   "sha256": "15imwyq8zm0s3ccycdrmwfqcb124lz7xrymjmvz67ynsvzh1lcmp"
   },
   "stable": {
    "version": [
     0,
     5,
-    2
+    4
    ],
-   "commit": "9b3d82ee49d484a494f2d88927b37fcd6245d51e",
-   "sha256": "1382ks8nakanv864flk070haibk7841ygb3nm262i7414zqsyfrk"
+   "commit": "206801defa0058da0ab6ed4d58daff0e3ededcb7",
+   "sha256": "0xi263bz2jf9fpbmn2n2vplrhxw49xrg8msg1fnxbr8bcl4612z8"
   }
  },
  {
@@ -3871,11 +3921,11 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20250308,
-    1920
+    20250331,
+    2246
    ],
-   "commit": "2c8e8229cbe26c7fd264c2ffe3fbeb9435dad3ae",
-   "sha256": "1g69iiigcscfsa858apk3r7zc6wvjmrqli5n6v6j6fg293gg2696"
+   "commit": "2b491144fe157867ce1cc4538a9562edff57c891",
+   "sha256": "0r48qdi7lmxgvd6zr9s73f58fqcf91gxkg57v6dsrqh1868ngx00"
   },
   "stable": {
    "version": [
@@ -4263,11 +4313,11 @@
   "repo": "sachac/artbollocks-mode",
   "unstable": {
    "version": [
-    20170524,
-    422
+    20250327,
+    1744
    ],
-   "commit": "4a907e470bf345b88c3802c1241ce2b8cf4123ee",
-   "sha256": "1l1dwhdfd5bwx92k84h5v47pv9my4p4wj0wq8hrwvwzwlv8dzn2w"
+   "commit": "1ef30f2cabaa2054e77d66eb7999381dde26eb18",
+   "sha256": "07b116cn3gv35pffxcfwn1nadxdh356j8w4n6pc42rvgxycjrxs4"
   },
   "stable": {
    "version": [
@@ -4553,11 +4603,11 @@
   "repo": "jwiegley/emacs-async",
   "unstable": {
    "version": [
-    20241126,
-    810
+    20250325,
+    509
    ],
-   "commit": "b99658e831bc7e7d20ed4bb0a85bdb5c7dd74142",
-   "sha256": "19vszyfvbp3gh73yxq0wzqigfihgk8jzpp27ihirpy3v6kc3bkr7"
+   "commit": "bb3f31966ed65a76abe6fa4f80a960a2917f554e",
+   "sha256": "0qlfhilaa97kmcycms1ch5gqcn6i56xrkmm69x6175d2lq36lpq1"
   },
   "stable": {
    "version": [
@@ -6416,21 +6466,6 @@
    "sha256": "1469w6rlnkf1wh5a4ar14snamrx61w6mvq6fwpkfmhpgc0fnwdg7"
   }
  },
- {
-  "ename": "axiom-environment",
-  "commit": "570bde6b4b89eb74eaf47dda64004cd575f9d953",
-  "sha256": "11ldwj88hi7chbbxfkhdfx58w1xybk4ch6xmh99fa2vl8ybk16p1",
-  "fetcher": "git",
-  "url": "https://bitbucket.org/pdo/axiom-environment",
-  "unstable": {
-   "version": [
-    20220612,
-    1535
-   ],
-   "commit": "01d88daa0c864af9918db5a147fbb5e435dec199",
-   "sha256": "03cxb6zdqmzgjp8r6hcirf8xl772j7xqk2nw17gjkn4xqbwfyn62"
-  }
- },
  {
   "ename": "ayu-theme",
   "commit": "22bdc35d5c432c5d58d751c0fc3f2e5d0fafe583",
@@ -6810,11 +6845,11 @@
   "repo": "tinted-theming/base16-emacs",
   "unstable": {
    "version": [
-    20250223,
-    119
+    20250330,
+    125
    ],
-   "commit": "9f7188e0b26424d3259cd27bd65e4204303f86ce",
-   "sha256": "0srnw6dv9sw1s7q62ng8dfqyn5s4ml1mcy25pzh761m3kizv6mvn"
+   "commit": "73bfd1adebd712f93bab06b5bee471822d8bb2f5",
+   "sha256": "0lfqkbvbd0j1l25q38w55g7qqdrvf970fmzfihspd8aaykf6fycm"
   },
   "stable": {
    "version": [
@@ -8048,15 +8083,15 @@
   "repo": "waymondo/use-package-chords",
   "unstable": {
    "version": [
-    20241115,
-    2228
+    20250330,
+    1852
    ],
    "deps": [
     "bind-key",
     "key-chord"
    ],
-   "commit": "a2b16a1e64b19ae9428a6cd8f3e09b8159707a29",
-   "sha256": "0krskz087vy4iws01w5wxsn7b0pkncsn6s1vj9ywagn5i1z6a34x"
+   "commit": "0793b50e2bf1ec8bfc532b10baeef716c5aa947a",
+   "sha256": "0dkiic5yrdmjkyrahm10ggx0scp4ixqbb184i55f6fpf8yvy6nd8"
   },
   "stable": {
    "version": [
@@ -8714,11 +8749,11 @@
   "repo": "joodland/bm",
   "unstable": {
    "version": [
-    20231008,
-    2005
+    20250318,
+    2308
    ],
-   "commit": "1351e2e15a7666e614c94b41414c8f024dc10a50",
-   "sha256": "0dv3b0bv4rxvmac388j0qfkdvw7mbd72nfnb9skzkz39is39jp9j"
+   "commit": "e69e01ec3afdcd8cf2a8d1553b6172a149a34455",
+   "sha256": "1xzlnp6vfd3kw982qm0gaksnb575xv0xl4fkhp8ma9lv0v32vdf4"
   },
   "stable": {
    "version": [
@@ -9044,28 +9079,28 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20250301,
-    2325
+    20250401,
+    1806
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "581e11718985bc80df66d34beff6b2d08a9abff8",
-   "sha256": "0vh2mc73jb8brvnq5yanhl0nmn1h8qnl8p0ynhr4bicp1b7gi117"
+   "commit": "dad9508836fc04edec8634e17998708bf48febc6",
+   "sha256": "162jx8y2gac4day1h2cm28gmm7hrxzs73f4ma4izl8pgq3v87rsj"
   },
   "stable": {
    "version": [
     4,
     1,
-    3
+    4
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "581e11718985bc80df66d34beff6b2d08a9abff8",
-   "sha256": "0vh2mc73jb8brvnq5yanhl0nmn1h8qnl8p0ynhr4bicp1b7gi117"
+   "commit": "dad9508836fc04edec8634e17998708bf48febc6",
+   "sha256": "162jx8y2gac4day1h2cm28gmm7hrxzs73f4ma4izl8pgq3v87rsj"
   }
  },
  {
@@ -9256,11 +9291,11 @@
   "repo": "ideasman42/emacs-bray",
   "unstable": {
    "version": [
-    20250225,
-    2239
+    20250322,
+    358
    ],
-   "commit": "99488037cf61cfa6e6694d6a0d9725d23c15add5",
-   "sha256": "1d23c9vy51jcp5gbssjsr4zwfcwvlz26mb4z8qrczbjaxjhq1m0f"
+   "commit": "4e335ef8287881a06841bf1d0bf9b0c59dd2469f",
+   "sha256": "0462mj2c0q2fxfmkcp9wx7d2mpabxphz33k77giwp5sk9xz9psxn"
   }
  },
  {
@@ -9805,11 +9840,11 @@
   "repo": "jamescherti/buffer-terminator.el",
   "unstable": {
    "version": [
-    20250226,
-    1609
+    20250323,
+    1828
    ],
-   "commit": "c426fe97b0d994e8a028dc9070880d8dfcd94ac7",
-   "sha256": "1bz4kxkxgc5095ask59sm5648i05d8p3cdr84yfzvd4qyxhxzj6h"
+   "commit": "60a6dc3b46eea675eb5822b423f02676b2af032a",
+   "sha256": "1sidd0i2nf7ssvda0w7xjr7dy0kbwns7j79qm58cfh1rkjlpyn55"
   },
   "stable": {
    "version": [
@@ -9922,8 +9957,8 @@
   "repo": "alphapapa/bufler.el",
   "unstable": {
    "version": [
-    20240312,
-    552
+    20250327,
+    2246
    ],
    "deps": [
     "burly",
@@ -9933,8 +9968,8 @@
     "map",
     "pretty-hydra"
    ],
-   "commit": "ef3b28bbdcb1e813a1d5b06a91d09774998967c5",
-   "sha256": "0dl1ji045g8nd8739q28csvjrxwmaq9l7vxlsw1nk1hc7apbv1bx"
+   "commit": "b96822d2132fda6bd1dd86f017d7e76e3b990c82",
+   "sha256": "1dbmv6i3yn4kw0bc404nrb3lm72z89cfvdxf18j1sgsj56ykiis0"
   },
   "stable": {
    "version": [
@@ -10846,8 +10881,8 @@
   "repo": "chenyanming/calibredb.el",
   "unstable": {
    "version": [
-    20250224,
-    323
+    20250330,
+    331
    ],
    "deps": [
     "dash",
@@ -10857,8 +10892,8 @@
     "s",
     "transient"
    ],
-   "commit": "77b9c491511c7f6f3a37d688097a035b7dc6d794",
-   "sha256": "0pvczjgnpnqznb8jnmzw0vpmcmk3s1kpxp3vi99klmmrm8ns06zm"
+   "commit": "64c211a461177e675b01be2eeb28526e50a8df6f",
+   "sha256": "0d5gsnpwqijig04lx7k3433p4gsbl0aqxp0bzbsrxqc5wvd7rc3p"
   },
   "stable": {
    "version": [
@@ -10921,20 +10956,20 @@
   "repo": "kickingvegas/calle24",
   "unstable": {
    "version": [
-    20250311,
-    1548
+    20250315,
+    1812
    ],
-   "commit": "aa0e41ea586b0b8a836b267d4e2bfb62e66e8561",
-   "sha256": "0fc46ia1gri7q9y90c09vqspm5dfqab6alf7b0aam1fjrggawjsj"
+   "commit": "2b5bb21c791083c4f509fd57274c601e5dfd6614",
+   "sha256": "1iy4jsh54kx0jjdbs9srfc18dnixliq6xsracyv3p447gjwzxqrn"
   },
   "stable": {
    "version": [
     1,
     0,
-    6
+    8
    ],
-   "commit": "aa0e41ea586b0b8a836b267d4e2bfb62e66e8561",
-   "sha256": "0fc46ia1gri7q9y90c09vqspm5dfqab6alf7b0aam1fjrggawjsj"
+   "commit": "2b5bb21c791083c4f509fd57274c601e5dfd6614",
+   "sha256": "1iy4jsh54kx0jjdbs9srfc18dnixliq6xsracyv3p447gjwzxqrn"
   }
  },
  {
@@ -11048,14 +11083,14 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20250311,
-    1650
+    20250315,
+    855
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2e86b6deed2844fc1345ff01bc92c3a849a33778",
-   "sha256": "0wm0y982zrfzzbdizpvr39c55bhp9y7l7w1sp8ps1b4ijbmgd0r9"
+   "commit": "f72ebcaeff4252ca0d7a9ac4636d8db0fdf54c55",
+   "sha256": "01wwn54q6izgkrbp0n0lmi3a0vgj3bp9kpy8ldbkq72kf0fj187v"
   },
   "stable": {
    "version": [
@@ -11376,26 +11411,26 @@
   "repo": "kickingvegas/casual",
   "unstable": {
    "version": [
-    20250312,
-    2328
+    20250314,
+    2245
    ],
    "deps": [
     "transient"
    ],
-   "commit": "ea0d69f5fd0aeb3530a7fcbd2e356123f4fdbc59",
-   "sha256": "14kb874xnl2fxzyqbp1r2pl8m1jp0mbcp5pq82ywx9nk4n69p3mv"
+   "commit": "9c476ea12cdff376f508b1199373257d7e9b8715",
+   "sha256": "1jqk5jzj6ykijaa39rpyg85s1czwa4q2qdfv077vnv57wfknzvfy"
   },
   "stable": {
    "version": [
     2,
     4,
-    0
+    1
    ],
    "deps": [
     "transient"
    ],
-   "commit": "ea0d69f5fd0aeb3530a7fcbd2e356123f4fdbc59",
-   "sha256": "14kb874xnl2fxzyqbp1r2pl8m1jp0mbcp5pq82ywx9nk4n69p3mv"
+   "commit": "9c476ea12cdff376f508b1199373257d7e9b8715",
+   "sha256": "1jqk5jzj6ykijaa39rpyg85s1czwa4q2qdfv077vnv57wfknzvfy"
   }
  },
  {
@@ -12017,16 +12052,16 @@
   "repo": "worr/cfn-mode",
   "unstable": {
    "version": [
-    20250209,
-    904
+    20250330,
+    805
    ],
    "deps": [
     "f",
     "s",
     "yaml-mode"
    ],
-   "commit": "a7d9a4914ed71ca4e79de37f11176b9fb253b846",
-   "sha256": "1yr4b206sckqqwpqz9h70i9hfpqhlirhkyzixah8zzm3z3nrg3yd"
+   "commit": "3e3992f739132676db7f38a1ff5860989a80ca03",
+   "sha256": "011bra8xzf7f5kn0vj7nga8cpkksf70p73wqbzsnzy4m6nwqxn16"
   },
   "stable": {
    "version": [
@@ -12116,11 +12151,11 @@
   "repo": "GrammarSoft/cg3",
   "unstable": {
    "version": [
-    20250311,
-    1539
+    20250315,
+    1016
    ],
-   "commit": "51c6f82d7cc686aec96587abd2eabe1b5c1ed9e1",
-   "sha256": "07jh0nirsij9v311nmff5yzcs2hq9izri7abrrml5k0kk115nnpp"
+   "commit": "9cbd0db112347de6f60e52475d435ca1d97626cd",
+   "sha256": "1lah7587npz5jqaavfwybjhrrif4kibk0vhzc9ibqgjczcm2ljs9"
   },
   "stable": {
    "version": [
@@ -12185,14 +12220,14 @@
   "repo": "magnars/change-inner.el",
   "unstable": {
    "version": [
-    20231203,
-    1021
+    20250320,
+    1600
    ],
    "deps": [
     "expand-region"
    ],
-   "commit": "1394f5c07a95a97e39d616a1d7054d7c9bc49ba3",
-   "sha256": "1pi5yik2x2vfg9d51hzymzmrcv5ngql5skwa0mz2jgyh7k6c6q3v"
+   "commit": "675056ff78aa5dc32286e56dd0008d0683ddfc79",
+   "sha256": "0ljnvr17skq2rp4p3vgfgddm6pjc1cvg8lcqm2gr0qf79my1r5q4"
   }
  },
  {
@@ -12290,26 +12325,26 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20250311,
-    2144
+    20250402,
+    1634
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "fcc18a1534dfdb91e2a11e09b45ae14dc9dd50f3",
-   "sha256": "04af1f7pkk970x2vrv46x4ipgpyy3hh6v82kxc4gndg0gs78i04y"
+   "commit": "0604df6676b13243692421dcc0b14c52a06a7a9a",
+   "sha256": "16r6v6f23wc7ng6q82rib0v9r1qq6zm5craaldn492zwn8hxdjji"
   },
   "stable": {
    "version": [
     2,
     16,
-    1
+    4
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "50745e34082283f2a3a65a3f314629b29c1a883f",
-   "sha256": "1xq4hfr3m5sgi9wrr3nrp6fsnnw8d044gz0y50d4h46cvq8c6f2g"
+   "commit": "b1bf3b331bcedc9487cc3b3656bb49a58812e0ac",
+   "sha256": "1lz1270hm24ghj0xgl0jsqyaqpw4wmrfvp37c11gin7ysf45g85b"
   }
  },
  {
@@ -12320,15 +12355,15 @@
   "repo": "kimim/chatu",
   "unstable": {
    "version": [
-    20250301,
-    319
+    20250403,
+    45
    ],
    "deps": [
     "org",
     "plantuml-mode"
    ],
-   "commit": "b666b53e5a13f722833f856a76b0ce996c1b2bcd",
-   "sha256": "0b50fqfch1c0s5prg7kq2d2xaa6vgrcscd1danc6l1vaa65wq58a"
+   "commit": "d5d06c4efcc54156e6c8be3db488434508ce370f",
+   "sha256": "1540w06ga85a7vdrycqh9minpj78j66c7ia1h3qqkmprcjmzsdji"
   }
  },
  {
@@ -12728,26 +12763,26 @@
   "repo": "breatheoutbreathein/chordpro-mode.el",
   "unstable": {
    "version": [
-    20240819,
-    649
+    20250331,
+    725
    ],
    "deps": [
     "compat"
    ],
-   "commit": "75b5d36f56ede3af921126ea63bf9639c8dfedb5",
-   "sha256": "0b6mv3qlkc4cylhynkbzxb1h2qwfcw9jsd3pw331i8cg30rsggqy"
+   "commit": "8221373d5784efcba50a32eb93a16016ff2f93fe",
+   "sha256": "1mbsw62k35kiaaipi8my1ci33pvipyjgdb4m3cwdvaqb0vkp61dg"
   },
   "stable": {
    "version": [
     2,
-    3,
+    4,
     0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "1cff95d5974d1fb13c4e3e76176270a1342ea176",
-   "sha256": "10vhbjds90pwa2yfna5yfg2h4fvbccrd7fkqw932wc2h4fm84pb5"
+   "commit": "d1517c29b702fc9c7c508aaac715ede20d948691",
+   "sha256": "190xzmkyz9fblsd2idh7888lwrp671sawwvxj97p7h4rpvimbpcn"
   }
  },
  {
@@ -12975,8 +13010,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20250313,
-    1410
+    20250401,
+    1936
    ],
    "deps": [
     "clojure-mode",
@@ -12987,8 +13022,8 @@
     "spinner",
     "transient"
    ],
-   "commit": "e125d3eaef7718b6975f12b94f7b4ffa4bd20b58",
-   "sha256": "0lchm6i4zym3swx8hkznnlbxziqn66x9bdkz2dxclrldmw7pf5ks"
+   "commit": "de548e3084f6f6b5802dd7f939fd9ddf36e62038",
+   "sha256": "06c15xj4ls3axnl2rmpbgdbm83l6nc2mbz73g531cd0n1fs0bn2x"
   },
   "stable": {
    "version": [
@@ -13379,6 +13414,26 @@
    "sha256": "07q94iplkx29lggrs5xfzj42rxfcn2cnbr90jgifk29jshcz30pv"
   }
  },
+ {
+  "ename": "citar-org-node",
+  "commit": "d2aea7e3d7d069b6abd7f6098d43de313768d054",
+  "sha256": "15f3ljygmxbvyi158xfnk76pnw8a57wyczs09jxfdw1gbb6s6niw",
+  "fetcher": "github",
+  "repo": "krisbalintona/citar-org-node",
+  "unstable": {
+   "version": [
+    20250402,
+    2014
+   ],
+   "deps": [
+    "citar",
+    "ht",
+    "org-node"
+   ],
+   "commit": "a5df0165af6c0a8b417664b1c194c7ba93ff3025",
+   "sha256": "1d2yws0xs4kjafa1544dp3vii9ikmqxrrca53455jxldb024xf4z"
+  }
+ },
  {
   "ename": "citar-org-roam",
   "commit": "87aefd56251d20a2a832d27e3170a3e39e39870d",
@@ -14447,11 +14502,11 @@
   "repo": "clojure-emacs/clojure-ts-mode",
   "unstable": {
    "version": [
-    20250310,
-    1233
+    20250326,
+    1922
    ],
-   "commit": "b165c6e8d6040e8701f1e3798c1b33f8549b823f",
-   "sha256": "1xi610rz8n2brp61mwg25rzd12p8hacba8ykl3vx86gkfx4xxf8b"
+   "commit": "4cf4bd11428595b62002f5a587a53deaf21123b2",
+   "sha256": "19vm1j61smkmflk9awimdwb6kzd4j9n3pms9xl649kj7n156lq4x"
   },
   "stable": {
    "version": [
@@ -14708,12 +14763,12 @@
   },
   "stable": {
    "version": [
-    3,
-    31,
-    6
+    4,
+    0,
+    0
    ],
-   "commit": "859ca5c4d7396a011a462878179bc173e1283731",
-   "sha256": "1jkp72my1nql39z06ma2ydi78h4rzxca0kakbvyp5b22dadcm37q"
+   "commit": "f76a123f98111896ad9277f680b59b7d53071d4f",
+   "sha256": "0h0n7n6gmnsmv4prj7s4n7ipv0saxsr3264nlygfjj5dqd0gz9la"
   }
  },
  {
@@ -15358,11 +15413,11 @@
   "repo": "purcell/color-theme-sanityinc-tomorrow",
   "unstable": {
    "version": [
-    20250306,
-    1440
+    20250401,
+    1320
    ],
-   "commit": "5e3ed508e2c0a9a6d9af700212dd7ce96a356da6",
-   "sha256": "1v4h94swwkvryafv35y77w24aa0wgwqlyjx3228smhxkqn3j8v84"
+   "commit": "f3a993da26b3b6f778f5943e095e8b2816a6475c",
+   "sha256": "0r8q6ld2zma1bqq5pv61gpy99a4vx6bwx4v820ijzbymmi62vv3z"
   },
   "stable": {
    "version": [
@@ -15530,14 +15585,14 @@
   "repo": "NicholasBHubbard/comint-histories",
   "unstable": {
    "version": [
-    20250204,
-    222
+    20250319,
+    1602
    ],
    "deps": [
     "f"
    ],
-   "commit": "15a2e3c89814927fce0cc01ab01824b09881c652",
-   "sha256": "0vcpw674gcpn5p0swy9sgwmfn1rsi2cd7nj92y9glc8paky3p3m0"
+   "commit": "100173efba855e66e0a9596135f88820501125b9",
+   "sha256": "1kl7wlppy1d6g62xynp5jlj0cdjv13yq453ib2h7yxmma3xb3n6r"
   }
  },
  {
@@ -15973,25 +16028,6 @@
    "sha256": "0x8qc63zn126hspcblwlihxfzs8kvcjb6cpj28ahsb0117j2i789"
   }
  },
- {
-  "ename": "company-axiom",
-  "commit": "8b4c6b03c5ff78ce327dcf66b175e266bbc53dbf",
-  "sha256": "061n8zn11r5a9m96sqnw8kx252n1m401cmcyqla8n9valjbnvsag",
-  "fetcher": "git",
-  "url": "https://bitbucket.org/pdo/axiom-environment",
-  "unstable": {
-   "version": [
-    20220612,
-    1535
-   ],
-   "deps": [
-    "axiom-environment",
-    "company"
-   ],
-   "commit": "01d88daa0c864af9918db5a147fbb5e435dec199",
-   "sha256": "03cxb6zdqmzgjp8r6hcirf8xl772j7xqk2nw17gjkn4xqbwfyn62"
-  }
- },
  {
   "ename": "company-bibtex",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -16423,6 +16459,25 @@
    "sha256": "12cg8amyk1pg1d2n8fb0mmls14jzwx08hq6s6g7wyd9s7y96hkhb"
   }
  },
+ {
+  "ename": "company-forge",
+  "commit": "8400498d4146c72306f6c658ddaaadf9dbc54798",
+  "sha256": "05jnglgxf197917hhjg3ybllsa9k75w4f3mmmsidcpnfxnfx8bhj",
+  "fetcher": "github",
+  "repo": "pkryger/company-forge.el",
+  "unstable": {
+   "version": [
+    20250402,
+    735
+   ],
+   "deps": [
+    "company",
+    "forge"
+   ],
+   "commit": "535139ed9f0fa92f5e53d9c1b89cb4194e5f2cff",
+   "sha256": "0prpblvckpxrdlvgsnrlvmr1265mvrnn5pp7xk4c00c91m5nmg5q"
+  }
+ },
  {
   "ename": "company-fuzzy",
   "commit": "6c2287c7b4c543e92ccfab120388b2c05174d2db",
@@ -17776,20 +17831,20 @@
   "repo": "jamescherti/compile-angel.el",
   "unstable": {
    "version": [
-    20250313,
-    16
+    20250323,
+    1331
    ],
-   "commit": "ec2d0beb0668d66de29510980f8112230757a0a6",
-   "sha256": "108sh6j845pmpj5s6k04z55ylrp6p0jfb70lfbq62bzp5nm2z3xz"
+   "commit": "3b47285e0d47a792decc1fc42f0faf79e4c7477c",
+   "sha256": "0qy5dj61vfccy5q1yfanykgv3h356ivqsxfc3fcwwmlhjv20pzyp"
   },
   "stable": {
    "version": [
     1,
     0,
-    5
+    6
    ],
-   "commit": "84023838fa67621197ab7ad9a0842887d1e9e323",
-   "sha256": "0fzcr75i8jklwfgqlp3s2mfbizr6ajibhyfjq73pza6w2dw9ggcj"
+   "commit": "f5567d4f4ade48e74d24a2b8f3390f7efa18c801",
+   "sha256": "00i2m042yj883sk4l8zbq62ags3lvpsc21ys92ppbz6ldcbpw4fq"
   }
  },
  {
@@ -18260,25 +18315,25 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20250311,
-    1658
+    20250402,
+    659
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d557305b730f7666d46bc3eb04c87cfcc493a8e5",
-   "sha256": "1d04j6psx05cbnsmc78rqnzg1zpcnqd9m1830d276n1jpfszmh10"
+   "commit": "30a42ac8f3d42f653eda234ee538c1960704f4f2",
+   "sha256": "03kmdpgghbpwss8kkm0w9cprg0cws00ksamv912vryabs8c095zx"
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
-   "commit": "d557305b730f7666d46bc3eb04c87cfcc493a8e5",
-   "sha256": "1d04j6psx05cbnsmc78rqnzg1zpcnqd9m1830d276n1jpfszmh10"
+   "commit": "30a42ac8f3d42f653eda234ee538c1960704f4f2",
+   "sha256": "03kmdpgghbpwss8kkm0w9cprg0cws00ksamv912vryabs8c095zx"
   }
  },
  {
@@ -18562,16 +18617,16 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250310,
-    350
+    20250328,
+    2026
    ],
    "deps": [
     "consult",
     "markdown-mode",
     "ox-gfm"
    ],
-   "commit": "e21b9e44c6d241a9a3afc6c45b3e7c37a543a744",
-   "sha256": "1qxk12ia5p8qhmvxdy6zz5kb2cz2gmcmn3mg8gz3s823zx0fj4j0"
+   "commit": "063b95ff92308d8fcdcd013c53394c1f9f1d7da0",
+   "sha256": "1nssjni5xnd9xvdarpf9p3pcf1s70wv57xvlk0lld78cb5hxamc4"
   },
   "stable": {
    "version": [
@@ -18595,16 +18650,16 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250309,
-    2223
+    20250328,
+    2015
    ],
    "deps": [
     "consult",
     "consult-gh",
     "embark-consult"
    ],
-   "commit": "a1c307ddd9d022a142030e3e868df05ee30656fa",
-   "sha256": "1f7i1h5024d2i5nlcf7q9zzyxdwccakjin89zvb2yp32r8m4m7qq"
+   "commit": "6ed4601dc5ce7d63f6340a6540b2ba7919d14718",
+   "sha256": "1v799kf5hl9bz9gyw136c6ksksznjiqr3xxc0dq6zy11wxci6z4z"
   },
   "stable": {
    "version": [
@@ -18628,16 +18683,16 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250309,
-    2223
+    20250328,
+    2015
    ],
    "deps": [
     "consult",
     "consult-gh",
     "forge"
    ],
-   "commit": "a1c307ddd9d022a142030e3e868df05ee30656fa",
-   "sha256": "1f7i1h5024d2i5nlcf7q9zzyxdwccakjin89zvb2yp32r8m4m7qq"
+   "commit": "6ed4601dc5ce7d63f6340a6540b2ba7919d14718",
+   "sha256": "1v799kf5hl9bz9gyw136c6ksksznjiqr3xxc0dq6zy11wxci6z4z"
   },
   "stable": {
    "version": [
@@ -18661,16 +18716,16 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20250309,
-    2223
+    20250328,
+    2015
    ],
    "deps": [
     "consult",
     "consult-gh",
     "pr-review"
    ],
-   "commit": "a1c307ddd9d022a142030e3e868df05ee30656fa",
-   "sha256": "1f7i1h5024d2i5nlcf7q9zzyxdwccakjin89zvb2yp32r8m4m7qq"
+   "commit": "6ed4601dc5ce7d63f6340a6540b2ba7919d14718",
+   "sha256": "1v799kf5hl9bz9gyw136c6ksksznjiqr3xxc0dq6zy11wxci6z4z"
   },
   "stable": {
    "version": [
@@ -18724,14 +18779,14 @@
   "repo": "ghosty141/consult-git-log-grep",
   "unstable": {
    "version": [
-    20250307,
-    1159
+    20250317,
+    1916
    ],
    "deps": [
     "consult"
    ],
-   "commit": "e85627bb950f6c4ae296a2623d55e8e659e29ba8",
-   "sha256": "0xw4nvv5smy77l7d4gxr7qwm98qqv73mmszcgalm5wki88x1g3br"
+   "commit": "5b1669ebaff9a91000ea185264cfcb850885d21f",
+   "sha256": "12vbgl90m3jp1m5f9amsqa7aa9kxlayf02rzii30mgfi02y7ypl4"
   }
  },
  {
@@ -19233,18 +19288,30 @@
   "repo": "copilot-emacs/copilot.el",
   "unstable": {
    "version": [
-    20250223,
-    139
+    20250402,
+    2229
    ],
    "deps": [
-    "dash",
     "editorconfig",
     "f",
-    "jsonrpc",
-    "s"
+    "jsonrpc"
+   ],
+   "commit": "8f4a04e1c764bea291840387a82d03e55b0a04cf",
+   "sha256": "0m1q9cxd4vbmi8nikvnchbindr0lq3d65l1iv0pzn9nlpizwc6qb"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "editorconfig",
+    "f",
+    "jsonrpc"
    ],
-   "commit": "7d105d708a23d16cdfd5240500be8bb02f95a46e",
-   "sha256": "1gc8rnyl60wlxdhqi1a96mq0wfgpnfziyihpvcy9bmnx14s34ch1"
+   "commit": "5fa27b5194ad84ffb21c51eeb10ef0e9559a1c56",
+   "sha256": "01i0vgrgf27zam7c94wgq23xys3yy86fkvbxx4frr3yc5sz0hfml"
   }
  },
  {
@@ -19255,11 +19322,11 @@
   "repo": "chep/copilot-chat.el",
   "unstable": {
    "version": [
-    20250313,
-    822
+    20250331,
+    737
    ],
    "deps": [
-    "magit",
+    "aio",
     "markdown-mode",
     "org",
     "polymode",
@@ -19267,8 +19334,8 @@
     "shell-maker",
     "transient"
    ],
-   "commit": "0337869a7d19171133198453985009655a846f75",
-   "sha256": "1qmaqqwr38d0br5prc2wrq9qcdwwx09v5312ip7ln1lgzd9a1b18"
+   "commit": "c2b9d40e5909a8d4468ab57ea72a85518106658e",
+   "sha256": "117zhzq458h2h5s3v9ihl1kzav61273gcxy7ln2n1g47w165gfjd"
   },
   "stable": {
    "version": [
@@ -19439,25 +19506,25 @@
   "repo": "minad/corfu",
   "unstable": {
    "version": [
-    20250128,
-    821
+    20250328,
+    1430
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2c476b442ccfda9935e472b26d9cd60d45726560",
-   "sha256": "0yyc64bfqpsjs5iwgwxm171sg85al4mzj4pv3qd4cpmkgmamrrv3"
+   "commit": "061d926d0f0eb2633416deeddc403a1a67b062ae",
+   "sha256": "15vmhbwpjgvc9ly8icrjf74jhbplhigfyfa762s45ipnrq6gyixq"
   },
   "stable": {
    "version": [
-    1,
-    7
+    2,
+    0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2c476b442ccfda9935e472b26d9cd60d45726560",
-   "sha256": "0yyc64bfqpsjs5iwgwxm171sg85al4mzj4pv3qd4cpmkgmamrrv3"
+   "commit": "061d926d0f0eb2633416deeddc403a1a67b062ae",
+   "sha256": "15vmhbwpjgvc9ly8icrjf74jhbplhigfyfa762s45ipnrq6gyixq"
   }
  },
  {
@@ -19616,28 +19683,28 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20250304,
-    939
+    20250329,
+    1401
    ],
    "deps": [
     "ivy",
     "swiper"
    ],
-   "commit": "db61f55bc281c28beb723ef17cfe74f59580d2f4",
-   "sha256": "0ypbjjmr1lyyq5azlbx03rpbkhpc1fl4fbm6m2zbv48bzyr49hn5"
+   "commit": "e33b028ed4b1258a211c87fd5fe801bed25de429",
+   "sha256": "1yv40k0swdywk0zwxs2s95s4y1pa9k2m3s25fx7gv9pnmf7yw8p1"
   },
   "stable": {
    "version": [
     0,
     15,
-    0
+    1
    ],
    "deps": [
     "ivy",
     "swiper"
    ],
-   "commit": "7a0d554aaf4ebbb2c45f2451d77747df4f7e2742",
-   "sha256": "0219m3afsn7s7188hphpq1nh7fqbgjxixaw0js0mmcmzhbzh5x64"
+   "commit": "e33b028ed4b1258a211c87fd5fe801bed25de429",
+   "sha256": "1yv40k0swdywk0zwxs2s95s4y1pa9k2m3s25fx7gv9pnmf7yw8p1"
   }
  },
  {
@@ -21648,11 +21715,11 @@
   "repo": "mrkkrp/cyphejor",
   "unstable": {
    "version": [
-    20230606,
-    1501
+    20250401,
+    1135
    ],
-   "commit": "5444ae370ccdf3991aabe97b12004c987256c9e5",
-   "sha256": "1p0hs98m366mkfvw8s0p1cngwqkmnrmhs9l40mafh20635gigrzi"
+   "commit": "78bc40555e05f85d5fc2f7a110bee98b614d4cb7",
+   "sha256": "0sb0kymca8ccjnwbyvb3891m6mfnsl7x5ikny2ikyhpifgv97yly"
   },
   "stable": {
    "version": [
@@ -21865,14 +21932,14 @@
   "repo": "xenodium/dall-e-shell",
   "unstable": {
    "version": [
-    20241118,
-    1015
+    20250331,
+    1641
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "d7f54f002c9271bc46c7403af898ed12e3abea69",
-   "sha256": "0cf81h9acc1ql5148y00jsl7v80190s2q71wd0q9j70vdghz8xhv"
+   "commit": "efec43ab3338e59f12165110e6c6c957345f6257",
+   "sha256": "1fab097pgqc9by9dhjmsgn3grp905h7pivnz46w9s52pa1pvbrmv"
   },
   "stable": {
    "version": [
@@ -22158,11 +22225,11 @@
   "repo": "sjrmanning/darkokai",
   "unstable": {
    "version": [
-    20200614,
-    1452
+    20250317,
+    1704
    ],
-   "commit": "5820aeddfc8c869ba840cc534eba776936656a66",
-   "sha256": "1bj7l5sh6nzxcw575kjcscjpjqmwlxhvi30qviqg4d6aymzkgr53"
+   "commit": "2b02bf7687433555fc683d59bb4ff7eb3d9e6858",
+   "sha256": "07zs8a9q4z02bwrci3l3g23f9h5a30hwiw64x0i04py9bix5kk12"
   }
  },
  {
@@ -23385,14 +23452,15 @@
   "repo": "swflint/denote-agenda",
   "unstable": {
    "version": [
-    20250302,
-    2012
+    20250402,
+    1838
    ],
    "deps": [
-    "denote"
+    "denote",
+    "seq"
    ],
-   "commit": "ad03c7f4778552f9aa42ed5eadac067f2fe8a6d0",
-   "sha256": "1884gwzzz3k2abr4x7j0p5r258njv7q57mlw1im2h4a4danmzjcg"
+   "commit": "085f4a747498da487e532a23f7c0c452818e63dc",
+   "sha256": "0n8bs0aij6dkp19nmcaz0zip8p9y6ip90m7i8l0z9x553gc6p8vl"
   }
  },
  {
@@ -23455,14 +23523,14 @@
   "repo": "swflint/denote-journal-capture",
   "unstable": {
    "version": [
-    20250302,
-    2013
+    20250315,
+    1919
    ],
    "deps": [
-    "denote"
+    "denote-journal"
    ],
-   "commit": "6c2c81fff472de81b8e7ba9bccf26788f257ffa6",
-   "sha256": "0kxcdgs2rs0r7a3sahkkg6i00ggiky9lmjjmxjy3picpmjlsm1mc"
+   "commit": "64ca22073b01b9a3fca15ff300342ce67932cd3d",
+   "sha256": "0knm1vsrnwykzcps1k608nhhfsmv7j012fdf0k67kar2phz9vzbk"
   }
  },
  {
@@ -23473,14 +23541,32 @@
   "repo": "swflint/denote-project-notes",
   "unstable": {
    "version": [
-    20250304,
-    2322
+    20250328,
+    1347
+   ],
+   "deps": [
+    "denote"
+   ],
+   "commit": "f1f12a9bc288e0a1c1ed451c905f8e2792d97509",
+   "sha256": "1kz15jlwzf0qln5w552w8cvk5jzblqim34qylcmk3nkyrbcs2nc2"
+  }
+ },
+ {
+  "ename": "denote-regexp",
+  "commit": "b72b9557316707fad9d96a26d30552d547879d72",
+  "sha256": "0h0f2m06gk135i1b14z5512da65i9zq5vxdsh97mwj2292l1c4b3",
+  "fetcher": "sourcehut",
+  "repo": "swflint/denote-regexp",
+  "unstable": {
+   "version": [
+    20250324,
+    146
    ],
    "deps": [
     "denote"
    ],
-   "commit": "f7426374454f43b2846675c72224722422677023",
-   "sha256": "15divkv2b9ypndyb1j6a6aqkfhwqca6yjmsyrrjhm04qjky465n0"
+   "commit": "f61b8b895552364d4ce4903beb42d4afb4f4d98c",
+   "sha256": "0ambw2iamkyc2kb8lahzy3jn9bmxfvyxqqzpdr4vrirvsbgz6ls7"
   }
  },
  {
@@ -23724,11 +23810,11 @@
   "repo": "blahgeek/emacs-devdocs-browser",
   "unstable": {
    "version": [
-    20240909,
-    1711
+    20250319,
+    240
    ],
-   "commit": "3de7b1f013cbecebedeeeb16d5fec532ef56c2e2",
-   "sha256": "1sp6r1i2r8ws6l5i2dlb85lszfhwcqh10kx1a1d3gz9r993mb9g3"
+   "commit": "e6ccbaafc795e8be54762b2e930ada2967cec08b",
+   "sha256": "09clfa4ngs86chbfmgzv7s896xvw0wgd0ir56b2zmpra8a9hrln9"
   }
  },
  {
@@ -24008,14 +24094,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20250223,
-    2320
+    20250327,
+    314
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "685e99135001da13caecdff71acea1ee20bed373",
-   "sha256": "0wifczw882r4hl03yvc8m7b9fp06vccffsqji1lfiv4c3szli873"
+   "commit": "7da881a957b8c15ddcc754dd73543c95b128d716",
+   "sha256": "0ban6vi5hmxxh1aammq4n25vjw1cn994b1ac8m5k3sjdsmcz1bbf"
   },
   "stable": {
    "version": [
@@ -24478,20 +24564,20 @@
   "repo": "jamescherti/dir-config.el",
   "unstable": {
    "version": [
-    20250121,
-    2019
+    20250330,
+    2325
    ],
-   "commit": "97f127fd2dfb36c854e9455ccc5dc7b953286409",
-   "sha256": "0nin03z7s61aq1yf7rjd9637f2ys02q6f3640m26p0srska95yzg"
+   "commit": "985e86dd79cd661493f3858d172d7452c6fb440e",
+   "sha256": "0bj0767ri5bivk8005cdyzw6lwq42l8z2z3ad80scw7myc04s6q2"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
-   "commit": "5cbc2655a5ee734a4747a1b580e331e88c720737",
-   "sha256": "13flkflgbbh41zr0x378hpcnvkbyld5qa2asr76087dd238ygxhz"
+   "commit": "985e86dd79cd661493f3858d172d7452c6fb440e",
+   "sha256": "0bj0767ri5bivk8005cdyzw6lwq42l8z2z3ad80scw7myc04s6q2"
   }
  },
  {
@@ -25426,14 +25512,14 @@
   "repo": "Boruch-Baum/emacs-diredc",
   "unstable": {
    "version": [
-    20240828,
-    1536
+    20250318,
+    2252
    ],
    "deps": [
     "key-assist"
    ],
-   "commit": "447cd0a87dc188793e0482ab8289d09ccdea0bee",
-   "sha256": "0p7pi0qd7np6nd3p4i9dq25d6lrhfqkr688lyh4cn9h3m980ky5k"
+   "commit": "44c8acfef3701dd358a876c7af62caf5556d414b",
+   "sha256": "0rha0jsw05nvda5zk608x4p3g1c4nk3w71x1c58jcbqpawn395kj"
   },
   "stable": {
    "version": [
@@ -25647,11 +25733,14 @@
   "repo": "alexluigit/dirvish",
   "unstable": {
    "version": [
-    20250312,
-    1651
+    20250403,
+    459
    ],
-   "commit": "a8e3a4ddcfe07dce284acb6276515bb813a57e14",
-   "sha256": "13y066sj6ax8czlfp6vy2da310q988vij933wvw31frihwd2v200"
+   "deps": [
+    "compat"
+   ],
+   "commit": "7011a0fbff90c09285cf86905a0ca009d43708f9",
+   "sha256": "0m7k5v14fjmrgkfvdc2z8xfs2b7cw85b53ba04gmjgzywp3yirrm"
   },
   "stable": {
    "version": [
@@ -25914,14 +26003,14 @@
   "repo": "aurtzy/disproject",
   "unstable": {
    "version": [
-    20250309,
-    2015
+    20250327,
+    433
    ],
    "deps": [
     "transient"
    ],
-   "commit": "35a5794fd1cbca11d6070e30a2344f97042e7343",
-   "sha256": "06vhsf997jdprh9y2z5lhz73fxl1mq99z6767lmmyavm2hxbxscp"
+   "commit": "a27b70e7beaa74a8fcebfe8fb1ce4b42c065664f",
+   "sha256": "0k9icpygqkqx0lwncll4spyaw048mkvwhnhfkha0pkn3krnpmbf8"
   },
   "stable": {
    "version": [
@@ -26414,8 +26503,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20250109,
-    810
+    20250313,
+    2007
    ],
    "deps": [
     "aio",
@@ -26424,8 +26513,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "46b597a711492e1c19d1260951f39372450278f5",
-   "sha256": "04szzbb59dzab2sz0kcc2i7gllv6ydcskp07fnh0sshsczm35dlf"
+   "commit": "36cc66f2a975d2a1864545d0bd57dd4b6db3e6a5",
+   "sha256": "0cpka14s620qy69njx9cw44h85f4kfmllg6mvykcxb1r6idza8yv"
   },
   "stable": {
    "version": [
@@ -26558,11 +26647,11 @@
   "repo": "spotify/dockerfile-mode",
   "unstable": {
    "version": [
-    20250225,
-    1527
+    20250315,
+    1426
    ],
-   "commit": "7ce17e054eca4d56ca8bc1e4a6a0dbf58efd8d52",
-   "sha256": "1ilnfv57d2rinf0np3i675gfdv8n6iv8vlls92m6d45yahykqacw"
+   "commit": "8135740bfc6ad96ab82d39d9fe68dbce56180f4c",
+   "sha256": "0flbf53cqwldrpbbbschkacf105bzm42bd0c7pdkjr5bdc37wlai"
   },
   "stable": {
    "version": [
@@ -26815,16 +26904,16 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20250313,
-    703
+    20250401,
+    1348
    ],
    "deps": [
     "compat",
     "nerd-icons",
     "shrink-path"
    ],
-   "commit": "ec27cdb3cf1fec1db63c752b3654c9de28e22089",
-   "sha256": "0rl1z12749zzvibp0l80q38mw854zzff4yycgmhci8pr5avjwk63"
+   "commit": "05fec1d4866b1dd5c7c264bc4671dbfd4b96c556",
+   "sha256": "0f8ixbbrxbxa7wkqz2crnv3dyv28a189ybjzhfjmka50gl9k9frz"
   },
   "stable": {
    "version": [
@@ -27095,14 +27184,14 @@
   "url": "https://salsa.debian.org/emacsen-team/dpkg-dev-el.git",
   "unstable": {
    "version": [
-    20250108,
-    2201
+    20250401,
+    2244
    ],
    "deps": [
     "debian-el"
    ],
-   "commit": "f2708f117cf69ff4c42858448b1101a27b5cb2a3",
-   "sha256": "0n9g3sf7qnj9ixj7p0vsh9km2a2y7hhj49cz85vra3sg9b092bvn"
+   "commit": "1f75d3a714c60762cf56f319c3affe8c4ea2ee04",
+   "sha256": "0m45aic46jc9r63xw1j77sfj1ciq2hpbbai4ibxxlr4whw4n9rrg"
   },
   "stable": {
    "version": [
@@ -27148,11 +27237,11 @@
   "repo": "dracula/emacs",
   "unstable": {
    "version": [
-    20241217,
-    2145
+    20250325,
+    1246
    ],
-   "commit": "a3508f702f96ff262f213de4a49d173449e2cf32",
-   "sha256": "0qzsw6x5d1qpwfr29zkgd5wlafxk9b2x68pm4pyda99bmr9kd0dp"
+   "commit": "ab09e8532c70bf73caed55ab9ce52ba3fb14583e",
+   "sha256": "1d1bph92vnpw9f10vphznhfdmy5fwvl54n6k5j6ip9m1cziwc7gn"
   },
   "stable": {
    "version": [
@@ -27824,11 +27913,11 @@
   "repo": "dylan-lang/dylan-emacs-support",
   "unstable": {
    "version": [
-    20250209,
-    721
+    20250319,
+    1925
    ],
-   "commit": "8cf635979a2233e14a2a72071d44ddb47109edef",
-   "sha256": "0jghp6b8n27dw62qzqz6afrny2a5gyj7ml2r9z0cazgxx4gbz34j"
+   "commit": "342d86a58ad307a581fc95c0f271661444dbc13c",
+   "sha256": "1lpy03lzfpws828wn4f89cqnc0js4d65kk206xrb6rjlx55yv2a9"
   },
   "stable": {
    "version": [
@@ -28295,11 +28384,11 @@
   "repo": "emacs-eask/eask",
   "unstable": {
    "version": [
-    20250226,
-    2354
+    20250403,
+    257
    ],
-   "commit": "8d831ff25d085634e288b35d4774f8c4a48a4d76",
-   "sha256": "03hafc1q3gfk6pcx4ijrrzk1isljc4jka67wx5gv6h7hgwvkwxh7"
+   "commit": "7faf67d059a8271c4b9e2eb23f8e1dc807a974e7",
+   "sha256": "1s7cq89rz26vkrgy9js3195gb1a57fcaz82c8f0c6f339cqwn8f1"
   },
   "stable": {
    "version": [
@@ -28561,26 +28650,20 @@
   "repo": "jamescherti/easysession.el",
   "unstable": {
    "version": [
-    20250308,
-    2208
-   ],
-   "deps": [
-    "f"
+    20250318,
+    2203
    ],
-   "commit": "0e7ce6d69945cfc4a0cbbc758048dc3d50ddda71",
-   "sha256": "1gsd5a9kmmgbkcjyqqvapdgydn2399jgvyl0zng1irl19pkrjjg3"
+   "commit": "4ca5cf06d3ad3ad8c9f7b9d1dcdd885f8da712af",
+   "sha256": "1abgb21skyc8z5ib719nm1br09x3zyck15h7i79aab26vnxmazrv"
   },
   "stable": {
    "version": [
     1,
     1,
-    2
-   ],
-   "deps": [
-    "f"
+    3
    ],
-   "commit": "c2c4fe4da6d11ce8945e20b8d93feb112c05d551",
-   "sha256": "0qwqbfsccmlrywq0lhwv4vl6x7mnyyl8071s8975ip6rv76zyw0b"
+   "commit": "1a72f4e0460d81c7b5c43fd5b96aa743b6340bec",
+   "sha256": "1wrw3x27fvh94bs6sajcfz421q01b1i4kdm3k5m3fd384md5jqr3"
   }
  },
  {
@@ -28656,15 +28739,15 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20250222,
-    1322
+    20250325,
+    2311
    ],
    "deps": [
     "compat",
     "parsebib"
    ],
-   "commit": "aa54f33ee2b1205e651da1153014c128d82f1659",
-   "sha256": "028b6dpwaidjfc6h79wlfqggxdc4adng72amgsgm0hik70a604v0"
+   "commit": "7a11f676401434623bf3a6e24b1e0b07d78ce0d6",
+   "sha256": "1pzhdk082kh8j2imw1wmkf8zr345ifs49w9cx1d339rjc0myvkcb"
   },
   "stable": {
    "version": [
@@ -30188,20 +30271,20 @@
   "repo": "meedstrom/el-job",
   "unstable": {
    "version": [
-    20250313,
-    1138
+    20250327,
+    306
    ],
-   "commit": "33ee1713e1219e4f86c7817cb5491e7532750afa",
-   "sha256": "0n7gh9awd3fhr0hnwdbk0wsqx8sl01pyaks2jpvzcr532al2mn7b"
+   "commit": "b80bc0380edca448b1e856441659d8eb4d97a3f7",
+   "sha256": "09zipgg52zh7kfamnslbrrghs2sndkwj0kcmbb8mxwmx5k5zi62d"
   },
   "stable": {
    "version": [
     2,
-    2,
+    4,
     3
    ],
-   "commit": "33ee1713e1219e4f86c7817cb5491e7532750afa",
-   "sha256": "0n7gh9awd3fhr0hnwdbk0wsqx8sl01pyaks2jpvzcr532al2mn7b"
+   "commit": "b80bc0380edca448b1e856441659d8eb4d97a3f7",
+   "sha256": "09zipgg52zh7kfamnslbrrghs2sndkwj0kcmbb8mxwmx5k5zi62d"
   }
  },
  {
@@ -30591,11 +30674,11 @@
   "repo": "vilij/slurpbarf-elcute",
   "unstable": {
    "version": [
-    20241115,
-    1459
+    20250326,
+    2158
    ],
-   "commit": "c6e7d4b5da6f1116b479c71d9c7fa0aca71d4030",
-   "sha256": "1xd8nd55dhdf1dx622x2618zj3xk196p2yr4123hk8hlqlb46h2d"
+   "commit": "47980a15f760d14a7c44a8dbc3e708a47d2f489e",
+   "sha256": "134ra4cshr3ldqwdaqvrv2iiqkdyfrh66i0kh17lc1yyyssn43fl"
   }
  },
  {
@@ -30606,19 +30689,20 @@
   "repo": "emacs-eldev/eldev",
   "unstable": {
    "version": [
-    20250312,
-    1010
+    20250314,
+    2105
    ],
-   "commit": "0d001f26a7e50e46b342a84eccf92940649bd5fe",
-   "sha256": "0h1a0k9fljxvll5q71ki74lf5vgdrjbr3js81wyrjshcasn1nwfa"
+   "commit": "87373ddace0c4b2267d8f45ebd20e4b0eb27f821",
+   "sha256": "19lapjhhq39ffimgh20l148c456811xrgdxnycjlc6iy6zrbdbda"
   },
   "stable": {
    "version": [
     1,
-    11
+    11,
+    1
    ],
-   "commit": "d9b35faade3d361a2a263511c16b8c1fe7614f5b",
-   "sha256": "144wf5im2fy1fv8jjik1s9zfyicphh2pi4dp6q4airrkiirmmr3m"
+   "commit": "ff1e8269fca7e2ee2e50774ade3ce88b79e78cfc",
+   "sha256": "0sf8xyzblc0fs2d65jgcycavnzmrp1wg0sfr29gjkq1kvzyl7phb"
   }
  },
  {
@@ -30653,11 +30737,11 @@
   "repo": "ikirill/eldoc-cmake",
   "unstable": {
    "version": [
-    20190419,
-    2244
+    20250320,
+    2017
    ],
-   "commit": "4453c03b5c95ff32842f13db2fc317fb0fe2f79e",
-   "sha256": "01jhfglj1v4p3qmhiri4k05p0dg10k59pj5608hjls6zsmxf2wbg"
+   "commit": "8ffe7ef0fc01f487834d6bb2468f2d55d68277f1",
+   "sha256": "03a0xw4y5r5dklm3kc338ww7c16znfl6d4b3chibz7rn2lj85prd"
   }
  },
  {
@@ -31231,15 +31315,15 @@
   "repo": "karthink/elfeed-tube",
   "unstable": {
    "version": [
-    20240606,
-    241
+    20250321,
+    1717
    ],
    "deps": [
     "aio",
     "elfeed"
    ],
-   "commit": "0c3fbc21259e1fa794f3179a53b410ba610231f2",
-   "sha256": "0hg2s5yzpd1fsl0fyrfv2cc2m61a67drfg86msfqpqdmkv30pbca"
+   "commit": "79d5a08d76ea3ae96d7def9a5e2ede2e3562462a",
+   "sha256": "0pzxama7qyj9i4x74im5r875b7vv1zrkgfncf5j1qxixj96jzfna"
   },
   "stable": {
    "version": [
@@ -31721,8 +31805,8 @@
   "repo": "s-kostyaev/ellama",
   "unstable": {
    "version": [
-    20250312,
-    1931
+    20250402,
+    1649
    ],
    "deps": [
     "compat",
@@ -31730,14 +31814,14 @@
     "plz",
     "transient"
    ],
-   "commit": "a97cfc250998efadfc728a1021770294d150d77f",
-   "sha256": "1lcrfnb9fbc6nb14hjc0v24cq309vd7wsin80gy9v97y22bdmpnv"
+   "commit": "3b8cb569409ccbef7e9e955aefcd550c4be3e607",
+   "sha256": "1019vwrm95ck2gi29mvwd7sy753zgwa3addw2x0qbhvb3r53620v"
   },
   "stable": {
    "version": [
     1,
-    5,
-    4
+    8,
+    1
    ],
    "deps": [
     "compat",
@@ -31745,8 +31829,8 @@
     "plz",
     "transient"
    ],
-   "commit": "a97cfc250998efadfc728a1021770294d150d77f",
-   "sha256": "1lcrfnb9fbc6nb14hjc0v24cq309vd7wsin80gy9v97y22bdmpnv"
+   "commit": "3b8cb569409ccbef7e9e955aefcd550c4be3e607",
+   "sha256": "1019vwrm95ck2gi29mvwd7sy753zgwa3addw2x0qbhvb3r53620v"
   }
  },
  {
@@ -31776,8 +31860,8 @@
   "repo": "jcollard/elm-mode",
   "unstable": {
    "version": [
-    20230315,
-    1122
+    20250401,
+    915
    ],
    "deps": [
     "f",
@@ -31785,8 +31869,8 @@
     "s",
     "seq"
    ],
-   "commit": "699841865e1bd5b7f2077baa7121510b6bcad3c7",
-   "sha256": "1rbl42hv5b41sqr98p9brckn6pa8wx6smnhcv1bmmyb3cxam79c2"
+   "commit": "90b72cd2c9bc4506f531bcdcd73fa2530d9f4f7c",
+   "sha256": "1if2myy9gr5xzy9sc9sjgvmpys11q39v673rmyncdzvhfjh8q2r4"
   },
   "stable": {
    "version": [
@@ -32231,8 +32315,8 @@
   "repo": "emacs-elsa/Elsa",
   "unstable": {
    "version": [
-    20230621,
-    1005
+    20250316,
+    29
    ],
    "deps": [
     "ansi",
@@ -32244,8 +32328,8 @@
     "lsp-mode",
     "trinary"
    ],
-   "commit": "f719e2404ab6f3323df9341751469cb2e413e013",
-   "sha256": "1098li76wz3g9zdmrl65a93ba39dqd3dqmnazs477bmyjfc6lxyh"
+   "commit": "4ce89b0cf313143cd6b7614f4f50aa8179354df6",
+   "sha256": "173933cg5bpqshy9f7kyh4y4mzj6k6i5rnfvrq8r073pcclx71c2"
   }
  },
  {
@@ -32552,11 +32636,11 @@
   "repo": "tecosaur/emacs-everywhere",
   "unstable": {
    "version": [
-    20240509,
-    1715
+    20250325,
+    1523
    ],
-   "commit": "0b731ca6da351ba40953d090acf69e81757d437b",
-   "sha256": "0y5p0lvggjhv37fvr2li16x4kxf8y6nab8l38bdrmws34cip54cz"
+   "commit": "caeab3948ff02acec4e4bbc2ff17090f56c7040e",
+   "sha256": "1rh28n44jawmb8zqx8vd2cvg27x4q8jnrbw38l07yhza13zjz26l"
   }
  },
  {
@@ -32606,20 +32690,20 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20250301,
-    1637
+    20250401,
+    1500
    ],
-   "commit": "f111b0acc79eadeeb3c6c1332d943f11fd6932ff",
-   "sha256": "08zc3x6cgbn2x67xajz8rnika3bhd86yb6h77q8wg1dxyh1ib2m9"
+   "commit": "5470adaf5dcabebc80c913ac831258fd47a87cbe",
+   "sha256": "0bjw4qbm254r51kgl0bg4scblk998p0y3m140k5lmrdb7k4pnxq2"
   },
   "stable": {
    "version": [
     4,
-    2,
+    3,
     0
    ],
-   "commit": "f111b0acc79eadeeb3c6c1332d943f11fd6932ff",
-   "sha256": "08zc3x6cgbn2x67xajz8rnika3bhd86yb6h77q8wg1dxyh1ib2m9"
+   "commit": "5470adaf5dcabebc80c913ac831258fd47a87cbe",
+   "sha256": "0bjw4qbm254r51kgl0bg4scblk998p0y3m140k5lmrdb7k4pnxq2"
   }
  },
  {
@@ -32979,28 +33063,28 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20250313,
-    1342
+    20250326,
+    1641
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "3286ac88bf2c306bd66431205eb80ca3bff3e7ef",
-   "sha256": "0gczgnkvls5dr69zh9qcdh4m2f5zqgdx8y6z35cdv3lcbrvc4vkh"
+   "commit": "338462506d7de508f7f74a01d15753f9113cd3cb",
+   "sha256": "0s89r9fr79kv864zydqgkv2fdwxa0n84w5b40v87rj5hlya0kx6v"
   },
   "stable": {
    "version": [
-    21
+    22
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "a01df752e19458c011dc838bc40a4474728f644e",
-   "sha256": "0dh5iil9liaxmix8g9ha0wyg788zdpmfyabd7z6sn9m7rw48vv22"
+   "commit": "338462506d7de508f7f74a01d15753f9113cd3cb",
+   "sha256": "0s89r9fr79kv864zydqgkv2fdwxa0n84w5b40v87rj5hlya0kx6v"
   }
  },
  {
@@ -33129,29 +33213,29 @@
   "repo": "sarg/emms-spotify",
   "unstable": {
    "version": [
-    20240302,
-    2106
+    20250322,
+    838
    ],
    "deps": [
     "compat",
     "emms",
     "s"
    ],
-   "commit": "3b1e8e5b5306173940d311191b13e2ace4d048b9",
-   "sha256": "1z96pwax3igw5sprk48v4wgxp2pb9qjfbp0dm5jqxqrmhza0qici"
+   "commit": "e553a2157fb2ebf4e0b00594067eea4c680a1940",
+   "sha256": "0avl3qz8l81mn6wnrvhlky7v50lbrb8s8ip9fsf6cdnf82l172n0"
   },
   "stable": {
    "version": [
     0,
-    1
+    2
    ],
    "deps": [
     "compat",
     "emms",
     "s"
    ],
-   "commit": "3b1e8e5b5306173940d311191b13e2ace4d048b9",
-   "sha256": "1z96pwax3igw5sprk48v4wgxp2pb9qjfbp0dm5jqxqrmhza0qici"
+   "commit": "d9e3e2d639b0cd1333cc180f562d9e228b7ac565",
+   "sha256": "12vpdb4ziv0ljgvca6c4x9k74z0mxw896xyvv1p2n9gkg5hqi860"
   }
  },
  {
@@ -33390,15 +33474,15 @@
   "repo": "isamert/empv.el",
   "unstable": {
    "version": [
-    20250225,
-    1652
+    20250331,
+    731
    ],
    "deps": [
     "compat",
     "s"
    ],
-   "commit": "4c660fe44f7ea562896924ce9de28cd37ef15a38",
-   "sha256": "1lb2fcry04rcdyviacfp9s9rz7nsxskyr00md59cm6zflrv6wrgv"
+   "commit": "71515a73d223ab7442581aa0984f8c1512a31f03",
+   "sha256": "0v7whd6hcz7hp3x22l2gm990d5abcazb0l32zmjzgcdk7pcd22zb"
   },
   "stable": {
    "version": [
@@ -33755,15 +33839,15 @@
   "repo": "purcell/envrc",
   "unstable": {
    "version": [
-    20250110,
-    1756
+    20250401,
+    1656
    ],
    "deps": [
     "inheritenv",
     "seq"
    ],
-   "commit": "2b818ca6e4a2f723e7cab70cd0101c2728581c3a",
-   "sha256": "0zz51rs45vxhqhlw423haxw360xc1yk8x32p8vy7pxaylngk950p"
+   "commit": "4ca2166ac72e756d314fc2348ce1c93d807c1a14",
+   "sha256": "1l10nldvdb1dyikz1ahccbmp09i4dhqynl3w4sma7a29n8sciyyl"
   },
   "stable": {
    "version": [
@@ -34402,11 +34486,14 @@
   "repo": "leathekd/ercn",
   "unstable": {
    "version": [
-    20150523,
-    1503
+    20250317,
+    2338
+   ],
+   "deps": [
+    "dash"
    ],
-   "commit": "8f2493fb40753b9c3699322c205f4dcf0a5bd67b",
-   "sha256": "1hzzfh6fxx03cyb039jbhwdfd0zybfrlaqmcyf14f6dq4d3gvl92"
+   "commit": "ac063a64b9e04e4f74ba22b95275cec3bd9dfce1",
+   "sha256": "0i7lrqfj7gryvxi2wkqlnb06gf9391w5s5vmlhkl4lik85jkny64"
   },
   "stable": {
    "version": [
@@ -34557,11 +34644,11 @@
   "repo": "agda/agda",
   "unstable": {
    "version": [
-    20240220,
-    2129
+    20250328,
+    1043
    ],
-   "commit": "d4ac6d038e25bb8d4912da7a4c5df91a856e1c9c",
-   "sha256": "0sfd2y2h606m5800a978sm2ram4sx1cbx2ng1d2hf37qqa950j85"
+   "commit": "ad8ea74ccefd3507006a7ea9a7d9ff5b7a973603",
+   "sha256": "0qiqw69h9vpvwisqngkfdpfqibi5w5ddhxhwvbrv0ah2n29saswr"
   },
   "stable": {
    "version": [
@@ -34625,10 +34712,11 @@
   "stable": {
    "version": [
     27,
-    3
+    3,
+    1
    ],
-   "commit": "05737d130706c7189a8e6750d9c2252d2cc7987e",
-   "sha256": "1g5nhsq26gknz8705k9lk0vgmlwkimzzw90vx1wqswkdm7crsgv5"
+   "commit": "76266a91989378ce53159eee4bd16773e248f5f3",
+   "sha256": "077k6aq141ypr7qx0irycc0z9jkvrv0jrvmn9zc00kmnqk0m3ran"
   }
  },
  {
@@ -36364,20 +36452,20 @@
   "repo": "mekeor/evenok",
   "unstable": {
    "version": [
-    20250309,
-    138
+    20250320,
+    1137
    ],
-   "commit": "9e551dbfb8aea093628ee4f62ba9836c9c437192",
-   "sha256": "10bqnk1sg2adrynp0qvpnbypr7n26hlynw8s8nhwj7ns62104fd5"
+   "commit": "5fc6494c4efba2bb0615e3e5c813f5425be21ec7",
+   "sha256": "0izmcw69wipz1pr2kqs78r9xf71rni90pid9vf0z8c09jw9zjzf7"
   },
   "stable": {
    "version": [
     0,
     12,
-    0
+    1
    ],
-   "commit": "d6600fc808e54dce44d3f8eb2b4e56a60c946c90",
-   "sha256": "0q587f56i8wdaj53dx9vyd0bd00skxjsascqirx7j1fc56bcfbrh"
+   "commit": "5fc6494c4efba2bb0615e3e5c813f5425be21ec7",
+   "sha256": "0izmcw69wipz1pr2kqs78r9xf71rni90pid9vf0z8c09jw9zjzf7"
   }
  },
  {
@@ -36411,16 +36499,16 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20250302,
-    655
+    20250318,
+    1816
    ],
    "deps": [
     "cl-lib",
     "goto-chg",
     "nadvice"
    ],
-   "commit": "ac620beace5f28fbf40cd69765975bf6e915c01c",
-   "sha256": "1shn64qa3ygxzag657096jijpk4fg246qvc9db1d5648qmfya6fd"
+   "commit": "682e87fce99f39ea3155f11f87ee56b6e4593304",
+   "sha256": "17djjfpxnl7a3wmyh0c708w07y05b4d87ii17rnkk9p4w4zimvay"
   },
   "stable": {
    "version": [
@@ -36444,15 +36532,15 @@
   "repo": "emacsorphanage/evil-anzu",
   "unstable": {
    "version": [
-    20220911,
-    1939
+    20250316,
+    1617
    ],
    "deps": [
     "anzu",
     "evil"
    ],
-   "commit": "d1e98ee6976437164627542909a25c6946497899",
-   "sha256": "1i8f360lq5a32knkzbwdw10ql9cxsmgfd4iiwnr7vcwacm34zq88"
+   "commit": "7309650425797420944075c9c1556c7c1ff960b3",
+   "sha256": "1hxxy34ax95xi88gqaj04k2hjph30x0c9dkk2gaw3708zidxykmc"
   },
   "stable": {
    "version": [
@@ -36542,8 +36630,8 @@
   "repo": "emacs-evil/evil-cleverparens",
   "unstable": {
    "version": [
-    20240529,
-    1025
+    20250402,
+    1612
    ],
    "deps": [
     "dash",
@@ -36551,8 +36639,8 @@
     "paredit",
     "smartparens"
    ],
-   "commit": "6637717af0bdac55f97eef98433d53a10395cf77",
-   "sha256": "15vsqm2pgyb1qg2rwnd4b6pny771zyp5x9z4a0p9pc67f11mrwp0"
+   "commit": "01150d7a70169179969ef257f7ab92a93aee9e05",
+   "sha256": "124di9wvsv19z9xj5j8m2p12xp6hq20czyx5bdh1fqhi46wmm7fy"
   }
  },
  {
@@ -36613,15 +36701,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20250219,
-    1559
+    20250331,
+    1556
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "cb850ff0d11f644dbd133428cff57e82e655ecd7",
-   "sha256": "1gqzqwnclg2nh9dnicc9adlzsfpn93r97gnz7ghxir36rl4b8ihd"
+   "commit": "3ac7bb303e86c5753aad70571f36aa81e2a72869",
+   "sha256": "1zssfad7698nyk88n1zy871kikygngkdxpwnb54jlxzn53nlmd3g"
   },
   "stable": {
    "version": [
@@ -38962,8 +39050,8 @@
   "repo": "ananthakumaran/exunit.el",
   "unstable": {
    "version": [
-    20240502,
-    431
+    20250325,
+    256
    ],
    "deps": [
     "f",
@@ -38971,8 +39059,8 @@
     "s",
     "transient"
    ],
-   "commit": "b6134ce920a4bbc561f65fac1d1bf37206d97505",
-   "sha256": "1r28j6n373g85rrlwbx0z7mmjz76q9a9fs74grsl5rdjrpab57cn"
+   "commit": "8de56e3fd50832e5f0435bba8eb13c7292cb1ee1",
+   "sha256": "0i3ghgr7diyckp29zqjsg0rq6amap7iki1jy5gkz3fri99w4l2n6"
   }
  },
  {
@@ -39805,8 +39893,8 @@
   "repo": "jumper047/fb2-reader",
   "unstable": {
    "version": [
-    20230805,
-    29
+    20250326,
+    2240
    ],
    "deps": [
     "async",
@@ -39815,8 +39903,8 @@
     "s",
     "visual-fill-column"
    ],
-   "commit": "85777f99483b84f02c1abd6fe0ddbbac7f1258af",
-   "sha256": "0f93s1wssq40z6328klk47zniv2y0x9899xx2wz6z76fxpxssjk5"
+   "commit": "5244d481ed19fc9c4dff7f6394fd68e400b828a3",
+   "sha256": "17b1ib3zfz5hnlbs3c9ps461xfijmq2b96bf9aqanv2x47pbb2ib"
   }
  },
  {
@@ -39890,19 +39978,20 @@
   "repo": "michaelklishin/cucumber.el",
   "unstable": {
    "version": [
-    20240401,
-    242
+    20250401,
+    1008
    ],
-   "commit": "afd49b8a8504e5874027fc0a46283adb1fea26c0",
-   "sha256": "1jlzmd8b03fg0d5hgfvx1czkh5wlw136g34z89cnnmbhi4p4cv3x"
+   "commit": "b788d49624c7a4eb4a3bce475cd4ce1e08d5193d",
+   "sha256": "0lb3s4phqfb5w54zy725lz6j4214nl57x8lkbrfs2zhjdiscbbnr"
   },
   "stable": {
    "version": [
     0,
-    4
+    6,
+    2
    ],
-   "commit": "4bd8f19da816115094beb4b0e085822eb298ac37",
-   "sha256": "1cxjygg05v8s96c8z6plk3hl34jaiwg7s7dl7dsk20rj5f54kgw7"
+   "commit": "76c91c05d15aca7732315b46dd3dcc13ec5235fd",
+   "sha256": "183w5rab7l782h32p1a3qdcdlkc1ibq4slnlv555myp8246gdgl3"
   }
  },
  {
@@ -39913,14 +40002,14 @@
   "repo": "martianh/fedi.el",
   "unstable": {
    "version": [
-    20250102,
-    1603
+    20250316,
+    1151
    ],
    "deps": [
     "markdown-mode"
    ],
-   "commit": "8f0afbb5cd264033f10ba58158a5e1f3737b16d4",
-   "sha256": "0lmjqwq0nrimcqs3j9cadl2yz0nvg250vy2l6czg2648x6fdvcc6"
+   "commit": "460ec9874b8344fb215bc44041ffb3beb1fd20f8",
+   "sha256": "0wabr50jgwpfln8i128226qyrzq4x4qqls268qwis61ikznwc42f"
   },
   "stable": {
    "version": [
@@ -40010,20 +40099,20 @@
   "repo": "technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20250312,
-    1613
+    20250401,
+    732
    ],
-   "commit": "ec185c3ca05703fa6734dfb8934c352f34d54572",
-   "sha256": "1k7pc5ax83ryaphkq36620ddbnr0k70ria6mnbf9ac5y658rq6kj"
+   "commit": "8e5dc2088de6a4d02cd6e4d2bf598112737bdfa8",
+   "sha256": "0p1papj7pj7ib1f4c5bv7hwsa63srhfzzjlnwsp91yml4mjgl4ji"
   },
   "stable": {
    "version": [
     0,
     9,
-    1
+    2
    ],
-   "commit": "1ce807cc664cb209afa0e0331d4d2f0cdbc09f78",
-   "sha256": "0dh50nkfxfiqyf19lfqnbfdpd8xf23q38axfli60d0vcix9nhxpv"
+   "commit": "14c853c1bef5da29c5e56830bdd6d2b88fe4be57",
+   "sha256": "0jkvcq13q4a0r15cn19gyqxg6k2jsm0argykpchac29xhzm4p5v1"
   }
  },
  {
@@ -41173,15 +41262,15 @@
   "repo": "emacsmirror/flim",
   "unstable": {
    "version": [
-    20241125,
-    2201
+    20250330,
+    1802
    ],
    "deps": [
     "apel",
     "oauth2"
    ],
-   "commit": "4ee02945854e4dc94327aad5da2e43d85a777420",
-   "sha256": "04crqqgxwbfkfj1f3rpmbq00w6bakpg1fdv99q2l7dwjksbn35ca"
+   "commit": "4d715b2c846efffe4eb3e8c53940b86c6e703005",
+   "sha256": "1607w38s14jixqyn4yg9q0jwxbi33d17ary4zqj5254slx7zw8c2"
   }
  },
  {
@@ -43444,28 +43533,28 @@
   "repo": "emacs-php/phpstan.el",
   "unstable": {
    "version": [
-    20241107,
-    408
+    20250331,
+    1920
    ],
    "deps": [
     "flycheck",
     "phpstan"
    ],
-   "commit": "b616f5fa5f8aff9aa220c7fe63b39df6d10588a5",
-   "sha256": "0xjr6vi158qm6rnrfvpcmh2grrlvixdd44kik333250298vc3nx3"
+   "commit": "e1aa8b269c0e3281c323bc1fad509edabb668441",
+   "sha256": "1nqsf9bh8pd3pjmpmsiqazy8639h8938jm37qqcmdn13n69n0pxm"
   },
   "stable": {
    "version": [
     0,
-    7,
+    8,
     2
    ],
    "deps": [
     "flycheck",
     "phpstan"
    ],
-   "commit": "2dc25cb2f3d83484ea0eb063c9ffca8148828a2b",
-   "sha256": "0drsp230nxs336zzfy8gjr7r3p7m8w9rp4ih1zjwarzl1svpp7yp"
+   "commit": "e1aa8b269c0e3281c323bc1fad509edabb668441",
+   "sha256": "1nqsf9bh8pd3pjmpmsiqazy8639h8938jm37qqcmdn13n69n0pxm"
   }
  },
  {
@@ -44313,20 +44402,20 @@
   "repo": "jamescherti/flymake-ansible-lint.el",
   "unstable": {
    "version": [
-    20250121,
-    2019
+    20250313,
+    1901
    ],
-   "commit": "4f9a7a8c5777467e8ccc1495afe02e36db75e671",
-   "sha256": "1qklmvna3rgzdkx85ghnh4l2ahsvc9dczkw4dknxacghimwq1vmi"
+   "commit": "eb5ee90e7dbfbaca4da393fc086a5242fd0b0f79",
+   "sha256": "0lf6hmmk3dcwwsvbjc9g75pr7ljlj0dyag4azy9658jcdrkhmw34"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
-   "commit": "0503a9b7ace1d0909ba5d20f9474451621c2011a",
-   "sha256": "0bfv9mpxdd767gxjgyw56h8z18gbhrjl6rqv57wc30vbc3p5frpv"
+   "commit": "eb5ee90e7dbfbaca4da393fc086a5242fd0b0f79",
+   "sha256": "0lf6hmmk3dcwwsvbjc9g75pr7ljlj0dyag4azy9658jcdrkhmw34"
   }
  },
  {
@@ -44352,26 +44441,26 @@
   "repo": "jamescherti/flymake-bashate.el",
   "unstable": {
    "version": [
-    20250121,
-    2019
+    20250313,
+    1933
    ],
    "deps": [
     "flymake-quickdef"
    ],
-   "commit": "dc5cb9efb73f1e5b0f5504d1abf0ab37822c0b97",
-   "sha256": "0zkggbppl5akrp8vsz1nw01dmkd1jmdahvi3x4jfkrfn4ll1ghyv"
+   "commit": "7b0ad8cf05abeabba54ffe74b0ef25770b5ff9eb",
+   "sha256": "04fz0qcclh3ink58w5b2sa8mcnl7180gb28ch9cp2ld9vlpvy8j6"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
    "deps": [
     "flymake-quickdef"
    ],
-   "commit": "2339c28cd2aa6e63c5aeb5e904dd5b0060dc264e",
-   "sha256": "0mf0rqg9fjaiwh43v47kvcybnpzygvzj90qxmxc4kcjfblwi606w"
+   "commit": "5d15a0b5263f7fc885a2d7469466c9df58884f67",
+   "sha256": "114jnrlw73z4gy652yid6q9v9cd7nax0d0k04bv3h7v1h0bs100v"
   }
  },
  {
@@ -44698,11 +44787,11 @@
   "repo": "orzechowskid/flymake-eslint",
   "unstable": {
    "version": [
-    20240925,
-    1224
+    20250319,
+    1221
    ],
-   "commit": "66a4f7d619ecf9a8e9ce958482c8e814044f607f",
-   "sha256": "1ygsb7n2hm2d45zjw92c8vk1gg59qa767gwxgfznm4dzkqaa5yyb"
+   "commit": "69aa89346e663a57579848936a18d795655a485b",
+   "sha256": "1wpjj1iz2zm53cxqshvs0kwdliy889d16nhfbq8s5vq8vy22xz0x"
   },
   "stable": {
    "version": [
@@ -45390,26 +45479,26 @@
   "repo": "emacs-php/phpstan.el",
   "unstable": {
    "version": [
-    20231114,
-    1120
+    20250331,
+    1920
    ],
    "deps": [
     "phpstan"
    ],
-   "commit": "495e22f98e3075d0d9a14ebec87771eaf967b996",
-   "sha256": "1khbknia1vhif6a26mcvx1d1mawvkxb84m16ghhp5vfna6g3sk64"
+   "commit": "e1aa8b269c0e3281c323bc1fad509edabb668441",
+   "sha256": "1nqsf9bh8pd3pjmpmsiqazy8639h8938jm37qqcmdn13n69n0pxm"
   },
   "stable": {
    "version": [
     0,
-    7,
+    8,
     2
    ],
    "deps": [
     "phpstan"
    ],
-   "commit": "2dc25cb2f3d83484ea0eb063c9ffca8148828a2b",
-   "sha256": "0drsp230nxs336zzfy8gjr7r3p7m8w9rp4ih1zjwarzl1svpp7yp"
+   "commit": "e1aa8b269c0e3281c323bc1fad509edabb668441",
+   "sha256": "1nqsf9bh8pd3pjmpmsiqazy8639h8938jm37qqcmdn13n69n0pxm"
   }
  },
  {
@@ -46536,8 +46625,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20250301,
-    2353
+    20250401,
+    1803
    ],
    "deps": [
     "closql",
@@ -46552,14 +46641,14 @@
     "transient",
     "yaml"
    ],
-   "commit": "1c904090dfdcd201d9170997052c43846ddce149",
-   "sha256": "1ps1xwpxhb9vn6bf0wxy8bdba72f973spys0xw1k686swczrb225"
+   "commit": "9db4d386a1ce32b574e413771996d41d9b2407e8",
+   "sha256": "02ks8zc3nqqqqfq2picf0pxsw7wygb5hv9abnva1cv44x091w6zw"
   },
   "stable": {
    "version": [
     0,
-    4,
-    8
+    5,
+    0
    ],
    "deps": [
     "closql",
@@ -46574,8 +46663,27 @@
     "transient",
     "yaml"
    ],
-   "commit": "1c904090dfdcd201d9170997052c43846ddce149",
-   "sha256": "1ps1xwpxhb9vn6bf0wxy8bdba72f973spys0xw1k686swczrb225"
+   "commit": "9db4d386a1ce32b574e413771996d41d9b2407e8",
+   "sha256": "02ks8zc3nqqqqfq2picf0pxsw7wygb5hv9abnva1cv44x091w6zw"
+  }
+ },
+ {
+  "ename": "forge-llm",
+  "commit": "7480ca42e2db5db2bc3bb14283cce7078f6959d4",
+  "sha256": "17gg7iv1caxmb1m08zlmcnvpzgpd960yh2yy4czj2p2wdhwwps8r",
+  "fetcher": "gitlab",
+  "repo": "rogs/forge-llm",
+  "unstable": {
+   "version": [
+    20250331,
+    1948
+   ],
+   "deps": [
+    "forge",
+    "llm"
+   ],
+   "commit": "e0d7c3f532de7cb8d26969786f1ab54e90200142",
+   "sha256": "0zbljik2gn2pf1dwrj217gl414smbi6phhk9qbmzbr6ihvhkssca"
   }
  },
  {
@@ -46803,11 +46911,11 @@
   "repo": "gmlarumbe/fpga",
   "unstable": {
    "version": [
-    20241224,
-    1805
+    20250318,
+    1348
    ],
-   "commit": "7ba64134609cbb9b7a5dd3b960985fa46a582cf0",
-   "sha256": "0sl3s5bfqmicpg4hp2k6qznrgj71dx0lz3dv2jyd48ys67m9x4dx"
+   "commit": "23969f10928a070a86869f5287df0ebae081e113",
+   "sha256": "1l73h0yhkgg005zznqx6wg0xjn3nl286nqijfh1bpwx6i97yajs0"
   },
   "stable": {
    "version": [
@@ -47425,8 +47533,8 @@
   "repo": "FStarLang/fstar-mode.el",
   "unstable": {
    "version": [
-    20250201,
-    28
+    20250402,
+    820
    ],
    "deps": [
     "company",
@@ -47436,8 +47544,8 @@
     "quick-peek",
     "yasnippet"
    ],
-   "commit": "36ffb46259a7bb67e5bfac977aae57d52a4915de",
-   "sha256": "1f2s5nm4rr7v793fa46cqkmijb9fzn0fxn3vywj83bsva3hqsf9z"
+   "commit": "3bbfe93abd077103e9e4417d076d4f4d21e9acab",
+   "sha256": "0vya68as0y19cinjwjf9x0hpbnjazscyfkg4gw8saj551y6xcxmd"
   },
   "stable": {
    "version": [
@@ -47718,20 +47826,20 @@
   "repo": "10sr/fuzzy-finder-el",
   "unstable": {
    "version": [
-    20241219,
-    1044
+    20250318,
+    632
    ],
-   "commit": "ed3fb35d33b38d5baad49ed5a2ea046085de4498",
-   "sha256": "0fqdd9mb81mpi24n517rb6bbm3bi6dymnwcz3kpxydkm65cjvmzh"
+   "commit": "097072165c0ee4a2200229f39851bd85ca0ea92c",
+   "sha256": "0iaax4qlhkwmmpm1vfk7cbjfks12p2zvk7k9k9j0kgsnwdiijjlz"
   },
   "stable": {
    "version": [
     0,
     0,
-    1
+    2
    ],
-   "commit": "f459ee206cbb324c13fe939656b0b9d3a4c3c0b7",
-   "sha256": "0ziziylcaahq491v5m1a8pbrwrifksaj1374rnfvp9d5d9w02lf7"
+   "commit": "097072165c0ee4a2200229f39851bd85ca0ea92c",
+   "sha256": "0iaax4qlhkwmmpm1vfk7cbjfks12p2zvk7k9k9j0kgsnwdiijjlz"
   }
  },
  {
@@ -48992,8 +49100,8 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20250301,
-    1641
+    20250401,
+    1509
    ],
    "deps": [
     "compat",
@@ -49001,14 +49109,14 @@
     "llama",
     "treepy"
    ],
-   "commit": "af663777c47a3dce64b2144b4409587b35521e47",
-   "sha256": "1bd8lnhv50brfxqwyk7jmgrig0cahkam7ggwaifaz8vb8m456yar"
+   "commit": "1fbce5379e21565f497c0f59bbe5349773c4be62",
+   "sha256": "00xc8957j700zfjcazbp2mcwk6gj8jyrw017864sw47j50p83wy7"
   },
   "stable": {
    "version": [
     4,
-    2,
-    2
+    3,
+    0
    ],
    "deps": [
     "compat",
@@ -49016,8 +49124,8 @@
     "llama",
     "treepy"
    ],
-   "commit": "af663777c47a3dce64b2144b4409587b35521e47",
-   "sha256": "1bd8lnhv50brfxqwyk7jmgrig0cahkam7ggwaifaz8vb8m456yar"
+   "commit": "1fbce5379e21565f497c0f59bbe5349773c4be62",
+   "sha256": "00xc8957j700zfjcazbp2mcwk6gj8jyrw017864sw47j50p83wy7"
   }
  },
  {
@@ -51771,11 +51879,11 @@
   "repo": "lorniu/go-translate",
   "unstable": {
    "version": [
-    20250304,
-    814
+    20250318,
+    907
    ],
-   "commit": "55efeac0f99f8eff3f9017e62229212e4876f09b",
-   "sha256": "1zk91s2p2sa9v40zyshn54wbpjfn2g5prxad4zzwqncm0dlcjpab"
+   "commit": "a924e0bd6b37d424c222377982e6f71a4ddf4452",
+   "sha256": "0n5w7whg134innyqwrvx86cyqfb2wffm2j0kyddcnbfcmhhr6lrf"
   },
   "stable": {
    "version": [
@@ -52403,8 +52511,8 @@
   "repo": "vmware/govmomi",
   "unstable": {
    "version": [
-    20240208,
-    2356
+    20250325,
+    2024
    ],
    "deps": [
     "dash",
@@ -52412,8 +52520,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "5d7849f71f7080873f4c7d75c999a5bf55d8486d",
-   "sha256": "1a6xx17v5cnz93kkpi4r5f9xzq0pq43iikz7k5smnyl13m3lrm4y"
+   "commit": "f6bae07d1df377a2898bcec6bbe4970ca0240755",
+   "sha256": "1v4yzw4g37k4hdf42pydw4r4x7jrvwzypczsgc680ykdy97s4aq8"
   },
   "stable": {
    "version": [
@@ -52582,28 +52690,28 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20250313,
-    158
+    20250402,
+    1845
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "10e77396bc78e05c922b04a344818bc8ab72d665",
-   "sha256": "1cgm6lqn0yn18cisrgn5cllc6kwx63bawzyqxq5hky7mmrvqfd25"
+   "commit": "4b505e72e9ad0cdbf800457996a4b85c6cb68519",
+   "sha256": "1kfckl05n98smp68mkn2lw7yr3gb39p10w7w2h7p2c62n5h5cnvc"
   },
   "stable": {
    "version": [
     0,
     9,
-    7
+    8
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "5a5cddb93d610bd59ec52a070b0f89a9ec842152",
-   "sha256": "15ny2d04ci04swmxikkyb7lsjr51gvxpr2cj02gwx88bidx34md2"
+   "commit": "975c3e64eb834b939e0d61dfc39fed8395afcc45",
+   "sha256": "1wjzv39pcg6lcmlw6yc4fdfln2cnshzaa0dxgkniq9dfznf7hnmd"
   }
  },
  {
@@ -52614,14 +52722,14 @@
   "repo": "dolmens/gptel-aibo",
   "unstable": {
    "version": [
-    20250311,
-    545
+    20250318,
+    546
    ],
    "deps": [
     "gptel"
    ],
-   "commit": "a8b1550812da3606613b054b05f9458b98067a00",
-   "sha256": "1kw1imwj7ca63d8aszp6rwlj0kih6rv43rbrbsf8r6nifnws5rg7"
+   "commit": "42be3102de37ec988fde513f6fd0768c164d3b99",
+   "sha256": "0sd04s44p7zll3axgv8pg064yq4cls7p8xiddvyya5m0y6gcvq6i"
   }
  },
  {
@@ -52632,26 +52740,26 @@
   "repo": "mwolson/gptel-fn-complete",
   "unstable": {
    "version": [
-    20250313,
-    222
+    20250317,
+    1805
    ],
    "deps": [
     "gptel"
    ],
-   "commit": "fc17166bb0e3ef03dabf9b1550284dc3f441dc0f",
-   "sha256": "0cwlnlwpncysy6qd66j6q1wyqk5r7rgrwjwg66n9s72qfmminbl5"
+   "commit": "6970dfa5c123f420ab06b99be012a222e792b019",
+   "sha256": "0ywf9rzszvjrkqmj9anfnj7qass6ra2yn8szfwmkn7xwyiq2pijw"
   },
   "stable": {
    "version": [
     0,
     3,
-    1
+    2
    ],
    "deps": [
     "gptel"
    ],
-   "commit": "1a28af9c6c37db8a92937316fe43042ef01a1186",
-   "sha256": "18760brg0p4hwphg0wr3hwcv91jizy519fiawr56gv22xvq225sr"
+   "commit": "6970dfa5c123f420ab06b99be012a222e792b019",
+   "sha256": "0ywf9rzszvjrkqmj9anfnj7qass6ra2yn8szfwmkn7xwyiq2pijw"
   }
  },
  {
@@ -53990,20 +54098,20 @@
   "repo": "clarete/hackernews.el",
   "unstable": {
    "version": [
-    20240405,
-    807
+    20250314,
+    1759
    ],
-   "commit": "7c1e9de10fd6b299d45b383302d223d7e3285da9",
-   "sha256": "1006qy4hccjyr056rywnvmc65hypz1fi7j48vlzj2r7c2mqkcns5"
+   "commit": "1d3ba5faf47a3907e270ed5aa4099f73dadfdf6c",
+   "sha256": "1kb34jm81jyp2lv0558c6q109pjb38vxrncq4qaq0b8zir8qcr3y"
   },
   "stable": {
    "version": [
     0,
     7,
-    0
+    1
    ],
-   "commit": "38ad768e95ca651d836ee2fa2d795ac2e84e8e03",
-   "sha256": "100aa0vs1gjwpkfdc7avwv5v3sicj2npqfr1y3dsib3pimp21l6w"
+   "commit": "1d3ba5faf47a3907e270ed5aa4099f73dadfdf6c",
+   "sha256": "1kb34jm81jyp2lv0558c6q109pjb38vxrncq4qaq0b8zir8qcr3y"
   }
  },
  {
@@ -54527,11 +54635,11 @@
   "repo": "haskell/haskell-mode",
   "unstable": {
    "version": [
-    20250305,
-    1349
+    20250401,
+    1742
    ],
-   "commit": "2ada981f2447039c070441d37d28cd32cc2906ca",
-   "sha256": "1194n50xq85y9ymbv4npi3b47zra0fdr6f5hxgp12s07rnh4gf33"
+   "commit": "e9c356739310332afe59b10ffa2e6c3e76f124e3",
+   "sha256": "1mkp9b31ai1z6sccx8cff40viryamw7dm85acig3q82dwlbmxx98"
   },
   "stable": {
    "version": [
@@ -54870,15 +54978,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20250228,
-    640
+    20250401,
+    626
    ],
    "deps": [
     "helm-core",
     "wfnames"
    ],
-   "commit": "c0b70dbc2697ff361d9d5bb99e11c654317aa00d",
-   "sha256": "07z3zrdyifsdp91rf0akzxbzxd8ny3rxz49b5j53kppl8l3shxg0"
+   "commit": "87cc8dc495d7213212c98dc80dddcb0c2834c605",
+   "sha256": "0jnlprs36hq4w9q6fsy1kmfz21nam28fwdnall5jxw0mp333c9z8"
   },
   "stable": {
    "version": [
@@ -55760,14 +55868,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20250227,
-    1917
+    20250401,
+    650
    ],
    "deps": [
     "async"
    ],
-   "commit": "04104d2add4806130cdeb3c915e9c09fb1de1046",
-   "sha256": "0z5v1nbq55hbcjca3p5gq0jpg20jkml08jvdssbk908jxzcgpyfm"
+   "commit": "f948dc4464d3a02eebd5b75d75a8cd811c18b271",
+   "sha256": "1dsxgxdz2r2ynmivf537c0sfs21alm39vhml5bq582g2wklmb2l9"
   },
   "stable": {
    "version": [
@@ -61105,16 +61213,16 @@
   "repo": "thanhvg/emacs-howdoyou",
   "unstable": {
    "version": [
-    20230928,
-    549
+    20250321,
+    104
    ],
    "deps": [
     "org",
     "promise",
     "request"
    ],
-   "commit": "10f31a10803c3fd4c304f3a4495d57a0b9cf9ab5",
-   "sha256": "04rq68czkw4zlsa5mfcb68hzmpj6wr98jylx5hnas4l8hr0hs081"
+   "commit": "ebecc51c4c1db598d2303d001553ee74fc8fc49a",
+   "sha256": "0z287pfig27hprb5v7mcp5x2m3dyqiywacwhrp7nh23s49nn4la0"
   }
  },
  {
@@ -61125,26 +61233,26 @@
   "repo": "kaorahi/howm",
   "unstable": {
    "version": [
-    20250313,
-    1131
+    20250323,
+    1119
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "347228032d436bd72ec22616ca7cf8f52f32ed17",
-   "sha256": "122yrlmlndlf3kn60fdlclc0g7ic9ma3kn4lk94w9zx9filbsfza"
+   "commit": "53bbfe3b9e4677ac58dd838399da93e2b03db356",
+   "sha256": "1r309zqy7555mrdx51cdhsa8vbyvk71jhx19wqhzmg88ka0fizvc"
   },
   "stable": {
    "version": [
     1,
     5,
-    3
+    4
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "7243d124161ad312a6dd115d7b8195593c9bf24f",
-   "sha256": "1q1srqb852537l4x3acch9k8d5mgmzm35k5jy1kbhjmvmr2kmi09"
+   "commit": "53bbfe3b9e4677ac58dd838399da93e2b03db356",
+   "sha256": "1r309zqy7555mrdx51cdhsa8vbyvk71jhx19wqhzmg88ka0fizvc"
   }
  },
  {
@@ -61720,15 +61828,15 @@
   "repo": "abo-abo/hydra",
   "unstable": {
    "version": [
-    20220910,
-    1206
+    20250316,
+    1254
    ],
    "deps": [
     "cl-lib",
     "lv"
    ],
-   "commit": "317e1de33086637579a7aeb60f77ed0405bf359b",
-   "sha256": "1nbp0kpxb0m4igyjji1b8zi06am4l5m2m6rmxgz0jvks8cyri6dm"
+   "commit": "59a2a45a35027948476d1d7751b0f0215b1e61aa",
+   "sha256": "1mly1mw85n70g6wc68p772a0k1a6w7qsds66jp2qi3xp8179pl9s"
   },
   "stable": {
    "version": [
@@ -61752,11 +61860,11 @@
   "url": "https://git.savannah.gnu.org/git/hyperbole.git",
   "unstable": {
    "version": [
-    20250313,
-    1508
+    20250331,
+    735
    ],
-   "commit": "f6f319eb4012d6eaaec83bc0351d0bb4d5fd699a",
-   "sha256": "0rgkq2v28dwkzd0ycbr2mdx9svgkvmwzjalp6c2c052dqh7pxv06"
+   "commit": "f3ea2cb33889e87165ea63406eabb1615a2c1724",
+   "sha256": "0hchpjfi3s0rmar9rvxav1fqrr7a5793klxnn36bnqmlj77w0q7g"
   },
   "stable": {
    "version": [
@@ -61776,8 +61884,8 @@
   "repo": "ushin/hyperdrive.el",
   "unstable": {
    "version": [
-    20241223,
-    733
+    20250331,
+    427
    ],
    "deps": [
     "compat",
@@ -61788,8 +61896,8 @@
     "taxy-magit-section",
     "transient"
    ],
-   "commit": "9a25b7acbf1566007addf9396d359cb5c86f606f",
-   "sha256": "1s49r8cdk1pbc1ryc3h2lrd2zlk3ij7s3rwrl8lp9ckgarb0gxny"
+   "commit": "1784ae20556990d205360463f069aba319c25909",
+   "sha256": "05p9avasp7nx1wx5mvc5rj85j1n28hw1ibwag0gbxrnpxvrbqvzr"
   },
   "stable": {
    "version": [
@@ -63416,30 +63524,6 @@
    "sha256": "1mx9f8pwnbrm6q9ngdyv64aqkw1izj83m0mf7zqlpww7yfhv1q9b"
   }
  },
- {
-  "ename": "immutant-server",
-  "commit": "d6e906492f9982e2cebd1e4838d7b7c81a295efa",
-  "sha256": "15vcxag1ni41ja4b3q0444sq5ysrisis59la7li6h3617wy8r02i",
-  "fetcher": "github",
-  "repo": "leathekd/immutant-server.el",
-  "unstable": {
-   "version": [
-    20140311,
-    2208
-   ],
-   "commit": "2a21e65588acb6a976f2998e30b21fdabdba4dbb",
-   "sha256": "0rbamm9qvipgswxng8g1d7rbdbcj7sgwrccg7imcfapwwq7xhj4h"
-  },
-  "stable": {
-   "version": [
-    1,
-    2,
-    0
-   ],
-   "commit": "6f3d303354a229780a33e6bae64460a95bfefe60",
-   "sha256": "1pf7pqh8yzyvh4gzvp5npfq8kcfjcbzra0kkw7zmz769xxc8v84x"
-  }
- },
  {
   "ename": "impatient-mode",
   "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
@@ -63762,6 +63846,40 @@
    "sha256": "0jri2vxd5a4sx93xq6kjcc5zx9yrhv789x3lyq6r2p2422diw2jr"
   }
  },
+ {
+  "ename": "indexed",
+  "commit": "4ca1824396b1b4b0069ef5bdb8dc026331a9d9da",
+  "sha256": "0f11fr50922ghmrh773025nhs9a6g9rch5laqbl4ypp1jj2ahzzn",
+  "fetcher": "github",
+  "repo": "meedstrom/indexed",
+  "unstable": {
+   "version": [
+    20250327,
+    1025
+   ],
+   "deps": [
+    "el-job",
+    "emacsql",
+    "llama"
+   ],
+   "commit": "1a0a8e2776cdc861ffbe9b49f99d5aac70c7d89a",
+   "sha256": "1p1vpv2jjym107fc0xj3iiqqnxijd7n57kx3z9z7w1pahg346w4l"
+  },
+  "stable": {
+   "version": [
+    0,
+    6,
+    3
+   ],
+   "deps": [
+    "el-job",
+    "emacsql",
+    "llama"
+   ],
+   "commit": "1a0a8e2776cdc861ffbe9b49f99d5aac70c7d89a",
+   "sha256": "1p1vpv2jjym107fc0xj3iiqqnxijd7n57kx3z9z7w1pahg346w4l"
+  }
+ },
  {
   "ename": "indian-ext",
   "commit": "04e29d1a745d46ff32ccd9ee787ce1fe92786ec6",
@@ -64226,20 +64344,20 @@
   "repo": "jamescherti/inhibit-mouse.el",
   "unstable": {
    "version": [
-    20250312,
-    1941
+    20250314,
+    1100
    ],
-   "commit": "8052a12c07cfdb8d344d35d4fbc0936dda495986",
-   "sha256": "0s5mrzmayciac8nk3fi83y62w1hc0iapzxw6v2dw6cx177sp8rnx"
+   "commit": "7bac3116a0546f3d40e0eee625b6f01be44095bc",
+   "sha256": "1v15kb5zdz0jw7y8l8f924zy98diiarkmrsdj7qfxb8p9x3z1r1q"
   },
   "stable": {
    "version": [
     1,
     0,
-    0
+    1
    ],
-   "commit": "ce8180dd631d4aadd8b3c434ecbb77c2f5e31012",
-   "sha256": "0nmwx9nckq4gn3nxsf3gpqmk5cyvgy8lhr89gzvl12070npy8r4z"
+   "commit": "1c59f2106e7a945291309b2342aebcb87b91117f",
+   "sha256": "1d2ha86nc9s8rfi6l8m8c97afilnz4vwwsj5ssdph0j215ixvvml"
   }
  },
  {
@@ -65035,8 +65153,8 @@
  },
  {
   "ename": "iregister",
-  "commit": "a12a51873444b84765758e18c9cf24d85a200e44",
-  "sha256": "0iq1nlj5czi4nblrszfv3grkl1fni7blh8bhcfccidms8v9r3mdm",
+  "commit": "d84a59ad044529a705da3022a7f2d14591c54937",
+  "sha256": "1ii7wkgsjldx4ai0359s25knw9sm2cjk57fnjz1k8xspm0asmksf",
   "fetcher": "github",
   "repo": "atykhonov/iregister.el",
   "unstable": {
@@ -65433,20 +65551,20 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20250224,
-    2125
+    20250329,
+    1401
    ],
-   "commit": "7a0d554aaf4ebbb2c45f2451d77747df4f7e2742",
-   "sha256": "0219m3afsn7s7188hphpq1nh7fqbgjxixaw0js0mmcmzhbzh5x64"
+   "commit": "e33b028ed4b1258a211c87fd5fe801bed25de429",
+   "sha256": "1yv40k0swdywk0zwxs2s95s4y1pa9k2m3s25fx7gv9pnmf7yw8p1"
   },
   "stable": {
    "version": [
     0,
     15,
-    0
+    1
    ],
-   "commit": "7a0d554aaf4ebbb2c45f2451d77747df4f7e2742",
-   "sha256": "0219m3afsn7s7188hphpq1nh7fqbgjxixaw0js0mmcmzhbzh5x64"
+   "commit": "e33b028ed4b1258a211c87fd5fe801bed25de429",
+   "sha256": "1yv40k0swdywk0zwxs2s95s4y1pa9k2m3s25fx7gv9pnmf7yw8p1"
   }
  },
  {
@@ -65457,28 +65575,28 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20250224,
-    2125
+    20250329,
+    1401
    ],
    "deps": [
     "avy",
     "ivy"
    ],
-   "commit": "7a0d554aaf4ebbb2c45f2451d77747df4f7e2742",
-   "sha256": "0219m3afsn7s7188hphpq1nh7fqbgjxixaw0js0mmcmzhbzh5x64"
+   "commit": "e33b028ed4b1258a211c87fd5fe801bed25de429",
+   "sha256": "1yv40k0swdywk0zwxs2s95s4y1pa9k2m3s25fx7gv9pnmf7yw8p1"
   },
   "stable": {
    "version": [
     0,
     15,
-    0
+    1
    ],
    "deps": [
     "avy",
     "ivy"
    ],
-   "commit": "7a0d554aaf4ebbb2c45f2451d77747df4f7e2742",
-   "sha256": "0219m3afsn7s7188hphpq1nh7fqbgjxixaw0js0mmcmzhbzh5x64"
+   "commit": "e33b028ed4b1258a211c87fd5fe801bed25de429",
+   "sha256": "1yv40k0swdywk0zwxs2s95s4y1pa9k2m3s25fx7gv9pnmf7yw8p1"
   }
  },
  {
@@ -65824,28 +65942,28 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20250224,
-    2125
+    20250329,
+    1401
    ],
    "deps": [
     "hydra",
     "ivy"
    ],
-   "commit": "7a0d554aaf4ebbb2c45f2451d77747df4f7e2742",
-   "sha256": "0219m3afsn7s7188hphpq1nh7fqbgjxixaw0js0mmcmzhbzh5x64"
+   "commit": "e33b028ed4b1258a211c87fd5fe801bed25de429",
+   "sha256": "1yv40k0swdywk0zwxs2s95s4y1pa9k2m3s25fx7gv9pnmf7yw8p1"
   },
   "stable": {
    "version": [
     0,
     15,
-    0
+    1
    ],
    "deps": [
     "hydra",
     "ivy"
    ],
-   "commit": "7a0d554aaf4ebbb2c45f2451d77747df4f7e2742",
-   "sha256": "0219m3afsn7s7188hphpq1nh7fqbgjxixaw0js0mmcmzhbzh5x64"
+   "commit": "e33b028ed4b1258a211c87fd5fe801bed25de429",
+   "sha256": "1yv40k0swdywk0zwxs2s95s4y1pa9k2m3s25fx7gv9pnmf7yw8p1"
   }
  },
  {
@@ -67184,14 +67302,14 @@
   "repo": "minad/jinx",
   "unstable": {
    "version": [
-    20250311,
-    1657
+    20250401,
+    1540
    ],
    "deps": [
     "compat"
    ],
-   "commit": "9c778357ffaac972c86f4acd39d70c547abcaf46",
-   "sha256": "1xmhfrxbyw9yqxa845m90rikm6zg3fdhsb74i3qg6pgm5fiwpj1f"
+   "commit": "42e6d7f1f3b12dc95f203753926d252c98f8bbc8",
+   "sha256": "1davdw9ws371dlxkrch2xyjqcx072p0ckriqz5iaa9zzvjkb9wlj"
   },
   "stable": {
    "version": [
@@ -67205,6 +67323,42 @@
    "sha256": "1xmhfrxbyw9yqxa845m90rikm6zg3fdhsb74i3qg6pgm5fiwpj1f"
   }
  },
+ {
+  "ename": "jira",
+  "commit": "28d4e1bb8b8005577272f419935e8d65fc4c7ad7",
+  "sha256": "1b45k1psz67bw3lhipqlc106drbj9w8gba6knsr5csncq1p87adc",
+  "fetcher": "github",
+  "repo": "unmonoqueteclea/jira.el",
+  "unstable": {
+   "version": [
+    20250329,
+    1650
+   ],
+   "deps": [
+    "magit-section",
+    "request",
+    "tablist",
+    "transient"
+   ],
+   "commit": "239b55c83850df97f59c10d1711911015986e424",
+   "sha256": "0zg7qx05i92xpsa43y9gsxbn08gmzng88dvkva7y70zvrzx58zz2"
+  },
+  "stable": {
+   "version": [
+    0,
+    7,
+    0
+   ],
+   "deps": [
+    "magit-section",
+    "request",
+    "tablist",
+    "transient"
+   ],
+   "commit": "239b55c83850df97f59c10d1711911015986e424",
+   "sha256": "0zg7qx05i92xpsa43y9gsxbn08gmzng88dvkva7y70zvrzx58zz2"
+  }
+ },
  {
   "ename": "jira-markup-mode",
   "commit": "e7e0349bff91ed27ad14dfc12178719453a8df55",
@@ -68016,11 +68170,11 @@
   "repo": "DamienCassou/json-process-client",
   "unstable": {
    "version": [
-    20230903,
-    1305
+    20250330,
+    728
    ],
-   "commit": "c4385859ada9b7803698a1f0199fea7fc8880214",
-   "sha256": "1n4spfyv7g88mkvca0cxc34qvp3x8vc838hmyp7x4ijr87lp8inm"
+   "commit": "6485953fe6eff62938fd08720811c6fdd09d7d22",
+   "sha256": "1vqls817hp6x7ydqyn1k7akj2pwdzi7iwp995zas24yk5w04dd5i"
   },
   "stable": {
    "version": [
@@ -68266,11 +68420,11 @@
   "repo": "llemaitre19/jtsx",
   "unstable": {
    "version": [
-    20250307,
-    2319
+    20250316,
+    2
    ],
-   "commit": "4cf3bbbd3b7ca3687494169699140d39b1843d8b",
-   "sha256": "0m3drmx57mzqahjjxfb7vwz753hhdg45akcpyfaj92miljqds3v8"
+   "commit": "02d6a4a969829b8fd8dab69cfe4be3377b1776a4",
+   "sha256": "1z7zfvj7fvzi3qyrcka4j6ljipkw3m4sfviynicsfxhvq7c0bd1p"
   },
   "stable": {
    "version": [
@@ -68290,14 +68444,14 @@
   "repo": "FelipeLema/julia-formatter.el",
   "unstable": {
    "version": [
-    20231130,
-    1512
+    20250320,
+    2047
    ],
    "deps": [
     "session-async"
    ],
-   "commit": "4b40481cc9c0dcb3c9704436e00d613067d44bf5",
-   "sha256": "06rrkpzrmfc67aiz4wcn5l4s4hvjs7fxvxd97d80afaqc4pzrj6d"
+   "commit": "a94b9ff00af3d64a08d447c90bcc2a4499eae55d",
+   "sha256": "0llhazgwjnypdkfy2yipr4k1w3zrpv4xnpsnlmpm6375gw5s7yp4"
   }
  },
  {
@@ -68600,8 +68754,8 @@
   "repo": "emacs-jupyter/jupyter",
   "unstable": {
    "version": [
-    20241203,
-    1917
+    20250402,
+    1740
    ],
    "deps": [
     "cl-lib",
@@ -68610,8 +68764,8 @@
     "websocket",
     "zmq"
    ],
-   "commit": "db8a9e233a010a61063f34220821ec76157a2d84",
-   "sha256": "0gjxi84d95sx5fw8q2a8szfhq6kb4xzwq0xr9a3pirkiga9hxymz"
+   "commit": "3615c2de16988c4dd9d1978bfa10ee3092e85b33",
+   "sha256": "0kmh0m2qjichd07wf3f9w11hrkpnbiy7vli9ad0ric82k56xsbvj"
   },
   "stable": {
    "version": [
@@ -68661,11 +68815,11 @@
   "repo": "leon-barrett/just-ts-mode.el",
   "unstable": {
    "version": [
-    20241014,
-    2252
+    20250328,
+    2115
    ],
-   "commit": "acb598f1edabae9f679a507c8e22c21b3f2da132",
-   "sha256": "0v9pgnlz7xm0kigpq3ymalx0jay1553rl3yra0fmggykmqi9gi17"
+   "commit": "9660d8f7ed48351ca594316d665f9cbbed803388",
+   "sha256": "1821xdznd1mh30nz5hj889shd0i28h545l2yjwgyiji9rgvdcbwi"
   }
  },
  {
@@ -69323,8 +69477,8 @@
   "repo": "jinnovation/kele.el",
   "unstable": {
    "version": [
-    20250112,
-    2243
+    20250318,
+    226
    ],
    "deps": [
     "async",
@@ -69336,8 +69490,8 @@
     "s",
     "yaml"
    ],
-   "commit": "1d23e6a18a031466a2c41f72d0e2f67b5cc45373",
-   "sha256": "1vhhjy7wz6cazi4qfnraxl6km611cyb9gfynya2hmpmjkhdmg7b2"
+   "commit": "9ad25a31103c6deea2dbea86f1f5f752cac3d622",
+   "sha256": "0b04dxzxnvh33zixvba7axdkwrw83688392h69gcn80bcamakj52"
   },
   "stable": {
    "version": [
@@ -69405,20 +69559,20 @@
   "repo": "emacsorphanage/key-chord",
   "unstable": {
    "version": [
-    20240910,
-    1441
+    20250330,
+    2011
    ],
-   "commit": "fc75b1451759121601110da8ddfadcf5156318af",
-   "sha256": "1ikg1kfyb8rgms5yvvg4117kmzw2jlq8h1wyq2l93my99c5qwm2g"
+   "commit": "cb646e815c61f253ad9fdfbe058049dda4e2b32b",
+   "sha256": "1lr5vgkcn13vq0lhyxl4lvwqnmvyf3kk5fs705qrv56l2hl4k2rm"
   },
   "stable": {
    "version": [
     0,
-    7,
-    1
+    8,
+    2
    ],
-   "commit": "fc75b1451759121601110da8ddfadcf5156318af",
-   "sha256": "1ikg1kfyb8rgms5yvvg4117kmzw2jlq8h1wyq2l93my99c5qwm2g"
+   "commit": "cb646e815c61f253ad9fdfbe058049dda4e2b32b",
+   "sha256": "1lr5vgkcn13vq0lhyxl4lvwqnmvyf3kk5fs705qrv56l2hl4k2rm"
   }
  },
  {
@@ -69660,11 +69814,11 @@
   "repo": "Boruch-Baum/emacs-keypress-multi-event",
   "unstable": {
    "version": [
-    20190109,
-    530
+    20250313,
+    1648
    ],
-   "commit": "9de65a27e10d8ae47aa6d28c02c3eb82ee8c0b2e",
-   "sha256": "1ybbayxfix63rwc8p5kl4wxxlk6vg53abw40fqrlkbc6qrr7nm5c"
+   "commit": "8c31b75f6ef4d81d5625e91a4130e204bfd02dd3",
+   "sha256": "1yd23idzczxi0wmbj70qfkypqjzfaq3ibx1y2k9y2hqs411d8nwp"
   },
   "stable": {
    "version": [
@@ -69876,28 +70030,28 @@
   "repo": "khoj-ai/khoj",
   "unstable": {
    "version": [
-    20250218,
-    1324
+    20250329,
+    1300
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "0016fe06c96c9e09e6d411a9d3219d290bd34757",
-   "sha256": "02rfmh0mazixzf6i777zpz188c42p79ql74jd72y9gnf9c361b1x"
+   "commit": "713ba06a8d8d11eea02b57d412bfa73884b06883",
+   "sha256": "1n9crapzmcpr6m3znrmii0gm6z1cay9qpdd7b8s2c2n9y69c6fwy"
   },
   "stable": {
    "version": [
     1,
-    36,
-    6
+    38,
+    0
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "0016fe06c96c9e09e6d411a9d3219d290bd34757",
-   "sha256": "02rfmh0mazixzf6i777zpz188c42p79ql74jd72y9gnf9c361b1x"
+   "commit": "713ba06a8d8d11eea02b57d412bfa73884b06883",
+   "sha256": "1n9crapzmcpr6m3znrmii0gm6z1cay9qpdd7b8s2c2n9y69c6fwy"
   }
  },
  {
@@ -70598,8 +70752,8 @@
   "repo": "kubernetes-el/kubernetes-el",
   "unstable": {
    "version": [
-    20250310,
-    1057
+    20250330,
+    1936
    ],
    "deps": [
     "dash",
@@ -70610,8 +70764,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "c8a2cceaf328213faa5fc00af758ba395488384d",
-   "sha256": "1m8avcjy64qlqrd0qrz8ffbhzn723icshf010isqm99r5404d2ja"
+   "commit": "938ef502414d093de827bf7f11bdb30843878a37",
+   "sha256": "1z0cadv3kyw3drd971zqisk4qw5hm1y9lwbs9g4g5626ys13wl5r"
   },
   "stable": {
    "version": [
@@ -70943,16 +71097,16 @@
   "repo": "Deducteam/lambdapi",
   "unstable": {
    "version": [
-    20250220,
-    1613
+    20250326,
+    1855
    ],
    "deps": [
     "eglot",
     "highlight",
     "math-symbol-lists"
    ],
-   "commit": "17279fb3a820ea2181a8296debcdd4e6dfc72024",
-   "sha256": "1lj8ifw8cymyxskv4w18pk5magj79rv1q9f0w75mwrs6mbm5fnj6"
+   "commit": "52f444984e3fd435f9fc598182e73c67290d2a6b",
+   "sha256": "1643ji8xz9spc7iv7r6iiqywbmnpqp8z8x6fahlgcqwc7ik7h61s"
   },
   "stable": {
    "version": [
@@ -71915,11 +72069,11 @@
   "repo": "ledger/ledger-mode",
   "unstable": {
    "version": [
-    20250313,
-    459
+    20250317,
+    529
    ],
-   "commit": "0365501aeaffdd8955f4cad25c9eaf3bee30efe5",
-   "sha256": "1q4sn6xisgq0pyp26j5fj3r69blh7v5vfazwpfryrrlr78s8ni5y"
+   "commit": "d9b664820176bf294fbca5ee99c91920862cf37d",
+   "sha256": "1nvnx28b6xwwqfpswr0hiszc38znr5x56q9aplgnf8n3p3mvash5"
   },
   "stable": {
    "version": [
@@ -71954,32 +72108,30 @@
   "repo": "kaiwk/leetcode.el",
   "unstable": {
    "version": [
-    20250312,
-    806
+    20250314,
+    1045
    ],
    "deps": [
     "aio",
     "log4e",
     "s"
    ],
-   "commit": "b0c466fa58254ee7396ae23310d718fc14a6b3df",
-   "sha256": "05zk1fwcclk74658m3r9igsada1fjyk681pc3x4jkqlwqijbzxsh"
+   "commit": "f61ad97ccf9199de82b9e7d0551c1b14c9337409",
+   "sha256": "163z96ks5hib4dqzy7ms8b6inm0sydqjwsn5v67c5c705nhjihjk"
   },
   "stable": {
    "version": [
     0,
     1,
-    27
+    28
    ],
    "deps": [
     "aio",
-    "dash",
-    "graphql",
     "log4e",
-    "spinner"
+    "s"
    ],
-   "commit": "b95221179bd51b43bb2c5e810e1a2de88ef54d82",
-   "sha256": "1gmap7472cakcigibydgg0zjd5yha4dp22w0ffqk6zl4qrh7hcdb"
+   "commit": "02eb6ff9c75ba8f0a7196f34665e9ed43c4d7598",
+   "sha256": "1hzay0gjykzcp6n59ymbrmla4df79xaga0zhypgflabglmkdnz49"
   }
  },
  {
@@ -73415,11 +73567,11 @@
   "repo": "countvajhula/lithium",
   "unstable": {
    "version": [
-    20250305,
-    2355
+    20250403,
+    156
    ],
-   "commit": "4618600e9443dabf5f9d3856a78645a2099f5987",
-   "sha256": "011hfn1y929r6wg1ld4v3vn9i46cis80pzvc98yp62cxd4145ccn"
+   "commit": "a99437f46b5b823082e2fe4570911dd6cb06ef23",
+   "sha256": "1070xp3dwl0ns2wp4bd98yw4qv9f0n7q48i7q0n2y890505jarvw"
   }
  },
  {
@@ -73600,26 +73752,26 @@
   "repo": "tarsius/llama",
   "unstable": {
    "version": [
-    20250312,
-    1428
+    20250314,
+    2009
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ff77af7c5df678041aebb48497418ff8af0acefc",
-   "sha256": "1a43lm4i7lppigi9mk9alylm3vganqn8prfx7dxiagxdrifif58k"
+   "commit": "48e5bc4919a4a29665362832d59ade8e248b0c3e",
+   "sha256": "0agn4n744fzf1f5i22448p1r7njd0kyxzs763gvml588r2ql2ja5"
   },
   "stable": {
    "version": [
     0,
     6,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c1b320d6308a68d8841116745310cc55ac5ce74b",
-   "sha256": "0pa7sdj7rxj8hr3r2lcwz3z04b8b9k61d9j9a7qr1n3n9x9krdjd"
+   "commit": "48e5bc4919a4a29665362832d59ade8e248b0c3e",
+   "sha256": "0agn4n744fzf1f5i22448p1r7njd0kyxzs763gvml588r2ql2ja5"
   }
  },
  {
@@ -74065,16 +74217,16 @@
   "repo": "doublep/logview",
   "unstable": {
    "version": [
-    20250306,
-    1331
+    20250401,
+    1723
    ],
    "deps": [
     "compat",
     "datetime",
     "extmap"
    ],
-   "commit": "cd990bf63785897bfdfa0ec954db986f0361449f",
-   "sha256": "1zxsyx61nh2x1lx55k1w0w3cj0p541dwc5i5pps7qfwqa0184f22"
+   "commit": "649d878f7e2aad0f938b2cf0a870f1968b4d5e30",
+   "sha256": "0jd9ym4hlj699a021xy3fhk2wr2pfkskw72ifzh5q50bz1nmiy3s"
   },
   "stable": {
    "version": [
@@ -74838,8 +74990,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20250312,
-    2052
+    20250331,
+    802
    ],
    "deps": [
     "dash",
@@ -74850,8 +75002,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "d3110e3d7dfcae2340353e30c523153ab9c1f347",
-   "sha256": "0a73pnm5x1jcx966img8s6w7mps6sgldamjy98j38j7bhimgb6lw"
+   "commit": "7c0df125c19536646634dca9e27ecb3705db7521",
+   "sha256": "018w5356xaaw0q7r073gsgh3cy6i1chawc3qq82k3xlpylzflfly"
   },
   "stable": {
    "version": [
@@ -75197,8 +75349,8 @@
   "repo": "emacs-lsp/lsp-treemacs",
   "unstable": {
    "version": [
-    20250301,
-    131
+    20250328,
+    1727
    ],
    "deps": [
     "dash",
@@ -75207,8 +75359,8 @@
     "lsp-mode",
     "treemacs"
    ],
-   "commit": "2495abd9df2f19335b4a280d9db641e02e2ddcfa",
-   "sha256": "1xnj2kjiwwy4pdaif2yp7n1iirmgpdmi5w9ala0hmqki4yi5rgcc"
+   "commit": "312dee2b3ab776868c2b367d0ac15259689d981a",
+   "sha256": "043zqbx1y98bp9n6cq3cmm490rlhcj35mnm7jf52bny17fldchap"
   },
   "stable": {
    "version": [
@@ -75624,14 +75776,14 @@
   "repo": "amake/macports.el",
   "unstable": {
    "version": [
-    20250128,
-    148
+    20250320,
+    2309
    ],
    "deps": [
     "transient"
    ],
-   "commit": "e80b6a523e49b6e15390ee00745035a4d87aea60",
-   "sha256": "0chnnjzjz62fdwcjpix142ssw1nv879qwjczkmlxd77sfbcxjknf"
+   "commit": "e29f7ac8c17cfa04bb81c9f721f4a713709fe865",
+   "sha256": "13axnbqm2qdcldhz9mhvqfy3b5k6mg31jr0w63h3sxpm41ig8xcy"
   }
  },
  {
@@ -75791,21 +75943,21 @@
  },
  {
   "ename": "magik-mode",
-  "commit": "6f0cac5a5c86d160012cbb19608ad67c97afb9f1",
-  "sha256": "01zsjzxmax65a89x78cvi4ff0dxk1p9jlil0dhn3z2g8z92zhwvv",
+  "commit": "0a0a3425d94f48d9804478c0d1a2d77f41c6d6b9",
+  "sha256": "0i1y6kjsmi5q5jzf51srb1wm544xw8b5glgn48cmyzria277rygg",
   "fetcher": "github",
   "repo": "roadrunner1776/magik",
   "unstable": {
    "version": [
-    20250312,
-    815
+    20250402,
+    1954
    ],
    "deps": [
     "compat",
     "yasnippet"
    ],
-   "commit": "0c5131285845c7147b41dc5bd04372c71b690684",
-   "sha256": "0wkvvdnpaa9079sdv0x3l3l56mhisnklp39mngk30hs7833fnpzq"
+   "commit": "38cbfd51fa9276ee4aff51c0996efb0872855ac9",
+   "sha256": "025d3216irm0yghkmqzwnp5kdnmrw1pwxzb4bphk3dlnwz9wq9dy"
   },
   "stable": {
    "version": [
@@ -75828,8 +75980,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20250312,
-    1432
+    20250401,
+    1753
    ],
    "deps": [
     "compat",
@@ -75839,14 +75991,14 @@
     "transient",
     "with-editor"
    ],
-   "commit": "ed4fa09eeeb531c0cfc3c7bf713d3929c2b2107d",
-   "sha256": "06lshr77f3avgryc1pryiadhayxb3djw8rcvb8qj35g66rpdr6jl"
+   "commit": "bf58615a033b8c827bf630962531c67539789215",
+   "sha256": "0k15p39r5jikin86r5wsf5z9jsaica01f4s4sbwczikjjpfpq9r8"
   },
   "stable": {
    "version": [
     4,
     3,
-    1
+    2
    ],
    "deps": [
     "compat",
@@ -75856,8 +76008,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "28d272ce0bcecc2e312d22ed15a48ad4cea564eb",
-   "sha256": "07harzpyqrskx4xslj4xa1w1d0sza13zw5z0nam9kagi72cklvjv"
+   "commit": "bf58615a033b8c827bf630962531c67539789215",
+   "sha256": "0k15p39r5jikin86r5wsf5z9jsaica01f4s4sbwczikjjpfpq9r8"
   }
  },
  {
@@ -76149,16 +76301,48 @@
   "repo": "douo/magit-gptcommit",
   "unstable": {
    "version": [
-    20250216,
-    922
+    20250327,
+    139
    ],
    "deps": [
     "dash",
     "llm",
     "magit"
    ],
-   "commit": "f943440459eebec979defe4161d7505fb76f4675",
-   "sha256": "1vb361dxjgmh76hryviprvmy3djm2dj723f8sipfbshgrgqwpsl8"
+   "commit": "bd8b2ba558d0a6c44209488404755889d02c1b80",
+   "sha256": "1i82gqdcv30av538cxz927jc7kj5r0c1fq7xbx2iz7gyks93r9sv"
+  }
+ },
+ {
+  "ename": "magit-ido",
+  "commit": "766d5c6e7f8f3f785c2e6ea81bf12951ad0c52f7",
+  "sha256": "01vskbslzkqrznnaksrmlmfsij5ac58j6fmnpiaic58cjmbn8b50",
+  "fetcher": "github",
+  "repo": "emacsorphanage/magit-ido",
+  "unstable": {
+   "version": [
+    20250330,
+    1737
+   ],
+   "deps": [
+    "ido-completing-read+",
+    "magit"
+   ],
+   "commit": "2b94abf65a208e4c844d046217350efbf77cf582",
+   "sha256": "094j6k1cr3v4nbmy464mn3hpw58x02zjj835mqb0crl8vvxmgdpg"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "deps": [
+    "ido-completing-read+",
+    "magit"
+   ],
+   "commit": "2b94abf65a208e4c844d046217350efbf77cf582",
+   "sha256": "094j6k1cr3v4nbmy464mn3hpw58x02zjj835mqb0crl8vvxmgdpg"
   }
  },
  {
@@ -76261,17 +76445,18 @@
   "repo": "emacsorphanage/magit-p4",
   "unstable": {
    "version": [
-    20220822,
-    2022
+    20250323,
+    2202
    ],
    "deps": [
     "cl-lib",
     "magit",
-    "magit-popup",
-    "p4"
+    "p4",
+    "transient",
+    "with-editor"
    ],
-   "commit": "0fd0f882eb14510714393c15c2ccb8d2c259f01e",
-   "sha256": "0wdclkkqlfswqbsg8ld1gqji1rnxpl8s00ym7imgqdf1is961qj1"
+   "commit": "3a26854f60293d85501d2ee99a54d42ae2e16f98",
+   "sha256": "0kn7l90bwkj3a7jjfwl1wqm3y7008bpagyi98p4q7x2adgybdwwr"
   },
   "stable": {
    "version": [
@@ -76383,30 +76568,30 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20250307,
-    1739
+    20250401,
+    1753
    ],
    "deps": [
     "compat",
     "llama",
     "seq"
    ],
-   "commit": "3f79700f1b9a6f5f6fd6a77fd1e812c1b8e6463b",
-   "sha256": "0hm4wcnr9ybsll507xdhmprb2in93pdn2mw9a1zf7cfvr4ygk0yg"
+   "commit": "bf58615a033b8c827bf630962531c67539789215",
+   "sha256": "0k15p39r5jikin86r5wsf5z9jsaica01f4s4sbwczikjjpfpq9r8"
   },
   "stable": {
    "version": [
     4,
     3,
-    1
+    2
    ],
    "deps": [
     "compat",
     "llama",
     "seq"
    ],
-   "commit": "28d272ce0bcecc2e312d22ed15a48ad4cea564eb",
-   "sha256": "07harzpyqrskx4xslj4xa1w1d0sza13zw5z0nam9kagi72cklvjv"
+   "commit": "bf58615a033b8c827bf630962531c67539789215",
+   "sha256": "0k15p39r5jikin86r5wsf5z9jsaica01f4s4sbwczikjjpfpq9r8"
   }
  },
  {
@@ -77164,25 +77349,25 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20250203,
-    1018
+    20250317,
+    1632
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a527fb03b76a2bce1e360c6e73a095e06922c3f3",
-   "sha256": "0q6n426yplj6iijsfx11lnlaz4l5iddav2dxml1p2zxvc4k2njy5"
+   "commit": "c51fd9e4d4258543e0cd8dedda941789163bec5a",
+   "sha256": "00dzckksfzvwjdy3v1g71nvkxnnpw2bmh8bmhf56qn3nzfj2yr89"
   },
   "stable": {
    "version": [
-    1,
-    8
+    2,
+    0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "006a7cd0a14dd651dcff65ed96c0d52d2067b8c1",
-   "sha256": "12kg0zd1zw2rc3pxi655gh37bxbbkpmdb05yi77rdccl8gh9jwry"
+   "commit": "c51fd9e4d4258543e0cd8dedda941789163bec5a",
+   "sha256": "00dzckksfzvwjdy3v1g71nvkxnnpw2bmh8bmhf56qn3nzfj2yr89"
   }
  },
  {
@@ -77306,11 +77491,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20250310,
-    417
+    20250402,
+    452
    ],
-   "commit": "dd2cb2cdcd6594c3663cda20b465f09c773fcc90",
-   "sha256": "16myq0adw6n38qlai7zzmrln5ckdhv668nyg52mkdyr5hamcpwp0"
+   "commit": "9d2850ed58719778d3e76411242d112e54998fd3",
+   "sha256": "1m7g12h94bv4m9fbcxa8q4kf81npniqka2mym6cgcbp8s896a783"
   },
   "stable": {
    "version": [
@@ -77666,30 +77851,28 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20250305,
-    2104
+    20250330,
+    1519
    ],
    "deps": [
     "persist",
-    "request",
     "tp"
    ],
-   "commit": "fd59828c89e808d0a6d0d9abab8e830df494b515",
-   "sha256": "1wc3y3pwg9xc27fa6xc2bcv809rxcbjy372r998wl95a81apx32g"
+   "commit": "163ba2b0b89a292b99bff0f574f5584ec888469a",
+   "sha256": "1j4n6ipiahxk6v84dnsrcpzaqsd4v9q2mviqkznm189cp98h6zxk"
   },
   "stable": {
    "version": [
-    1,
-    1,
-    12
+    2,
+    0,
+    0
    ],
    "deps": [
     "persist",
-    "request",
     "tp"
    ],
-   "commit": "fd59828c89e808d0a6d0d9abab8e830df494b515",
-   "sha256": "1wc3y3pwg9xc27fa6xc2bcv809rxcbjy372r998wl95a81apx32g"
+   "commit": "163ba2b0b89a292b99bff0f574f5584ec888469a",
+   "sha256": "1j4n6ipiahxk6v84dnsrcpzaqsd4v9q2mviqkznm189cp98h6zxk"
   }
  },
  {
@@ -77827,11 +78010,11 @@
   "repo": "mathworks/Emacs-MATLAB-Mode",
   "unstable": {
    "version": [
-    20241208,
-    1657
+    20250401,
+    1401
    ],
-   "commit": "935137844e16551a5369f928d2591556be7fb9c2",
-   "sha256": "0gwr1f5mmzgznpvki9nri6lm4lj3qxlv40hsbsjgvmk1921xs6xd"
+   "commit": "8686c85cf376f90549d3aaf8478ed381f22282aa",
+   "sha256": "02zfp0j562rcydkfb3l49jlrjnqmc4wknyax6nwmy5xzd0hb65pr"
   },
   "stable": {
    "version": [
@@ -78421,11 +78604,11 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20250201,
-    1911
+    20250317,
+    2300
    ],
-   "commit": "0314cd1bc661c8900bae5ef65d55f67a9ddc7193",
-   "sha256": "0knd02sx26cv76lci2w63fzvmvql30i052y2c15j1c9lhn7nz3pq"
+   "commit": "a7edff29d01195580c8ef723c2ab374b19552a5e",
+   "sha256": "0ijhf4if1a14ascprk9pa7wf4y97dx4vx0wg5iy1ppcxi96sx0d5"
   },
   "stable": {
    "version": [
@@ -78445,14 +78628,14 @@
   "repo": "skissue/meow-tree-sitter",
   "unstable": {
    "version": [
-    20241124,
-    2224
+    20250314,
+    1730
    ],
    "deps": [
     "meow"
    ],
-   "commit": "d8e80d5ab97c85340b21be125f1e17edec2f21dd",
-   "sha256": "13r4s6nr0p5fj38swrgz5hnd12cazyigligr18ikwc6sxzz9yj9z"
+   "commit": "3d578e0296a430f6f9d8a058ae7b3e3202422f5f",
+   "sha256": "0ccvvckrwz9z1phh3jrfl7d9pq07mmzczg23m3yb9i925zmgazr2"
   },
   "stable": {
    "version": [
@@ -79248,14 +79431,14 @@
   "repo": "countvajhula/mindstream",
   "unstable": {
    "version": [
-    20250307,
-    1736
+    20250330,
+    201
    ],
    "deps": [
     "magit"
    ],
-   "commit": "ccd154e861223378c59b346319498df327301704",
-   "sha256": "03bnskwaz76f56rzk9j2rn2xh9dbqgkdzfgrx42nrxp24ssry9sl"
+   "commit": "5ebd1846e67cb7cb8480511825cf76269aa32d00",
+   "sha256": "10j10wga3yimg9rgn35h1rj04ziyyk8z97ap0xzjq27w1np5d1md"
   },
   "stable": {
    "version": [
@@ -79685,28 +79868,28 @@
   "repo": "milanglacier/minuet-ai.el",
   "unstable": {
    "version": [
-    20250310,
-    1934
+    20250401,
+    1535
    ],
    "deps": [
     "dash",
     "plz"
    ],
-   "commit": "fffbb3a39a996fabb65b8f06ab5422bb53c500cd",
-   "sha256": "0cq06rmm7j3xxfvsnb5s69byna3pwljcgp7bklfqm395h2d39wyr"
+   "commit": "78175bf60b4536ef1d64a0c7405fb575d4ef8f66",
+   "sha256": "1dcc1fdbpkzcd39sxz2dglah2zy6953w8plkaw6cx239g5dmhll9"
   },
   "stable": {
    "version": [
     0,
-    4,
-    4
+    5,
+    0
    ],
    "deps": [
     "dash",
     "plz"
    ],
-   "commit": "fffbb3a39a996fabb65b8f06ab5422bb53c500cd",
-   "sha256": "0cq06rmm7j3xxfvsnb5s69byna3pwljcgp7bklfqm395h2d39wyr"
+   "commit": "bb1bff593496713ea7be99ea25060087905378dd",
+   "sha256": "1fb9azpxpayx99045ih85hrp377kyndhd4js8zmnkj24xbmin4iw"
   }
  },
  {
@@ -79788,11 +79971,11 @@
   "repo": "szermatt/mistty",
   "unstable": {
    "version": [
-    20250311,
-    2051
+    20250401,
+    1512
    ],
-   "commit": "d7f0b02575e640a724caf26bad2f076ce0d9614d",
-   "sha256": "02af8bd0bhz8n1s7amrnwkxyrwavxaf42gwvrdpzdggcrdf2nv9j"
+   "commit": "37124e957ebc442b7a91de681f913007956aaa7b",
+   "sha256": "01db57s23jl9pqg4vwfbr8d0v51ifpcibym4isxaqqnw9rr6h4gm"
   },
   "stable": {
    "version": [
@@ -80383,15 +80566,15 @@
   "repo": "damon-kwok/modern-sh",
   "unstable": {
    "version": [
-    20211101,
-    1001
+    20250320,
+    858
    ],
    "deps": [
     "eval-in-repl",
     "hydra"
    ],
-   "commit": "8ebebe77304aa8170f7af809e7564c79d3bd45da",
-   "sha256": "00ixkd1586xv7707a1gpshml221wmnv92d3dyk1fzzxvws39zvdg"
+   "commit": "65bc75828f7d13af713f1a728c038e2915944cd3",
+   "sha256": "0dgsn405dk8lxhzm497visz9n0yyn261zxvk7lj7fyk7i2s983xs"
   }
  },
  {
@@ -80441,11 +80624,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20250220,
-    647
+    20250327,
+    843
    ],
-   "commit": "f3cd4d6983566dab0ef3bcddf812cfd565d00d08",
-   "sha256": "1w0hkbpcy08n6czrxmw1v4cr4pfh84brjiiaxl6dnwi525l70b6p"
+   "commit": "55609222f9817f7f76f5832d87e95ac11bba9a86",
+   "sha256": "14w3g3yhlib0piq9k0lclrbdj9dns9mxsgkg9qz5kxmy21phr3wa"
   },
   "stable": {
    "version": [
@@ -80833,11 +81016,11 @@
   "repo": "takaxp/moom",
   "unstable": {
    "version": [
-    20240802,
-    800
+    20250327,
+    141
    ],
-   "commit": "b90adeff532b39568a84f04f72a1eb60dbe4b175",
-   "sha256": "1flsbrw431jd2gqnhw3hddgy5vgp1vm7vqr4617rr6hdiscgx6kd"
+   "commit": "127563df03abad087b68478bb57ee016dd50bede",
+   "sha256": "1fpbjywb5bq6b3an0y0vkd2x27ldxlpsf31g8yqf9c8ppwj1lyhi"
   },
   "stable": {
    "version": [
@@ -80930,20 +81113,20 @@
   "repo": "tarsius/morlock",
   "unstable": {
    "version": [
-    20250312,
-    1417
+    20250314,
+    2018
    ],
-   "commit": "64946a45e9bf02abf9cb39ca3aed98af98e82824",
-   "sha256": "0rkkx0f3lgk64mc5jmrmqil71nqhmsqiszmw5p6synqpk4gbvqaf"
+   "commit": "7f60075bd928948a7c6901a52b560d7e05a688ef",
+   "sha256": "0v8fxlaq95s2hrxi72y3dqcl9nd21jw56lpmdwkmcqjn8rialcas"
   },
   "stable": {
    "version": [
     2,
-    0,
-    1
+    1,
+    0
    ],
-   "commit": "538ce842358172b97fc5028b6faa6fdf2549f0c3",
-   "sha256": "1gmnx2s4qjcbfkhpnvhpc9833ibkb2wkj4jgdkw7i4hda63as4d9"
+   "commit": "7f60075bd928948a7c6901a52b560d7e05a688ef",
+   "sha256": "0v8fxlaq95s2hrxi72y3dqcl9nd21jw56lpmdwkmcqjn8rialcas"
   }
  },
  {
@@ -83043,11 +83226,11 @@
   "repo": "skeeto/nasm-mode",
   "unstable": {
    "version": [
-    20240610,
-    1505
+    20250320,
+    1646
    ],
-   "commit": "7079eb4ce14d94830513facf9bf2fca9e030a4d1",
-   "sha256": "1dacd8yvbl6arvrxwdjws42nnvwflvwxz366y295izf00pl0knaj"
+   "commit": "4e670f6dededab858251670aa5459c950f78d867",
+   "sha256": "12ynvw6l1a9n8x1q4fpm0fz15zf2vp3jibsq5z8si1czgkz0cw97"
   },
   "stable": {
    "version": [
@@ -83362,11 +83545,11 @@
   "repo": "rainstormstudio/nerd-icons.el",
   "unstable": {
    "version": [
-    20250308,
-    1335
+    20250324,
+    147
    ],
-   "commit": "43178575201e3d2ef8c4a507ed4c281b0936f39a",
-   "sha256": "1hvnl3xpn5d3pg6i1minzv6sjc9dahs2snzlsy76wvwf4kcjf9z5"
+   "commit": "14f7278dd7eb5eca762a6ff32467c72c661c0aae",
+   "sha256": "1r5wj13k6khlmkn5wy2q2n674bc551rpxn04x46j0brzgmd85k7g"
   },
   "stable": {
    "version": [
@@ -83405,26 +83588,26 @@
   "repo": "LuigiPiucco/nerd-icons-corfu",
   "unstable": {
    "version": [
-    20250226,
-    1715
+    20250319,
+    2322
    ],
    "deps": [
     "nerd-icons"
    ],
-   "commit": "13166345b290d6c6a2ac6ba94a8d28ec3bb58c67",
-   "sha256": "0ah215zl9f867n4wlim4f8b1lm33xpr3vz3c06pbaznnp9ym18ka"
+   "commit": "55b17ee20a5011c6a9be8beed6a9daf644815b5a",
+   "sha256": "0h2iphhsag77f14nj95fhkz7yv2ql94acj0c835x2ypkprqrs86w"
   },
   "stable": {
    "version": [
     0,
     5,
-    0
+    1
    ],
    "deps": [
     "nerd-icons"
    ],
-   "commit": "13166345b290d6c6a2ac6ba94a8d28ec3bb58c67",
-   "sha256": "0ah215zl9f867n4wlim4f8b1lm33xpr3vz3c06pbaznnp9ym18ka"
+   "commit": "55b17ee20a5011c6a9be8beed6a9daf644815b5a",
+   "sha256": "0h2iphhsag77f14nj95fhkz7yv2ql94acj0c835x2ypkprqrs86w"
   }
  },
  {
@@ -83966,11 +84149,11 @@
   "repo": "mrcnski/nimbus-theme",
   "unstable": {
    "version": [
-    20250307,
-    659
+    20250327,
+    1319
    ],
-   "commit": "6a0b5a9d70a1067df5ada409584952f7e465b947",
-   "sha256": "1xx1njb7h1y9ixr4dm9kywx1g3db37bn46xg8cg2il475hldk0ax"
+   "commit": "cb52913a6875df509f3ac8f2302f869abd65f670",
+   "sha256": "14fiqll57y04qb4phkjvwga2vypla0xs84m0g488hnz7gzlmxhpx"
   },
   "stable": {
    "version": [
@@ -84433,26 +84616,26 @@
   "repo": "emacscollective/no-littering",
   "unstable": {
    "version": [
-    20250304,
-    1951
+    20250401,
+    1510
    ],
    "deps": [
     "compat"
    ],
-   "commit": "de767a4952b2375a2ce1a2f7fe17a417bfbf512e",
-   "sha256": "0cxxkc55jd7mzsdk873jyv0pfj9bzvy7mfyas0mg5kn6g35zh968"
+   "commit": "ea15b1c607d4036ce37326bd5b4b2f4291ddfd60",
+   "sha256": "0bfyd276v32yflxd1ad3x5rlndmw3fk7z4q0p79ff09m993fsb54"
   },
   "stable": {
    "version": [
     1,
     7,
-    5
+    6
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0c119d46cce5c018e162fae4b36fd95ef26a76ac",
-   "sha256": "1qr0spndzv03h0lcs2bjajadp9rg7clm506bnwbcqwfqxz9cxnvx"
+   "commit": "ea15b1c607d4036ce37326bd5b4b2f4291ddfd60",
+   "sha256": "0bfyd276v32yflxd1ad3x5rlndmw3fk7z4q0p79ff09m993fsb54"
   }
  },
  {
@@ -84626,14 +84809,14 @@
   "repo": "lxsameer/noether",
   "unstable": {
    "version": [
-    20250309,
-    1704
+    20250320,
+    1847
    ],
    "deps": [
     "posframe"
    ],
-   "commit": "0a32429a6cf4c0f3f8157a16f778a7996a85e189",
-   "sha256": "00mfqph58022ykfakgvs4qfg1ywignprhfpw45lfrjhf5k670xlv"
+   "commit": "c7b85569181f351ae03c4f4d3f622549332534cd",
+   "sha256": "0klzd6aykyzglrxq2l4cs2nad8njfwvipr1g729jxy8gq8gr09yk"
   }
  },
  {
@@ -84929,20 +85112,19 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20250218,
-    1254
+    20250320,
+    1017
    ],
-   "commit": "0e10ca3a625c25c0238ecca2767aab7035b88a22",
-   "sha256": "0h46qgyr5c6g3ylgxcxgjynf0bf51sf6738fpy0bc3n88y87pzph"
+   "commit": "dfc800c26e7bee1e42a8d96c300508ed9d5a109b",
+   "sha256": "0fcqddvb168bw3s62f0cbq8macm3fzi225mh5n0q8dwjxw7krx1m"
   },
   "stable": {
    "version": [
     0,
-    38,
-    3
+    39
    ],
-   "commit": "d0469c5b4c6ed9188b96b12363fced45291813fd",
-   "sha256": "0y9fmd8qaybs3i6xndsmq9f5iskdc852i2bq442k7iyjgj3gw8rd"
+   "commit": "a5214eabb63ba78b84f4563942de1aa8763f0914",
+   "sha256": "1qq9bwhxrklkjysilmjmhzdwhxprc440krvml15mv8rind9xjll4"
   }
  },
  {
@@ -85727,6 +85909,24 @@
    "sha256": "159cjalj49w9kj603lqkxjchpq3zvlqssdi0nijwddsdf9qsd3sy"
   }
  },
+ {
+  "ename": "ob-aider",
+  "commit": "e86bbaabef311af57eb4279d02a1cf56117b71a4",
+  "sha256": "1p5j7jhcdy479s6n8vydm486f5nv9qilz6fg1id0naqhm581kskx",
+  "fetcher": "github",
+  "repo": "localredhead/ob-aider.el",
+  "unstable": {
+   "version": [
+    20250325,
+    1918
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "f611b0e733323c04bbbcab710a78a87f47e5fc74",
+   "sha256": "0axzf6cccbpmks62kdw73y000bv1vbz118mxrm4sq1n0sk5c7nxh"
+  }
+ },
  {
   "ename": "ob-applescript",
   "commit": "23b075774be913539c3f057dcb7f24fbc05c37a4",
@@ -85776,24 +85976,6 @@
    "sha256": "10x4hxrjm4pr6vg42a961h9ilqzyd0l0fv7fsbq9clxi439f1nd6"
   }
  },
- {
-  "ename": "ob-axiom",
-  "commit": "8b4c6b03c5ff78ce327dcf66b175e266bbc53dbf",
-  "sha256": "17qh4hsr3aw4d0p81px3qcbax6dv2zjhyn5n9pxqwcp2skm5vff5",
-  "fetcher": "git",
-  "url": "https://bitbucket.org/pdo/axiom-environment",
-  "unstable": {
-   "version": [
-    20220612,
-    1535
-   ],
-   "deps": [
-    "axiom-environment"
-   ],
-   "commit": "01d88daa0c864af9918db5a147fbb5e435dec199",
-   "sha256": "03cxb6zdqmzgjp8r6hcirf8xl772j7xqk2nw17gjkn4xqbwfyn62"
-  }
- },
  {
   "ename": "ob-base64",
   "commit": "d82c7daa606c1c0c2ed4abe7601c16e8b261de12",
@@ -87385,20 +87567,20 @@
   "repo": "tarides/ocaml-eglot",
   "unstable": {
    "version": [
-    20250310,
-    1359
+    20250401,
+    1605
    ],
-   "commit": "52e59e3dba1f8af1e90166c556e6f3b567cd9857",
-   "sha256": "1352ckf64dijgpdmsgqs4mbl7hpd942f2px251br986v7k16vscl"
+   "commit": "049449a28bf8b5be87854df344963865303998ce",
+   "sha256": "0pabbw8kx8f436pmvarlbcky8vfqp2s9hl50bvi363b4sh84vqxg"
   },
   "stable": {
    "version": [
     1,
-    0,
+    1,
     0
    ],
-   "commit": "43e60321cf3b12e7a4137087f8810346e4e1bcfd",
-   "sha256": "04kcs40mizfm792qjqfmabyiapam54vxvsjcc2yyavwrwiz2m94q"
+   "commit": "08b35089c4f3cd1bab18a314b2baa733a0e09e42",
+   "sha256": "0r2y4mfh27lysc77vv3xpaqn25h69j1m7wpa8h37n8dq0pq41746"
   }
  },
  {
@@ -87639,26 +87821,26 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20250220,
-    1248
+    20250324,
+    1446
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "86fb46ae523b1c953af4172fb6b468fd62fa3a71",
-   "sha256": "1w8ryyh6f1imibyvkzipjhfby0jqh5mvihs0kni4l0wwpbjys21k"
+   "commit": "c502603057dea68b4e4e96434bb3b6260456fd6e",
+   "sha256": "0k1h27ach29v5clvfpdgj2q2p5sgcijh0k9ch92zlms197rw57zm"
   },
   "stable": {
    "version": [
     4,
-    28,
-    4
+    30,
+    2
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "414a4627a414f3c499637a4347326b345d0768fb",
-   "sha256": "1w8ryyh6f1imibyvkzipjhfby0jqh5mvihs0kni4l0wwpbjys21k"
+   "commit": "c502603057dea68b4e4e96434bb3b6260456fd6e",
+   "sha256": "0k1h27ach29v5clvfpdgj2q2p5sgcijh0k9ch92zlms197rw57zm"
   }
  },
  {
@@ -87839,20 +88021,20 @@
   "repo": "captainflasmr/ollama-buddy",
   "unstable": {
    "version": [
-    20250312,
-    2035
+    20250401,
+    1942
    ],
-   "commit": "b734f1220973bd54a8e96569bddfc6da55f10f56",
-   "sha256": "1a4ygzn25ghd8997d7l201wz5h6ph2zjchnaaxpfiz14qb64qggf"
+   "commit": "8fa0875eb996e961d1f645f5a875a24ecec727bd",
+   "sha256": "1ycafmfvchq94l0zl53rgwr9rn50vzmw79nh6fx22nsw4mjnnrnp"
   },
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
-   "commit": "2e200f55c893e7b8c24da3c343e753ace7f9df93",
-   "sha256": "055ffm4ipj85fk1lq31gwbqfnimz44b2b1rns326nqfdgqvsvw4p"
+   "commit": "4b5f89f765b8e8465d51efe6062b9242122de189",
+   "sha256": "0mq74zb3jr0i3p9p4qicm31yym0wmq3i846ayg9qb4vdf94amz4l"
   }
  },
  {
@@ -88184,21 +88366,6 @@
    "sha256": "1qk7xcca7inkwmdwcai4j43pb2nr8s89c4s0hjmc1bp3grryqrqj"
   }
  },
- {
-  "ename": "one-themes",
-  "commit": "504fb2fa2fe17eb008f7e9b8f7fb394f4a3ebd28",
-  "sha256": "11c6py5vani2cv4qjvizlzz9xvr5v57qxy1chcxy2lq3jlz1q5w0",
-  "fetcher": "github",
-  "repo": "balajisivaraman/emacs-one-themes",
-  "unstable": {
-   "version": [
-    20200720,
-    1444
-   ],
-   "commit": "16aa7318490c0f47aca328a8c6cfe3267a80bb76",
-   "sha256": "1dyfb0c5pf20fs6jdi7vsj47jzbvciqfm5fypa2m7lf0093sc5ig"
-  }
- },
  {
   "ename": "one-time-pad-encrypt",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -88466,20 +88633,26 @@
   "repo": "danielfleischer/opensub",
   "unstable": {
    "version": [
-    20240501,
-    1946
+    20250329,
+    717
+   ],
+   "deps": [
+    "plz"
    ],
-   "commit": "22cc8ef1e119c3cc5f605ca5be4cf680745c503a",
-   "sha256": "1v7cn4j43xzdwgpn9103bv057n5pmd9yrdvciv3lwz85dqimlp9a"
+   "commit": "d8b11e979897616a661edd22a759e5cb025af356",
+   "sha256": "0qjlikmy4rhn3rg0g1cjq9aad9q83xqq9mnlwjkr6a0f3d33imbn"
   },
   "stable": {
    "version": [
     0,
-    3,
+    4,
     0
    ],
-   "commit": "22cc8ef1e119c3cc5f605ca5be4cf680745c503a",
-   "sha256": "1v7cn4j43xzdwgpn9103bv057n5pmd9yrdvciv3lwz85dqimlp9a"
+   "deps": [
+    "plz"
+   ],
+   "commit": "d8b11e979897616a661edd22a759e5cb025af356",
+   "sha256": "0qjlikmy4rhn3rg0g1cjq9aad9q83xqq9mnlwjkr6a0f3d33imbn"
   }
  },
  {
@@ -88577,25 +88750,25 @@
   "repo": "oantolin/orderless",
   "unstable": {
    "version": [
-    20250201,
-    2341
+    20250316,
+    2046
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c7cb04499d94ee1c17affb29b1cfcd2a45116c97",
-   "sha256": "1g0qf17fmpabmi7ap057fy1rinqvvb0wa7famnakinhxw96l479d"
+   "commit": "254f2412489bbbf62700f9d3d5f18e537841dcc3",
+   "sha256": "1la91fk322n600h4wnavx7a6rdc44mz4v4gg1fb3cpwjsw746sl8"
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
-   "commit": "2b7a1688f24cc8ef5a3c3a6dab8e00d833bcda59",
-   "sha256": "0w7vrhqg3klr0zxnijmfgfgr5nf6z3cmlrbw3qz9y7z2p2ll5w8m"
+   "commit": "254f2412489bbbf62700f9d3d5f18e537841dcc3",
+   "sha256": "1la91fk322n600h4wnavx7a6rdc44mz4v4gg1fb3cpwjsw746sl8"
   }
  },
  {
@@ -90225,6 +90398,21 @@
    "sha256": "05y8k7r9yc8x11v344fnnpc3iq4lcanwhpgy5xnczbbxxlc8x3pk"
   }
  },
+ {
+  "ename": "org-expose-emphasis-markers",
+  "commit": "d789e986057b4b2dfbc0b4c6980d248c705d5214",
+  "sha256": "0p4ms4l6gr9a94vs4yyf9dfc7jgb3jclhcl38mr47w8rmdsn2ww5",
+  "fetcher": "github",
+  "repo": "lorniu/org-expose-emphasis-markers",
+  "unstable": {
+   "version": [
+    20250320,
+    848
+   ],
+   "commit": "79479b72a683faaad01e73ca4ee16deabd11d533",
+   "sha256": "0w65dmm7icyx98vv964frg1zm68y7yz1y85a2vfbksy0y2nic40d"
+  }
+ },
  {
   "ename": "org-fancy-priorities",
   "commit": "712902ae1cf967ceb2052266ed3244e92998f8a7",
@@ -90699,6 +90887,30 @@
    "sha256": "0vjn3n28rwnvgwfd5dcvdyphn0xrbapd45y7mgx8c4dma112r6qj"
   }
  },
+ {
+  "ename": "org-invoice-table",
+  "commit": "7244ee98eea368afe9fe9d09a3a92d46830b1a5c",
+  "sha256": "160y8ikzx0n623wlwc8wg88qv4ga3fl015wl4dy19lflmf51c4mi",
+  "fetcher": "codeberg",
+  "repo": "trevdev/org-invoice-table",
+  "unstable": {
+   "version": [
+    20250330,
+    2308
+   ],
+   "commit": "6bbd8178d8170c4716ef09dae1f8bbf0d181497c",
+   "sha256": "0zg3j2iy5b839751jzpw2z85q2qrj7n33gzxy1qqgpbkh1blhlyb"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    1
+   ],
+   "commit": "fea8084575e82abb024cd7c8cbcc14c7317c962f",
+   "sha256": "0c2vf99d5hz9hs3q4wjg1cayy69m4xgc2fpihhqck3yk1vrs33gl"
+  }
+ },
  {
   "ename": "org-iv",
   "commit": "66dfdd37cd5e58e25d259c5bf925418eb9cd26d0",
@@ -90890,28 +91102,28 @@
   "repo": "gizmomogwai/org-kanban",
   "unstable": {
    "version": [
-    20250312,
-    2032
+    20250329,
+    2201
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "cb96fa3ae526b6b000e279bc8cd650d6d359771b",
-   "sha256": "1f31496pqxx29xmlysw52092bfcw9zkjrf7ds5wdvjiq60qf443c"
+   "commit": "bc7864f2140d3ed510ec0ecd60c6d3d8b8589ea4",
+   "sha256": "0sibmj1phzxa01awb0r32v2s1ysv2nph1zzgkhi3ai5gb47hfqaz"
   },
   "stable": {
    "version": [
     0,
     6,
-    13
+    15
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "cb96fa3ae526b6b000e279bc8cd650d6d359771b",
-   "sha256": "1f31496pqxx29xmlysw52092bfcw9zkjrf7ds5wdvjiq60qf443c"
+   "commit": "bc7864f2140d3ed510ec0ecd60c6d3d8b8589ea4",
+   "sha256": "0sibmj1phzxa01awb0r32v2s1ysv2nph1zzgkhi3ai5gb47hfqaz"
   }
  },
  {
@@ -90984,15 +91196,15 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20250314,
-    2312
+    20250331,
+    814
    ],
    "deps": [
     "nerd-icons",
     "qrencode"
    ],
-   "commit": "a8e4c53b5890780b1ce5ddd2b009c80d94c4378a",
-   "sha256": "1ipv16hcm52ba81rnl9wzvkfsamc1bcv6z0g6x2y9gyl47llvrnr"
+   "commit": "f1047d50c2a13a5a7fd010fc1e6a90e7bbc9f72d",
+   "sha256": "0hqmlzn4c1xlj3c3dwi37hn9ncfqc6h5vah11jsf6l58p3fplrj6"
   },
   "stable": {
    "version": [
@@ -91153,11 +91365,11 @@
   "repo": "org-mime/org-mime",
   "unstable": {
    "version": [
-    20241001,
-    415
+    20250318,
+    2155
    ],
-   "commit": "90aa9081ec00a1705552434cb45ff223aa9f8711",
-   "sha256": "12144hhiygvbx2ws01b47z4wqqd5jfbpxx4cn503mkqwcxzvpvgb"
+   "commit": "9571c148eed5e86fdd54eb6bf2814947c2c745a6",
+   "sha256": "0k001ppva1zyb9aahisk5dwqglyxdr0snwnkbhk14qv2hvfjz9x6"
   },
   "stable": {
    "version": [
@@ -91248,14 +91460,15 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20250311,
-    1701
+    20250326,
+    1539
    ],
    "deps": [
-    "compat"
+    "compat",
+    "org"
    ],
-   "commit": "e7a4c5e4a1d309895c60b3a3b3e62ab1f6a926b4",
-   "sha256": "04bmlwc81d8h8n10xb2nhwmcvn1701nr73hxajl6hasswzqqmh70"
+   "commit": "0e0756f319c637abf424cef96ee35617a7d8c320",
+   "sha256": "1vp6bkkh4bdc3fighhqfv00whaaj580qraay16fg5kgci4rkkh10"
   },
   "stable": {
    "version": [
@@ -91482,30 +91695,30 @@
   "repo": "meedstrom/org-node",
   "unstable": {
    "version": [
-    20250313,
-    1124
+    20250326,
+    1504
    ],
    "deps": [
     "el-job",
     "llama",
     "magit-section"
    ],
-   "commit": "983e0ef82598cad83614f88daa259ed0d14e6419",
-   "sha256": "1ypwwbj8dnjrnvpflv8lfg1dsi5kzrjqgmn1ca2s8naj262dlyw9"
+   "commit": "a6d42efe84f1e3c881c0aeca7521b9f5cba3c3f1",
+   "sha256": "03600cxy8dr2sd49d07v61izxpvdxgfyiangjzkbma4qdpbkmjgh"
   },
   "stable": {
    "version": [
     2,
-    3,
-    2
+    4,
+    1
    ],
    "deps": [
     "el-job",
     "llama",
     "magit-section"
    ],
-   "commit": "983e0ef82598cad83614f88daa259ed0d14e6419",
-   "sha256": "1ypwwbj8dnjrnvpflv8lfg1dsi5kzrjqgmn1ca2s8naj262dlyw9"
+   "commit": "cdd28c693986879e6460535ee8a34d4eeeeef35d",
+   "sha256": "0yvc61ydz8c8wms5pwb14v67da7w4l3xvd5w4x83qf81d9f44w9v"
   }
  },
  {
@@ -91516,8 +91729,8 @@
   "repo": "meedstrom/org-node-fakeroam",
   "unstable": {
    "version": [
-    20250306,
-    2208
+    20250316,
+    1005
    ],
    "deps": [
     "compat",
@@ -91525,8 +91738,8 @@
     "org-node",
     "org-roam"
    ],
-   "commit": "9befbb231df050d31fb8b8d01880668bc90f0799",
-   "sha256": "0m7iijjf58hcx0mz80z6nrwszhqzw8fv0r7q81xg3pfzigc3xr7g"
+   "commit": "fda864320606e1e860b5bd9a6b2b08aec9abc8de",
+   "sha256": "0kf9a3fzczjwc2m1gi1kvmka49rw3682867i1f0xzb63hhdln5pg"
   },
   "stable": {
    "version": [
@@ -92196,28 +92409,28 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20250220,
-    1236
+    20250323,
+    840
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "88e9d9e679e75e40acd93566a27a342437419992",
-   "sha256": "1i7r7i6r1s3bzw2vnmb5j052461n95bdj0kj0k8l9vbrhgs602v3"
+   "commit": "53e9be7d89a4ffd96690271bef0d7d5c58b8eae6",
+   "sha256": "1aj225d59isdpmyzghlb6v6ph54vp4v8cylv0p8wiqrf197fyz58"
   },
   "stable": {
    "version": [
     3,
-    34,
-    2
+    35,
+    0
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "88e9d9e679e75e40acd93566a27a342437419992",
-   "sha256": "1i7r7i6r1s3bzw2vnmb5j052461n95bdj0kj0k8l9vbrhgs602v3"
+   "commit": "53e9be7d89a4ffd96690271bef0d7d5c58b8eae6",
+   "sha256": "1aj225d59isdpmyzghlb6v6ph54vp4v8cylv0p8wiqrf197fyz58"
   }
  },
  {
@@ -92469,29 +92682,28 @@
   "repo": "akirak/org-reverse-datetree",
   "unstable": {
    "version": [
-    20240802,
-    1519
+    20250401,
+    1407
    ],
    "deps": [
     "dash",
     "org"
    ],
-   "commit": "d029e2263de23b19ed89f9757ad69b7cb33bda32",
-   "sha256": "08fh2qmzig3zw5106hhq55847b5cz9l2pl82cqsqbwf93ndflygk"
+   "commit": "4ba47f2cd3a08a032858795fa37416212662b585",
+   "sha256": "0y95im68xgxbfnpslkhmh743fw7dik1dnki1jncw8q6nsx2jkvvy"
   },
   "stable": {
    "version": [
     0,
     4,
-    2,
-    2
+    3
    ],
    "deps": [
     "dash",
     "org"
    ],
-   "commit": "3ac9b35ebe872f5a619f2e6abe281df66ebbcfe0",
-   "sha256": "0lfr88wb98yh9fi2hnvd5f3xdcb1d480shqrcyg7gyqcvx64shii"
+   "commit": "4ba47f2cd3a08a032858795fa37416212662b585",
+   "sha256": "0y95im68xgxbfnpslkhmh743fw7dik1dnki1jncw8q6nsx2jkvvy"
   }
  },
  {
@@ -92541,8 +92753,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20250313,
-    134
+    20250324,
+    2140
    ],
    "deps": [
     "dash",
@@ -92550,8 +92762,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "db4170a459cba06bd3d36fb6dc748364774ec204",
-   "sha256": "1dc9z9xpr13iklz47mncrb9ccqbaa30jaxlki0ymr4pcwb5b4sl2"
+   "commit": "046822b512ffecdee7d110f73dd3a511802ca590",
+   "sha256": "0jbj48glh0r6fkb0lk1xb9067x2myp3krkw2byycijwdq1nlqzv2"
   },
   "stable": {
    "version": [
@@ -93089,20 +93301,20 @@
   "repo": "bastibe/org-static-blog",
   "unstable": {
    "version": [
-    20240727,
-    718
+    20250320,
+    1842
    ],
-   "commit": "34c9a60a00bce7ad70e7c6b28696edec5affcf06",
-   "sha256": "0g0y8w2i0hs9dywdpxv307gkqnpgyibzmi1sbbqxqj9m8gcib90k"
+   "commit": "728968e4a84ba28c5acedc54ece17e49d6811ad9",
+   "sha256": "1b07q89j153i7al78cg9pxaz93yk0qbdf4mwaalrwiqfkdbm5msn"
   },
   "stable": {
    "version": [
     1,
-    6,
+    7,
     0
    ],
-   "commit": "61a3ab0e2e8e1ac0ef8772e89ae320c07142f7f5",
-   "sha256": "0p3bhnp91x65xr5d40kdmyj7vgyq62bvq3b1gfwv7881sh8p6hr9"
+   "commit": "728968e4a84ba28c5acedc54ece17e49d6811ad9",
+   "sha256": "1b07q89j153i7al78cg9pxaz93yk0qbdf4mwaalrwiqfkdbm5msn"
   }
  },
  {
@@ -93871,11 +94083,11 @@
   "repo": "pinoaffe/org-vcard",
   "unstable": {
    "version": [
-    20240309,
-    839
+    20250325,
+    1512
    ],
-   "commit": "fab5ea81d8a4bb1123cdc0287b9b58c062d5b372",
-   "sha256": "1p0zx59m2839gpnizn7df1zw57s8i9c35xbw9fbqshbs8lv0ag4j"
+   "commit": "c15d70fd8cc983f185b86c884dee0e2e0dadaf07",
+   "sha256": "1lyfiwpqq96qnjygw0m7r91ykikc749g7pz80par5bww2km3ika1"
   },
   "stable": {
    "version": [
@@ -94410,30 +94622,30 @@
   "repo": "magit/orgit",
   "unstable": {
    "version": [
-    20250301,
-    2339
+    20250401,
+    1810
    ],
    "deps": [
     "compat",
     "magit",
     "org"
    ],
-   "commit": "6ad0dc35c8df54fae4ef27e5145760e22fbbf890",
-   "sha256": "0yi73l7hm6x5pyalfmcv0mnklhc574xij35q8zkh6ahrnfbyv8ks"
+   "commit": "efd98e5caaac1d08677dae95be40fab65dcda2c8",
+   "sha256": "0pzcmd4d82nmg98nrnk73qr02k1hy0qyagsbrxyjdpfzrg3ysmp9"
   },
   "stable": {
    "version": [
     2,
     0,
-    1
+    2
    ],
    "deps": [
     "compat",
     "magit",
     "org"
    ],
-   "commit": "6ad0dc35c8df54fae4ef27e5145760e22fbbf890",
-   "sha256": "0yi73l7hm6x5pyalfmcv0mnklhc574xij35q8zkh6ahrnfbyv8ks"
+   "commit": "efd98e5caaac1d08677dae95be40fab65dcda2c8",
+   "sha256": "0pzcmd4d82nmg98nrnk73qr02k1hy0qyagsbrxyjdpfzrg3ysmp9"
   }
  },
  {
@@ -94444,8 +94656,8 @@
   "repo": "magit/orgit-forge",
   "unstable": {
    "version": [
-    20240808,
-    1947
+    20250401,
+    1810
    ],
    "deps": [
     "compat",
@@ -94454,14 +94666,14 @@
     "org",
     "orgit"
    ],
-   "commit": "2718a6aaf0f64cb52c64c419053fbc80eb358c8d",
-   "sha256": "1xcv7kqsrv39rk8fjd2sbl2wrr8mdb6y1xipifki4q7mry1c6v6w"
+   "commit": "764820769e321a76622aaafe7617b4231985b5f0",
+   "sha256": "0v79xc4ss9c4wz6spplrlfzzgynfs264c6gxhzjffpa9vqnvbc6g"
   },
   "stable": {
    "version": [
     1,
     0,
-    0
+    1
    ],
    "deps": [
     "compat",
@@ -94470,8 +94682,8 @@
     "org",
     "orgit"
    ],
-   "commit": "2718a6aaf0f64cb52c64c419053fbc80eb358c8d",
-   "sha256": "1xcv7kqsrv39rk8fjd2sbl2wrr8mdb6y1xipifki4q7mry1c6v6w"
+   "commit": "764820769e321a76622aaafe7617b4231985b5f0",
+   "sha256": "0v79xc4ss9c4wz6spplrlfzzgynfs264c6gxhzjffpa9vqnvbc6g"
   }
  },
  {
@@ -94613,20 +94825,20 @@
   "repo": "tgbugs/orgstrap",
   "unstable": {
    "version": [
-    20230408,
-    2232
+    20250316,
+    1815
    ],
-   "commit": "f35bccde556b0f82515e79ee69f4379469276356",
-   "sha256": "1z0zwx2ccyzd5rk93xffz3h9c8b8riadkx5n9k38p2agnsq07h52"
+   "commit": "67f4f61716750b4cf4da715b40a19c5ed4bb505c",
+   "sha256": "09cqq0wh1fql56rb07lwl8xdb8vz9wsbg8qkdsprjhjrfw6cpdgm"
   },
   "stable": {
    "version": [
     1,
     5,
-    5
+    6
    ],
-   "commit": "f35bccde556b0f82515e79ee69f4379469276356",
-   "sha256": "1z0zwx2ccyzd5rk93xffz3h9c8b8riadkx5n9k38p2agnsq07h52"
+   "commit": "67f4f61716750b4cf4da715b40a19c5ed4bb505c",
+   "sha256": "09cqq0wh1fql56rb07lwl8xdb8vz9wsbg8qkdsprjhjrfw6cpdgm"
   }
  },
  {
@@ -94637,11 +94849,11 @@
   "repo": "tbanel/orgaggregate",
   "unstable": {
    "version": [
-    20250303,
-    1454
+    20250328,
+    1730
    ],
-   "commit": "51a95f9322ffa61db5b3f037206085d3e44d59be",
-   "sha256": "0kr4i8331mjlv6vcs4mcw111xawvcaasnwhc4wp9bkga31brhyxj"
+   "commit": "20060ab4d7a73beffe141145ee319d6a6b86d891",
+   "sha256": "0cph5p8b24s4pg0284q69ffk25jl3bkxyf9mw61qdrnk0wcpcigr"
   }
  },
  {
@@ -95168,11 +95380,11 @@
   "repo": "jamescherti/outline-indent.el",
   "unstable": {
    "version": [
-    20250227,
-    1641
+    20250320,
+    1659
    ],
-   "commit": "ff1b6ecf642c673936f3c258d329c76c45e30854",
-   "sha256": "044qxaczp50bxpdwcyyxi6lqpq2rdm4yfjv7g3867kz44nxvwspq"
+   "commit": "e844d1e4b34bd3e2d0ccfd4cd289c90972673606",
+   "sha256": "0p517kmx85c225wqmff6b4s5rw49b4vaq28rmv03s1q26im7q7ip"
   },
   "stable": {
    "version": [
@@ -95527,26 +95739,26 @@
   "repo": "mmitch/ox-bb",
   "unstable": {
    "version": [
-    20240903,
-    2115
+    20240907,
+    1042
    ],
    "deps": [
     "org"
    ],
-   "commit": "129ea37caf6de6f43845bd36f16fd78251a3afe9",
-   "sha256": "1qbaqfbz43z2acyxgsjbj07xldm04jrf2ncjdzcwbnkz29prflqd"
+   "commit": "4d0a3ea6c4509ecb73a288da11140b588a902e76",
+   "sha256": "0fx6wq5wjf6c6qpd5ipr4c801mxw9lfan5kzjsin9nh493yq03sw"
   },
   "stable": {
    "version": [
     0,
     0,
-    1
+    2
    ],
    "deps": [
     "org"
    ],
-   "commit": "37e22316afac9dd73dec072ac6420e5c1c4471b6",
-   "sha256": "0a2vp4br1s4zjvjz7z7j3kzzlnb4rzmash1425rz55zg2v3zsi0a"
+   "commit": "4d0a3ea6c4509ecb73a288da11140b588a902e76",
+   "sha256": "0fx6wq5wjf6c6qpd5ipr4c801mxw9lfan5kzjsin9nh493yq03sw"
   }
  },
  {
@@ -95562,6 +95774,14 @@
    ],
    "commit": "647e7ef74c559ca189b46f1e79e9fcf8146a2af3",
    "sha256": "0v450b65mixl73sp3iwyv5lkik65575wpynbhy4y9wxcgkyvz98p"
+  },
+  "stable": {
+   "version": [
+    1,
+    0
+   ],
+   "commit": "647e7ef74c559ca189b46f1e79e9fcf8146a2af3",
+   "sha256": "0v450b65mixl73sp3iwyv5lkik65575wpynbhy4y9wxcgkyvz98p"
   }
  },
  {
@@ -96172,14 +96392,14 @@
   "repo": "msnoigrs/ox-rst",
   "unstable": {
    "version": [
-    20200815,
-    1511
+    20250402,
+    923
    ],
    "deps": [
     "org"
    ],
-   "commit": "99fa790da55b57a3f2e9aa187493ba434a64250e",
-   "sha256": "0dxadzbha2fvg42jh4ng8hjb582mv7avlzmpxlzf32qxf6x8r638"
+   "commit": "a196a3e5284cb9d16a49ae6c23fb08eaaad1ea7b",
+   "sha256": "078qj8l4p8h9981klr7cbgmv3mv5f4pi3myz4a3gwjcfnz8qwy29"
   }
  },
  {
@@ -96392,14 +96612,14 @@
   "repo": "jmpunkt/ox-typst",
   "unstable": {
    "version": [
-    20241130,
-    1002
+    20250326,
+    1817
    ],
    "deps": [
     "org"
    ],
-   "commit": "d00fc1d21657f925c7bd92e9b9cab51047bbcb2f",
-   "sha256": "1qqcajy5kssjrd49nf8cl5gg82scl77z341kwrci5kz5jjkpbhhd"
+   "commit": "0cb0aa7f0c54bb2239516a0a4b02ce5ff7458a84",
+   "sha256": "0qw2r32d3dld409k3806i56vcny7nnjmlcp11wgqdfx32vy6hz02"
   }
  },
  {
@@ -96681,14 +96901,14 @@
   "repo": "purcell/package-lint",
   "unstable": {
    "version": [
-    20250307,
-    912
+    20250324,
+    1912
    ],
    "deps": [
     "let-alist"
    ],
-   "commit": "6170c1e5b79f9b9f606ab17ab4d9ffb9bce3ebde",
-   "sha256": "1fvi79pwlvvdakcmvf6jv9ba400lqfjsdcshg2q4rnj5v1a797pn"
+   "commit": "d6554e3bd4b8399be6fcc22e887fe3f9865c995a",
+   "sha256": "0m666f94h9kzhgpsnviyk7kyf4klk85i4mm3h22kbhdnh1hrqfw6"
   },
   "stable": {
    "version": [
@@ -97473,19 +97693,19 @@
   "repo": "joostkremers/parsebib",
   "unstable": {
    "version": [
-    20250225,
-    840
+    20250316,
+    2257
    ],
-   "commit": "735e308fc5b7aaed975764f6c7139d1c4bf28d0c",
-   "sha256": "0zr4i8gaa6vnkm4ggrgpc7fsdayfxxb8wi59c3dhkyydmvcdzqsp"
+   "commit": "7bfde4e4679413424a9a9af099203d5c23e32cd2",
+   "sha256": "180lvlq6xfri1lag85s6478x8cv4iccj6qk2rag9nm19yrhxfh7a"
   },
   "stable": {
    "version": [
     6,
-    6
+    7
    ],
-   "commit": "a25621930e67e267133b08698a72fa80a42edfc8",
-   "sha256": "0gh8bv6q9041q0b9spw7glj3lfvkj8yl743b4xc1y5mjj8alb466"
+   "commit": "7bfde4e4679413424a9a9af099203d5c23e32cd2",
+   "sha256": "180lvlq6xfri1lag85s6478x8cv4iccj6qk2rag9nm19yrhxfh7a"
   }
  },
  {
@@ -98267,14 +98487,14 @@
   "repo": "krisbalintona/pdf-meta-edit",
   "unstable": {
    "version": [
-    20250114,
-    2348
+    20250321,
+    2317
    ],
    "deps": [
     "compat"
    ],
-   "commit": "74af23554ee929c191c734794f322cbb854f880d",
-   "sha256": "19vk7zvajm99asrm7dai3ip53clfsjs1bfxv6sqqb0d1vlxm056r"
+   "commit": "8c2690f070d79e7cb495c0d3e04b48db2a2bbc3e",
+   "sha256": "0nlk2m652jzccy1lcpxmhjhjdcbkikg8nggpdlsscimrf9hid0f6"
   },
   "stable": {
    "version": [
@@ -98982,25 +99202,25 @@
   "repo": "emarsden/pg-el",
   "unstable": {
    "version": [
-    20250308,
-    1028
+    20250329,
+    1244
    ],
    "deps": [
     "peg"
    ],
-   "commit": "e1815943e14b97ff03aa81b4e6bddb2bb582da52",
-   "sha256": "08sjsgjkzi53xwi8l1vjb48qc6clnsknlrv3pikr81dhbjr986i8"
+   "commit": "b5978eab882e65b23b7fdf1c3cf7adc834e9e8bf",
+   "sha256": "03m4rqplfdny94akpgpznzr320sdhkhfx16jsdvxgmlsfajm1cvc"
   },
   "stable": {
    "version": [
     0,
-    49
+    51
    ],
    "deps": [
     "peg"
    ],
-   "commit": "f957bb6679dce1a24b06e245f695c04556977752",
-   "sha256": "0k7fyr7bkmbb2s0w36rachn3qh5xczgla5vps49kzavqfcfhk9fc"
+   "commit": "b5978eab882e65b23b7fdf1c3cf7adc834e9e8bf",
+   "sha256": "03m4rqplfdny94akpgpznzr320sdhkhfx16jsdvxgmlsfajm1cvc"
   }
  },
  {
@@ -99327,11 +99547,11 @@
   "repo": "emacs-php/php-mode",
   "unstable": {
    "version": [
-    20250109,
-    2103
+    20250331,
+    1736
    ],
-   "commit": "0f756a8c0782ebdc00557addc68763305c91ca51",
-   "sha256": "12alin9lfp8lxrd8g9d1nld8cha4zmfbpjz6mjzmi1midv4b0zdc"
+   "commit": "df830a1894ad9e17f4cd9803c0353942179bfdcb",
+   "sha256": "0233y6gaqfryv6i91wygf9w67ssn73wwl50gcdsgyl7giw8nrf14"
   },
   "stable": {
    "version": [
@@ -99439,8 +99659,8 @@
   "repo": "emacs-php/phpactor.el",
   "unstable": {
    "version": [
-    20250307,
-    1931
+    20250331,
+    1310
    ],
    "deps": [
     "async",
@@ -99448,8 +99668,8 @@
     "f",
     "php-runtime"
    ],
-   "commit": "005f5bff81d66ac362a163778fd433eef43dabfc",
-   "sha256": "0jaccwf00xjm7nhwl51q9v3lwha8rwn7wm511klkc1g7dq0mzzaf"
+   "commit": "e22e9820992aae9220a81ee4f04faece0265215d",
+   "sha256": "0b46kag95b1hk6vw2fdwiv0nqwdsz2yy10xxack7iv7isp73h2ja"
   },
   "stable": {
    "version": [
@@ -99473,21 +99693,21 @@
   "repo": "emacs-php/phpstan.el",
   "unstable": {
    "version": [
-    20241107,
-    408
+    20250331,
+    1920
    ],
    "deps": [
     "compat",
     "php-mode",
     "php-runtime"
    ],
-   "commit": "b616f5fa5f8aff9aa220c7fe63b39df6d10588a5",
-   "sha256": "0xjr6vi158qm6rnrfvpcmh2grrlvixdd44kik333250298vc3nx3"
+   "commit": "e1aa8b269c0e3281c323bc1fad509edabb668441",
+   "sha256": "1nqsf9bh8pd3pjmpmsiqazy8639h8938jm37qqcmdn13n69n0pxm"
   },
   "stable": {
    "version": [
     0,
-    7,
+    8,
     2
    ],
    "deps": [
@@ -99495,8 +99715,8 @@
     "php-mode",
     "php-runtime"
    ],
-   "commit": "2dc25cb2f3d83484ea0eb063c9ffca8148828a2b",
-   "sha256": "0drsp230nxs336zzfy8gjr7r3p7m8w9rp4ih1zjwarzl1svpp7yp"
+   "commit": "e1aa8b269c0e3281c323bc1fad509edabb668441",
+   "sha256": "1nqsf9bh8pd3pjmpmsiqazy8639h8938jm37qqcmdn13n69n0pxm"
   }
  },
  {
@@ -100493,11 +100713,11 @@
   "repo": "flexibeast/plisp-mode",
   "unstable": {
    "version": [
-    20221130,
-    524
+    20250328,
+    45
    ],
-   "commit": "3a0ec9741ae7ca67852022c6fa85519fcb4b69ba",
-   "sha256": "1lfn6bylpsam2la8r1k0gb3aik1fbbvpln37zc0hmdj3k0w4clci"
+   "commit": "062c333343e64427dd70a2739ab9225fd23e550a",
+   "sha256": "15562wnrw14s9pjrjfwz03jzsppf0l6mrvj88vglsghaayyps3r9"
   }
  },
  {
@@ -101528,11 +101748,11 @@
   "repo": "karthink/popper",
   "unstable": {
    "version": [
-    20250222,
-    2118
+    20250323,
+    2147
    ],
-   "commit": "91b71955db19014d7139191660272c736458d87d",
-   "sha256": "1x1nnc0li8jd609lnmmax2hl69wmbq84c6b2mdg0wb7zf0k29lba"
+   "commit": "49f4904480cf4ca5c6db83fcfa9e6ea8d4567d96",
+   "sha256": "0ylgqail51zzml8b8qc2wirpkvwj8317qp67y68rlz4kzi3zjxj2"
   },
   "stable": {
    "version": [
@@ -102083,8 +102303,8 @@
   "repo": "blahgeek/emacs-pr-review",
   "unstable": {
    "version": [
-    20250305,
-    1646
+    20250328,
+    132
    ],
    "deps": [
     "ghub",
@@ -102092,8 +102312,8 @@
     "magit-section",
     "markdown-mode"
    ],
-   "commit": "47bc3b00fd509a7bfd0bf5697cf9f7cb9cfacdd3",
-   "sha256": "0c28xbgq837694z9dag24y48mb3r4ffalci1zxp8hgqrijfqmakd"
+   "commit": "6b3895c7919762b87a57e4373920ff3592e4a696",
+   "sha256": "0xlqkfy71ncn6kpwq5243a396j2mz092z4vg21bhr0zq0g91ak54"
   },
   "stable": {
    "version": [
@@ -102237,14 +102457,14 @@
   "repo": "zonuexe/emacs-presentation-mode",
   "unstable": {
    "version": [
-    20180427,
-    224
+    20250327,
+    202
    ],
    "deps": [
-    "cl-lib"
+    "compat"
    ],
-   "commit": "b1948e6d8b37b6df9290d77d181e1b1d58dd33c0",
-   "sha256": "0wm7rg7gvyngps3b7agpyhhbi2r7z0n5x8wxzahl8l1bm820y8jk"
+   "commit": "42f13613b0d01ef78c36fc352ae8976cffc50e71",
+   "sha256": "12v8pcc5ayn26mhm2xbp5pb8269yc0mh0y5j34r54ajpsb9cwl1h"
   },
   "stable": {
    "version": [
@@ -102696,16 +102916,16 @@
   "repo": "rejeep/prodigy.el",
   "unstable": {
    "version": [
-    20250130,
-    845
+    20250401,
+    1948
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "99908d13beeb86cea6c7675af5885133192bf6dd",
-   "sha256": "174zldzv3id6vgfr1ynximgxbh3alxsr6dypy9v5aly7zlwwclhw"
+   "commit": "7bd89fdd544209afb28d6abe828728ad62257617",
+   "sha256": "051mcwyigybrp6vnn6b88jh4y18m54mfi8n776ps42pgijgpmjg8"
   },
   "stable": {
    "version": [
@@ -103067,11 +103287,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20250312,
-    1659
+    20250402,
+    715
    ],
-   "commit": "55db082cdf7b849335ccf24b7ba5aa2607d6fe93",
-   "sha256": "1h0kz0k0vjlw59q6r3vi84agwyqp66qps70bs10g8aag1im0zcx4"
+   "commit": "4dd84b02c9cd7b04616dc2d01ba7bc87f0d15be8",
+   "sha256": "1cjq9bdm13j6km1vvl1hsdpq86nlgv9wmf03ylfr85p0lwgy841w"
   },
   "stable": {
    "version": [
@@ -103566,11 +103786,11 @@
   "repo": "ProofGeneral/PG",
   "unstable": {
    "version": [
-    20250125,
-    1556
+    20250402,
+    804
    ],
-   "commit": "3c3a21e4dad205dc17a54e568ed387e59ae2ff69",
-   "sha256": "1f330abya5cf6gvhfb9l9j2vbhz3ryd473lf98sipmxkw6a06lm1"
+   "commit": "a78543cba785a7b0b0d1a8d4fe343305c6264d15",
+   "sha256": "159bhxj7xw66600l3rgpkfd792qvx45f5ijpmhrgl0299b99m4aw"
   },
   "stable": {
    "version": [
@@ -103679,10 +103899,10 @@
   "stable": {
    "version": [
     30,
-    0
+    2
    ],
-   "commit": "d295af5c3002c08e1bfd9d7f9e175d0a4d015f1e",
-   "sha256": "1yini3rs17yf122ldzq19rywa4rl11gqayqwrwpvnixj7f3m560c"
+   "commit": "43e1626812c1b543e56a7bec59dc09eb18248bd2",
+   "sha256": "002l7bi6jbxv7bvs56s5dw3qj7i1sp110w64a1zlvhisym010i4j"
   }
  },
  {
@@ -105277,11 +105497,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20250224,
-    1104
+    20250325,
+    1815
    ],
-   "commit": "7a4a93e972152ae224e88c25183115fb64ab87d0",
-   "sha256": "0gmd018zna46p7wbzq8d1ibp3vlskfqngn2amxyg8nkgvbqmahma"
+   "commit": "c33cf01d8d0c7cb5b0cca983158323bf12536837",
+   "sha256": "04wksvhr3a4ikwcjq9803hzwjvzp8q4v3wm06ly2p02r1vygvicv"
   },
   "stable": {
    "version": [
@@ -105819,20 +106039,20 @@
   "repo": "jamescherti/quick-sdcv.el",
   "unstable": {
    "version": [
-    20250304,
-    216
+    20250313,
+    1703
    ],
-   "commit": "c114a2917845d51942cb893bd819e07580e6dbdc",
-   "sha256": "03ak9prizffazmv91c7mxpj3ckq786lirjs360pv9n4kxchldcdc"
+   "commit": "f94099124e4df92b44086c46d59e286f21bfafa8",
+   "sha256": "19ywfnf5ws40h9iv03xibjfk1hfpnb67zf9702px3yg5j1mhr845"
   },
   "stable": {
    "version": [
     1,
     0,
-    0
+    1
    ],
-   "commit": "ef24026f1f03d3df8ed999e5c75f5c3bbc70860e",
-   "sha256": "0z83fziijw6262i4iq4wd881ps3w1wd9f2x4966bjxgavd0ijfp7"
+   "commit": "f94099124e4df92b44086c46d59e286f21bfafa8",
+   "sha256": "19ywfnf5ws40h9iv03xibjfk1hfpnb67zf9702px3yg5j1mhr845"
   }
  },
  {
@@ -106060,11 +106280,11 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20250212,
-    1523
+    20250324,
+    1144
    ],
-   "commit": "eef5e9ab2c8991e7c73d4232bde28a77124005a5",
-   "sha256": "1shjcrdqw1fpwlksk7wpr2m1s30lhy144wik2kx8hjdbna4ygl0f"
+   "commit": "6b9a51828a5d08ac9ee4d96a21f6cff95f0e6a17",
+   "sha256": "1p8sr96bga4nhfm5md8m1p5x0dp444z63m7xrrbg337wsyqq49h7"
   }
  },
  {
@@ -107986,6 +108206,21 @@
    "sha256": "1jka61j6zrc0yzjcplnyg1kp1d45ikwnkmayjg41v9w0pfrzzim3"
   }
  },
+ {
+  "ename": "repeat-fu",
+  "commit": "641cd90a1b5507648c6903fc9dc0f198ca41a06a",
+  "sha256": "1p3ipdsqip7xvwgbvgia4214hw7nw2gc3m0m55ggwi3gcikvx2xp",
+  "fetcher": "codeberg",
+  "repo": "ideasman42/emacs-repeat-fu",
+  "unstable": {
+   "version": [
+    20250331,
+    818
+   ],
+   "commit": "409f954adf295a3beb3d2e481c773ebef8bf8f9f",
+   "sha256": "0247gi4ds0fzhalmvdq5f8j68jrrfsdkg1x143njmj89lvysmzbf"
+  }
+ },
  {
   "ename": "repeat-help",
   "commit": "0f9283ef3cea68b0d581ae544ec4192b83eb4998",
@@ -108843,6 +109078,21 @@
    "sha256": "1adici6hs4ivz7lqhrgdm9g1rz0mgvrsa7pkr2pcx6mg1f0qnlmr"
   }
  },
+ {
+  "ename": "rg-themes",
+  "commit": "f4841296d637d7cf0134bf354cd62c5e448692d3",
+  "sha256": "1mkwdfvsnczdympffgpr70vxjnkcrdwlhw97rqzmq22ih1v1l8z2",
+  "fetcher": "github",
+  "repo": "raegnald/rg-themes",
+  "unstable": {
+   "version": [
+    20250324,
+    1454
+   ],
+   "commit": "e5bfe9b71587b0c247f433261419eafbf4e2c5a9",
+   "sha256": "1s2l9mwpgrvzfzznlwmfzi8k0zxdg5q1s78ybh3sc7jb6jpdcbyh"
+  }
+ },
  {
   "ename": "rgb",
   "commit": "a6207f5129ffd2bedbc83aa8a41d83fe4f6e41be",
@@ -109277,11 +109527,11 @@
   "repo": "jgkamat/rmsbolt",
   "unstable": {
    "version": [
-    20241229,
-    1855
+    20250325,
+    50
    ],
-   "commit": "38f83b717cf5d5c4ee105c140f4f2341b3d2032b",
-   "sha256": "02bxccg34dc893hnbw1j9fybkqmlkknp8c3zk959bg643x5ycrvd"
+   "commit": "05c4795226f859009bc570940139473b6b6f7555",
+   "sha256": "13hrvq0hsvgnysi474c16s0j3mdxny210pszp5ch9jfk9l98r7zf"
   }
  },
  {
@@ -109632,11 +109882,11 @@
   "repo": "Thaodan/rpm-spec-mode",
   "unstable": {
    "version": [
-    20241209,
-    2001
+    20250329,
+    139
    ],
-   "commit": "283d2aac4ede343586a1fb9e9d2a5917f34809a1",
-   "sha256": "160kkf4jswlnv0prwxws2l93cq7b1x21kkkrics0cg7kfkkyrvrr"
+   "commit": "8cd329b78c7bc6285b7b9f2c65a58a9e778a59ca",
+   "sha256": "02ll930smiixlgaf3bxs2g30gc5alc1yd1fv8spx6d4hxrp9jvy5"
   },
   "stable": {
    "version": [
@@ -112340,15 +112590,15 @@
   "repo": "MaximeWack/seriestracker",
   "unstable": {
    "version": [
-    20230821,
-    1858
+    20250315,
+    1813
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "49b1e7a822c973c48007dc6461577ee68124ddc8",
-   "sha256": "0gfm7ss3bwj3m2y1mb4sdmsv85mjnpkgmzasa3yfj69zbq46glhn"
+   "commit": "03e5937abe7911fef6286601cbe54e0a6bc9ec3f",
+   "sha256": "0kdyb3k94ln2nk86kga838kvias1cxzdpmdcprixlsyd1d5yra15"
   },
   "stable": {
    "version": [
@@ -112573,10 +112823,10 @@
  },
  {
   "ename": "sexy-theme",
-  "commit": "fce1e2e203a53dea0077d0806d1918c4ebe0987d",
-  "sha256": "118nmw29izb7q6kzkb4swdbz45alp16p203ksi8csfdv79ky3qxw",
+  "commit": "3c721d77616bda8bc4b7819a24698690c737c07e",
+  "sha256": "0pfnn880iyjzsr4fcrrpc65d0z5a9s4iy4bgrz7qrrjfygdni6fz",
   "fetcher": "github",
-  "repo": "bgcicca/sexy-theme.el",
+  "repo": "thebigcicca/sexy-theme.el",
   "unstable": {
    "version": [
     20250312,
@@ -112864,11 +113114,11 @@
   "repo": "xenodium/shell-maker",
   "unstable": {
    "version": [
-    20250301,
-    2230
+    20250320,
+    908
    ],
-   "commit": "98780ec0a8ac4fe1d6be9e2f8047195cdfad5f70",
-   "sha256": "0pmk9c2xbbqy3d0q5kjf74d06wxdnxyfpd10qmnzj384nkaqwm8w"
+   "commit": "db0c2726922657e0891e224ca4a5523be01e55c1",
+   "sha256": "1p9ksnfpvbshiy92br3lyh7q0aamzx0pv5cp05ga6iikjhjp062d"
   },
   "stable": {
    "version": [
@@ -113155,11 +113405,11 @@
   "repo": "ideasman42/emacs-shift-number",
   "unstable": {
    "version": [
-    20250313,
-    1138
+    20250314,
+    234
    ],
-   "commit": "8d910a7f0f42027f6526fc0bb0d145c196c19b52",
-   "sha256": "17ganlyvb3d7ibpyapnywhj9a1667h66g8hiwajgryciar958mnj"
+   "commit": "b25fc4fc02a0755c1f5bd6483a65c970fbd30190",
+   "sha256": "1pf979dsrsrjs1q657flpycqfqfz7r8km7rbvsy8r0fxawjjjgai"
   },
   "stable": {
    "version": [
@@ -113402,15 +113652,15 @@
   "repo": "chenyanming/shrface",
   "unstable": {
    "version": [
-    20250308,
-    1630
+    20250330,
+    1106
    ],
    "deps": [
     "language-detection",
     "org"
    ],
-   "commit": "779c94b561177210ae03c042f191a7a6cec663c2",
-   "sha256": "0jbmp1f9bdv18k9xfkblyv2gxawcj8hwacd76ygr2xrgj3i5d89p"
+   "commit": "beabf1c7dfc4f1dc69f2cbcc438a74b5497a90ec",
+   "sha256": "1f1kd0hdhn4536vabvv4kplbwmy0mznhvhzn3pa581h580jzg9hf"
   },
   "stable": {
    "version": [
@@ -113810,14 +114060,14 @@
   "repo": "emacs-sideline/sideline-flymake",
   "unstable": {
    "version": [
-    20250201,
-    1749
+    20250330,
+    2040
    ],
    "deps": [
     "sideline"
    ],
-   "commit": "87459e2b083674520d7fc4ee36b6b04c990b2e4f",
-   "sha256": "0cncgf404ckcilhgzyr79wsr0bgkhklcdcd0scbnmfrn72dyzq9p"
+   "commit": "cece68ca230e8a539b91ef5cb89934a938ea3970",
+   "sha256": "0i8w5bwqr1b6ry9fhrsj2ycf4fby0ik4bjbwk2vfv672bdml1rir"
   },
   "stable": {
    "version": [
@@ -114309,11 +114559,11 @@
   "repo": "laishulu/emacs-smart-input-source",
   "unstable": {
    "version": [
-    20250207,
-    1321
+    20250328,
+    142
    ],
-   "commit": "e09728891a99a078470cc29a30a6e32f814682fe",
-   "sha256": "02r8z2dng0ian1qig5c1g5xwfa4azpkja9r5lwi4qyd9mkw5cjzy"
+   "commit": "f7881a9af563b99db9f8efa47af738d0748f83d8",
+   "sha256": "1p7zismv1gm3r5kv7jan9wf7afza2lz4xrk30xk84pyk6xaq8kcj"
   }
  },
  {
@@ -114324,8 +114574,8 @@
   "repo": "magit/sisyphus",
   "unstable": {
    "version": [
-    20250302,
-    1547
+    20250401,
+    1807
    ],
    "deps": [
     "compat",
@@ -114333,14 +114583,14 @@
     "llama",
     "magit"
    ],
-   "commit": "a93f6329efddbd1273f774046904886b6d2f20c3",
-   "sha256": "1qm9bwbbkypnd5dp8f1ag3hfwsg6f0snggymwhc082bvdifpmxxk"
+   "commit": "e3f6ea4b720ed384c3ba34fa047bb66280906fad",
+   "sha256": "1mdslx756828ljhbnmqr1hvcbw0pislqisnlsw1y38c535hwns0f"
   },
   "stable": {
    "version": [
     0,
     2,
-    2
+    3
    ],
    "deps": [
     "compat",
@@ -114348,8 +114598,8 @@
     "llama",
     "magit"
    ],
-   "commit": "f04a145396e5534e09d381d218ec051e2137c9e0",
-   "sha256": "1fq9axf5h3l3qk6pgv2vzz33hbl2fmbv4vsg9l0il7vhwlj7k04a"
+   "commit": "e3f6ea4b720ed384c3ba34fa047bb66280906fad",
+   "sha256": "1mdslx756828ljhbnmqr1hvcbw0pislqisnlsw1y38c535hwns0f"
   }
  },
  {
@@ -114592,8 +114842,8 @@
   "repo": "emacs-slack/emacs-slack",
   "unstable": {
    "version": [
-    20250310,
-    2351
+    20250327,
+    1218
    ],
    "deps": [
     "alert",
@@ -114605,8 +114855,8 @@
     "ts",
     "websocket"
    ],
-   "commit": "7fc183f9deadc7e3d4e0c89776cdc2968bba0164",
-   "sha256": "1fimrkd4p15pm2vy8g7j9cxv4l5i1n7pgkzhzyd0jlha5g8il8ij"
+   "commit": "ac4d42928fd2250f0558b8a2bd7664142ab8fba8",
+   "sha256": "1pzqcdv2fjcxwgim0dmaglyxi5rax62q63q30b8283r9sz3x3xnk"
   }
  },
  {
@@ -114664,14 +114914,14 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20250310,
-    2032
+    20250330,
+    1740
    ],
    "deps": [
     "macrostep"
    ],
-   "commit": "9bba7e93105ab4d8517423894eaaa9b097543b1e",
-   "sha256": "0f2fhiv12jg7pld5zhv14v6hg466bhi7pff8iv91bnfmr1cv0d1c"
+   "commit": "36878496d6f9d06cd3e4dfa3f51ab57acc5fe95f",
+   "sha256": "0ilqdgnhim5jlampgfnjim2njkxhv8yxkrlgdgy151f5dkxxwbpg"
   },
   "stable": {
    "version": [
@@ -114916,11 +115166,11 @@
   "repo": "vilij/slurpbarf-elcute",
   "unstable": {
    "version": [
-    20241115,
-    1459
+    20250325,
+    1442
    ],
-   "commit": "c6e7d4b5da6f1116b479c71d9c7fa0aca71d4030",
-   "sha256": "1xd8nd55dhdf1dx622x2618zj3xk196p2yr4123hk8hlqlb46h2d"
+   "commit": "97b4c3b0bd3e22d4d4b1a9aed3435b5a58b09259",
+   "sha256": "098wr42lra37f9hy35y8sb6x1zbj0gvvcnchy1f2nb57wh6xy9r2"
   }
  },
  {
@@ -116442,16 +116692,16 @@
   "repo": "artenator/somafm.el",
   "unstable": {
    "version": [
-    20220402,
-    2131
+    20250316,
+    2337
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "90b661fb1abc652feb6508eb61735919d02e9687",
-   "sha256": "0n8y8aj42j646vfjarl6w1dxn7wxqx3w6vjwbm8wj4i8nm17a77z"
+   "commit": "549fea7df8f7bb3c70939275c04f88ff84e0b5a8",
+   "sha256": "0gwgs4isg9nms6wwk9k509bvcs9mwarhg5182hwrlcxpxhp035fi"
   }
  },
  {
@@ -117191,15 +117441,15 @@
   "repo": "dakra/speed-type",
   "unstable": {
    "version": [
-    20250302,
-    2246
+    20250402,
+    1911
    ],
    "deps": [
     "compat",
     "dash"
    ],
-   "commit": "9602ac6a794ff16393f6665afe7096b2690e4393",
-   "sha256": "1iwvv8m8xmyvjwyqs6vjyw17qifx53c7ybwykd802lciqpxiixlw"
+   "commit": "2bf592aaf2b6d8109cef60c05ba4e5a06f9d0ee7",
+   "sha256": "1j4iqcgj6dm53lj2pc51qkmpmk149wzd2i81rmy306d6nj6sxh14"
   },
   "stable": {
    "version": [
@@ -117921,11 +118171,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20250208,
-    2126
+    20250326,
+    2022
    ],
-   "commit": "53196f48d35ea745a14573ab5ee4f3725728ebdc",
-   "sha256": "1ibbv82513za7vd6cm1cynxank78yq423rygrdbycfj8c5h03q4r"
+   "commit": "97da6f7c5b8f5fc35a647434d7af87aba01c1b23",
+   "sha256": "0s6kczjwnh2jhlrkyfzy8wc739qpgz6dij0z2bly1xs80r8aclwm"
   },
   "stable": {
    "version": [
@@ -118768,6 +119018,30 @@
    "sha256": "08gk3z185jhvl8azkn8rccgv72imp14rqw44mlszhrvqjafdd3z0"
   }
  },
+ {
+  "ename": "stripspace",
+  "commit": "4c0930637278ad9ba4efc66e8b7e5574afc73d10",
+  "sha256": "17j3sdmvhm90nf5s7zic12j6sd1hg67f99xgsc22h5m2is7jx3ni",
+  "fetcher": "github",
+  "repo": "jamescherti/stripspace.el",
+  "unstable": {
+   "version": [
+    20250330,
+    2329
+   ],
+   "commit": "70eac3a2f99feedcc3fcd03ceb3b2c51b82fb1bf",
+   "sha256": "1b1v3jkvrgk0fcdwgv1gd4fzdksrzmp69ly58ahj7df6frm4am6n"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    1
+   ],
+   "commit": "70eac3a2f99feedcc3fcd03ceb3b2c51b82fb1bf",
+   "sha256": "1b1v3jkvrgk0fcdwgv1gd4fzdksrzmp69ly58ahj7df6frm4am6n"
+  }
+ },
  {
   "ename": "stumpwm-mode",
   "commit": "270e13913999312a4e8ae16cfb0bb8aad0068043",
@@ -119731,26 +120005,26 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20250224,
-    2125
+    20250329,
+    1401
    ],
    "deps": [
     "ivy"
    ],
-   "commit": "7a0d554aaf4ebbb2c45f2451d77747df4f7e2742",
-   "sha256": "0219m3afsn7s7188hphpq1nh7fqbgjxixaw0js0mmcmzhbzh5x64"
+   "commit": "e33b028ed4b1258a211c87fd5fe801bed25de429",
+   "sha256": "1yv40k0swdywk0zwxs2s95s4y1pa9k2m3s25fx7gv9pnmf7yw8p1"
   },
   "stable": {
    "version": [
     0,
     15,
-    0
+    1
    ],
    "deps": [
     "ivy"
    ],
-   "commit": "7a0d554aaf4ebbb2c45f2451d77747df4f7e2742",
-   "sha256": "0219m3afsn7s7188hphpq1nh7fqbgjxixaw0js0mmcmzhbzh5x64"
+   "commit": "e33b028ed4b1258a211c87fd5fe801bed25de429",
+   "sha256": "1yv40k0swdywk0zwxs2s95s4y1pa9k2m3s25fx7gv9pnmf7yw8p1"
   }
  },
  {
@@ -119832,11 +120106,11 @@
   "repo": "dimitri/switch-window",
   "unstable": {
    "version": [
-    20241028,
-    314
+    20250401,
+    839
    ],
-   "commit": "61e425e703bee66825c33f4be11fabac1a3d992a",
-   "sha256": "1wj9rm2yvl72irahq486h78caqqmlf7v1r17ysz69l2kwiqfjidv"
+   "commit": "8f771b571a1e60fac2d2a9845c0a5a52d5b440df",
+   "sha256": "0q3zhrylla6knyqjrckdwnwfwhk3pp9mr4zjks9rxccldmr8b1b4"
   },
   "stable": {
    "version": [
@@ -120956,17 +121230,26 @@
  },
  {
   "ename": "tangonov-theme",
-  "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
-  "sha256": "1nd3aymqi7xz0j48rmvdlhaqyzqa0bdb615yaygji23zj6a3vy1d",
-  "fetcher": "sourcehut",
+  "commit": "f86dc9c83daf2ff759a432bfd78d8931b2b11b84",
+  "sha256": "194gjn4l3667bzvzph5cd4l7aw0dmdc1ky8bbgg7g050k3cl0qa1",
+  "fetcher": "codeberg",
   "repo": "trevdev/tangonov-theme",
   "unstable": {
    "version": [
-    20230425,
-    1456
+    20250325,
+    1357
+   ],
+   "commit": "eda1e6cd9bb6faeace30385648f44d2cac9c7309",
+   "sha256": "0fphhphajj2cn7l0wiyqcd2x1fh9s1jjv1g3z96dzbpkfh0zn6ra"
+  },
+  "stable": {
+   "version": [
+    1,
+    5,
+    1
    ],
-   "commit": "bfeafe22d38877d4064670adec55ba1e8d09d830",
-   "sha256": "1m5rvfp1mlcf2rrj79ah2ssy55nxgwp1h96v92zv8fcpdii4qzrx"
+   "commit": "ab5d75805187018fcd0b698bbc05019477afa94a",
+   "sha256": "139h5nrzdsi8365hpqhfwfn9xh42j29z2d76mdjz841za3d89yc8"
   }
  },
  {
@@ -121361,25 +121644,25 @@
   "repo": "minad/tempel",
   "unstable": {
    "version": [
-    20250101,
-    927
+    20250316,
+    1016
    ],
    "deps": [
     "compat"
    ],
-   "commit": "12a2072ce97d7489296dbb950da946b77d215506",
-   "sha256": "1yjp2fk0fzvj9xsshvbha9csranqgrwhf8ggx52qmfn4shssxrn7"
+   "commit": "f52a99ebf6ee52a30d435ef1583dc8df3e5f2ca5",
+   "sha256": "1dlrcdyj0l4hbk0xhb3yj88naq4m76n5hfd180qqwjpc83g9fqs3"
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
-   "commit": "40a85c3dc9a7f073e36fb05b835814a4e68fa5b3",
-   "sha256": "0sh477bx437d3lz6v0m418bk1iwr3mjj8xf396qdi7kiiaic0drz"
+   "commit": "f52a99ebf6ee52a30d435ef1583dc8df3e5f2ca5",
+   "sha256": "1dlrcdyj0l4hbk0xhb3yj88naq4m76n5hfd180qqwjpc83g9fqs3"
   }
  },
  {
@@ -122352,11 +122635,11 @@
   "repo": "tanrax/thankful-eyes-theme.el",
   "unstable": {
    "version": [
-    20250302,
-    1920
+    20250319,
+    921
    ],
-   "commit": "5d2e4fdf7b9b7206cfcfbf06f2de3211f9b9e630",
-   "sha256": "1x9mkk90p4pairhwxlgzz2l3ia1rcaqyhfqvn7npc7ln07nm0cwi"
+   "commit": "71d5528aa7550be16e92eb5f8d2278775dd1fb1f",
+   "sha256": "0q7wvamgckd2c28wi4q3xfbcarfax1lm68s5jxlpy7saw18aanfh"
   }
  },
  {
@@ -122591,21 +122874,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20250310,
-    1351
+    20250330,
+    1638
    ],
-   "commit": "772356bade276e39d537812d57f28a2880f5a72a",
-   "sha256": "1lhs2ss03fbj89ga522l8pin8c3b6jkj4l9aw8xns6llz569ylys"
+   "commit": "eeb175ae401943d897d20d66fbc2f17d3aff23ae",
+   "sha256": "0y9x0633gy6bq3lxyp0kl5phyzwvyyvmfzqzqc49avl8aib1qazn"
   },
   "stable": {
    "version": [
     2025,
     3,
-    10,
+    31,
     0
    ],
-   "commit": "772356bade276e39d537812d57f28a2880f5a72a",
-   "sha256": "1lhs2ss03fbj89ga522l8pin8c3b6jkj4l9aw8xns6llz569ylys"
+   "commit": "eeb175ae401943d897d20d66fbc2f17d3aff23ae",
+   "sha256": "0y9x0633gy6bq3lxyp0kl5phyzwvyyvmfzqzqc49avl8aib1qazn"
   }
  },
  {
@@ -122995,11 +123278,11 @@
   "repo": "aimebertrand/timu-caribbean-theme",
   "unstable": {
    "version": [
-    20250107,
-    1439
+    20250320,
+    125
    ],
-   "commit": "ef46da7bf6c3f597a49be9e38aa0acecc07fa587",
-   "sha256": "16ns9f7600nw4aj6cyi2a43kflyrsrxdp5v1f24w5wa527iqp4dv"
+   "commit": "5b0b96b5aa2407c9a071fe7eb96c09e9327d702f",
+   "sha256": "0fi7ddnd9rswhsc89w0hc501105gi2w7wz3fa2vml1swqpmym4zg"
   },
   "stable": {
    "version": [
@@ -123018,11 +123301,11 @@
   "repo": "aimebertrand/timu-line",
   "unstable": {
    "version": [
-    20250226,
-    2325
+    20250228,
+    2053
    ],
-   "commit": "b2ad1e2353b2b425537ddf5eb5ebedde5cd826b2",
-   "sha256": "07kh8raxz6kbak091g2m4hrhnmr49jvxk6qskji19spvfmpzrhy9"
+   "commit": "b57cc4716ca9ced3ebd8df3e689f6b1a21816f7d",
+   "sha256": "17hvf57f1iy085crpqzzvcx00r9g1h4asblvb43vxl292bngbiql"
   },
   "stable": {
    "version": [
@@ -123041,11 +123324,11 @@
   "repo": "aimebertrand/timu-macos-theme",
   "unstable": {
    "version": [
-    20250306,
-    1122
+    20250320,
+    125
    ],
-   "commit": "f5810cd705ae7e8c82894847fbbce9eb9556b53f",
-   "sha256": "0m1j8a6pb77l9v03myw6a6lv8vxl2539nmccgz4shjpn63lmw885"
+   "commit": "437a52fa460dbcbc51c82006c9d9db88a8916a71",
+   "sha256": "1b385w8wwrikz4mpp3lv6vpwsb9z9hy55pk0957gl4b2b2whpdnh"
   },
   "stable": {
    "version": [
@@ -123064,11 +123347,11 @@
   "repo": "aimebertrand/timu-rouge-theme",
   "unstable": {
    "version": [
-    20250107,
-    1435
+    20250320,
+    124
    ],
-   "commit": "143dbef14cff70bd111ca4a6d15ad863146eb9b8",
-   "sha256": "1iypnzgd2f7p6pgs0g321a0s8g69myx262i25jk13vn1x93qci5z"
+   "commit": "20aa8cee01e52fcd22549585cf4a918437893243",
+   "sha256": "0qgvhk04nbmx55i1pjpgr1ypdgmrbcy441bd010macpnrq4pkwqi"
   },
   "stable": {
    "version": [
@@ -123087,11 +123370,11 @@
   "repo": "aimebertrand/timu-spacegrey-theme",
   "unstable": {
    "version": [
-    20250107,
-    1423
+    20250320,
+    124
    ],
-   "commit": "cc5133287bb4949f8b286e98a7f7f034e06cda07",
-   "sha256": "1ddsn8a3gx28pnj1fs489nq7m5ci6khk73cg5mpkhk3pjvrxab96"
+   "commit": "41b599c60a82ca31b1fbb67ad23203c1dfbefb65",
+   "sha256": "1h6026y1ir94m4kslpxhyqf13lr8ipqj62dff0wg0cg27p3s28y6"
   },
   "stable": {
    "version": [
@@ -123592,20 +123875,20 @@
   "repo": "jamescherti/tomorrow-night-deepblue-theme.el",
   "unstable": {
    "version": [
-    20250307,
-    2022
+    20250331,
+    1758
    ],
-   "commit": "5263c0a561913b09d21d9c6e9a32703e7f7d48d5",
-   "sha256": "17l3gvhv3qp1v0blr7daxaw6wfprd6bx0r75nshhrmaxl11y8vlg"
+   "commit": "c7fb285218c685972f48a43a82247eddd3da8102",
+   "sha256": "0g9r17rj571sh7jmdjl8g66y3lhc3ssjfrhaf81piscnxbq0myfa"
   },
   "stable": {
    "version": [
     1,
     2,
-    0
+    1
    ],
-   "commit": "cebf87c7c19eff0cb7a81225dc052e21861b12ae",
-   "sha256": "0gmy84p30g16nhx4scwyyjg2jsisrpki577m9hyiyg7wjwq2x85b"
+   "commit": "6be1f422f2388a8b39945a1823030d080ed10290",
+   "sha256": "1qzaygdxhnaqbv7impmh4vli8k7nzk2r0giv4yacd0waq3flqmj6"
   }
  },
  {
@@ -124137,28 +124420,28 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20250306,
-    1916
+    20250401,
+    1655
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "4030862396130b3dcfedabe509a4fc6cb218c49f",
-   "sha256": "0qyc1gp6i8hznz7smab7xlxi76sphl6sy49zlciq7rhl4k87hka8"
+   "commit": "afc88b24e4faa5c7e246303648e70b4507652f32",
+   "sha256": "1p3l2j1jrs39j1arzhczwi1ndcqmj5wvbq0y88brk3srzkwj69dr"
   },
   "stable": {
    "version": [
     0,
     8,
-    5
+    7
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "b51a52a9c7a6562c19d03de4ce30b9c071bca8d2",
-   "sha256": "0f1gdxdj7mrmjmqswlj2lwagr6dpfhkm7732gh0jcgc4iy40vac9"
+   "commit": "afc88b24e4faa5c7e246303648e70b4507652f32",
+   "sha256": "1p3l2j1jrs39j1arzhczwi1ndcqmj5wvbq0y88brk3srzkwj69dr"
   }
  },
  {
@@ -124626,13 +124909,13 @@
    "version": [
     0,
     12,
-    264
+    267
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "ca28bd803de0af069a8a931bc4b3295af02633cc",
-   "sha256": "03hbb94miz2rd11inp3cmwxzchvwxpkbjgd5p8zs4sl3lzq37w7m"
+   "commit": "ddc021402295b9c5591a173e3447f8c25a2bd0a0",
+   "sha256": "1jq55zzh8jmmp5sa3fl603r823pp5vck3a65mgbbf96j9y5jrny3"
   }
  },
  {
@@ -124709,8 +124992,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20250105,
-    1321
+    20250322,
+    1303
    ],
    "deps": [
     "ace-window",
@@ -124722,13 +125005,13 @@
     "pfuture",
     "s"
    ],
-   "commit": "32bb3dd02ddfca85661614b3b227e770fab821e2",
-   "sha256": "0ys4mn9rgx4mc7s701hz2a4z7ymghbd1248yj26ygal89jpar9sq"
+   "commit": "96a808f06760ec8c595d27eb5c991ea905c948f6",
+   "sha256": "0wqrv7nvz6jjq9kw104wz6jj1pawdkz7fxpgi6785grn08r3m4m9"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
    "deps": [
     "ace-window",
@@ -124740,8 +125023,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
-   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   }
  },
  {
@@ -124752,27 +125035,27 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20240131,
-    2042
+    20250320,
+    2145
    ],
    "deps": [
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "bcba09c1581c4bd93ff0217d464aead04f6d26d4",
-   "sha256": "051x78qpzclzr8mic5z3rpr1j3f5a5apcnn9rhah1rnxg5z9gqa7"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
    "deps": [
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
-   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   }
  },
  {
@@ -124783,27 +125066,27 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20241222,
-    1336
+    20250320,
+    2145
    ],
    "deps": [
     "evil",
     "treemacs"
    ],
-   "commit": "011f310eeb51db0ccad7b00b7cbd0f1ccddbb588",
-   "sha256": "1d988i32j4y3c1w4b5sh4962z2j78nyi4x0r6l4rp171g6649k1v"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
    "deps": [
     "evil",
     "treemacs"
    ],
-   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
-   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   }
  },
  {
@@ -124814,25 +125097,25 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20241017,
-    2046
+    20250320,
+    2145
    ],
    "deps": [
     "treemacs"
    ],
-   "commit": "63e80d4b96c2a411da0beaee8a1e46f116e05e27",
-   "sha256": "1bibbphybx0qbc0w8lhr8zpc9fl9pfcn3721vmjmr3qkh0w695rk"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
    "deps": [
     "treemacs"
    ],
-   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
-   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   }
  },
  {
@@ -124843,29 +125126,29 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20240131,
-    2042
+    20250320,
+    2145
    ],
    "deps": [
     "magit",
     "pfuture",
     "treemacs"
    ],
-   "commit": "bcba09c1581c4bd93ff0217d464aead04f6d26d4",
-   "sha256": "051x78qpzclzr8mic5z3rpr1j3f5a5apcnn9rhah1rnxg5z9gqa7"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
    "deps": [
     "magit",
     "pfuture",
     "treemacs"
    ],
-   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
-   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   }
  },
  {
@@ -124908,29 +125191,29 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20240131,
-    2042
+    20250320,
+    2145
    ],
    "deps": [
     "dash",
     "persp-mode",
     "treemacs"
    ],
-   "commit": "bcba09c1581c4bd93ff0217d464aead04f6d26d4",
-   "sha256": "051x78qpzclzr8mic5z3rpr1j3f5a5apcnn9rhah1rnxg5z9gqa7"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
    "deps": [
     "dash",
     "persp-mode",
     "treemacs"
    ],
-   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
-   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   }
  },
  {
@@ -124941,29 +125224,29 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20240131,
-    2042
+    20250320,
+    2145
    ],
    "deps": [
     "dash",
     "perspective",
     "treemacs"
    ],
-   "commit": "bcba09c1581c4bd93ff0217d464aead04f6d26d4",
-   "sha256": "051x78qpzclzr8mic5z3rpr1j3f5a5apcnn9rhah1rnxg5z9gqa7"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
    "deps": [
     "dash",
     "perspective",
     "treemacs"
    ],
-   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
-   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   }
  },
  {
@@ -124974,27 +125257,27 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20240131,
-    2042
+    20250320,
+    2206
    ],
    "deps": [
     "projectile",
     "treemacs"
    ],
-   "commit": "bcba09c1581c4bd93ff0217d464aead04f6d26d4",
-   "sha256": "051x78qpzclzr8mic5z3rpr1j3f5a5apcnn9rhah1rnxg5z9gqa7"
+   "commit": "f80a309319c2374585babcb3e00ea6f3314160f3",
+   "sha256": "0b7k6nq6nqbw5qbia4srg1ci6c078f3ziwz1jpn2gmiy1w1parcc"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
    "deps": [
     "projectile",
     "treemacs"
    ],
-   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
-   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   }
  },
  {
@@ -125005,27 +125288,27 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20241202,
-    2117
+    20250320,
+    2145
    ],
    "deps": [
     "dash",
     "treemacs"
    ],
-   "commit": "4364a660447fa5f322c172f6b310115bbc091d12",
-   "sha256": "0kaj5yhi9380xhdgkybn6qwlm92d8j53rd00qf516nvwjg1fsnys"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
    "deps": [
     "dash",
     "treemacs"
    ],
-   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
-   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
+   "commit": "55079b017fb821a34ace398cd3d8c5b556a22f6d",
+   "sha256": "0z8pc7y8p32vhlv5ibr11mrd8r8fk09dfgsj7a63d48r992p7gih"
   }
  },
  {
@@ -125623,26 +125906,26 @@
   "repo": "szermatt/turtles",
   "unstable": {
    "version": [
-    20250113,
-    1249
+    20250315,
+    1650
    ],
    "deps": [
     "compat"
    ],
-   "commit": "3b7a9fdfd5b12decaef86e4988314e5a027959bb",
-   "sha256": "0rrkbmdjlr26yphfagsbdkl9ndprkm9ag2y9cgmzml6g2m7jpai9"
+   "commit": "7dca66a67173c63b27d5c6d8aa3e0248fd7f8b83",
+   "sha256": "1p87ll90v30z62a3wqs0s3zyabz4a38p56zkgqx3pxgfk82drzsf"
   },
   "stable": {
    "version": [
     2,
     0,
-    0
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "08bd2c218f1ab75711c62bfa549beb2094009270",
-   "sha256": "0gwnsrfiiizcrcccbs3pyx030wydg6xmh7vy9r7lvbh8hmxghbyg"
+   "commit": "c46eb01d73601449f8ae48786bb8f22d17f137da",
+   "sha256": "1cipfgzx8ws79lzx7dfqr9lbirxf5fl332y8m5wz46455421avgi"
   }
  },
  {
@@ -125758,15 +126041,15 @@
   "repo": "tmalsburg/txl.el",
   "unstable": {
    "version": [
-    20240916,
-    618
+    20250318,
+    726
    ],
    "deps": [
     "guess-language",
     "request"
    ],
-   "commit": "b60b2127cd342d54cb4f54984e84f6e39da68678",
-   "sha256": "101kj77jvdkjlnn64h6k8x3flwi0qxmr3ydagarn8as9dvxxsf6l"
+   "commit": "95064614df192c563b37e6135f5986c786a6826e",
+   "sha256": "0rxq13nviz7681ajmlklys87iwv6i940r5jk8z06dxxp8a7a65ri"
   }
  },
  {
@@ -126767,14 +127050,14 @@
   "repo": "tbanel/uniline",
   "unstable": {
    "version": [
-    20250309,
-    1626
+    20250331,
+    1141
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "6ee84401a55f446f53cb2785760914dbd85aa36a",
-   "sha256": "1rb06224xn5zwfw4wm8ih847qg8122g5x53h20ac61pwlpi1hzwr"
+   "commit": "d7b1e74010c732c721d96d4d1adf964d31aded2f",
+   "sha256": "0qb0xbpgbjqk4mmail99r9lxbvmqcbgi5s35bzg8baxqh0dlrqzf"
   }
  },
  {
@@ -127330,8 +127613,8 @@
   "repo": "waymondo/use-package-chords",
   "unstable": {
    "version": [
-    20241115,
-    2228
+    20250330,
+    1852
    ],
    "deps": [
     "bind-chord",
@@ -127339,8 +127622,8 @@
     "key-chord",
     "use-package"
    ],
-   "commit": "a2b16a1e64b19ae9428a6cd8f3e09b8159707a29",
-   "sha256": "0krskz087vy4iws01w5wxsn7b0pkncsn6s1vj9ywagn5i1z6a34x"
+   "commit": "0793b50e2bf1ec8bfc532b10baeef716c5aa947a",
+   "sha256": "0dkiic5yrdmjkyrahm10ggx0scp4ixqbb184i55f6fpf8yvy6nd8"
   },
   "stable": {
    "version": [
@@ -128248,15 +128531,15 @@
   "repo": "applied-science/emacs-vega-view",
   "unstable": {
    "version": [
-    20210401,
-    1115
+    20250327,
+    1716
    ],
    "deps": [
     "cider",
     "parseedn"
    ],
-   "commit": "3793025a523a86acc6255b4183b12ebfc95e1116",
-   "sha256": "0w8v0ivwq3i42mxfxk5zvlx1lz4di06dpd93j2j13ns5h46vxhc0"
+   "commit": "36e7cc84b25e67b50c5ca677d5ca0f7b7c27469f",
+   "sha256": "18xl1m25v5yp2g5fbsb5vbm5708mdv633a5ad1nj5pak228p6lhk"
   }
  },
  {
@@ -128297,20 +128580,20 @@
   "repo": "federicotdn/verb",
   "unstable": {
    "version": [
-    20250309,
-    2043
+    20250318,
+    2150
    ],
-   "commit": "151ed6bbfff71939a1481b60b9cfd2d720d56785",
-   "sha256": "1wh0a7ilgdm76xjpjcj7salxbkgcacyks5rkjdx41kl1r0rbsc63"
+   "commit": "2e778afd08b8a9872b8273528052f52d53c2bd45",
+   "sha256": "12y2shqhbl21xj18hldg17n03pq3qcycwmswxdwr0pnac8613pq6"
   },
   "stable": {
    "version": [
     3,
-    0,
+    1,
     0
    ],
-   "commit": "2c46542a64e79919496f5a8255b7321f6ba00fd1",
-   "sha256": "0kkdlckbmj8sq1r8if53c6hdqgy92vxvcx5c2dm8byndmjnqqc2n"
+   "commit": "2e778afd08b8a9872b8273528052f52d53c2bd45",
+   "sha256": "12y2shqhbl21xj18hldg17n03pq3qcycwmswxdwr0pnac8613pq6"
   }
  },
  {
@@ -128358,8 +128641,8 @@
   "repo": "gmlarumbe/verilog-ext",
   "unstable": {
    "version": [
-    20250225,
-    2258
+    20250318,
+    1344
    ],
    "deps": [
     "ag",
@@ -128374,8 +128657,8 @@
     "verilog-ts-mode",
     "yasnippet"
    ],
-   "commit": "f742d531412733b0217147eb862fecfa09fa3753",
-   "sha256": "04iwmybmgasz12gc2ghqm36q36537srgkz4c6w3s836sg3ahzljm"
+   "commit": "028bac2b106079c147dddfc361e60b644b449426",
+   "sha256": "0sfv0ilakg2rgycfw6ab9mp2afcfw7cfirdwlp8pxmjj653sv45v"
   },
   "stable": {
    "version": [
@@ -128408,14 +128691,14 @@
   "repo": "gmlarumbe/verilog-ts-mode",
   "unstable": {
    "version": [
-    20250303,
-    1538
+    20250320,
+    1821
    ],
    "deps": [
     "verilog-mode"
    ],
-   "commit": "dc26feeff79afb4206723f5b7e0d69f0baec298c",
-   "sha256": "009kzdkvvpv4r329d03bciz890d2sbcil5b6i2z5s7f4gf861fjn"
+   "commit": "7f5682603de99ff8922f108ab42066a48ba85b6a",
+   "sha256": "1plczm4pdivqjxj905z5k8k974p1hxwx6018j1ba3jnqlw3ig4q7"
   },
   "stable": {
    "version": [
@@ -128498,14 +128781,14 @@
   "repo": "baron42bba/vertica-snippets",
   "unstable": {
    "version": [
-    20240917,
-    1129
+    20250314,
+    927
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "1b6f234c81aaf1b0f0e445d1ad91a7580a4c8630",
-   "sha256": "1rw0j11x8mq8lm9pvp35qhdl217w40i1d16d8bcm69lwrfkx39kf"
+   "commit": "5a77be72074c196cc419852d58c14703ff5ba55a",
+   "sha256": "06gla1xi27hwhlj7gw1ryzzjf1mmr4mz304djlrgsp1hgs9q2q7c"
   }
  },
  {
@@ -128516,14 +128799,14 @@
   "repo": "minad/vertico",
   "unstable": {
    "version": [
-    20250311,
-    1655
+    20250318,
+    1630
    ],
    "deps": [
     "compat"
    ],
-   "commit": "026a81a9c893b1d73cdbcb12436a0fad3ebdeb5f",
-   "sha256": "0qgw0mhfrjylhyznjmjf7wqs5p3xvdv0lq19pql54plbnr6fspqk"
+   "commit": "c3b788b6bea10e3493ebc05a96bbde294824cff6",
+   "sha256": "0z35pl6rn5a7f8aq7vp4vv7862miah8c0yza6843rgyri4qff6ra"
   },
   "stable": {
    "version": [
@@ -128623,8 +128906,8 @@
   "repo": "gmlarumbe/vhdl-ext",
   "unstable": {
    "version": [
-    20241205,
-    1630
+    20250318,
+    1348
    ],
    "deps": [
     "ag",
@@ -128636,8 +128919,8 @@
     "ripgrep",
     "vhdl-ts-mode"
    ],
-   "commit": "3f5f0778e87d9d4272903797a2366e603f9f1641",
-   "sha256": "0vgmhsgrh8x8br5grnh1jnf01r2q148xxyf028jgaq09wwjkdvkc"
+   "commit": "277cfaa9a1a4fa051ae94b331c59a02336adbafe",
+   "sha256": "13rj7ahh6pplpclgdjq1l59lf073s26wwwxp49fk9dwzphb9yq84"
   },
   "stable": {
    "version": [
@@ -128700,11 +128983,11 @@
   "repo": "gmlarumbe/vhdl-ts-mode",
   "unstable": {
    "version": [
-    20250110,
-    117
+    20250318,
+    1346
    ],
-   "commit": "0c0b8f769de13f9e63d84032e50bd4a8578335ed",
-   "sha256": "0n2x8ghh5n28v5nzlks5yf9wh38cyd9l7kvwad9qmwxga0mm36sr"
+   "commit": "3fb4af3653323979eb66b4c01f850fa03335046a",
+   "sha256": "19v3l37qzhkl22ignn5a8j0fw4az1gc185j4cs9rfh6byq8glpi3"
   },
   "stable": {
    "version": [
@@ -129035,20 +129318,19 @@
   "repo": "joostkremers/visual-fill-column",
   "unstable": {
    "version": [
-    20250204,
-    2336
+    20250323,
+    1529
    ],
-   "commit": "d4464130a21733671a53f915a697dea65888473f",
-   "sha256": "1a7xqc4cnpwy8rd4grp539zmb7qaqjvx906qbzdixcb3dq7szj3b"
+   "commit": "30fc3e4ea9aa415eccc873e5d7c4f1bbc0491495",
+   "sha256": "0sy01jx8z229ival3y4bj0jrb3w2ys8kiw3bmy6ssjwbl7xlyxxj"
   },
   "stable": {
    "version": [
     2,
-    6,
-    3
+    7
    ],
-   "commit": "e04d3521b6dc2435de4c4a4b9cac5feb194f0d5b",
-   "sha256": "1bsymwzpvp4rqljidrixp3kc7kxjwsy5mkap6jw9rvpm6apy3b0n"
+   "commit": "30fc3e4ea9aa415eccc873e5d7c4f1bbc0491495",
+   "sha256": "0sy01jx8z229ival3y4bj0jrb3w2ys8kiw3bmy6ssjwbl7xlyxxj"
   }
  },
  {
@@ -129119,11 +129401,11 @@
   "repo": "szermatt/visual-replace",
   "unstable": {
    "version": [
-    20250102,
-    2043
+    20250324,
+    1842
    ],
-   "commit": "a2ae4d0116192d34d5142857cb7c27c8091c4da5",
-   "sha256": "054z8p1kw698ifigcx5pyb8wnz988h0k2hny89515n84p3d0z0m0"
+   "commit": "2897c4b323cf38b58a23a78ecb5b081192dea3b7",
+   "sha256": "0xvdn4y5w5d49cmjkmd2s1jjc8kjm683i96x310k45hp7hvq11px"
   },
   "stable": {
    "version": [
@@ -129225,11 +129507,11 @@
   "repo": "k-talo/volatile-highlights.el",
   "unstable": {
    "version": [
-    20240913,
-    2206
+    20250402,
+    1217
    ],
-   "commit": "afccb5ce83848c3daa937098da83af45b50b71b4",
-   "sha256": "0rlqwj6whxbvzgkf78d8arjva49aphj4bd2wkpv8djykcmi8nf6m"
+   "commit": "ca4c7fed9d85d5f5119e9a0f895629804dcb2e99",
+   "sha256": "1bj0klr1zcbnfrmqld9dync5dh9v6yaaw72xpcyq6cm7sanhfcp3"
   },
   "stable": {
    "version": [
@@ -129929,16 +130211,16 @@
   "repo": "emacsmirror/wanderlust",
   "unstable": {
    "version": [
-    20241125,
-    2206
+    20250330,
+    1813
    ],
    "deps": [
     "apel",
     "flim",
     "semi"
    ],
-   "commit": "dddd7d64f27747cfa546d6656beee6ec4e5c55cf",
-   "sha256": "0qd6d6yd2sr3mv8wb22py7yvnib6nk9jpqfj0fkib0x0w9anfxz8"
+   "commit": "840bb4b137a2e35cb30f4b78437b11b852ef6389",
+   "sha256": "1g8kx22i2j9pl4xz5frf5gf6ccklwpna63jfnsxqkmvq4m2qpa88"
   }
  },
  {
@@ -130009,11 +130291,11 @@
   "repo": "gmlarumbe/wavedrom-mode",
   "unstable": {
    "version": [
-    20240329,
-    1800
+    20250318,
+    1349
    ],
-   "commit": "758a29e975e76ad616bbe18b657a5ce78fd32d32",
-   "sha256": "091aagn1mi1in4kn94b2cvcw0hfm7zfypgsc7gg5bq8hklg000vq"
+   "commit": "249aec11fdab12ae6228c2bc2580b581d16e3443",
+   "sha256": "1anw072va8w3648zdb62437mjg76b098jq6jhy0bc3qpbxb74cai"
   },
   "stable": {
    "version": [
@@ -132338,17 +132620,17 @@
  },
  {
   "ename": "ws-butler",
-  "commit": "855ea20024b606314f8590129259747cac0bcc97",
-  "sha256": "1k5nhj37r51i0czrlafra53wir73p0nbq83jjccqmw4p4xk6axl3",
-  "fetcher": "github",
-  "repo": "lewang/ws-butler",
+  "commit": "3b41910f55e0c8e10668c788614cd61c480e860b",
+  "sha256": "1amzz3xjxf3gp7qfxf33pclk82iwnlcm462iy4fz3ikvck08cbbz",
+  "fetcher": "git",
+  "url": "https://git.savannah.gnu.org/git/emacs/nongnu.git",
   "unstable": {
    "version": [
-    20241107,
-    519
+    20250310,
+    205
    ],
-   "commit": "d3927f6131f215e9cd3e1f747be5a91e5be8ca9a",
-   "sha256": "17f73isx2wdwzjcxparyy7ngl4cha0g69da1d72b3yidzim1kh6h"
+   "commit": "9ee5a7657a22e836618813c2e2b64a548d27d2ff",
+   "sha256": "0ivpgib2bxv7x6cp04mj8crc1a60d7c77jcc59sj14scq4jqbmjb"
   },
   "stable": {
    "version": [
@@ -132512,14 +132794,14 @@
   "repo": "jobbflykt/x509-mode",
   "unstable": {
    "version": [
-    20250225,
-    632
+    20250317,
+    1016
    ],
    "deps": [
     "compat"
    ],
-   "commit": "fe2ebffaf4f1d876108df5c386ae55e0154eed02",
-   "sha256": "0fgfvr64gbdfgqjvng5bqg2jpg5s5d99di77fn3vfkay2zadpmji"
+   "commit": "a59a548f087bfad4f81d9410b6facdcf0fdd98f9",
+   "sha256": "15mypcysz2f4f027j7k9yh6inrj24dllpiqxjc89srw8j6k770qb"
   }
  },
  {
@@ -132642,8 +132924,8 @@
   "repo": "dandavison/xenops",
   "unstable": {
    "version": [
-    20250103,
-    1420
+    20250318,
+    1613
    ],
    "deps": [
     "aio",
@@ -132653,8 +132935,8 @@
     "f",
     "s"
    ],
-   "commit": "6d9a8d654a6102484ac9087f25931f0664e7dd07",
-   "sha256": "1sasm6rrhvsqndcwm74cgmlk96g2wx81fk9z32rq095yvim4y5qq"
+   "commit": "de8bce9af99476b58742679a77ac09bdb7ea0c76",
+   "sha256": "0jmhfrj0gk9zlgn6d9wkaml3mrk9jzc8awc7q2mi3cwzbw1x94af"
   },
   "stable": {
    "version": [
@@ -133381,11 +133663,11 @@
   "repo": "zkry/yaml.el",
   "unstable": {
    "version": [
-    20250208,
-    1534
+    20250316,
+    1721
    ],
-   "commit": "09e46d563f1f3ff948852e08360c7d3c76e2acba",
-   "sha256": "131g2nv18fjcqgc9v17b0a7zyw2m6ydbhj6riahihd340bci2s6w"
+   "commit": "f99ef76c80e6fc3fcf650c4fe34e10726594a4c4",
+   "sha256": "1fpfyrbi8dzbcck0k1whszqr9qmyw4x6rk68sxzz7zr5sqw69172"
   },
   "stable": {
    "version": [
