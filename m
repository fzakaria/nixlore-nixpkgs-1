From: "Jean Helou" <jean@xn--gml-cma.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2024.2 -> 2024.2.2
Date: Fri, 30 Aug 2024 12:09:30 +0000
Message-ID: <338392.patch.6a66cb2d0c0d@nixpkgs.nixlore.dev>
In-Reply-To: <338392@nixpkgs.nixlore.dev>
References: <338392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338392/commits/6a66cb2d0c0dc0f0e68aa3c4895d331a15421dea
X-GitHub-Login: jeantil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.dataspell: 2024.2 -> 2024.2.1
jetbrains.goland: 2024.2.0.1 -> 2024.2.1
jetbrains.idea-community: 2024.2.0.2 -> 2024.2.1
jetbrains.idea-ultimate: 2024.2.0.2 -> 2024.2.1
jetbrains.phpstorm: 2024.2.0.1 -> 2024.2.1
jetbrains.pycharm-community: 2024.2.0.1 -> 2024.2.1
jetbrains.pycharm-professional: 2024.2.0.1 -> 2024.2.1
jetbrains.rider: 2024.2.1 -> 2024.2.2
jetbrains.webstorm: 2024.2.0.1 -> 2024.2.1
---
 .../editors/jetbrains/bin/versions.json       | 288 +++++++++---------
 1 file changed, 144 insertions(+), 144 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index de428ae5775c..1f1428de202e 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -27,10 +27,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2024.2",
