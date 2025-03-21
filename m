From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimlangserver: 1.8.1 -> 1.10.0
Date: Fri, 21 Mar 2025 18:45:00 +0000
Message-ID: <391920.patch.5a56a47da0ce@nixpkgs.nixlore.dev>
In-Reply-To: <391920@nixpkgs.nixlore.dev>
References: <391920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391920/commits/5a56a47da0ce133617abf17f225ae96db46b8335
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimlangserver/lock.json   | 200 +++++++++++-----------
 pkgs/by-name/ni/nimlangserver/package.nix |   6 +-
 2 files changed, 103 insertions(+), 103 deletions(-)

diff --git a/pkgs/by-name/ni/nimlangserver/lock.json b/pkgs/by-name/ni/nimlangserver/lock.json
index 4d1189a42a08..f2235cbc94bf 100644
--- a/pkgs/by-name/ni/nimlangserver/lock.json
+++ b/pkgs/by-name/ni/nimlangserver/lock.json
@@ -1,36 +1,38 @@
 {
   "depends": [
     {
-      "method": "fetchzip",
-      "path": "/nix/store/y6w1gzbf6i691z35rbn6kzrmf1n5bmdc-source",
-      "rev": "cb8b7bfdcdc2272aadf92153c668acd3c901bd6b",
-      "sha256": "1ggp5rvs217dv2n0p5ddm5h17pv2mc7724n8cd0b393kmsjiykhz",
-      "srcDir": "src",
-      "url": "https://github.com/nitely/nim-regex/archive/cb8b7bfdcdc2272aadf92153c668acd3c901bd6b.tar.gz",
+      "method": "git",
+      "path": "/nix/store/mki47dpj9mi8wa7gwhp3n0q6z9lhn1mv-nim-bearssl-667b404",
+      "rev": "667b40440a53a58e9f922e29e20818720c62d9ac",
+      "sha256": "0a4mf9g7p7zdhlzzfl9iikmhkyl7w5kf2mrn0bv4w4n30sl98m4s",
+      "srcDir": "",
+      "url": "https://github.com/status-im/nim-bearssl",
       "subDir": "",
+      "fetchSubmodules": true,
+      "leaveDotGit": false,
       "packages": [
-        "regex"
+        "bearssl"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/wb2x78l0bcjax6mzh6kc0ir7081hwsqp-source",
-      "rev": "15c5e25e2a49a924bc97647481ff50125bba2c76",
-      "sha256": "13s6mmsy5ah4sjpcl53x0qd8szc040s4nd47kszqyj1qxy340j6j",
-      "srcDir": "src",
-      "url": "https://github.com/nitely/nim-unicodedb/archive/15c5e25e2a49a924bc97647481ff50125bba2c76.tar.gz",
+      "path": "/nix/store/s0xpqswh05sy658ah0jxwvarczi2p8b1-source",
+      "rev": "32ac8679680ea699f7dbc046e8e0131cac97d41a",
+      "sha256": "0w3ya0rpy0rp997nnfakq0cshpk4vyva195mmgrw5c9zp4pwv2hm",
+      "srcDir": "",
+      "url": "https://github.com/status-im/nim-chronicles/archive/32ac8679680ea699f7dbc046e8e0131cac97d41a.tar.gz",
       "subDir": "",
       "packages": [
-        "unicodedb"
+        "chronicles"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/vmy6gkjzq9h7myz0x6d9nhvkbbsyswxm-source",
-      "rev": "c04576d829b8a0a1b12baaa8bc92037501b3a4a0",
-      "sha256": "0plwammxi4iis59p2416g7420f5fx38jziwhmi082c5lm2x658x9",
+      "path": "/nix/store/7sgxspvgamvlsds48j7lb3p48qcwz1iw-source",
+      "rev": "0646c444fce7c7ed08ef6f2c9a7abfd172ffe655",
+      "sha256": "1r499jl0lhnjq7hgddwgjl0gh3y1mprnqkhk0h6yh3cwgsmr5ym9",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-chronos/archive/c04576d829b8a0a1b12baaa8bc92037501b3a4a0.tar.gz",
+      "url": "https://github.com/status-im/nim-chronos/archive/0646c444fce7c7ed08ef6f2c9a7abfd172ffe655.tar.gz",
       "subDir": "",
       "packages": [
         "chronos"
@@ -38,191 +40,189 @@
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/nl53j85lzfw7292g7ly0nydp60icp1ba-source",
-      "rev": "8bb1acbaa4b86eb866145b0d468eff64a57d1897",
-      "sha256": "0p8gs6q91j0s8k7f83j07v0ka75jgbd3x6n5fcjp76yyfxq6nll4",
+      "path": "/nix/store/cxdwn7p4cis5hd5w4jsn8lql5vzx5civ-source",
+      "rev": "2b08c774afaafd600cf4c6f994cf78b8aa090c0c",
+      "sha256": "10zl9a5phdsjj811v8by0yzadfc8d3azaj878an2hr8qsfi9y1ps",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-http-utils/archive/8bb1acbaa4b86eb866145b0d468eff64a57d1897.tar.gz",
+      "url": "https://github.com/status-im/nim-faststreams/archive/2b08c774afaafd600cf4c6f994cf78b8aa090c0c.tar.gz",
       "subDir": "",
       "packages": [
-        "httputils"
+        "faststreams"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/ldwb9l3j8xz8z591v9954asg1f6sx990-source",
-      "rev": "3236fa68394f1e3a06e2bc34218aacdd2d675923",
-      "sha256": "0k8q80s8ibhb5dssbg87z4rlhpqkmwhccpl8djg2l671bjbpc1hp",
+      "path": "/nix/store/m2c5l6z5mgknzkidhjsaz7n8pr1lb5ia-source",
+      "rev": "79cbab1460f4c0cdde2084589d017c43a3d7b4f1",
+      "sha256": "14nfr78anj3vsj5rwy7ikjnggzdzb7m2x2pjjgi8z20a6pv9p1ha",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-stint/archive/3236fa68394f1e3a06e2bc34218aacdd2d675923.tar.gz",
+      "url": "https://github.com/status-im/nim-http-utils/archive/79cbab1460f4c0cdde2084589d017c43a3d7b4f1.tar.gz",
       "subDir": "",
       "packages": [
-        "stint"
+        "httputils"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/2ksmfd7p93a1a7ibcv3qzsk8h3c3shz7-source",
-      "rev": "845b6af28b9f68f02d320e03ad18eccccea7ddb9",
-      "sha256": "1c55kl05pbavm9v5dv42n43sql9qcrblhh3hnp99p5xmlv20c9vf",
+      "path": "/nix/store/s6inc18jrmmnzpvdnms6lh85bv25523w-source",
+      "rev": "274372132de497e6b7b793c9d5d5474b71bf80a2",
+      "sha256": "04p030b0lk6j54bwyh47mc4qhvbym0px5l4y69p51n953s7affy7",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-unittest2/archive/845b6af28b9f68f02d320e03ad18eccccea7ddb9.tar.gz",
+      "url": "https://github.com/status-im/nim-json-rpc/archive/274372132de497e6b7b793c9d5d5474b71bf80a2.tar.gz",
       "subDir": "",
       "packages": [
-        "unittest2"
+        "json_rpc"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/jk20z5n9y08il34a6w0wzkiak1vyww57-source",
-      "rev": "179f81dedaddb5ba8d02534ccc8b7a8335981f49",
-      "sha256": "04l35gx67pyaja1zf14ix1ykvf985affxrwdz9j01pdq89mi4wzi",
+      "path": "/nix/store/p6c3fm650blwa95zvf52vh08lmjk3vfj-source",
+      "rev": "6eadb6e939ffa7882ff5437033c11a9464d3385c",
+      "sha256": "00w5kv5w4hz9yq5xzkxk95591n1m56z76j1al8kqhsabbgvnab8a",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-websock/archive/179f81dedaddb5ba8d02534ccc8b7a8335981f49.tar.gz",
+      "url": "https://github.com/status-im/nim-json-serialization/archive/6eadb6e939ffa7882ff5437033c11a9464d3385c.tar.gz",
       "subDir": "",
       "packages": [
-        "websock"
+        "json_serialization"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/d6c7dvmzzvc1ja7kf65jbclbjv74zll7-source",
-      "rev": "2086c99608b4bf472e1ef5fe063710f280243396",
-      "sha256": "1m7c9bvxarw167kd5mpfnddzydji03azhz347hvad592qfw4vwrc",
+      "path": "/nix/store/1y5divckxhpdlhjf25jakr3fnlbqqv0k-source",
+      "rev": "dc07e3058c6904eef965394493b6ea99aa2adefc",
+      "sha256": "1nj45bn99lyylzd3add01irxn2irhpj2ll9sphjf1zlczmga7d49",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-serialization/archive/2086c99608b4bf472e1ef5fe063710f280243396.tar.gz",
+      "url": "https://github.com/cheatfate/nimcrypto/archive/dc07e3058c6904eef965394493b6ea99aa2adefc.tar.gz",
       "subDir": "",
       "packages": [
-        "serialization"
+        "nimcrypto"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/cgk4hrq58z2lkyvw50z48fx2amknznwk-source",
-      "rev": "a6e198132097fb544d04959aeb3b839e1408f942",
-      "sha256": "0g9k6f6myjbzqnvpw031jbndld24vhgzbw04mhrg8drshkcc8hl5",
-      "srcDir": "",
-      "url": "https://github.com/status-im/nim-stew/archive/a6e198132097fb544d04959aeb3b839e1408f942.tar.gz",
+      "path": "/nix/store/zk3nnz2rphdjll15cfws3k1m16gs7zpf-source",
+      "rev": "0673df07cb266e15942c3b5f5b8a4732f049cd73",
+      "sha256": "1aip87rhvl6jhxkpj0gw9z18g5k03qjkhwi15rgqh7dmy4f7qggv",
+      "srcDir": "src",
+      "url": "https://github.com/nitely/nim-regex/archive/0673df07cb266e15942c3b5f5b8a4732f049cd73.tar.gz",
       "subDir": "",
       "packages": [
-        "stew"
+        "regex"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/8ijlgkqw88mgn94xagrjclixsi0czcmz-source",
-      "rev": "c246d00eaa7d6f52019464b37da510a8be23e939",
-      "sha256": "0b23xim2vprz2kfycj63kz4hmga92rvxx37a4r4dp562p5rncjgv",
+      "path": "/nix/store/17gj9sw2hw818cbxvd6i94n734inm1vf-source",
+      "rev": "df8113dda4c2d74d460a8fa98252b0b771bf1f27",
+      "sha256": "1h7amas16sbhlr7zb7n3jb5434k98ji375vzw72k1fsc86vnmcr9",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-faststreams/archive/c246d00eaa7d6f52019464b37da510a8be23e939.tar.gz",
+      "url": "https://github.com/arnetheduck/nim-results/archive/df8113dda4c2d74d460a8fa98252b0b771bf1f27.tar.gz",
       "subDir": "",
       "packages": [
-        "faststreams"
+        "results"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/0fqfwjcwsln69s6kjg21nan1zpjkhm5a-source",
-      "rev": "bd36a44410dd8365649e425ccade817178628e12",
-      "sha256": "159h07k8axskgpq64b79qsixf83nq7b9r09367ghj7f1bgbgfa6w",
+      "path": "/nix/store/d6c7dvmzzvc1ja7kf65jbclbjv74zll7-source",
+      "rev": "2086c99608b4bf472e1ef5fe063710f280243396",
+      "sha256": "1m7c9bvxarw167kd5mpfnddzydji03azhz347hvad592qfw4vwrc",
       "srcDir": "",
-      "url": "https://github.com/zevv/with/archive/bd36a44410dd8365649e425ccade817178628e12.tar.gz",
+      "url": "https://github.com/status-im/nim-serialization/archive/2086c99608b4bf472e1ef5fe063710f280243396.tar.gz",
       "subDir": "",
       "packages": [
-        "with"
+        "serialization"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/68bbq8adcyng1n6wlh1mxs9zrvmlqfhj-source",
-      "rev": "e4fb95cbe36ad1e231661c922da04b81e0ffeed9",
-      "sha256": "0gqhag91f8dkdv0v2mg6pz5q6afl70bbnk628i52p4wsi4bl49jj",
+      "path": "/nix/store/a5kmnnbk27rxk9vsx1vchiiq9znkpijf-source",
+      "rev": "79e4fa5a9d3374db17ed63622714d3e1094c7f34",
+      "sha256": "0x92sgnxczwx5ak067d6169j9qm0cdpbrcpp1ijrzgyfgknpyq0r",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-testutils/archive/e4fb95cbe36ad1e231661c922da04b81e0ffeed9.tar.gz",
+      "url": "https://github.com/status-im/nim-stew/archive/79e4fa5a9d3374db17ed63622714d3e1094c7f34.tar.gz",
       "subDir": "",
       "packages": [
-        "testutils"
+        "stew"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/d2k2zimyby03ppam7a3jagjp64s7kv66-source",
-      "rev": "57b2392ad69849e3e2d02b74a8a0feee2c3d9570",
-      "sha256": "1wma3dhrrdfxn05ds6yiv9mj071czv90x06bm7f5rslzk0s7m1af",
+      "path": "/nix/store/ch40287lsmlpcrimi6p32irsyp8750dz-source",
+      "rev": "1a2c661e3f50ff696b0b6692fab0d7bb2abf10cc",
+      "sha256": "1791gj3nxn8cffw0q5id5fahyqz6chl4b94hbvvcj45nv7drj8ms",
       "srcDir": "",
-      "url": "https://github.com/arnetheduck/nim-results/archive/57b2392ad69849e3e2d02b74a8a0feee2c3d9570.tar.gz",
+      "url": "https://github.com/status-im/nim-stint/archive/1a2c661e3f50ff696b0b6692fab0d7bb2abf10cc.tar.gz",
       "subDir": "",
       "packages": [
-        "results"
+        "stint"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/ifn939s0mkrk8apgzw9zx8r7qlqq7hff-source",
-      "rev": "31af0f2bda1486ffb7326c5df1dc47dc63d73fff",
-      "sha256": "1vsbrs2fyais2x58sz5a214zbvjbczzj4ph8hjmaxc7gwmh901xn",
+      "path": "/nix/store/5zsg89yl1c4xbwxz204f89fhqw0pfyh2-source",
+      "rev": "4d37244f9f5e1acd8592a4ceb5c3fc47bc160181",
+      "sha256": "1knxmh42y10lgk2np3msacb0p01m071zq522sz19rc7c192qylin",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-json-rpc/archive/31af0f2bda1486ffb7326c5df1dc47dc63d73fff.tar.gz",
+      "url": "https://github.com/status-im/nim-testutils/archive/4d37244f9f5e1acd8592a4ceb5c3fc47bc160181.tar.gz",
       "subDir": "",
       "packages": [
-        "json_rpc"
+        "testutils"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/1y5divckxhpdlhjf25jakr3fnlbqqv0k-source",
-      "rev": "dc07e3058c6904eef965394493b6ea99aa2adefc",
-      "sha256": "1nj45bn99lyylzd3add01irxn2irhpj2ll9sphjf1zlczmga7d49",
-      "srcDir": "",
-      "url": "https://github.com/cheatfate/nimcrypto/archive/dc07e3058c6904eef965394493b6ea99aa2adefc.tar.gz",
+      "path": "/nix/store/kfq6qp0l8vcr7dlnb4ahjldyp2wmg9d2-source",
+      "rev": "66f2458710dc641dd4640368f9483c8a0ec70561",
+      "sha256": "092z3glgdb7rmwajm7dmqzvralkm7ixighixk8ycf8sf17zm72ck",
+      "srcDir": "src",
+      "url": "https://github.com/nitely/nim-unicodedb/archive/66f2458710dc641dd4640368f9483c8a0ec70561.tar.gz",
       "subDir": "",
       "packages": [
-        "nimcrypto"
+        "unicodedb"
       ]
     },
     {
-      "method": "git",
-      "path": "/nix/store/mki47dpj9mi8wa7gwhp3n0q6z9lhn1mv-nim-bearssl-667b404",
-      "rev": "667b40440a53a58e9f922e29e20818720c62d9ac",
-      "sha256": "0a4mf9g7p7zdhlzzfl9iikmhkyl7w5kf2mrn0bv4w4n30sl98m4s",
+      "method": "fetchzip",
+      "path": "/nix/store/2ksmfd7p93a1a7ibcv3qzsk8h3c3shz7-source",
+      "rev": "845b6af28b9f68f02d320e03ad18eccccea7ddb9",
+      "sha256": "1c55kl05pbavm9v5dv42n43sql9qcrblhh3hnp99p5xmlv20c9vf",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-bearssl",
+      "url": "https://github.com/status-im/nim-unittest2/archive/845b6af28b9f68f02d320e03ad18eccccea7ddb9.tar.gz",
       "subDir": "",
-      "fetchSubmodules": true,
-      "leaveDotGit": false,
       "packages": [
-        "bearssl"
+        "unittest2"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/jfiwlq3w0jq79aj3izx5zdrv218phjqy-source",
-      "rev": "ab1a061756bb6fc2e0f98cb57852f2bb0c6f9772",
-      "sha256": "0926ixcw451qdfvcfx0b7g7bm3345gvnchfy349v3pf8vh3nn7jz",
+      "path": "/nix/store/y0bn3k5amqv7dymdg4743f6ib3xjv9c2-source",
+      "rev": "ebe308a79a7b440a11dfbe74f352be86a3883508",
+      "sha256": "0xzkhx0hbzidxfasy0sna9jnr83qfnddklmm4ngvp11fgz29licd",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-json-serialization/archive/ab1a061756bb6fc2e0f98cb57852f2bb0c6f9772.tar.gz",
+      "url": "https://github.com/status-im/nim-websock/archive/ebe308a79a7b440a11dfbe74f352be86a3883508.tar.gz",
       "subDir": "",
       "packages": [
-        "json_serialization"
+        "websock"
       ]
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/s0xpqswh05sy658ah0jxwvarczi2p8b1-source",
-      "rev": "32ac8679680ea699f7dbc046e8e0131cac97d41a",
-      "sha256": "0w3ya0rpy0rp997nnfakq0cshpk4vyva195mmgrw5c9zp4pwv2hm",
+      "path": "/nix/store/0fqfwjcwsln69s6kjg21nan1zpjkhm5a-source",
+      "rev": "bd36a44410dd8365649e425ccade817178628e12",
+      "sha256": "159h07k8axskgpq64b79qsixf83nq7b9r09367ghj7f1bgbgfa6w",
       "srcDir": "",
-      "url": "https://github.com/status-im/nim-chronicles/archive/32ac8679680ea699f7dbc046e8e0131cac97d41a.tar.gz",
+      "url": "https://github.com/zevv/with/archive/bd36a44410dd8365649e425ccade817178628e12.tar.gz",
       "subDir": "",
       "packages": [
-        "chronicles"
+        "with"
       ]
     },
     {
       "method": "git",
-      "path": "/nix/store/yz5sl71l2s8fa0af2afrip4adv5yz681-nim-zlib-02311a3",
-      "rev": "02311a35623964a3ef37da8cd896ed95be06e6da",
-      "sha256": "105yzm4phva8ga2nw9yy9kk37lwanpgiq9g77ag54fc005cr0sm6",
+      "path": "/nix/store/5wiybf9wc0fajjh5d4f9gi4k4d92yakz-nim-zlib-3f79980",
+      "rev": "3f7998095264d262a8d99e2be89045e6d9301537",
+      "sha256": "054raay2cx5yyq7bda7pvfa5d5m7shv70kp21l9g767idybc7jr8",
       "srcDir": "",
       "url": "https://github.com/status-im/nim-zlib",
       "subDir": "",
diff --git a/pkgs/by-name/ni/nimlangserver/package.nix b/pkgs/by-name/ni/nimlangserver/package.nix
index 870ad9692f92..89de05040bbd 100644
--- a/pkgs/by-name/ni/nimlangserver/package.nix
+++ b/pkgs/by-name/ni/nimlangserver/package.nix
@@ -6,17 +6,17 @@
 buildNimPackage (
   final: prev: rec {
     pname = "nimlangserver";
-    version = "1.8.1";
+    version = "1.10.0";
 
     # nix build ".#nimlangserver.src"
-    # nix run "github:daylinmorgan/nnl" -- result/nimble.lock -o:pkgs/by-name/ni/nimlangserver/lock.json --prefetch-git:bearssl,zlib
+    # nix run "github:daylinmorgan/nnl" -- result/nimble.lock -o:pkgs/by-name/ni/nimlangserver/lock.json --git,=,bearssl,zlib
     lockFile = ./lock.json;
 
     src = fetchFromGitHub {
       owner = "nim-lang";
       repo = "langserver";
       rev = "v${version}";
-      hash = "sha256-j5YnTGPtt0WhRvNfpgO9tjAqZJA5Kt1FE1Mjqn0/DNY=";
+      hash = "sha256-KApIzGknWDb7UJkzii9rGOING4G8D31zUoWvMH4iw4A=";
     };
 
     doCheck = false;
