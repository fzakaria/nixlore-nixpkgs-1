From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] jetbrains: 2024.2 -> 2024.2.0.1
Date: Thu, 15 Aug 2024 05:09:06 +0000
Message-ID: <334777.patch.bf9408f91adc@nixpkgs.nixlore.dev>
In-Reply-To: <334777@nixpkgs.nixlore.dev>
References: <334777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334777/commits/bf9408f91adc050ddf7a83b4a44608ce18eb7512
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.goland: 2024.2 -> 2024.2.0.1
jetbrains.phpstorm: 2024.2 -> 2024.2.0.1
jetbrains.pycharm-community: 2024.2 -> 2024.2.0.1
jetbrains.pycharm-professional: 2024.2 -> 2024.2.0.1
jetbrains.ruby-mine: 2024.2 -> 2024.2.0.1
jetbrains.webstorm: 2024.2 -> 2024.2.0.1
---
 .../editors/jetbrains/bin/versions.json       | 192 +++++++++---------
 1 file changed, 96 insertions(+), 96 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index cae5ac6e1753..de428ae5775c 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -43,10 +43,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "c8b84db4b9a571501b410f35d03325484f10bde53a6e4ca1c194b8b512658cfa",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.tar.gz",
-      "build_number": "242.20224.306"
+      "version": "2024.2.0.1",
+      "sha256": "d55c87c1bd1b886841e807098d4c3c2575ad21f838f6920c86f84c647915f62e",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1.tar.gz",
+      "build_number": "242.20224.424"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -75,27 +75,27 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "2c59d6d41aa0600705d8caedf5aed45f179e47ac85761f9dcd7dcad61e63d839",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.tar.gz",
-      "build_number": "242.20224.361",
+      "version": "2024.2.0.1",
+      "sha256": "182392496510eed42c7b1f4616e6c9e5b546348ea8c235cc74da131bcbd56d29",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1.tar.gz",
+      "build_number": "242.20224.427",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "aa4c2d856627b182ec3bf695f88c0173bcf2721dcf4df0c3eb2237360f71083c",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.tar.gz",
-      "build_number": "242.20224.347"
+      "version": "2024.2.0.1",
+      "sha256": "d9befc260f48b9809f84cefd05761848ee8be643b49c595e13fd1443c967eb25",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.0.1.tar.gz",
+      "build_number": "242.20224.428"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "433614ddf391fa208f65684ff511ade2d79a87de995699b6a3c6837c27b03b27",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.tar.gz",
-      "build_number": "242.20224.347"
+      "version": "2024.2.0.1",
+      "sha256": "7d2bfb2449e85ca66ffaf40901a2c4b1498d43c16229bdad08c51a5b0571dc02",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.0.1.tar.gz",
+      "build_number": "242.20224.428"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -108,10 +108,10 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "0871a2e0d1249c4e80b1b8cadf35c82d23ea97e8e817be6dffac02d848e33a34",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.tar.gz",
-      "build_number": "242.20224.338"
+      "version": "2024.2.0.1",
+      "sha256": "9e3ca43d2cd0c22b254033c9fea4c54707310a39a2b4b1ff270a480b53fd3518",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.0.1.tar.gz",
+      "build_number": "242.20224.425"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -124,10 +124,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "7d03fecf51d270129fefc846eed627c7121b51153284edae99c84ce506151a02",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.tar.gz",
-      "build_number": "242.20224.342"
+      "version": "2024.2.0.1",
+      "sha256": "52a196f8f144b1445e3345285762acb1d2f87c29cb7f4a9005bcde4289443258",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.0.1.tar.gz",
+      "build_number": "242.20224.426"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -182,10 +182,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "7e60e4394edae0aa2ce52fb45fdea94b83039c52d8a6624401d7ef8d0f312858",
-      "url": "https://download.jetbrains.com/go/goland-2024.2-aarch64.tar.gz",
-      "build_number": "242.20224.306"
+      "version": "2024.2.0.1",
+      "sha256": "52756190f5c26d82a2ed17168483aaddc11ae052c12bae5055faeac6b2230e5a",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1-aarch64.tar.gz",
+      "build_number": "242.20224.424"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -214,27 +214,27 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "ea9f4bbb8ad57c2645a057ca1626c72d9f745e607cbf0ee5890e676b3b316f3d",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2-aarch64.tar.gz",
-      "build_number": "242.20224.361",
+      "version": "2024.2.0.1",
+      "sha256": "727e654db648da159e9f2ff013fc612cb2b2034dc8090af6b12b22ddc39e53f4",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1-aarch64.tar.gz",
+      "build_number": "242.20224.427",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "1d1c8a5b7c9ffdcd018ea8f2e0c8de794b79bf16bba03dbf850a43e227f25967",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2-aarch64.tar.gz",
-      "build_number": "242.20224.347"
+      "version": "2024.2.0.1",
+      "sha256": "3c954950fb616dc85dc0da6475feee6d67363a537df451ee8fe25aeb6e473b86",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.0.1-aarch64.tar.gz",
+      "build_number": "242.20224.428"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "2af60f9229b77e2682bf3daa29d18b88598b98cfb1a42d2e739c86388f31c821",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2-aarch64.tar.gz",
-      "build_number": "242.20224.347"
+      "version": "2024.2.0.1",
+      "sha256": "84cb34fd2ae9d96dc544f7e326015081e6186dbf7fc3f67a271d76107494f933",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.0.1-aarch64.tar.gz",
+      "build_number": "242.20224.428"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -247,10 +247,10 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "bc3b165a221e4caf587ee6538752d5ab86250551006dee0dbec65e91bec1d2ee",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2-aarch64.tar.gz",
-      "build_number": "242.20224.338"
+      "version": "2024.2.0.1",
+      "sha256": "41f71e86c944ad6d5111402afdd4567387ce6099a3c8000739919dc58199f259",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.0.1-aarch64.tar.gz",
+      "build_number": "242.20224.425"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -263,10 +263,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "7c819a17c8cde30fbe9f3cecfb72fe431470f05e1993f1e9b846cf555038ae59",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2-aarch64.tar.gz",
-      "build_number": "242.20224.342"
+      "version": "2024.2.0.1",
+      "sha256": "c83491b11662beeda45df0fb333034a9e875d61e6bb6790f102186d218934ca0",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.0.1-aarch64.tar.gz",
+      "build_number": "242.20224.426"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -321,10 +321,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "0c0c29c8e79f2ccbd9e07cb93f5578067ae4b282c7e65959f3825a39db2ff29d",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.dmg",
-      "build_number": "242.20224.306"
+      "version": "2024.2.0.1",
+      "sha256": "5454717fe28e3b8377b4d58844e039717c1fd3a5b9eaa430c30185dce5280c19",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1.dmg",
+      "build_number": "242.20224.424"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -353,27 +353,27 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "f582b97b41036cf83a3f444e7a39db49ed45e722e9102575b78b2dfe42616eb0",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.dmg",
-      "build_number": "242.20224.361",
+      "version": "2024.2.0.1",
+      "sha256": "4913211a8e2b52407b003f5fab5b268b7211d57df96cc17ae64f87293184698e",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1.dmg",
+      "build_number": "242.20224.427",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "93e022c8d3b6ad95d720d54514d28518fe966c1ea4e5c3ed064d8688627cd16f",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.dmg",
-      "build_number": "242.20224.347"
+      "version": "2024.2.0.1",
+      "sha256": "2735841aa3d5544a53bcc2d9bac86e1a452c8e29b434b0591c0db13f40347868",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.0.1.dmg",
+      "build_number": "242.20224.428"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "a9cd69d10ab55dd8865968f4029e688bb59734711c4fb4acd7847d8206dc890a",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.dmg",
-      "build_number": "242.20224.347"
+      "version": "2024.2.0.1",
+      "sha256": "e98c3d13f67ed3ad3abf512189a1d3e331ee48ac1beefb2843e652f2c4b59878",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.0.1.dmg",
+      "build_number": "242.20224.428"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -386,10 +386,10 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "9a696ca11f887f39e1721e1c0553d77fbef83c9b9fdcb37e8bbfd73d7a04e923",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.dmg",
-      "build_number": "242.20224.338"
+      "version": "2024.2.0.1",
+      "sha256": "bb51be85686deef7cf665a5bf8a461a846e2b69d64817d43c9c47a184ad98a24",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.0.1.dmg",
+      "build_number": "242.20224.425"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -402,10 +402,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "a9044d36cf2162d5fe90762c66e44d35f12279943ffd942eade4bfec6801a6f0",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.dmg",
-      "build_number": "242.20224.342"
+      "version": "2024.2.0.1",
+      "sha256": "2533f260a7ac04ffc4e0711a21e6cdb2819ab2e1e99f3d02ce447efd3c4dc5b6",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.0.1.dmg",
+      "build_number": "242.20224.426"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -460,10 +460,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "7316731401d9706a8dc8801239994a43bed556ed6eba542ebf02ce2115439672",
-      "url": "https://download.jetbrains.com/go/goland-2024.2-aarch64.dmg",
-      "build_number": "242.20224.306"
+      "version": "2024.2.0.1",
+      "sha256": "100cbfc7ac2955869f933ff61c73001d6255b69dc3f8cd36d2018a9ba939b367",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1-aarch64.dmg",
+      "build_number": "242.20224.424"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -492,27 +492,27 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "37e31587e7e375b4eec4743c9a05a48fad719a041d9e099cf7247726738fa3ea",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2-aarch64.dmg",
-      "build_number": "242.20224.361",
+      "version": "2024.2.0.1",
+      "sha256": "fa6e248516f3936abca873d9c99783d7fc826e36995bd9c0b57b407bf7144463",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1-aarch64.dmg",
+      "build_number": "242.20224.427",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "f3ba2ad95cb227b7a6d83542d883008bd647fd000d798df68ea1994bc774fa15",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2-aarch64.dmg",
-      "build_number": "242.20224.347"
+      "version": "2024.2.0.1",
+      "sha256": "53ed528b86e7f0eeeefbbe590fb5918ad6b4a1b9f750843c2ac0dbebc7a96d5c",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.0.1-aarch64.dmg",
+      "build_number": "242.20224.428"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "146819157fe9b0ccc94d5baf4a6662fc7f8319d55d6e751ea72d82da575d626f",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2-aarch64.dmg",
-      "build_number": "242.20224.347"
+      "version": "2024.2.0.1",
+      "sha256": "f3ecb2fc630d357e5e3879c6ba1361d78fd45714cc9311a19ac754f70fd79e68",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.0.1-aarch64.dmg",
+      "build_number": "242.20224.428"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -525,10 +525,10 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "aa30af9a86bab793c319bc434416c533f3b96018822a8173941a0d5222795207",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2-aarch64.dmg",
-      "build_number": "242.20224.338"
+      "version": "2024.2.0.1",
+      "sha256": "982773ca00ef81795b71137db98fce476fd554e13ef226ed86eb4d5abfc47f3c",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2024.2.0.1-aarch64.dmg",
+      "build_number": "242.20224.425"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -541,10 +541,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "f196f0ed9f78f783fb0e5290fa125e3cb763847b6b7f4d09c8e44886444f42a4",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2-aarch64.dmg",
-      "build_number": "242.20224.342"
+      "version": "2024.2.0.1",
+      "sha256": "6d7a12184f46f3693b9f33ececeed0dde272fdd5ba8e06107869ae1731b694ff",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.0.1-aarch64.dmg",
+      "build_number": "242.20224.426"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