-      "sha256": "fcf6d8269ef1e652da003b3cdb212b4bd06a66d6432c574b0b99f47c27eea950",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2.tar.gz",
-      "build_number": "242.20224.354"
+      "version": "2024.2.1",
+      "sha256": "7854a303ad5f3bb9300f515baaed34e4362c59c631b117ea49eaa81f75ef485d",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.2.1.tar.gz",
+      "build_number": "242.21829.112"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -43,26 +43,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "d55c87c1bd1b886841e807098d4c3c2575ad21f838f6920c86f84c647915f62e",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1.tar.gz",
-      "build_number": "242.20224.424"
+      "version": "2024.2.1",
+      "sha256": "46bebbbef4e34e8e38fe971473153527a1de6bfc5162176aec528e71b1c2a115",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.1.tar.gz",
+      "build_number": "242.21829.165"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2024.2.0.2",
-      "sha256": "acca1c3dde049895a11069f1c3245f69cfe64fdfc520ab0a0ea8b684b53b50cd",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.2.tar.gz",
-      "build_number": "242.20224.419"
+      "version": "2024.2.1",
+      "sha256": "781cc03526d5811061c6ffd211942698b3d18ed2f055a04f384956686a7aa0a6",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.1.tar.gz",
+      "build_number": "242.21829.142"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2024.2.0.2",
-      "sha256": "cf2159b9ea61ea910d27ad0e661cdd93575f65cdb443f99bd15600f5960b7f4b",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.2.tar.gz",
-      "build_number": "242.20224.419"
+      "version": "2024.2.1",
+      "sha256": "aa817431cfad5b814d356211e4826358c647a8a550938829aef9fb9eec61366d",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.1.tar.gz",
+      "build_number": "242.21829.142"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -75,35 +75,35 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "182392496510eed42c7b1f4616e6c9e5b546348ea8c235cc74da131bcbd56d29",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1.tar.gz",
-      "build_number": "242.20224.427",
+      "version": "2024.2.1",
+      "sha256": "a9df519875815cd05b65324b4f0343584bd88f72df88d82a8dd87fc501b2c001",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1.tar.gz",
+      "build_number": "242.21829.154",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "d9befc260f48b9809f84cefd05761848ee8be643b49c595e13fd1443c967eb25",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.0.1.tar.gz",
-      "build_number": "242.20224.428"
+      "version": "2024.2.1",
+      "sha256": "232ddc3c15b138264534820a40049ea4b0108647ba2972294616bc2a3f22234b",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.1.tar.gz",
+      "build_number": "242.21829.153"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "7d2bfb2449e85ca66ffaf40901a2c4b1498d43c16229bdad08c51a5b0571dc02",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.0.1.tar.gz",
-      "build_number": "242.20224.428"
+      "version": "2024.2.1",
+      "sha256": "01802b2e4892a81c197cc1be08e036ea2c1dd84307a71337531b6cb2213e248a",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.1.tar.gz",
+      "build_number": "242.21829.153"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "2d14917d527120a98c1d71b94ba430fe9bb7f2358290710d74fd121426cffa4e",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.1.tar.gz",
-      "build_number": "242.20224.418"
+      "version": "2024.2.2",
+      "sha256": "69eb9b7078d192d8f353e24fc88845d912f0056c165b1b0f01faf036889b48a1",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.2.tar.gz",
+      "build_number": "242.20224.431"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -124,10 +124,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "52a196f8f144b1445e3345285762acb1d2f87c29cb7f4a9005bcde4289443258",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.0.1.tar.gz",
-      "build_number": "242.20224.426"
+      "version": "2024.2.1",
+      "sha256": "a598c2686a6c8e4d6b19e1a0a54c78c2c77a772c35ef041244fece64940d8b93",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.1.tar.gz",
+      "build_number": "242.21829.149"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -166,10 +166,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2024.2",
-      "sha256": "aa9fda7ffdd7348bd34b98fee8f4d0904edf30ea08ae57e64ac7b6e247b567a8",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2-aarch64.tar.gz",
-      "build_number": "242.20224.354"
+      "version": "2024.2.1",
+      "sha256": "2d6e0ed778d9697f80ed38c2cb2976df179e5b24144dc42558fd3ca3ba7e54c9",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.112"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -182,26 +182,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "52756190f5c26d82a2ed17168483aaddc11ae052c12bae5055faeac6b2230e5a",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1-aarch64.tar.gz",
-      "build_number": "242.20224.424"
+      "version": "2024.2.1",
+      "sha256": "5eae00319b99748128762f5ce2b70fc92f95a6477c669e3703362c4ebd50fb24",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.165"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.2",
-      "sha256": "1f8bc10d63e0878fcc95aa787f7859e106f144fae2334bc71b2514a5189f7b45",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.2-aarch64.tar.gz",
-      "build_number": "242.20224.419"
+      "version": "2024.2.1",
+      "sha256": "de1b3e5af326131a4131dde5cfa219a98c7d1e9397083e99a1613b935b351247",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.142"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.2",
-      "sha256": "0da7909451157394d190b5041aaa61475ab30afd7af16a77651b40b90b78ef0e",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.2-aarch64.tar.gz",
-      "build_number": "242.20224.419"
+      "version": "2024.2.1",
+      "sha256": "12757b81db19b31311f356921961e3cbd34d1aec98d03865402a0053c6129228",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.142"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -214,35 +214,35 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "727e654db648da159e9f2ff013fc612cb2b2034dc8090af6b12b22ddc39e53f4",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1-aarch64.tar.gz",
-      "build_number": "242.20224.427",
+      "version": "2024.2.1",
+      "sha256": "c360347841f3631e09b91a99e73433525508ef2b9ebac10ae6f0a518335a815e",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.154",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "3c954950fb616dc85dc0da6475feee6d67363a537df451ee8fe25aeb6e473b86",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.0.1-aarch64.tar.gz",
-      "build_number": "242.20224.428"
+      "version": "2024.2.1",
+      "sha256": "1f4ba170363bfce4d434d2b39aa0ef645c2841ece58b0225243dc9136a37e378",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.153"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "84cb34fd2ae9d96dc544f7e326015081e6186dbf7fc3f67a271d76107494f933",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.0.1-aarch64.tar.gz",
-      "build_number": "242.20224.428"
+      "version": "2024.2.1",
+      "sha256": "76dd1747a5072d736129311c596ed6d5f4a628ebbbce136a5810b9ecee091953",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.153"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2024.2.1",
-      "sha256": "cd969fc84eaa87dfa1de2587b3ba974e6d8961895541732e9c1617c260ce8450",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.1-aarch64.tar.gz",
-      "build_number": "242.20224.418"
+      "version": "2024.2.2",
+      "sha256": "ad60928941054d4e7171fc90b93bc63d007dbc200cef4896518b9aac0815629f",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.2-aarch64.tar.gz",
+      "build_number": "242.20224.431"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -263,10 +263,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2024.2.0.1",
-      "sha256": "c83491b11662beeda45df0fb333034a9e875d61e6bb6790f102186d218934ca0",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.0.1-aarch64.tar.gz",
-      "build_number": "242.20224.426"
+      "version": "2024.2.1",
+      "sha256": "7ad8a2a81f1d0cf3f4cc17eb988189133f9d3f250fe62aa31bff2d8a10e29ce1",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.1-aarch64.tar.gz",
+      "build_number": "242.21829.149"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -305,10 +305,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2024.2",
-      "sha256": "3e066588e8123c1842a03a0030c8d5a72c60a9710a759d5f10f89ae1a9633772",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2.dmg",
-      "build_number": "242.20224.354"
+      "version": "2024.2.1",
+      "sha256": "fe47cf2258d935316f5c47fb68dbe68ea612a5b14668d4755c1580d3a32bda5c",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.2.1.dmg",
+      "build_number": "242.21829.112"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -321,26 +321,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "5454717fe28e3b8377b4d58844e039717c1fd3a5b9eaa430c30185dce5280c19",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1.dmg",
-      "build_number": "242.20224.424"
+      "version": "2024.2.1",
+      "sha256": "104bfe6afa1cd1262d3f5453726d9c7a83f297a15a47d55d8249b27f4c68b456",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.1.dmg",
+      "build_number": "242.21829.165"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2024.2.0.2",
-      "sha256": "3b5d0f9de135e681cbbe06fc3e1ed00a798102174a7baba6edf7061582ea8d7b",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.2.dmg",
-      "build_number": "242.20224.419"
+      "version": "2024.2.1",
+      "sha256": "3b6884d12979977530b642a473d4337e724340e0a8448b218e98d733fc35a166",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.1.dmg",
+      "build_number": "242.21829.142"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2024.2.0.2",
-      "sha256": "fde5ffcba501bd94139115266b71dff76ec199ea35ff0673e7b7afea73aeb80b",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.2.dmg",
-      "build_number": "242.20224.419"
+      "version": "2024.2.1",
+      "sha256": "f6c1b20855bd49764c7b039407ae8bb8b029a59cd7f280cccdea19309538910f",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.1.dmg",
+      "build_number": "242.21829.142"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -353,35 +353,35 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "4913211a8e2b52407b003f5fab5b268b7211d57df96cc17ae64f87293184698e",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1.dmg",
-      "build_number": "242.20224.427",
+      "version": "2024.2.1",
+      "sha256": "19c03065045eb8acfd1a2aad24de23a057f630e75761edf71927a31c0c942873",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1.dmg",
+      "build_number": "242.21829.154",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "2735841aa3d5544a53bcc2d9bac86e1a452c8e29b434b0591c0db13f40347868",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.0.1.dmg",
-      "build_number": "242.20224.428"
+      "version": "2024.2.1",
+      "sha256": "bfc1f6d282ef67b62385f48cc119743de15e2776ec8cbe0cfe938a51b89e54b4",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.1.dmg",
+      "build_number": "242.21829.153"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "e98c3d13f67ed3ad3abf512189a1d3e331ee48ac1beefb2843e652f2c4b59878",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.0.1.dmg",
-      "build_number": "242.20224.428"
+      "version": "2024.2.1",
+      "sha256": "d20348dfa6393719fc193c6f1fae96be3e52cd795f65eda021501267027e6c1d",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.1.dmg",
+      "build_number": "242.21829.153"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2024.2.1",
-      "sha256": "5631e697ed41713df06c1fe71d6d5e0b39360afb2a1babd103b876f83dff7aa1",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.1.dmg",
-      "build_number": "242.20224.418"
+      "version": "2024.2.2",
+      "sha256": "dbaf051c31fb04ddca31c38b1bf76b9f4332db67dd414dca56369a63203a42a2",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.2.dmg",
+      "build_number": "242.20224.431"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -402,10 +402,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "2533f260a7ac04ffc4e0711a21e6cdb2819ab2e1e99f3d02ce447efd3c4dc5b6",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.0.1.dmg",
-      "build_number": "242.20224.426"
+      "version": "2024.2.1",
+      "sha256": "b2fd1750c80d3568906f9f4ab098584be836092bafb97eee3c79acc9a36d626f",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.1.dmg",
+      "build_number": "242.21829.149"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -444,10 +444,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2024.2",
-      "sha256": "a575b901eb706e197d05d2523f74a66528a225eb50ead1d43c2fbbc2231584b0",
-      "url": "https://download.jetbrains.com/python/dataspell-2024.2-aarch64.dmg",
-      "build_number": "242.20224.354"
+      "version": "2024.2.1",
+      "sha256": "d64d0a1c53f06aecc16f24c3203c662576ad89dc5939e5bc94417a2991b23c63",
+      "url": "https://download.jetbrains.com/python/dataspell-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.112"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -460,26 +460,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "100cbfc7ac2955869f933ff61c73001d6255b69dc3f8cd36d2018a9ba939b367",
-      "url": "https://download.jetbrains.com/go/goland-2024.2.0.1-aarch64.dmg",
-      "build_number": "242.20224.424"
+      "version": "2024.2.1",
+      "sha256": "37c25c788ea559dd1b7b68f6b881c8de2c1a6e4facf77de2e559eb3224a53a2c",
+      "url": "https://download.jetbrains.com/go/goland-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.165"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2024.2.0.2",
-      "sha256": "fbf6e1f8dd19d5a467426c1ca174b21cb71deaaf1f4dd5a3cfdf6cf2a54ba5ce",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.0.2-aarch64.dmg",
-      "build_number": "242.20224.419"
+      "version": "2024.2.1",
+      "sha256": "b898426542106785d79fc1412191895f2096118b61633258b381426f5dbcec11",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.142"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2024.2.0.2",
-      "sha256": "03866cf637bc0698e6764fe18d2af98a7065c9c9ca0b847953df0ccc42d65b3d",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.0.2-aarch64.dmg",
-      "build_number": "242.20224.419"
+      "version": "2024.2.1",
+      "sha256": "2546d5b396aaa2d80626175327b2d6f6f1d4494ececbd115b236b40bbb4aec45",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.142"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -492,35 +492,35 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "fa6e248516f3936abca873d9c99783d7fc826e36995bd9c0b57b407bf7144463",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.0.1-aarch64.dmg",
-      "build_number": "242.20224.427",
+      "version": "2024.2.1",
+      "sha256": "84ce46f11f5748dac2fe2a209d3b97984546e38cc39799838eeab681301306cc",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.154",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "53ed528b86e7f0eeeefbbe590fb5918ad6b4a1b9f750843c2ac0dbebc7a96d5c",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.0.1-aarch64.dmg",
-      "build_number": "242.20224.428"
+      "version": "2024.2.1",
+      "sha256": "479cfd05514df177bca56cf3406a944ef6bbdbdffb78adddec024e7209a7452f",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.153"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "f3ecb2fc630d357e5e3879c6ba1361d78fd45714cc9311a19ac754f70fd79e68",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.0.1-aarch64.dmg",
-      "build_number": "242.20224.428"
+      "version": "2024.2.1",
+      "sha256": "0f50296747f198383154747da4dae6f2a6cd6cc51dba077ee5dbceac062e197b",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.153"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2024.2.1",
-      "sha256": "2e6307f1d4f5456ce8660331f16127111b819d41c907f9cd1134180828edc4a4",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.1-aarch64.dmg",
-      "build_number": "242.20224.418"
+      "version": "2024.2.2",
+      "sha256": "ccc84f707e576b836e188dbe4d816d0643a685f81f433f795b0e3d5125963b16",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2024.2.2-aarch64.dmg",
+      "build_number": "242.20224.431"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -541,10 +541,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2024.2.0.1",
-      "sha256": "6d7a12184f46f3693b9f33ececeed0dde272fdd5ba8e06107869ae1731b694ff",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.0.1-aarch64.dmg",
-      "build_number": "242.20224.426"
+      "version": "2024.2.1",
+      "sha256": "744e7c654c3c0bafbea85b2fc48a581cd2ad44e2384f481e3183eb835262150a",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2024.2.1-aarch64.dmg",
+      "build_number": "242.21829.149"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
