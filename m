From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] melpa-packages: updated 2025-02-01 (from overlay)
Date: Sat, 01 Feb 2025 02:55:17 +0000
Message-ID: <378426.patch.50feeb1e957a@nixpkgs.nixlore.dev>
In-Reply-To: <378426@nixpkgs.nixlore.dev>
References: <378426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378426/commits/50feeb1e957a80a12eb990a3a4ee278c74b91e6e
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 718 +++++++++---------
 1 file changed, 361 insertions(+), 357 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 9fa1a043c0a7..bee4e57a74a5 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1734,11 +1734,11 @@
   "repo": "brownts/ada-ts-mode",
   "unstable": {
    "version": [
-    20250111,
-    1616
+    20250130,
+    146
    ],
-   "commit": "cf8699bbdf62b2647828105b792de144bf05c8da",
-   "sha256": "0hd5wdp6f7r55k649wvxv4lfvlmxm4ypig7g98a1b9mka4g2w703"
+   "commit": "3b5bb777dc3d3d0f2be66d24a8cd663e6863db97",
+   "sha256": "021jhfxvnl72mdl6cjyzynvn5df0mpya7025wnmjaf45dl29kk1c"
   }
  },
  {
@@ -1951,25 +1951,25 @@
   "repo": "minad/affe",
   "unstable": {
    "version": [
-    20250110,
-    2348
+    20250128,
+    839
    ],
    "deps": [
     "consult"
    ],
-   "commit": "649daaa9087446d14f11af9d52268cfb930e4a08",
-   "sha256": "1larjf7wiybx5k3klzg8swg71g7zs5d8w8s7zh0fhszj2kp1l6zs"
+   "commit": "a1607fbc66789408128e12c9224b6a6c51d12bcb",
+   "sha256": "166v7d120hbk6vczj1iam85xivk6wwpvga8m0vxgcii19issh5b3"
   },
   "stable": {
    "version": [
     0,
-    8
+    9
    ],
    "deps": [
     "consult"
    ],
-   "commit": "caec8551df2ce09868af5147ef33c065f81ff4b5",
-   "sha256": "0pzx0az6nk1ws5kgnaxkmm270lyw6m10986gigp45fxic35fn8lz"
+   "commit": "a1607fbc66789408128e12c9224b6a6c51d12bcb",
+   "sha256": "166v7d120hbk6vczj1iam85xivk6wwpvga8m0vxgcii19issh5b3"
   }
  },
  {
@@ -6143,15 +6143,15 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20240419,
-    452
+    20250127,
+    1315
    ],
    "deps": [
     "avy",
     "embark"
    ],
