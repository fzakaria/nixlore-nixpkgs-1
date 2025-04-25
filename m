From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/69] wordpressPackages: update plugins and themes
Date: Fri, 25 Apr 2025 19:07:39 +0000
Message-ID: <401848.patch.a0954e1cbceb@nixpkgs.nixlore.dev>
In-Reply-To: <401848@nixpkgs.nixlore.dev>
References: <401848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401848/commits/a0954e1cbceb35cca8cf2d07bed93399d842896e
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/wordpress/packages/plugins.json  | 170 +++++++++---------
 .../web-apps/wordpress/packages/themes.json   |  40 ++---
 2 files changed, 105 insertions(+), 105 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index d626c7c6a18b..05c6e1fc3ca4 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -6,10 +6,10 @@
     "version": "2.5.2"
   },
   "akismet": {
-    "path": "akismet/tags/5.3.3",
-    "rev": "3186042",
-    "sha256": "1rxzy5qm55q7q1m7x73hxy5wx6cz5g4rsii228icbi5giyaldk6b",
-    "version": "5.3.3"
+    "path": "akismet/tags/5.3.7",
+    "rev": "3272824",
+    "sha256": "0vpvzp0hf9b5ga4snlbh3k6z4vqwzxgzhgz61n62g0qgxkgk0qv1",
+    "version": "5.3.7"
   },
   "antispam-bee": {
     "path": "antispam-bee/tags/2.11.7",
@@ -24,16 +24,16 @@
     "version": "2.21.08.31"
   },
   "breeze": {
-    "path": "breeze/tags/2.1.19",
-    "rev": "3188500",
-    "sha256": "0y9xaxdglsdh4724szpgn76pv46k0l159739jgapx9cc9s319cp5",
-    "version": "2.1.19"
+    "path": "breeze/tags/2.2.9",
+    "rev": "3270307",
+    "sha256": "19n5zrdswj4mi23355a13k4j194119nw70g95c0irxy78lv74zhm",
+    "version": "2.2.9"
   },
   "co-authors-plus": {
-    "path": "co-authors-plus/tags/3.6.3",
-    "rev": "3177076",
-    "sha256": "1ri2ibzr1da8sp7wclm1vyxb4k8661jiavvjn19pgkxwb5hycnan",
-    "version": "3.6.3"
+    "path": "co-authors-plus/tags/3.6.5",
+    "rev": "3273514",
+    "sha256": "1jmcimc58psxlkk3pl57l5270f7w26vsx23j3mdlxh455vj5iavf",
+    "version": "3.6.5"
   },
   "code-syntax-block": {
     "path": "code-syntax-block/tags/3.2.1",
@@ -42,10 +42,10 @@
     "version": "3.2.1"
   },
   "cookie-notice": {
-    "path": "cookie-notice/tags/2.4.18",
-    "rev": "3134111",
-    "sha256": "110g3jizsyy42vrzvhhzfdnvw6gx2vv2yn2kjgy3sspphzz0vdg8",
-    "version": "2.4.18"
+    "path": "cookie-notice/tags/2.5.6",
+    "rev": "3262965",
+    "sha256": "1h7avy7mni4cfvh672vnk6n4npz57mpgm8xssp089hn8vqj2d1zx",
+    "version": "2.5.6"
   },
   "disable-xml-rpc": {
     "path": "disable-xml-rpc/tags/1.0.1",
@@ -60,16 +60,16 @@
     "version": "1.4.0"
   },
   "gutenberg": {
-    "path": "gutenberg/tags/19.6.2",
-    "rev": "3188877",
-    "sha256": "1i8p2rdjh8vc4qgynlpzh652ciz1sicbr10a9zpamca30j9gsvn3",
-    "version": "19.6.2"
+    "path": "gutenberg/tags/20.6.0",
+    "rev": "3266305",
+    "sha256": "09sjm22lg5n07pi53xbaf47719zlp1nb7cmhkxd6pwdz3sik7xcx",
+    "version": "20.6.0"
   },
   "hcaptcha-for-forms-and-more": {
-    "path": "hcaptcha-for-forms-and-more/tags/4.7.1",
-    "rev": "3189857",
-    "sha256": "0kr1270af0visl2w4270pjf0063rswqpjly440hd801bkd9bdqfg",
-    "version": "4.7.1"
+    "path": "hcaptcha-for-forms-and-more/tags/4.12.0",
+    "rev": "3265103",
+    "sha256": "0b8blf03g8vaw1i22rl3swknyqwq28bv8fmk2fd6a64phrsbdpvj",
+    "version": "4.12.0"
   },
   "hello-dolly": {
     "path": "hello-dolly/tags/1.7.2",
@@ -78,16 +78,16 @@
     "version": "1.7.2"
   },
   "hkdev-maintenance-mode": {
-    "path": "hkdev-maintenance-mode/trunk",
-    "rev": "3098579",
-    "sha256": "1l8h3f4fmgjjnvk81vf35jmhdsnfc8j2gi3gqrb8mr2q3dbf9fkn",
-    "version": "3.0.2"
+    "path": "hkdev-maintenance-mode/tags/3.1.3",
+    "rev": "3252095",
+    "sha256": "1znf09ld180qkfzyxigm5xhzqvfrlvx4g4j0f66a9fny4kpfk9jq",
+    "version": "3.1.3"
   },
   "jetpack": {
-    "path": "jetpack/tags/14.0",
-    "rev": "3183818",
-    "sha256": "0rybckv1qi0skh9pg9r98zi0p36w2yqpqv1dn2wmpc9c03xpra4p",
-    "version": "14.0"
+    "path": "jetpack/tags/14.5",
+    "rev": "3265712",
+    "sha256": "0bibdqlv88hhk6xdlaq62264slqf0nild9mqzkbglzl2zybpfyjx",
+    "version": "14.5"
   },
   "jetpack-lite": {
     "path": "jetpack-lite/tags/3.0.3",
@@ -96,22 +96,22 @@
     "version": "3.0.3"
   },
   "lightbox-photoswipe": {
-    "path": "lightbox-photoswipe/tags/5.5.1",
-    "rev": "3186048",
-    "sha256": "0a47hccpq9b6cya8bccm3impxj0k5s2g8mga9jgrr1dysbr0gx31",
-    "version": "5.5.1"
+    "path": "lightbox-photoswipe/tags/5.6.1",
+    "rev": "3213779",
+    "sha256": "1p6w9bcb8irq38zsr2m14lnaq4hdjqvrcw7dr0603p00wnr9hc3k",
+    "version": "5.6.1"
   },
   "login-lockdown": {
     "path": "login-lockdown/tags/2.11",
-    "rev": "3187149",
-    "sha256": "0cihpih0rxz7da8s6rjlz9lha1hljfcg1bh5pn9a76j9pbqm23pp",
+    "rev": "3274659",
+    "sha256": "0hs8mv7w0fxad05fj5v5867azy4zd5x05918jq362f6qj18ci8xm",
     "version": "2.11"
   },
   "mailpoet": {
-    "path": "mailpoet/tags/5.3.7",
-    "rev": "3186516",
-    "sha256": "00xajzf3hvvhv0jvg6fagi0h64rsq60ccraj0xfxah6cs6zf5kr5",
-    "version": "5.3.7"
+    "path": "mailpoet/tags/5.10.1",
+    "rev": "3273602",
+    "sha256": "0kzvc7841v5zl10vvsqmywm1i4smic4vvb3kl03a905j2flsjwm3",
+    "version": "5.10.1"
   },
   "merge-minify-refresh": {
     "path": "merge-minify-refresh/trunk",
@@ -120,15 +120,15 @@
     "version": "2.12"
   },
   "opengraph": {
-    "path": "opengraph/tags/1.12.1",
-    "rev": "3173888",
-    "sha256": "0g0avalaijazwgny7ncdj94ghinvhn5n6xbwd2cvjqzv8rzcry7n",
-    "version": "1.12.1"
+    "path": "opengraph/tags/2.0.2",
+    "rev": "3246616",
+    "sha256": "1jphg0w6mm021kxypgz7hh04hyw7v7g95gdm35mq34z39h29hkbp",
+    "version": "2.0.2"
   },
   "simple-login-captcha": {
     "path": "simple-login-captcha/tags/1.3.6",
-    "rev": "3122028",
-    "sha256": "0j2gda5zsi48ra1w57v06ygyng438kjpaq67hb11mpzz8a7s0vav",
+    "rev": "3272733",
+    "sha256": "1p0lhhqn9bca900bdbp5lnzq8mj16s3bic039ndrqzhj1wd87fy1",
     "version": "1.3.6"
   },
   "simple-mastodon-verification": {
@@ -162,10 +162,10 @@
     "version": "1.2.3"
   },
   "webp-converter-for-media": {
-    "path": "webp-converter-for-media/tags/6.1.2",
-    "rev": "3175897",
-    "sha256": "06zaxd6lrngmivvgyw5pb5sd53gzvmr54pyavnia74gd0n3lkzyi",
-    "version": "6.1.2"
+    "path": "webp-converter-for-media/tags/6.2.1",
+    "rev": "3265172",
+    "sha256": "13affcpq23s3gjsd7mja86j3a7vgv4kyaca77gxjsp1nbiba9nk5",
+    "version": "6.2.1"
   },
   "webp-express": {
     "path": "webp-express/tags/0.25.9",
@@ -174,10 +174,10 @@
     "version": "0.25.9"
   },
   "wordpress-seo": {
-    "path": "wordpress-seo/tags/23.8",
-    "rev": "3182123",
-    "sha256": "1i2j998wggpj5bapkzvwqpry1nji94qg1d19h39wmq1fyw0yiyka",
-    "version": "23.8"
+    "path": "wordpress-seo/tags/24.9",
+    "rev": "3273107",
+    "sha256": "04b541yryi1xjkrj9ydr2yy7dasc1557f32asq6mppbyn2ia54xq",
+    "version": "24.9"
   },
   "worker": {
     "path": "worker/tags/4.9.20",
@@ -192,22 +192,22 @@
     "version": "3.0"
   },
   "wp-fail2ban": {
-    "path": "wp-fail2ban/tags/5.3.2",
-    "rev": "3131194",
-    "sha256": "1svp2a3xr6ajfhabz2n4rqcf9bzfr9dilc2n27ral9akc86lj1ii",
-    "version": "5.3.2"
+    "path": "wp-fail2ban/tags/5.4.0.1",
+    "rev": "3230788",
+    "sha256": "1lzm42lx810h1fpn9qfi9az4ssmxsysx6lpcpfs6y815a4ik0dc4",
+    "version": "5.4.0.1"
   },
   "wp-fail2ban-addon-contact-form-7": {
     "path": "wp-fail2ban-addon-contact-form-7/tags/2.0.0",
-    "rev": "3069647",
-    "sha256": "05qfh64dja3dbzs4z7y0gn9b0bm2a03babr3qkjn6g9v4wa6m36i",
+    "rev": "3150733",
+    "sha256": "0xixgpkibyp9diwnfdr5pyyf3z1ll9wkps5cdhpqcikaapdpj45f",
     "version": "2.0.0"
   },
   "wp-fastest-cache": {
-    "path": "wp-fastest-cache/tags/1.3.2",
-    "rev": "3181365",
-    "sha256": "0yh0vabig7yfyq98awb4nccp786rl1jcv9981s3shirr43ys4ylw",
-    "version": "1.3.2"
+    "path": "wp-fastest-cache/tags/1.3.6",
+    "rev": "3271461",
+    "sha256": "1m06zrpq8iya8pkra99ajkv74lqqfgwdv74ywjnf23h57cli609a",
+    "version": "1.3.6"
   },
   "wp-gdpr-compliance": {
     "path": "wp-gdpr-compliance/tags/2.0.22",
@@ -216,28 +216,28 @@
     "version": "2.0.22"
   },
   "wp-import-export-lite": {
-    "path": "wp-import-export-lite/tags/3.9.27",
-    "rev": "3189188",
-    "sha256": "001ncghhvggbvgxm5c3c14yhkg07c16caz79kb5dx8sa2k56zk2l",
-    "version": "3.9.27"
+    "path": "wp-import-export-lite/trunk",
+    "rev": "3274100",
+    "sha256": "1s7hqsh5xvwd84349a2rkxv3bqi7y86m5q6x0y7qgm889m3d2hli",
+    "version": "3.9.28"
   },
   "wp-mail-smtp": {
-    "path": "wp-mail-smtp/tags/4.2.0",
-    "rev": "3183227",
-    "sha256": "0f54pmap43f65wpvd7abp867bfk2wzf9kp5n13iq47mxjdickj80",
-    "version": "4.2.0"
+    "path": "wp-mail-smtp/tags/4.4.0",
+    "rev": "3251178",
+    "sha256": "0rg9rdd675zrc9x1vxb552v10gk0jk2lq6pkbd4kbcmh851r55zb",
+    "version": "4.4.0"
   },
   "wp-statistics": {
-    "path": "wp-statistics/tags/14.11.2",
-    "rev": "3182553",
-    "sha256": "1vpxa6kk6jlanhva5px46pg7kxrfaj33cs3z95bj18hr155v8vbv",
-    "version": "14.11.2"
+    "path": "wp-statistics/tags/14.13.1",
+    "rev": "3268590",
+    "sha256": "0xr04pa8f24lril2svd0g7hd4hgw6nvcv3ys5wvn32byjd8pxx2c",
+    "version": "14.13.1"
   },
   "wp-swiper": {
     "path": "wp-swiper/trunk",
-    "rev": "3179903",
-    "sha256": "016qb2ydh43wsdzba4wg57qm0q30kyrrx06qfssdv71269n8dfqr",
-    "version": "1.2.13"
+    "rev": "3220490",
+    "sha256": "091rl79z5y9qvvdlcfx9czfrrji0ifipkg7l02n91331fi02ij07",
+    "version": "1.2.17"
   },
   "wp-user-avatars": {
     "path": "wp-user-avatars/trunk",
@@ -246,9 +246,9 @@
     "version": "1.4.1"
   },
   "wpforms-lite": {
-    "path": "wpforms-lite/tags/1.9.2.1",
-    "rev": "3183825",
-    "sha256": "17h2p200vb0m3sw9xnslj9kj2p6asg04azrrki4kafigw7fgl66y",
-    "version": "1.9.2.1"
+    "path": "wpforms-lite/tags/1.9.4.2",
+    "rev": "3254748",
+    "sha256": "087iw17maiv84cmyv0lmpr8fafijr3m7xw36jdwbd3kfi57rwmsz",
+    "version": "1.9.4.2"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/themes.json b/pkgs/servers/web-apps/wordpress/packages/themes.json
index 4af383d56bc4..1073697d2e40 100644
--- a/pkgs/servers/web-apps/wordpress/packages/themes.json
+++ b/pkgs/servers/web-apps/wordpress/packages/themes.json
@@ -1,21 +1,21 @@
 {
   "twentynineteen": {
-    "path": "twentynineteen/3.0",
-    "rev": "248593",
-    "sha256": "0sjpkb3h7109svnfpvxha1xv3ga4plrhqr0xi28j8fp55fry2bl1",
-    "version": "3.0"
+    "path": "twentynineteen/3.1",
+    "rev": "267655",
+    "sha256": "0w6vq93s54j8c02613h9hmjjzs15aasazbi96c6k0ns8395dzl2i",
+    "version": "3.1"
   },
   "twentytwenty": {
-    "path": "twentytwenty/2.8",
-    "rev": "248599",
-    "sha256": "1qk4yhw3hcgb4nr8dpmb0ssvvq176xwqpnr8ad8xzhkz4qbaqcz3",
-    "version": "2.8"
+    "path": "twentytwenty/2.9",
+    "rev": "267656",
+    "sha256": "1hkbsy5w5qzbvlsaj16zwnmq0hzhnlqb6ikjyg0fliyddlxnjyi0",
+    "version": "2.9"
   },
   "twentytwentyfive": {
-    "path": "twentytwentyfive/1.0",
-    "rev": "248589",
-    "sha256": "00360gxmnzq4z5z2b7z1wpziwfb6x8nz74qv3c9fpri2d9k4356f",
-    "version": "1.0"
+    "path": "twentytwentyfive/1.2",
+    "rev": "267661",
+    "sha256": "1sm5ifdgnxgmg0pkaik98hnqmcfmjk552994a0gd4mpp137d3f1n",
+    "version": "1.2"
   },
   "twentytwentyfour": {
     "path": "twentytwentyfour/1.3",
@@ -24,10 +24,10 @@
     "version": "1.3"
   },
   "twentytwentyone": {
-    "path": "twentytwentyone/2.4",
-    "rev": "248601",
-    "sha256": "06sx6nx8v1bpc9csd718560fi9j7iazw1fb4kwfgckiq79kp8s7g",
-    "version": "2.4"
+    "path": "twentytwentyone/2.5",
+    "rev": "267659",
+    "sha256": "06jb3wx0mwfkv0yb1vi2prx9i13xw2lr3xb7qkv5vlc7dc08rb5r",
+    "version": "2.5"
   },
   "twentytwentythree": {
     "path": "twentytwentythree/1.6",
@@ -36,9 +36,9 @@
     "version": "1.6"
   },
   "twentytwentytwo": {
-    "path": "twentytwentytwo/1.9",
-    "rev": "248603",
-    "sha256": "0c7rx47n7kd5khrd7im4y9hf8bnwlwxhnrgcqhmwvcry60wzc7y2",
-    "version": "1.9"
+    "path": "twentytwentytwo/2.0",
+    "rev": "267660",
+    "sha256": "0b34rz0jpxzc0bc9plml0n4c54rlgzq9r7f9wx092yf0jiz9fr12",
+    "version": "2.0"
   }
 }