-   "commit": "195add1f1ccd1059472c9df7334c97c4d155425e",
-   "sha256": "1361jvwr3wjbpmq6dfkrhhhv9vrmqpkp1j18syp311g6h8hzi3hg"
+   "commit": "755cb49b59801ff420193cc0e3b1a7aa12bf22e3",
+   "sha256": "0n8khkgk3mnm48b9426radzmrgda0k6zcc0c0ws8yl2gpnkblkxn"
   },
   "stable": {
    "version": [
@@ -6711,19 +6711,20 @@
   "repo": "WJCFerguson/banner-comment",
   "unstable": {
    "version": [
-    20190606,
-    1809
+    20250131,
+    300
    ],
-   "commit": "35d3315683d3f97605207691b77e9f447af18fe2",
-   "sha256": "0f48mvzy5wxx5f975hsqp00p9vmjda2wlxsprws5jgmpn95hbbs8"
+   "commit": "216ba051451df72796daaae9744cd9dbdaeb5fc6",
+   "sha256": "1hyccpqwlml6z6r0smmfh9d2i0pgvh8djnmyfv35440mn1ws6fz9"
   },
   "stable": {
    "version": [
     2,
-    7
+    8,
+    1
    ],
-   "commit": "ac52f6b24e590787a385c08cc3751d6f2ddca815",
-   "sha256": "1630py97ldh3w71s26jbcxk58529g03sl0padnzqj0rbqy82yw8w"
+   "commit": "216ba051451df72796daaae9744cd9dbdaeb5fc6",
+   "sha256": "1hyccpqwlml6z6r0smmfh9d2i0pgvh8djnmyfv35440mn1ws6fz9"
   }
  },
  {
@@ -10929,25 +10930,25 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20250116,
-    1230
+    20250128,
+    819
    ],
    "deps": [
     "compat"
    ],
-   "commit": "cf0553114f51d8970837423f1b2da4f0980cb1e1",
-   "sha256": "0za1v6a68g4xkd3bacl02x90xzrnbic3k0gp809m1prh67286ksj"
+   "commit": "118db73710466ab03708e7511f4bff7827057000",
+   "sha256": "0pcgxv011z0gl0g38yh2dr09sx17pwpbvydz2dzvm730k9lbyikh"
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
-   "commit": "bd40091f8ce1202632bf660bb8bfe78096ea4c0d",
-   "sha256": "0ij4skr231bh3qs7s49h4ni8zkagg8k6b3jr611c0wax5gas1jzl"
+   "commit": "118db73710466ab03708e7511f4bff7827057000",
+   "sha256": "0pcgxv011z0gl0g38yh2dr09sx17pwpbvydz2dzvm730k9lbyikh"
   }
  },
  {
@@ -11257,26 +11258,26 @@
   "repo": "kickingvegas/casual",
   "unstable": {
    "version": [
-    20250106,
-    2354
+    20250130,
+    2100
    ],
    "deps": [
     "transient"
    ],
-   "commit": "2d1cfd6fe4b16393770a7826026b48948eccb02a",
-   "sha256": "0x4iskd95a7hqxjm5bnvnkqdd2fg2g9cwxgxxg40jhv7na05g8h4"
+   "commit": "6d1ab1b23d7481fe4ebfdce3ebafb97dbb20c561",
+   "sha256": "0kpnv4mkzl03fx7h8cdrxd8qx1d99nywbn41f11zdgzvy4fr7mm0"
   },
   "stable": {
    "version": [
     2,
-    2,
-    8
+    3,
+    0
    ],
    "deps": [
     "transient"
    ],
-   "commit": "2d1cfd6fe4b16393770a7826026b48948eccb02a",
-   "sha256": "0x4iskd95a7hqxjm5bnvnkqdd2fg2g9cwxgxxg40jhv7na05g8h4"
+   "commit": "6d1ab1b23d7481fe4ebfdce3ebafb97dbb20c561",
+   "sha256": "0kpnv4mkzl03fx7h8cdrxd8qx1d99nywbn41f11zdgzvy4fr7mm0"
   }
  },
  {
@@ -11997,11 +11998,11 @@
   "repo": "GrammarSoft/cg3",
   "unstable": {
    "version": [
-    20240808,
-    1902
+    20250130,
+    1433
    ],
-   "commit": "07e099991185330b1d14e940e6e0e1d203972183",
-   "sha256": "1d4z03n8bl00axrkdkknmw48dlsf83s4fbh5gw9dcd01a41157dh"
+   "commit": "9f3d75193e0a5988e51a901644356f4bec618d7f",
+   "sha256": "08jbqkii2vndy82lairij95qylhf7nz55z3d39z58iavqp42dsih"
   },
   "stable": {
    "version": [
@@ -18141,25 +18142,25 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20250121,
-    1423
+    20250128,
+    1730
    ],
    "deps": [
     "compat"
    ],
-   "commit": "31b5c191f9869aa26bedf35991635e03539a1270",
-   "sha256": "0v54bpnhh2bj8l4xaz9zfdzsbf9glmkdqg7qrr7mrlpaq9s5giix"
+   "commit": "5b0c682d7092e02a0e8e0f047370be8c61ad3b4e",
+   "sha256": "0aryd22lcg2c0fq6ir5ajmjp81rc6kdv88z2q62pv46vmfwwm61h"
   },
   "stable": {
    "version": [
-    1,
-    9
+    2,
+    0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0d0ae4659ecaa3c12927fa3982c49610da573a88",
-   "sha256": "0gp5vj96gwlxzm9fqvr1hzqzdiilfypz5nvs46f50lqn2r4bsl96"
+   "commit": "03fa8f6b7482eab1dee85d32ab604f0b7312cf82",
+   "sha256": "0dvj5l6y3s292p0hi66l43g5ykbrvi1glh71n8slkayg76c8jqfp"
   }
  },
  {
@@ -18871,15 +18872,15 @@
   "repo": "eki3z/consult-todo",
   "unstable": {
    "version": [
-    20250123,
-    1915
+    20250131,
+    1447
    ],
    "deps": [
     "consult",
     "hl-todo"
    ],
-   "commit": "0d962bd5115ae312505df7f63c9cb82a225245ca",
-   "sha256": "17dhi20jm636xpm9xj14mn3y60vak98aaqavhcpcsnxlyzlgxqvp"
+   "commit": "f661eed4d5eac1f08db499e23a3dd15c15f0dd62",
+   "sha256": "1l1qm6zi8cas1wjqpaf2qqnrq59mrxmxr0qxyqfywl730a6yw0l3"
   },
   "stable": {
    "version": [
@@ -19102,17 +19103,20 @@
   "repo": "chep/copilot-chat.el",
   "unstable": {
    "version": [
-    20250124,
-    2300
+    20250129,
+    811
    ],
    "deps": [
     "chatgpt-shell",
     "magit",
     "markdown-mode",
-    "request"
+    "org",
+    "request",
+    "shell-maker",
+    "transient"
    ],
-   "commit": "45d1ff3efee1cf35c40f5bcf5ae49ee3ad3beb37",
-   "sha256": "05ccwkv9f58mxanj1k1jdj94cm6p3sv9s02ym79nbaqr0riv89pm"
+   "commit": "b7648e2f117403f2e12e00e0232a0953799cea24",
+   "sha256": "063lhwm84p06g47c4908imy1r9myjpdx9hzxra8ycj7vigrfpwkj"
   },
   "stable": {
    "version": [
@@ -19279,25 +19283,25 @@
   "repo": "minad/corfu",
   "unstable": {
    "version": [
-    20250120,
-    1855
+    20250128,
+    821
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a401b6a3a645705b4767d938a2efa02183ba96f4",
-   "sha256": "1v9sv5wpb1lxwgpqv6w059k5sjpcxsp8zd6k0vvr9zang2744vd3"
+   "commit": "2c476b442ccfda9935e472b26d9cd60d45726560",
+   "sha256": "0yyc64bfqpsjs5iwgwxm171sg85al4mzj4pv3qd4cpmkgmamrrv3"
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
-   "commit": "b02f674c4523ee139365fe3c1e218af2a90d46d4",
-   "sha256": "11n8qdjpavvy0s1zhxzxxvcv5i07gsjs02ad7fj51p7j8y4hjvym"
+   "commit": "2c476b442ccfda9935e472b26d9cd60d45726560",
+   "sha256": "0yyc64bfqpsjs5iwgwxm171sg85al4mzj4pv3qd4cpmkgmamrrv3"
   }
  },
  {
@@ -20871,15 +20875,15 @@
   "repo": "neeasade/ct.el",
   "unstable": {
    "version": [
-    20241106,
-    2223
+    20250129,
+    153
    ],
    "deps": [
     "dash",
     "hsluv"
    ],
-   "commit": "6cb398e3a04545153a7428af263ae2fa1a4c4737",
-   "sha256": "0qrcm7zl5j992xd7ar6mnrs15pa47wh7xj9vqjxc6qrbbnys8dyl"
+   "commit": "87276ddb75663a20d629ace5e321f614583e8f71",
+   "sha256": "1iq4rvfgx83vvvmildfj76sjih3grrnm7l3qmr0gmp7cx62xfdvi"
   }
  },
  {
@@ -24744,11 +24748,11 @@
   "repo": "thomp/dired-launch",
   "unstable": {
    "version": [
-    20250124,
-    1924
+    20250128,
+    1955
    ],
-   "commit": "ecd47728e8a1145d2904a592a7daf55fdf89c8dd",
-   "sha256": "0rip38syr4ggb4q60ayn6gkn5bfsvmmbl94c39a52zijgr0n6hga"
+   "commit": "32ba5b600034a58511fc243fd06165cc07120cbb",
+   "sha256": "13pr50xvjsm0rmp6n9sxskgp8xc3989mzn6j5s3d2lxp54nwc3pd"
   }
  },
  {
@@ -27248,19 +27252,19 @@
   "repo": "jscheid/dtrt-indent",
   "unstable": {
    "version": [
-    20250126,
-    2126
+    20250130,
+    1702
    ],
-   "commit": "61b856e1732d81585c23f0196f37b6723ffb9cec",
-   "sha256": "0jjdqlhv97i6xj6dcp50hqgwgl760iqxp7mnp96ivvqzqc7sq9am"
+   "commit": "22498ca24ac93c051d233abef630aece1ac45dd1",
+   "sha256": "1j3sqfs791cmxa3mysrl4r4wxg96dqkkcikqs363qfvi3688k4z9"
   },
   "stable": {
    "version": [
     1,
-    20
+    23
    ],
-   "commit": "c78948c9b966823cd486bdf5a49880159c9c1bf1",
-   "sha256": "0x5bvxn37ki9a71bsv5fhr979yszspclnpcssqlxy1an0snkzmzq"
+   "commit": "4a5c08c9e0d79d56cfe2e39ccb57b10ddb40f9b5",
+   "sha256": "0qhnjq3dkdsqgpi9vjn4m0lyzx3jg2z5j0nb895x7nh7c1vhikbi"
   }
  },
  {
@@ -27565,11 +27569,11 @@
   "repo": "xenodium/dwim-shell-command",
   "unstable": {
    "version": [
-    20241115,
-    845
+    20250131,
+    1520
    ],
-   "commit": "1fa8b9d361f01618bf65111ac0b253adb0599a09",
-   "sha256": "1alkd06m9f7p16a1fw1c8kmgg9az21fkc4xfspai122az1wpp83n"
+   "commit": "d1e35b09ac7ad0fc7571083248f8d54a40250883",
+   "sha256": "1lf0r4bhjb8w8pa7j22pyf56qhiwz7lfs7mbxmh5ly3kd7a2bsad"
   },
   "stable": {
    "version": [
@@ -28078,11 +28082,11 @@
   "repo": "emacs-eask/eask",
   "unstable": {
    "version": [
-    20250115,
-    408
+    20250131,
+    627
    ],
-   "commit": "5eb3a891475fc035cf07b05a466ebd4a5edf1e39",
-   "sha256": "05jbzzhrmzagfv5ka7y7v3bm3j3pdaixm0fyrp6rz1a46zlfnc2v"
+   "commit": "50b70ff0e67bbdbdbf9c37570956c5c47bf50bc2",
+   "sha256": "1gnpn48bj85as7a5c0aasjrhij5wdx3rnl7fhh00kwq8d1s7a40h"
   },
   "stable": {
    "version": [
@@ -28344,14 +28348,14 @@
   "repo": "jamescherti/easysession.el",
   "unstable": {
    "version": [
-    20250124,
-    1920
+    20250131,
+    1341
    ],
    "deps": [
     "f"
    ],
-   "commit": "c2c4fe4da6d11ce8945e20b8d93feb112c05d551",
-   "sha256": "0qwqbfsccmlrywq0lhwv4vl6x7mnyyl8071s8975ip6rv76zyw0b"
+   "commit": "5325fd02e391504fc6edd93152150261718f22f1",
+   "sha256": "08vxmk0c6bkkj6393pijqwzbfahwmr99p4ccgdf8lwaa2nvljb01"
   },
   "stable": {
    "version": [
@@ -29784,15 +29788,15 @@
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20250112,
-    2041
+    20250128,
+    1448
    ],
    "deps": [
     "llm",
     "triples"
    ],
-   "commit": "aed37ebadb0ff7dac12039a0e794519ce0f2e55c",
-   "sha256": "1a13nm0wcyxss5niw0jf0ww9pfqlcp176w9547pj6ad7p6rlwi7l"
+   "commit": "8aabfa6201e2590bc47e908721ad05e3716d9add",
+   "sha256": "00brvkxyzjvyns2x35hb4xccmcp1bccx0y67zqvamrmwv6f2p04h"
   },
   "stable": {
    "version": [
@@ -29971,26 +29975,26 @@
   "repo": "meedstrom/el-job",
   "unstable": {
    "version": [
-    20250121,
-    1602
+    20250131,
+    953
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6c5879c74bf10203ab6f2c91ca346d28d029e20b",
-   "sha256": "0jxq4j7sc46wp4niakrcfavv3jiba89civ492aj4szlx0wnz08pl"
+   "commit": "aa852eaf10b5a9b1618d4c3447b15606b88da4c8",
+   "sha256": "0mj92dsd169ij2g3vmq626vdh5aqc9zbc43yjip7dl1qy4lh34sk"
   },
   "stable": {
    "version": [
     0,
     3,
-    21
+    23
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6c5879c74bf10203ab6f2c91ca346d28d029e20b",
-   "sha256": "0jxq4j7sc46wp4niakrcfavv3jiba89civ492aj4szlx0wnz08pl"
+   "commit": "aa852eaf10b5a9b1618d4c3447b15606b88da4c8",
+   "sha256": "0mj92dsd169ij2g3vmq626vdh5aqc9zbc43yjip7dl1qy4lh34sk"
   }
  },
  {
@@ -31161,8 +31165,8 @@
   "repo": "s-kostyaev/elisa",
   "unstable": {
    "version": [
-    20250102,
-    1639
+    20250128,
+    736
    ],
    "deps": [
     "async",
@@ -31170,14 +31174,14 @@
     "llm",
     "plz"
    ],
-   "commit": "bac0e51c7cad21ab25a0824ea816386ea78858b2",
-   "sha256": "1d6qz2skpnbm66yf5i8yd3l543frb6jp36fn325d3jw35kw29799"
+   "commit": "bfd4f2a2dab054adc788d82447432e059fbd0f8c",
+   "sha256": "08qsd0h6xs1j04mfkgjgwxgq2vlyn6jqcr0h59z69cmhps417jvp"
   },
   "stable": {
    "version": [
     1,
     1,
-    4
+    5
    ],
    "deps": [
     "async",
@@ -31185,8 +31189,8 @@
     "llm",
     "plz"
    ],
-   "commit": "bac0e51c7cad21ab25a0824ea816386ea78858b2",
-   "sha256": "1d6qz2skpnbm66yf5i8yd3l543frb6jp36fn325d3jw35kw29799"
+   "commit": "bfd4f2a2dab054adc788d82447432e059fbd0f8c",
+   "sha256": "08qsd0h6xs1j04mfkgjgwxgq2vlyn6jqcr0h59z69cmhps417jvp"
   }
  },
  {
@@ -32514,14 +32518,14 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20241003,
-    1953
+    20250127,
+    1315
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d2daad08e04090391b3221fa95000492a1f8aabe",
-   "sha256": "10p76inl6b5xpjyr039p3zbrzw7dkz6hjflv8hn3lrv01krk95vn"
+   "commit": "755cb49b59801ff420193cc0e3b1a7aa12bf22e3",
+   "sha256": "0n8khkgk3mnm48b9426radzmrgda0k6zcc0c0ws8yl2gpnkblkxn"
   },
   "stable": {
    "version": [
@@ -32543,16 +32547,16 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20240919,
-    1831
+    20250127,
+    1315
    ],
    "deps": [
     "compat",
     "consult",
     "embark"
    ],
-   "commit": "718f0f293440b2d5e951c6c4a88ee548180af016",
-   "sha256": "1dy5mbaapdsaw7pn25lkpvc47sajsfxxfsk876b5k7lrfbyy0a45"
+   "commit": "755cb49b59801ff420193cc0e3b1a7aa12bf22e3",
+   "sha256": "0n8khkgk3mnm48b9426radzmrgda0k6zcc0c0ws8yl2gpnkblkxn"
   },
   "stable": {
    "version": [
@@ -46275,14 +46279,14 @@
  },
  {
   "ename": "forge",
-  "commit": "a74629656e9a23133219a0bd805982f1497b35d7",
-  "sha256": "0d0n1lic86gfnhx82vyadhs225j43h9f1d9mrdsvdkp9car32q5n",
+  "commit": "5fad9ce9c4e730fd6073d479ce0d3aca9b2f18b9",
+  "sha256": "024yjicddxjkgqwia82rvi7zfnbbwjyb0ba7slri9fjhxkgcag71",
   "fetcher": "github",
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20250126,
-    1750
+    20250129,
+    2012
    ],
    "deps": [
     "closql",
@@ -46297,8 +46301,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "839dc74b5e8e90e79f1527f75e7242ae2feac973",
-   "sha256": "13gyhamhd4nhygpi5hxfgv9k7lhcz3malzdsvd6qxbmabh8rwhq8"
+   "commit": "0e1579b49fd65bd2bba34487c03cec1dd977313d",
+   "sha256": "1ywkxx9k5m6bwfsn37v1cm6qqggsw7x6y3a4sk7sf5kaa44lqivc"
   },
   "stable": {
    "version": [
@@ -48731,8 +48735,8 @@
  },
  {
   "ename": "ghub",
-  "commit": "a74629656e9a23133219a0bd805982f1497b35d7",
-  "sha256": "0114zfav9lwlypfhk9vxsr9ggnmsqx873x4qsjmmx82zklbcz4lw",
+  "commit": "5fad9ce9c4e730fd6073d479ce0d3aca9b2f18b9",
+  "sha256": "1kdgwcjzrimfn44yf98pk6jy1cr95mh91mi977yfjhwvk7dhk5gr",
   "fetcher": "github",
   "repo": "magit/ghub",
   "unstable": {
@@ -49550,14 +49554,14 @@
   "repo": "pidu/git-timemachine",
   "unstable": {
    "version": [
-    20241125,
-    750
+    20250128,
+    940
    ],
    "deps": [
     "transient"
    ],
-   "commit": "62ebb0c6588d848b1b7b90bf1a3aa4c04e873822",
-   "sha256": "0bc742ifxwc70l5xbddybyz9ck7il4kx4y6abdv2dvg7bjqnangz"
+   "commit": "d1346a76122595aeeb7ebb292765841c6cfd417b",
+   "sha256": "1pa2lks0n9jh9lan1gr2fril49jks7bcrk1xip4197cj5p6wdg4c"
   },
   "stable": {
    "version": [
@@ -52162,8 +52166,8 @@
   "stable": {
    "version": [
     0,
-    47,
-    1
+    48,
+    0
    ],
    "deps": [
     "dash",
@@ -52171,8 +52175,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "f84160224997985dcf92e45f546a2d9f12e1dc74",
-   "sha256": "09nm4q6yn394ndby6x86giiz1wsfx968s3g1gih0wxnckc3k31vr"
+   "commit": "648bbc7f926ca0708e4231f6ab6eb07e1e9a2043",
+   "sha256": "001h6rx6sfysd7gmp8p6hp0rcz7gda4s7y71p5h3nics301n925c"
   }
  },
  {
@@ -52326,15 +52330,15 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20250127,
-    9
+    20250131,
+    803
    ],
    "deps": [
     "compat",
     "transient"
    ],
-   "commit": "de0dedbe31703e2235278868821a3cc364061f74",
-   "sha256": "1q0kgl1i7dqdh0h7hwxv9msc7jd43xph8d23l5b0cfb96q8h2375"
+   "commit": "e1c01f86e602be606915ce18440fb775f8384e77",
+   "sha256": "1sg3vn4j03h7m7djdfxkw30d1mfj4pbr5a4a3wj5as312i712dj8"
   },
   "stable": {
    "version": [
@@ -54542,15 +54546,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20250123,
-    1459
+    20250130,
+    1100
    ],
    "deps": [
     "helm-core",
     "wfnames"
    ],
-   "commit": "87de3fd4d1eaf71c51f68863a9c1848c42a8be17",
-   "sha256": "1kvi742kaj298g8qd59gq4510wq8c00l0fydh479npqn6hh1rwv2"
+   "commit": "9a75f112a1b8a1853bdd01f351595d8981547d26",
+   "sha256": "12y8hal4s4i5x5jhay9xmynq56s0cqibpygv2nsj9n0388shhdp1"
   },
   "stable": {
    "version": [
@@ -55431,14 +55435,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20250126,
-    757
+    20250128,
+    1528
    ],
    "deps": [
     "async"
    ],
-   "commit": "b30d1f3e3bf2e5db6fbc48f5535c501504d8b735",
-   "sha256": "0jz7vfc7qgvdp2v320hxzlk7xz8palp3mw0dasfgixf4g8liics2"
+   "commit": "474bb0cd74fa73076371f3b91f0d122c1d2d459e",
+   "sha256": "1vnwq84hil385xzswfnqb5i7ng301wmx9a37jp56bdlyyzgkahlh"
   },
   "stable": {
    "version": [
@@ -56966,14 +56970,14 @@
   "repo": "emacs-helm/helm-ls-git",
   "unstable": {
    "version": [
-    20240828,
-    607
+    20250127,
+    2041
    ],
    "deps": [
     "helm"
    ],
-   "commit": "9338106a4caa51ba264c75c3a70976629a4aeb7b",
-   "sha256": "1ahh38i1rriz28fvph2qc630bxvhm9dqygslhkrqpg4bcvck25sc"
+   "commit": "d6d061704f375f809a2ee7644149a28e8770b35f",
+   "sha256": "0jyq2jb9j10n9pqfh2vzpzw0v7hcjgzg3rvw95vakwq7iznj04cv"
   },
   "stable": {
    "version": [
@@ -57824,16 +57828,16 @@
   "repo": "bbatsov/helm-projectile",
   "unstable": {
    "version": [
-    20250126,
-    623
+    20250127,
+    1601
    ],
    "deps": [
     "cl-lib",
     "helm",
     "projectile"
    ],
-   "commit": "9db797615e090b134ad53acbfe074482bbd52124",
-   "sha256": "0ca0w3xvqbpljm7aw15spasfkwpmzyx3xgq6hdkjrh0yb09f0za4"
+   "commit": "52ee6ad725d6a82adccb64849f5b7aa2c3aa769c",
+   "sha256": "0cs5wigpnqw3kn718xvkcc7f0zqdd9pijkiv46pi3c832zxa9r9w"
   },
   "stable": {
    "version": [
@@ -60795,26 +60799,26 @@
   "repo": "kaorahi/howm",
   "unstable": {
    "version": [
-    20250122,
-    1141
+    20250130,
+    1113
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "f02a472ed2d79070b2ae84218051c7b066589743",
-   "sha256": "0a95qzaj7cfqdfy2l6fll8rgp5y4r1w80s772nd36kl8r8bw9ip8"
+   "commit": "7243d124161ad312a6dd115d7b8195593c9bf24f",
+   "sha256": "1q1srqb852537l4x3acch9k8d5mgmzm35k5jy1kbhjmvmr2kmi09"
   },
   "stable": {
    "version": [
     1,
     5,
-    2
+    3
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "057516c33dc8f56b54e236944c5d1816207bee60",
-   "sha256": "0kab1k9b25cmvvy7rim3wmsrikfr4fa9gwi20dry52x6nndki9vg"
+   "commit": "7243d124161ad312a6dd115d7b8195593c9bf24f",
+   "sha256": "1q1srqb852537l4x3acch9k8d5mgmzm35k5jy1kbhjmvmr2kmi09"
   }
  },
  {
@@ -61422,11 +61426,11 @@
   "url": "https://git.savannah.gnu.org/git/hyperbole.git",
   "unstable": {
    "version": [
-    20250126,
-    1627
+    20250130,
+    1454
    ],
-   "commit": "4694551e3eddc1ff097f66161a517537ebf9a252",
-   "sha256": "12bq7j24ndffxhjw8ry02lk32yzkyv1cvka5jsbwjswrj3y9pzzw"
+   "commit": "7a7f039b696e428554babe369691f98399f5176a",
+   "sha256": "0z0yjg2gi0gh7kas6lg3qvaawjdbqqc1l5x28m73js7hyhb1pd50"
   },
   "stable": {
    "version": [
@@ -64917,14 +64921,14 @@
   "repo": "WammKD/emacs-iso-639",
   "unstable": {
    "version": [
-    20241209,
-    539
+    20250130,
+    957
    ],
    "deps": [
     "levenshtein"
    ],
-   "commit": "e1bfde31c0af34f2fcaed8ca6726e17f2401edf1",
-   "sha256": "0hhxp36k1nlvz6bd8g2y0xj0m5sb7zz3yq8pr5dqql6fh78rq2hm"
+   "commit": "39b5fa1a51bae99d852a64f1a7423afc33e46ced",
+   "sha256": "1g0lxi4vvmwcwvhhshvf5gv1vp9dzi87293bdxsw1vxdpv9gh8w6"
   },
   "stable": {
    "version": [
@@ -64935,8 +64939,8 @@
    "deps": [
     "levenshtein"
    ],
-   "commit": "e1bfde31c0af34f2fcaed8ca6726e17f2401edf1",
-   "sha256": "0hhxp36k1nlvz6bd8g2y0xj0m5sb7zz3yq8pr5dqql6fh78rq2hm"
+   "commit": "99ebb7281bf5be6e2b2779e67abc7da886055400",
+   "sha256": "0yq7fdsj56c16vncnms2vlb2sljfjm25844p4l3fd7wffb3yfj6i"
   }
  },
  {
@@ -66841,25 +66845,25 @@
   "repo": "minad/jinx",
   "unstable": {
    "version": [
-    20250125,
-    1947
+    20250128,
+    707
    ],
    "deps": [
     "compat"
    ],
-   "commit": "bbda659a74dd9e05ccb28b04efa309338122c950",
-   "sha256": "1xc8p06m2aldr96s7yqjmlql0q33kqzddj0sf21sz1wvfa137zm9"
+   "commit": "2144d03f7bcc3f461b4e67f913dfc0055e4ad7e2",
+   "sha256": "1cxnxwbxfq29793r6f8pvvw2mb9mj7pa7g7z5k46abplkq65ds3g"
   },
   "stable": {
    "version": [
     1,
-    11
+    12
    ],
    "deps": [
     "compat"
    ],
-   "commit": "e603f9b735c342cd6c6de714366cfef77c8b779c",
-   "sha256": "12fnqdxvp8gf2vk37m2v4lfy86m8jjnwl4pw7hsxiamhhvp78y33"
+   "commit": "2144d03f7bcc3f461b4e67f913dfc0055e4ad7e2",
+   "sha256": "1cxnxwbxfq29793r6f8pvvw2mb9mj7pa7g7z5k46abplkq65ds3g"
   }
  },
  {
@@ -69533,28 +69537,28 @@
   "repo": "khoj-ai/khoj",
   "unstable": {
    "version": [
-    20250123,
-    542
+    20250130,
+    1948
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "a3b5ec4737c1acf52738d803bc98d5d936e6abeb",
-   "sha256": "0z7b9wkjlhaak4dd3aqh79l4pqz576ls6z1gqgfryp1map93pcf6"
+   "commit": "b111a9d6c6e1c2bf3564fe13747999ff88725b3e",
+   "sha256": "02f8pjav9gn3zipgjxw5j1ix47xm8qxw3lq4nl4g4dcndkx450a9"
   },
   "stable": {
    "version": [
     1,
     35,
-    2
+    3
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "a3b5ec4737c1acf52738d803bc98d5d936e6abeb",
-   "sha256": "0z7b9wkjlhaak4dd3aqh79l4pqz576ls6z1gqgfryp1map93pcf6"
+   "commit": "b111a9d6c6e1c2bf3564fe13747999ff88725b3e",
+   "sha256": "02f8pjav9gn3zipgjxw5j1ix47xm8qxw3lq4nl4g4dcndkx450a9"
   }
  },
  {
@@ -69821,10 +69825,10 @@
   "repo": "WammKD/emacs-klere-theme",
   "unstable": {
    "version": [
-    20250112,
-    951
+    20250131,
+    317
    ],
-   "commit": "2c112c425376293ae05909dce1c39b2efe2f5740",
+   "commit": "01c8ffa5bdce2a2ea39dfdf92ab86721f9d7b55c",
    "sha256": "02xga3b5xm7rdr06f1fxlwznjzkm15vysykl9v6v32c4ck5q4msz"
   }
  },
@@ -69836,11 +69840,11 @@
   "repo": "WammKD/Emacs-Klondike",
   "unstable": {
    "version": [
-    20241215,
-    151
+    20250130,
+    113
    ],
-   "commit": "d5b151ee47f8ad3d57b3bc221389383b1c1cfec3",
-   "sha256": "1hrl2k4092jng8yra53han1cgblpfddvn2j20jqrkv2idv0xrcfl"
+   "commit": "24cd355c0ab7281e9a884cf373774aeb7d0a4d3f",
+   "sha256": "0522jnscy2sfzm3pb9qf989rlky39855cang6nsvzwzp020wbqcq"
   },
   "stable": {
    "version": [
@@ -69848,8 +69852,8 @@
     2,
     0
    ],
-   "commit": "4e5d3a15bc66b790bf9c1c759f5ba7394e552112",
-   "sha256": "0bpzvs6j4zi47kdh5xc0wq3084mpzcfl3w74yz7g1nqkxbj9d4b3"
+   "commit": "77b0bcfe99ee2c67c95d1a3efd2fbfcad556ca3e",
+   "sha256": "03km9ykj8clyw9phjm3g9mmshzp5z61kd796ixjf91cb67rfjnjs"
   }
  },
  {
@@ -70599,16 +70603,16 @@
   "stable": {
    "version": [
     2,
-    5,
-    1
+    6,
+    0
    ],
    "deps": [
     "eglot",
     "highlight",
     "math-symbol-lists"
    ],
-   "commit": "230d5726b91d11d4b356235f37445ead0a99f3f5",
-   "sha256": "0azizlidvjxs9dhl5g669cbf13w7i17n5hjk1s41kys1jvc48faa"
+   "commit": "29be5f84a19e46fd5f1482f1b7e84eddaf9fd49c",
+   "sha256": "0yn1fh4jm1wqalf3snpfapbgimi82xgj7mr4drg9d2if71hbl4y0"
   }
  },
  {
@@ -72371,11 +72375,11 @@
   "repo": "martianh/lingva.el",
   "unstable": {
    "version": [
-    20240607,
-    1120
+    20250130,
+    1849
    ],
-   "commit": "c4cd68fb3ab1ebf419be0ec92b77d9feac921a87",
-   "sha256": "18kl31d5cxxj990vi11b9k0q2hhkchgb5d326h9v912d0bv64qfm"
+   "commit": "08dd55ae5c220bd2afc918ee8ef42c9387c9575c",
+   "sha256": "0q65a10f3kyyq8yk7mxj92rghdcdcacnj4bzc3hc137n654r5dfx"
   }
  },
  {
@@ -73462,14 +73466,14 @@
   "repo": "phf-1/locs-and-refs",
   "unstable": {
    "version": [
-    20250120,
-    835
+    20250131,
+    944
    ],
    "deps": [
     "pcre2el"
    ],
-   "commit": "132abd4436c16ac02301e67d7afce9e5c935f30c",
-   "sha256": "0c7id5bmkl14a5akvim34qllaa1y4rcb7yhk05y61xzxypzp7r9g"
+   "commit": "25a1e5c0bbd32ad488fbe6ff8879b06c45f73622",
+   "sha256": "1hbrs1akqlb835nl860k549yxjf537fajwzlrs9m1hcjzgnwpja5"
   }
  },
  {
@@ -74448,8 +74452,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20250126,
-    1915
+    20250129,
+    2023
    ],
    "deps": [
     "dash",
@@ -74460,8 +74464,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "567a49b830dcc448c29267db8b2c440418bca1ec",
-   "sha256": "0sl8r34h8sgmgdkvf6n1zvadk6xzx32ncacpcnddjdnq9kcc9z0v"
+   "commit": "9a218948a4febea66c2609654a1b89dfd0e2b7d4",
+   "sha256": "0vyphmlld3jrxzqwvwcfxwhr4ni3i0jyiqylznn2m9ivlhnni9mh"
   },
   "stable": {
    "version": [
@@ -75234,14 +75238,14 @@
   "repo": "amake/macports.el",
   "unstable": {
    "version": [
-    20241209,
-    2213
+    20250128,
+    148
    ],
    "deps": [
     "transient"
    ],
-   "commit": "3afc12be5f8e544f6ab7a1fdf31a8e69d154b299",
-   "sha256": "102x70q5k0dn4kxbvfy242jm4qdni8965g9mcc2y3qx1dkwa7cbf"
+   "commit": "e80b6a523e49b6e15390ee00745035a4d87aea60",
+   "sha256": "0chnnjzjz62fdwcjpix142ssw1nv879qwjczkmlxd77sfbcxjknf"
   }
  },
  {
@@ -75431,14 +75435,14 @@
  },
  {
   "ename": "magit",
-  "commit": "9bfbc7128c60f9439d3846520a3e3def20ca80e6",
-  "sha256": "15zbz1kj3f8gm88ql3hhm9bs5py696zq6g6msjlqg40dyyw0r2x1",
+  "commit": "5fad9ce9c4e730fd6073d479ce0d3aca9b2f18b9",
+  "sha256": "0dv5d16va6djx2nl3w6i0src9dkrcw025cw63fwwb85j0ph4dsp9",
   "fetcher": "github",
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20250125,
-    1132
+    20250131,
+    1314
    ],
    "deps": [
     "compat",
@@ -75448,8 +75452,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "a43c1d8d7a99dd2b9f865285bed442dddb0e5ce8",
-   "sha256": "0q5nn02plsb0g4lxsldgdcks7xn4qmsznqsdw9ilivi2mk59sanf"
+   "commit": "c06dd3ff49b9a6ff76f56addd3ff248003a3affd",
+   "sha256": "0ackg09h7wrgzpfgrw5mhk8jcbl5bjsxwgdx477p515h8nn8qba8"
   },
   "stable": {
    "version": [
@@ -76818,14 +76822,14 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20250101,
-    920
+    20250128,
+    1729
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c390456b89ad46bc10c3ef2ee5df59947b72084e",
-   "sha256": "0y1bffnb3lhb273qgmgcnq2g87cavn5qa1f8r3bdkqvvdzrga6ym"
+   "commit": "5282d5755ad1098c1f06113bf9180fd26450b92a",
+   "sha256": "1xr24wsxp7p4r3ycb2jqfsq7vagjwmjr5i13jb9qgwcq9wxmcgp4"
   },
   "stable": {
    "version": [
@@ -78060,11 +78064,11 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20241224,
-    2115
+    20250129,
+    1800
    ],
-   "commit": "af3f10e95ebb0754a1afcd4883e8e2e680490c4b",
-   "sha256": "04ryj47a16hy9psx7xry2l4by74b8j6r1j1grgc2185bmxh2j6jb"
+   "commit": "33414b9b1cd3207002a5b94d1300f2f4947e8126",
+   "sha256": "0bwimgrxbknl2f1q9vsdb8g35by7lfil0zqwyljcxpz6mb679zml"
   },
   "stable": {
    "version": [
@@ -78651,20 +78655,20 @@
   "repo": "purpleidea/mgmt",
   "unstable": {
    "version": [
-    20250126,
-    2124
+    20250131,
+    552
    ],
-   "commit": "d30ff6cfae6e6b1a6fef8b30fb86ce572c422307",
-   "sha256": "0i5i97043ajkfydly8psar7kaqvl5llcddm5pqky7m6rj7rrib7s"
+   "commit": "e40819d617f8403a7487e3e6d740e8b3ee5c92ef",
+   "sha256": "01a0ssin2ryl60fw66vjwrmncrks1yddi0qj6cnvaflvl2g8vxqq"
   },
   "stable": {
    "version": [
     0,
     0,
-    26
+    27
    ],
-   "commit": "1b00af6926d8699d9d04062f28fddd43c6340bac",
-   "sha256": "0mwbym8j4d4jhba0a1kqmgmdjw7rix91cly45pwjd0g47szm96pl"
+   "commit": "e40819d617f8403a7487e3e6d740e8b3ee5c92ef",
+   "sha256": "01a0ssin2ryl60fw66vjwrmncrks1yddi0qj6cnvaflvl2g8vxqq"
   }
  },
  {
@@ -79324,15 +79328,15 @@
   "repo": "milanglacier/minuet-ai.el",
   "unstable": {
    "version": [
-    20250126,
-    2201
+    20250128,
+    250
    ],
    "deps": [
     "dash",
     "plz"
    ],
-   "commit": "cc8c890413cab2008e7674b4b9ef55627fcf5766",
-   "sha256": "1ff9ia8lcz919p5n9jnqw6259nlqj7vdb58lhxvps86xcralrk4h"
+   "commit": "cbc9e5a2658a0161eaaab3cfd4d8de7c7f04954f",
+   "sha256": "0qvy8k2fqsfk9h05nvigbiii08kcyzx9wcc8zz7s3pzs119f995z"
   },
   "stable": {
    "version": [
@@ -79426,11 +79430,11 @@
   "repo": "szermatt/mistty",
   "unstable": {
    "version": [
-    20250126,
-    1726
+    20250130,
+    1831
    ],
-   "commit": "0622a702ddc5767b841bb0374342c0456bd1d8b8",
-   "sha256": "1jqrhs7c2qwsd2nh2i0rl4lvccg80j9v0w0bfv6wvjmx1579qxsn"
+   "commit": "373f3f4d32302beac9c423008b1ef5c3234ac45a",
+   "sha256": "1wn3paw6c5923v7j0kskp6wkhhxhjxqwbnzypqi86r5iqqysc9d8"
   },
   "stable": {
    "version": [
@@ -80056,10 +80060,10 @@
   "unstable": {
    "version": [
     20250127,
-    622
+    856
    ],
-   "commit": "d565ad1bf15c63e6e326e6b84e0c1b8307e4aadc",
-   "sha256": "13kfrlrqpi4pbamp4j96avhf0gjxykhv3nmyss2c5pz9hivm0z8v"
+   "commit": "4b10426687d2b417a93ccffbe8d05b2039aa7d7c",
+   "sha256": "06cmgqfmnjcin209s5jhmw9a4h7d5v84jbfqaxbbrw34bsdhwk4k"
   },
   "stable": {
    "version": [
@@ -91054,30 +91058,30 @@
   "repo": "meedstrom/org-node",
   "unstable": {
    "version": [
-    20250125,
-    1047
+    20250131,
+    957
    ],
    "deps": [
     "compat",
     "el-job",
     "llama"
    ],
-   "commit": "a8b4826efe2e6bb6e3d9ba9f4464792063c5f75b",
-   "sha256": "0zjwmcxgnhrs4a0kj39fphwah0jqyjpprzmpn2pclcc4gbbl9qp9"
+   "commit": "884a5e2136591e41d20ee16b4f0aea7b6918adb9",
+   "sha256": "1vkprf35nvaqy8h7msi821j7jlbn4a8fgk690ib8czy2kbpp6pir"
   },
   "stable": {
    "version": [
     1,
     9,
-    28
+    34
    ],
    "deps": [
     "compat",
     "el-job",
     "llama"
    ],
-   "commit": "a8b4826efe2e6bb6e3d9ba9f4464792063c5f75b",
-   "sha256": "0zjwmcxgnhrs4a0kj39fphwah0jqyjpprzmpn2pclcc4gbbl9qp9"
+   "commit": "884a5e2136591e41d20ee16b4f0aea7b6918adb9",
+   "sha256": "1vkprf35nvaqy8h7msi821j7jlbn4a8fgk690ib8czy2kbpp6pir"
   }
  },
  {
@@ -94399,14 +94403,14 @@
   "repo": "atomontage/osa-chrome",
   "unstable": {
    "version": [
-    20230515,
-    237
+    20250129,
+    1831
    ],
    "deps": [
     "osa"
    ],
-   "commit": "981c35136102eeca77d0e1a41e7c95e8486a1dce",
-   "sha256": "0v4ypaq4cxrj2rch0sr1wm9iv00wvkfnx2wz78v5jx3nyjvnrk8j"
+   "commit": "53a139a6c56d52d9bddbf420b0e65f042a1259eb",
+   "sha256": "1x6373fa0p006q7zn72284n6hr6ixfd0j908h6a7pcaxdc797z5h"
   }
  },
  {
@@ -94417,25 +94421,25 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20250111,
-    2135
+    20250128,
+    824
    ],
    "deps": [
     "compat"
    ],
-   "commit": "9f83dda3e774d8c62ba54a8dce2ff1550b455457",
-   "sha256": "1npnyws1jp33c2zrcixkh8p09ilhwn9c3xi433lyzyqgp4x7y5aj"
+   "commit": "308e67cc25c2c2725a32f48fed6e67c87dcc3eed",
+   "sha256": "078dd89jyz51755adrxm90ka0kvmgmm5h2w2c9f0986g3jmb9daq"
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
-   "commit": "fda895f1c38ade3ced65f6142e2f5c0221c3380e",
-   "sha256": "1llk9zkr1a0gicxp7jzx3f674zlj780ghcgnxw8a2jf3kbrn0xb5"
+   "commit": "308e67cc25c2c2725a32f48fed6e67c87dcc3eed",
+   "sha256": "078dd89jyz51755adrxm90ka0kvmgmm5h2w2c9f0986g3jmb9daq"
   }
  },
  {
@@ -94740,11 +94744,11 @@
   "repo": "jamescherti/outline-indent.el",
   "unstable": {
    "version": [
-    20250126,
-    217
+    20250130,
+    2007
    ],
-   "commit": "5b8792c0949f4298c00e1791cf6097614bf9b339",
-   "sha256": "1rndanc9gy62g3r0m4n56ad7nlb6smmm9fnfsv6mis69dxxbbk37"
+   "commit": "ef49c673802a4127d6fcdc4771f74a9cef8d8894",
+   "sha256": "0sgmhfn6dc4f4i645z457qw81f7v07qbzd7vkrlmzsdzsccgcypf"
   },
   "stable": {
    "version": [
@@ -102220,16 +102224,16 @@
   "repo": "rejeep/prodigy.el",
   "unstable": {
    "version": [
-    20240929,
-    1820
+    20250130,
+    845
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "18c0a3b6de3613440679375fcb2b2163d6cf5bef",
-   "sha256": "01szrlahfmc0w7ymba159q0ab55smaqg1m0msdyp56jyxy0hmw2i"
+   "commit": "99908d13beeb86cea6c7675af5885133192bf6dd",
+   "sha256": "174zldzv3id6vgfr1ynximgxbh3alxsr6dypy9v5aly7zlwwclhw"
   },
   "stable": {
    "version": [
@@ -102591,11 +102595,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20250111,
-    1055
+    20250131,
+    1015
    ],
-   "commit": "0c6e8c105d552ce436ef3da08788101f648285fd",
-   "sha256": "1abmyw7dqbdkcv9gckr7h2zdcb5z87k06am5a4mjikdsq60ljym0"
+   "commit": "00ec14cadabfceea59f8124fa540058059bc3562",
+   "sha256": "005dlkk0y2q7gaf8bhqvh30m975k3wnfrln6syd3xx8q03x4rdjw"
   },
   "stable": {
    "version": [
@@ -106324,20 +106328,20 @@
   "repo": "xenodium/ready-player",
   "unstable": {
    "version": [
-    20250126,
-    1157
+    20250130,
+    742
    ],
-   "commit": "b343eaad59b144c48ad35287be4d97cef4c2e57f",
-   "sha256": "1ppcz2n6fj5iv97hgi8w6xh8mr7gx7abxajnjk4qmnnx80vr143y"
+   "commit": "bb0752ebb760116d1205c4b7b71d4fc4e699c252",
+   "sha256": "1v2m5mrn7drp3dvipmiswy2s4jfqdc7cpa06hklp0vj5f5ljd08y"
   },
   "stable": {
    "version": [
     0,
-    26,
-    4
+    30,
+    1
    ],
-   "commit": "b343eaad59b144c48ad35287be4d97cef4c2e57f",
-   "sha256": "1ppcz2n6fj5iv97hgi8w6xh8mr7gx7abxajnjk4qmnnx80vr143y"
+   "commit": "3bb454a834e7d0f91bf27c957fc52ce15a17b739",
+   "sha256": "0vmx2bycyvd0a4bmd9whav14kry5dm8kh7fq1khy81y33cbzgnn0"
   }
  },
  {
@@ -109930,8 +109934,8 @@
   "repo": "emacs-rustic/rustic",
   "unstable": {
    "version": [
-    20250117,
-    306
+    20250130,
+    1903
    ],
    "deps": [
     "dash",
@@ -109945,8 +109949,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "c1e1d5db1c156aaf2b29cc537abd89a07a76f88b",
-   "sha256": "0f38w5flac84ar2mdmmsd11ksa18czfabh5dz8d51a0nlgz8vg0r"
+   "commit": "4404bdbf77a82f4d201d9bc4cb80d2a6c4a280b5",
+   "sha256": "0v3k6plxns1zpb21k4a0af4hg3v3x5y1fl6apz0lrlzw24pk852d"
   },
   "stable": {
    "version": [
@@ -110525,25 +110529,25 @@
   "repo": "openscad/emacs-scad-mode",
   "unstable": {
    "version": [
-    20250112,
-    1857
+    20250128,
+    2140
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7f74580a34fa80b44412dc2e6b40a0ff332a20e5",
-   "sha256": "1c1mi7w9rcjaqx3araxzaj1dnmwxnbqi1fd28pq9xjmh4bkhm24g"
+   "commit": "1f5a2dd4d602aca0f4ceb3230f8d11107a9187fe",
+   "sha256": "12px37fyq7pzl9hbi7vpn6pvh2grzp2432g7yrhrrrc30j0imbsb"
   },
   "stable": {
    "version": [
-    95,
+    96,
     0
    ],
    "deps": [
     "compat"
    ],
-   "commit": "8bc0bbb7ab770ec81d7ce460984a000bf7a3c112",
-   "sha256": "1m71n6kx6fg5hprk1zry3is1hg32bmhh476960lygxp195hkx9y8"
+   "commit": "36852e689c34936464b32d1558f6f9428dce63b8",
+   "sha256": "0vsidz3qws89z8blq5nng7mvzn3kj06lw9417aymhykyjgjn5f8m"
   }
  },
  {
@@ -112897,15 +112901,15 @@
   "repo": "chenyanming/shrface",
   "unstable": {
    "version": [
-    20250121,
-    1122
+    20250131,
+    950
    ],
    "deps": [
     "language-detection",
     "org"
    ],
-   "commit": "04ec50b3be4263ba3226b1fc7ebdc122c5312825",
-   "sha256": "1jy8l5z521nrxxki1d053d9ir5vqj7jyyhqll8byraajii4b73bj"
+   "commit": "899c7a074859b1e847bebde42f4edf68d7092958",
+   "sha256": "1l2v33z5d1fb51qb5mv0mx347x5q1ssbwr5dryhvsq8ln1lq06m4"
   },
   "stable": {
    "version": [
@@ -114038,8 +114042,8 @@
   "repo": "emacs-slack/emacs-slack",
   "unstable": {
    "version": [
-    20250121,
-    2324
+    20250130,
+    1303
    ],
    "deps": [
     "alert",
@@ -114051,8 +114055,8 @@
     "ts",
     "websocket"
    ],
-   "commit": "76b90367e11cb11927e44392fbc432c444afebf3",
-   "sha256": "0k9kyvdn4yfgv1311sbihfv7z9348xx7zndzn6xmybxcrr13wz14"
+   "commit": "292a40a194bf6580d41f2cfd200911d5793817d7",
+   "sha256": "1r32blfa18n8xmn88pc7vjv955dq63l3n9n1l24kf49whdykkw2r"
   }
  },
  {
@@ -117332,11 +117336,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20250126,
-    2130
+    20250127,
+    2243
    ],
-   "commit": "04cdb7758d1af7abec70209aece9d6c02bba1ea6",
-   "sha256": "16gzi95ifz0dyibcinxqjsnk6x40qi1pacy1hwwjr8xwfps0rfmi"
+   "commit": "f81391ab05ae1d4ea34ef1244b36f4961d3cfe83",
+   "sha256": "1yv0gc5bh11cn8pm6yxvq1np3zrn5jarhamyg0ny8vay5wdcnjnc"
   },
   "stable": {
    "version": [
@@ -117933,15 +117937,15 @@
   "repo": "beacoder/stock-tracker",
   "unstable": {
    "version": [
-    20250106,
-    1702
+    20250128,
+    1643
    ],
    "deps": [
     "async",
     "dash"
    ],
-   "commit": "d77cbbe114342ce7cddece16c8caafd806a2e4ce",
-   "sha256": "01h29gg8zbfm29xdkmiq20ky0zvrn4lg8jflc3r49d5hprdvggk4"
+   "commit": "94b97ee1c1dad0e7048c980e214e4f52b89bb591",
+   "sha256": "0j7zhz22hfpfpwynr21fgk1wcndldi0kb109mh1zwm3fhavykc95"
   },
   "stable": {
    "version": [
@@ -121958,21 +121962,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20250120,
-    1115
+    20250127,
+    754
    ],
-   "commit": "2979524b28f0519adc1c6150a689c5436953b22e",
-   "sha256": "1bxymybdjimvxd2qj3vhi6izdj6plnc7j6b7s34w9iqw68xikcn9"
+   "commit": "889b195802c131ddd0bd2f36f83e10f86978997d",
+   "sha256": "0gzsglrbng6s9is6rfj3h4ykn64sa91g1m81pffp953hcjkch8qy"
   },
   "stable": {
    "version": [
     2025,
     1,
-    20,
+    27,
     0
    ],
-   "commit": "2979524b28f0519adc1c6150a689c5436953b22e",
-   "sha256": "1bxymybdjimvxd2qj3vhi6izdj6plnc7j6b7s34w9iqw68xikcn9"
+   "commit": "889b195802c131ddd0bd2f36f83e10f86978997d",
+   "sha256": "0gzsglrbng6s9is6rfj3h4ykn64sa91g1m81pffp953hcjkch8qy"
   }
  },
  {
@@ -123504,15 +123508,15 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20250122,
-    1219
+    20250131,
+    1332
    ],
    "deps": [
     "compat",
     "seq"
    ],
-   "commit": "680f079b5e2b67ef5e904168a27680cbf6831b6a",
-   "sha256": "0rrmzix73w2yx7p2pyd7i9winw029syd3sxjba1h4wgjl4jxq6sn"
+   "commit": "f6c249c7f68deec44ed63d18e35aa112b0b294be",
+   "sha256": "1fcaa503sxn97q3mh4mwpakz36yab5gskm89fj5fgx3wwfbkb2q7"
   },
   "stable": {
    "version": [
@@ -125131,14 +125135,14 @@
   "repo": "deadblackclover/twtxt-el",
   "unstable": {
    "version": [
-    20241219,
-    937
+    20250127,
+    1521
    ],
    "deps": [
     "request"
    ],
-   "commit": "8780c0f637ce5687033a0a0820df41d60d0d49b9",
-   "sha256": "0r469n76xahhqsyalan45fhn67i4a4fw3cnlkfi6yxgfh33hbl2w"
+   "commit": "61285bbce14b82a587737db1eefd3439dc83eb65",
+   "sha256": "0dsiyw7rggjy7w29wxlgsnbdz3ishk40is7jf6vmjwwfbr0z9ch4"
   }
  },
  {
@@ -125191,11 +125195,11 @@
   "repo": "pradyuman/typespec-ts-mode",
   "unstable": {
    "version": [
-    20250120,
-    743
+    20250127,
+    834
    ],
-   "commit": "4b814a3578b414430c99837bdc1bac8984e4994c",
-   "sha256": "017kzp8s3vnxfc7ql5h47k6cyvs9bmbqv9slsp9qidha3salgrd2"
+   "commit": "92f9a9e18876069cb176011d05854c6934cf5143",
+   "sha256": "0vssvhd2smh7k41wkzj1iki1k9k0cj67d1841smbkvbn0m8lgvkf"
   }
  },
  {
@@ -126158,14 +126162,14 @@
   "repo": "tbanel/uniline",
   "unstable": {
    "version": [
-    20250125,
-    1507
+    20250129,
+    750
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "ac83d580adb0bc84e7878f1e81d919bd7e1db8f4",
-   "sha256": "0q30fchs6zidgv1yfgqmr3if9vy68na6j3vqkghql2ppsrhf3614"
+   "commit": "3dd0f62e98a79f3d45670adc5369cb47812b09ff",
+   "sha256": "1fi12la3im819ig1fnhx8ckzdivm1f04apik17hd4aj56x427m73"
   }
  },
  {
@@ -126957,14 +126961,14 @@
   "repo": "z80dev/uv-mode",
   "unstable": {
    "version": [
-    20241216,
-    640
+    20250130,
+    537
    ],
    "deps": [
     "pythonic"
    ],
-   "commit": "4055d9e05fb54a4fbb655fa4413728b3db7bcd68",
-   "sha256": "1kyb5a6bpji0j6znq0whnvnz3h0np3giz5q0hdbiz20bs8iq5894"
+   "commit": "cc5ba6e560fdad565f108b769cb77d4bc5046da5",
+   "sha256": "162ih95360anpj3jsjirn9qw6x0m0y2lhk41zfkc4aar487ly47x"
   }
  },
  {
@@ -127703,11 +127707,11 @@
   "repo": "federicotdn/verb",
   "unstable": {
    "version": [
-    20250125,
-    1517
+    20250129,
+    2117
    ],
-   "commit": "7dcdc41a2e5f02dffac774c451b9798bb1feb90c",
-   "sha256": "1mw60v41yz3fy7cglynf49bsn1vwg4napvslpm1s41fm8idpmd0g"
+   "commit": "bfffe206d5413de338ed3f03450efb49315c89b0",
+   "sha256": "1l3m1d0vxxl694nl0wlh8f3h0nmxfp0nylr6dlx0phwh0l3grq0k"
   },
   "stable": {
    "version": [
@@ -127922,25 +127926,25 @@
   "repo": "minad/vertico",
   "unstable": {
    "version": [
-    20250117,
-    1814
+    20250128,
+    1729
    ],
    "deps": [
     "compat"
    ],
-   "commit": "fef56a0c7fe571c28ad102b54b26e07ebbbd5e82",
-   "sha256": "0lqjpmwjbc8m5ba6hp5l7z3vyv7psd8xccb1x6y5gr5ypd7qvac9"
+   "commit": "5679dfd6aa05fb38773cf5551aef1b657b73ac78",
+   "sha256": "1cqcxw5cjf0r7npdx69h78xn374j0r8r6bz4a2ybpk9bdzj2m9bm"
   },
   "stable": {
    "version": [
     1,
-    10
+    11
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6ef99c9219b55b7618d111d352caf795ba07bc54",
-   "sha256": "1np7qjfydbbq1zkp9dsmgx7pnv4yw4rqhg7b0s1l9sqmdka0n4ph"
+   "commit": "9eb0168d32ddc4cb43a8a7c916094ae7b1d696d6",
+   "sha256": "0h1hvrd6z42vhjbmm7l16l42fr4xkb3bdzh7cgrmpm1s69cvn2fs"
   }
  },
  {
@@ -128300,11 +128304,11 @@
   "repo": "mcandre/vimrc-mode",
   "unstable": {
    "version": [
-    20181116,
-    1919
+    20250128,
+    635
    ],
-   "commit": "13bc150a870d5d4a95f1111e4740e2b22813c30e",
-   "sha256": "0026dqs3hwygk2k2xfra90w5sfnxrfj7l69jz7sq5glavbf340pk"
+   "commit": "f594392a0834193a1fe1522d007e1c8ce5b68e43",
+   "sha256": "1srjfpajfyhd356hxgrzw4hgq6a37gfmr9w512kf9xh2fybhlfaf"
   }
  },
  {
@@ -131942,14 +131946,14 @@
   "repo": "jobbflykt/x509-mode",
   "unstable": {
    "version": [
-    20241119,
-    1907
+    20250130,
+    1233
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b4dc55ee6f9e22e6558fe72a0c350b2c3a771f66",
-   "sha256": "135pppf7xw1v8yzvxp0rdnimsr7jzz1scsb208xxq4s3x1g0vmax"
+   "commit": "1349dbec0074a46e037a93f7d58d3a95c96a7fdc",
+   "sha256": "1rqswfdhxs2vbq56bf0cgdhvj9xc8zq087cvlmzxg6374rm80dfg"
   }
  },
  {
