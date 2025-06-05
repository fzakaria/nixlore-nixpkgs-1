From: =?utf-8?q?Luka_Bla=C5=A1kovi=C4=87?= <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] google-cloud-sdk: 519.0.0 -> 525.0.0
Date: Thu, 05 Jun 2025 07:39:14 +0000
Message-ID: <414160.patch.9c7145b8a83a@nixpkgs.nixlore.dev>
In-Reply-To: <414160@nixpkgs.nixlore.dev>
References: <414160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414160/commits/9c7145b8a83a721ff181de923fd3f72b05b5e50b
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/google-cloud-sdk/components.json    | 1151 ++++++++++-------
 pkgs/tools/admin/google-cloud-sdk/data.nix    |   22 +-
 2 files changed, 724 insertions(+), 449 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
index d9becae5c1c5..7ff494d3210e 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.json
+++ b/pkgs/tools/admin/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20250418150427.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250418150427,
-        "version_string": "2025.04.18"
+        "build_number": 20250530172306,
+        "version_string": "2025.05.30"
       }
     },
     {
@@ -266,15 +266,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.2.55"
+        "version_string": "0.2.56"
       }
     },
     {
       "data": {
-        "checksum": "c460266ad806d143a8eb8229e31374417735291f4fed8eff68bb1b60199c3eec",
-        "contents_checksum": "45245f60df9b3eb5f68367daeab12291601a6608718db5f0bc68c1f080e0707e",
-        "size": 70827721,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20250210213649.tar.gz",
+        "checksum": "8e3e15c3c2c4acc2f9ff3ce52f0b0d553d147600ec8b91c0ca04b764d5aeb8e0",
+        "contents_checksum": "10e0a2b44e0eb3047934afd6ffd679aa3321eb97d7f3e0906d6a152330cd112a",
+        "size": 70987873,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -299,16 +299,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "0.2.55"
+        "build_number": 20250502143716,
+        "version_string": "0.2.56"
       }
     },
     {
       "data": {
-        "checksum": "4e6c39589799c679d4e51bc24dd9b8966df3274c45245f75385cb891193c1770",
-        "contents_checksum": "7b6e73890b0f9e73aa3e567184ee9c27bac6523e35dc6cb817c1f84ab562bd9c",
-        "size": 74490798,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20250210213649.tar.gz",
+        "checksum": "c25161cc57a2ab2b02a10fe42811a112ac4654c38a90dd2ae58c9d7f06a51470",
+        "contents_checksum": "373eb461c8977e6579e4cd4b73771609b8ba282717a52158e9a4c71baf89e589",
+        "size": 75035226,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -333,16 +333,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "0.2.55"
+        "build_number": 20250502143716,
+        "version_string": "0.2.56"
       }
     },
     {
       "data": {
-        "checksum": "e0c662da99dce08152d42eec5e89dae71b67d2924677674df442815dc2a4f33d",
-        "contents_checksum": "7b6e73890b0f9e73aa3e567184ee9c27bac6523e35dc6cb817c1f84ab562bd9c",
-        "size": 74490801,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20250210213649.tar.gz",
+        "checksum": "47cbc8412a8ad796c110d872311f147cd29e1d343c269a458cbf9424c44dafdb",
+        "contents_checksum": "373eb461c8977e6579e4cd4b73771609b8ba282717a52158e9a4c71baf89e589",
+        "size": 75035229,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -367,16 +367,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "0.2.55"
+        "build_number": 20250502143716,
+        "version_string": "0.2.56"
       }
     },
     {
       "data": {
-        "checksum": "d6b88eab84ec788ab22426e5a9c7e88914d735e20f1a57b76b9e49ea70b11715",
-        "contents_checksum": "fb12aa55d01b34d621b3aabb07a90f8531eadca61520e1a607eccc917ddaf514",
-        "size": 68036608,
-        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20250210213649.tar.gz",
+        "checksum": "b05a1af6fd59c95e190e6a4ed94bdd81dc3a07cb560f5d6d91b38f9785c96e60",
+        "contents_checksum": "34494d4fa60086fc1c5af00e365fd41f00a062bcd8b6d6e83091a2a168407e7d",
+        "size": 68192769,
+        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -401,16 +401,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "0.2.55"
+        "build_number": 20250502143716,
+        "version_string": "0.2.56"
       }
     },
     {
       "data": {
-        "checksum": "92ce3c9e6117ca0c7c477ca4c235dd76929054ea21ca1d7bc786523f966f37dc",
-        "contents_checksum": "696f3c667a175fde84c1c32e260c3a9c680201e8bd4989df1733d881691eca00",
-        "size": 65692483,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20250210213649.tar.gz",
+        "checksum": "58fe782b633f19ca0845ec7674db916566acc83d5bb06468e3171649754204c0",
+        "contents_checksum": "b81032235bd2f736e273c0c72398c054aaab037a2282e668cae489c89593b3b8",
+        "size": 66392712,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -435,16 +435,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "0.2.55"
+        "build_number": 20250502143716,
+        "version_string": "0.2.56"
       }
     },
     {
       "data": {
-        "checksum": "0820f7323cb6e6e32cedec0badae3cbae3f2ad86371b9a7765fbdc0e3ed1e992",
-        "contents_checksum": "0be5fc7d76b72ac5729873bec94463e3cab9cfd8d6d165fcd012ddc6747e2712",
-        "size": 72745550,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20250210213649.tar.gz",
+        "checksum": "ce41d8b0a3d5a8569a0222b708b9ce61910a354cdf5bad96a0ba34d38e1b06fe",
+        "contents_checksum": "d9160eddb9b5bec6646f2cbd607c1503290ab430eb8fd5fe9e07443382889bda",
+        "size": 73369061,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -469,16 +469,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "0.2.55"
+        "build_number": 20250502143716,
+        "version_string": "0.2.56"
       }
     },
     {
       "data": {
-        "checksum": "c1286d3e42bf98bff12d2d9d62248ff1636999dea8713dcf76caeb13ed34358a",
-        "contents_checksum": "44a4a2c08b2efeab8d447f68a21aa002e9a0f045597079dabfeebf606d77c3c4",
-        "size": 67625522,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20250210213649.tar.gz",
+        "checksum": "09e2bcb9c77d4dd69064d34df28388e6280b25521e3694c03835515bd4b2e786",
+        "contents_checksum": "3d7bd59519bd093b85c6a67de04d4902698790a462ba7b8e40c5548e929a101c",
+        "size": 68338743,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -503,16 +503,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "0.2.55"
+        "build_number": 20250502143716,
+        "version_string": "0.2.56"
       }
     },
     {
       "data": {
-        "checksum": "2251ec174a9f8a69c749cc028b9eb3a56a3937a3fdd84c8f2506d1c50b520dc5",
-        "contents_checksum": "66e45ca78d039ca80931ce558253cd040bec12cd884082cf0d9a40533d7fcc52",
-        "size": 73410307,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20250210213649.tar.gz",
+        "checksum": "e74bd5824a603731cd8bbf1a2ded0a3b9e76e326f4ebf52daaea4bdf9901d229",
+        "contents_checksum": "4e19c26bc442a700f7f774253ec2b9771cfb703d68acb1b57f96f52758586a9c",
+        "size": 73970140,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -537,8 +537,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "0.2.55"
+        "build_number": 20250502143716,
+        "version_string": "0.2.56"
       }
     },
     {
@@ -1050,10 +1050,10 @@
     },
     {
       "data": {
-        "checksum": "ccc36a0cb97d6107d0b49528d7c821eee1f0d82961c58ed67f21a1e08f8d2a62",
-        "contents_checksum": "244c1ecf52436dbbee883160cdc01fbbc8f69475397a1e576717802386267530",
-        "size": 134508342,
-        "source": "components/google-cloud-sdk-app-engine-java-20250411141747.tar.gz",
+        "checksum": "1f748fc17503f86d02c7189788ade13401d76cb0cf686f1dacf5c710a689a603",
+        "contents_checksum": "d362f20630443f9d715affa7dbf11010810e2361aa3d70444fdaa64529a4b258",
+        "size": 143373114,
+        "source": "components/google-cloud-sdk-app-engine-java-20250509144819.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1072,16 +1072,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250411141747,
-        "version_string": "2.0.34"
+        "build_number": 20250509144819,
+        "version_string": "2.0.36"
       }
     },
     {
       "data": {
-        "checksum": "899db947933af58fa74a2fcd374abcb3bd942aabb807c68dd897a7006cb03c9d",
-        "contents_checksum": "4de8fa33b7fb0a4a372c840bd1e112a715311740dc532b1142202d06913c1c8e",
-        "size": 3973536,
-        "source": "components/google-cloud-sdk-app-engine-python-20240927140238.tar.gz",
+        "checksum": "49ded5eb81145efb93048c3d32c5732611706b69a9ff7ba80b0fa238435ca323",
+        "contents_checksum": "1c2e6a1a5bb9efb1a334294a389cce12b333ce30fb08900381fa1c9852e2e2fb",
+        "size": 4013598,
+        "source": "components/google-cloud-sdk-app-engine-python-20250509144819.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1101,16 +1101,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "1.9.114"
+        "build_number": 20250509144819,
+        "version_string": "1.9.116"
       }
     },
     {
       "data": {
-        "checksum": "e91aacbb794987ea2c24efe524a1204a94e9d46b3ff810740b3a8edd36b320ca",
-        "contents_checksum": "a2243f6ab1398d9caf08f4edcf55de35765698ec756b9f5ed58da87c0f37842e",
-        "size": 2122,
-        "source": "components/google-cloud-sdk-app-engine-python-extras-20240308155052.tar.gz",
+        "checksum": "442b7435733ac15efb6f75581f077040b1a886229cf511f18bded97b74ace0e7",
+        "contents_checksum": "a5ef5bebf1c4157fe45c8bda3a5a48f329fa9f2e82c69ccdd54e79073b40df80",
+        "size": 2119,
+        "source": "components/google-cloud-sdk-app-engine-python-extras-20250509144819.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1129,8 +1129,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240308155052,
-        "version_string": "1.9.106"
+        "build_number": 20250509144819,
+        "version_string": "1.9.109"
       }
     },
     {
@@ -1377,7 +1377,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20250418150427.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1395,8 +1395,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250418150427,
-        "version_string": "2025.04.18"
+        "build_number": 20250530172306,
+        "version_string": "2025.05.30"
       }
     },
     {
@@ -1440,10 +1440,10 @@
     },
     {
       "data": {
-        "checksum": "c5ec78c8f3f849406a7e257d6b6b56794f8ec0438aa9b44b2944fa9250162dcd",
-        "contents_checksum": "f7fd562510515e6d8d6a89c4792b78cbbd4996a8b3fa39f1eac3cc3e0aeeb130",
-        "size": 7772349,
-        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20250117151628.tar.gz",
+        "checksum": "588393774d2bf5af8c58d9a4e97c91541492e2b43e30dcbc149270bb1d2a0424",
+        "contents_checksum": "0fcd29df9864953ffb48cd711e6bb586737839e3afaacaf76735bf313d9366c6",
+        "size": 8515940,
+        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1469,7 +1469,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
+        "build_number": 20250530172306,
         "version_string": ""
       }
     },
@@ -1510,10 +1510,10 @@
     },
     {
       "data": {
-        "checksum": "f4ec754399fc06c963a48cfcbc174fc8cf9427e3d14f27e851b23dd12eb61600",
-        "contents_checksum": "6a667b3df84cc5e2d14e6922bf947af02f132402750da8c601f3fc6bcb9c9e1b",
-        "size": 8097057,
-        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20250117151628.tar.gz",
+        "checksum": "d4242d17f02d807e1323f3a99f3f536e30717f7bfda31b174bec91747da09a1f",
+        "contents_checksum": "f2a96ff2ed0724ca5da2084e064153016480b4dfbfe941845f70f23390ac7ec6",
+        "size": 8910949,
+        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1539,16 +1539,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
+        "build_number": 20250530172306,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "0613f81feb77171477fd247a160469774d8e2a5ce4bc2759f0855d93ab54a02f",
-        "contents_checksum": "4805ccfd8aad280ab872c4e1aab6d81d6f4b3134dad11692c544350f730a6fc9",
-        "size": 7662270,
-        "source": "components/google-cloud-sdk-bigtable-linux-arm-20250117151628.tar.gz",
+        "checksum": "e5cfdaf5056babc0ffc8b87e119b5fe02482797104c9a5f21002204d059a3520",
+        "contents_checksum": "eca1b0bc78db7e0140143a76851cc22736dfcd2b04d05e1c0d5620e65dbc376c",
+        "size": 8369110,
+        "source": "components/google-cloud-sdk-bigtable-linux-arm-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1574,16 +1574,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
+        "build_number": 20250530172306,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "976747f78fe3737f25c1c7b9a4eded317d1610c389cb25e0542cb26e524e62fc",
-        "contents_checksum": "c4c2cd05cd82788d89c01abd0edfe7788bdec3544cd326b8da4b057cdcce5187",
-        "size": 7836736,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86-20250117151628.tar.gz",
+        "checksum": "add9a67aea7e3569da4a1f0c7bffaa698c19c2051d33b6273d4d4f4b261dd198",
+        "contents_checksum": "adbdd756d976401e5b364bc29569bcd57de716d405a2d1b54b33c402a77e9628",
+        "size": 8660514,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1609,16 +1609,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
+        "build_number": 20250530172306,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "7eaab0ded673ebce9d2b54fe2b736766315efac69d05428c50c95cac533817e8",
-        "contents_checksum": "18562a42ca1650dfaa58aab2bb123d809e3616732bb560738f88be4e9093cfc2",
-        "size": 8132641,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20250117151628.tar.gz",
+        "checksum": "fe2fb9c8ac715f0a7844c263007acefb303b76b3dbf38abdec71be3e684a698f",
+        "contents_checksum": "afc8581b818f2b6563ce309d48fb2c3fd35350a027eb77e85e6ef053f56d5dc1",
+        "size": 8929141,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1644,16 +1644,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
+        "build_number": 20250530172306,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "7e32723092f4221b64aa3bbcbf5c12aca3e26dae29c827486832bcc4cadd183f",
-        "contents_checksum": "1ee0e8169faab2d532c115f69cf56fce960b709d9e070a027f64c0bfb778c0d5",
-        "size": 8034189,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86-20250117151628.tar.gz",
+        "checksum": "b990c787c32357b9e364a1f38dc7d6eea581552da77967e711f03d71bd570b6b",
+        "contents_checksum": "5530accc756c663d98e8f58db088bd09df4cb134708cd035aa357834a13c83cb",
+        "size": 8888964,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1679,16 +1679,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
+        "build_number": 20250530172306,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "377ee5b37ba648d835d9e3daa359cdd814333aa7cb59f693c89848549aa2252e",
-        "contents_checksum": "5b64f620662d33315b1ca1633fd8fb0834fd792b0e65a84c64671aa6b5d1ab14",
-        "size": 8291046,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20250117151628.tar.gz",
+        "checksum": "26f462653ef979c24934a3a8c69982ab65b075051ccc9981a318870c5128d375",
+        "contents_checksum": "0d86cea84c2fce4e181697ccd388f6fbbb29e9b8c2037b39658e5a399914665c",
+        "size": 9119392,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1714,16 +1714,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
+        "build_number": 20250530172306,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "d25fad8eb8eb7f8ea1137863f0569800a1df42b9cc5523c34a6eb99464c17286",
-        "contents_checksum": "fa9f12d6735ebe19cbc4e45b44db29ddf99c60fd7e163ff5b00a0e65da65a88e",
-        "size": 1843425,
-        "source": "components/google-cloud-sdk-bq-20250411141747.tar.gz",
+        "checksum": "76136a54df5808aa1c935a22396570a914cb32515354905c9d230f45f9e3ff3d",
+        "contents_checksum": "e21d946c83053b31e674c776a25414e7eb39bab0afdde703104f849c2b2bcc82",
+        "size": 1846801,
+        "source": "components/google-cloud-sdk-bq-20250516153006.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1743,16 +1743,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250411141747,
-        "version_string": "2.1.15"
+        "build_number": 20250516153006,
+        "version_string": "2.1.17"
       }
     },
     {
       "data": {
-        "checksum": "f23b0a9dd4e356357f860ac8bc3236fe4be5dd67059140d6b9f007828766fe74",
-        "contents_checksum": "fc38f20f30fa43f46aef337aaab843d7f747a4282bb10768321f03b6e1dd7cd0",
-        "size": 1914,
-        "source": "components/google-cloud-sdk-bq-nix-20240830134514.tar.gz",
+        "checksum": "60d1fbaaa242cdb5a1720a64847e22f2b56e12203520baa7fb0c8267d9013f49",
+        "contents_checksum": "0a2bf62530849e8882a1cf4c7699078f44e1ca965c2dd9d90d18d3452d1d8d1b",
+        "size": 1935,
+        "source": "components/google-cloud-sdk-bq-nix-20250523104322.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1778,16 +1778,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "2.1.8"
+        "build_number": 20250523104322,
+        "version_string": "2.1.17"
       }
     },
     {
       "data": {
-        "checksum": "b243aaa62a46e457e684066bcfd7ff777b983e0fe7555b29470a11e4dc55d669",
-        "contents_checksum": "76399a5b63559f930cd71c4f2f9c49ef4cefdeb998d7ef9609d7b714fb32926c",
-        "size": 3999,
-        "source": "components/google-cloud-sdk-bq-win-20240830134514.tar.gz",
+        "checksum": "f25dcf6a4c7c543d02f481cb3c2214121411ac360d2e40d216829527b989baf8",
+        "contents_checksum": "d076d76898f42e3cf0cd34135b0af8dd0ae8eb5e73f5aa99d1bf0c3a35206247",
+        "size": 4020,
+        "source": "components/google-cloud-sdk-bq-win-20250523104322.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1810,8 +1810,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "2.1.8"
+        "build_number": 20250523104322,
+        "version_string": "2.1.17"
       }
     },
     {
@@ -1850,7 +1850,7 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.12.8 installation for UNIX.",
+        "description": "Provides stand-alone Python 3.12.9 installation for UNIX.",
         "display_name": "Bundled Python 3.12"
       },
       "gdu_only": false,
@@ -1869,15 +1869,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.12.8"
+        "version_string": "3.12.9"
       }
     },
     {
       "data": {
-        "checksum": "fc06e7e366061cb27322c7dcb15d6b3d17952dbdcaf657adae82a8ccec6f2c70",
-        "contents_checksum": "7e549957ccf670289230947f16e44c8d2a4285c8211d4af8b323193422f652c5",
-        "size": 93520256,
-        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20250131143518.tar.gz",
+        "checksum": "e4cf440e5b04362165b35190075dc3cfa09d5f4193eaf5002743695fb4d60e6c",
+        "contents_checksum": "4de425f34c44ba66a36a5973cb9d1b5dee1979bfb541fb3d5530197dba6f7f4e",
+        "size": 93610468,
+        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1885,7 +1885,7 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.12.8 installation for UNIX.",
+        "description": "Provides stand-alone Python 3.12.9 installation for UNIX.",
         "display_name": "Bundled Python 3.12 (Platform Specific)"
       },
       "gdu_only": false,
@@ -1903,8 +1903,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250131143518,
-        "version_string": "3.12.8"
+        "build_number": 20250502143716,
+        "version_string": "3.12.9"
       }
     },
     {
@@ -2012,15 +2012,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.23.1"
+        "version_string": "1.23.2"
       }
     },
     {
       "data": {
-        "checksum": "73818dc14f461353dbd2304e8b2de8ccea511b1842b9ba5407ae5aeaabec1436",
-        "contents_checksum": "8347f936b4ab6de013e40e7d82733c5e0eb7df4d44324b7143674fdfb3a7b8a3",
-        "size": 19418909,
-        "source": "components/google-cloud-sdk-cbt-darwin-arm-20250117151628.tar.gz",
+        "checksum": "79e6e0c27d53a586ec4b65f3b94afce56cc5b1587c712369a4b63f032c29c088",
+        "contents_checksum": "f4aae02339fe3b213ca5d0ca06da149f8ea12aefb0ce0f322a07f301fbf883f0",
+        "size": 20238986,
+        "source": "components/google-cloud-sdk-cbt-darwin-arm-20250425151051.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2045,8 +2045,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
-        "version_string": "1.23.1"
+        "build_number": 20250425151051,
+        "version_string": "1.23.2"
       }
     },
     {
@@ -2085,10 +2085,10 @@
     },
     {
       "data": {
-        "checksum": "1db750cd8d21f7041deddc4f5c814ff5f470eb3f2fff4b2a8f8039372960b319",
-        "contents_checksum": "c47a1a2876efe67ec24653e082ca184482a7630dff0ccb9ac3953be364505ed8",
-        "size": 20256274,
-        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20250117151628.tar.gz",
+        "checksum": "b73c80112bb0bc302f3a760d5a7df73290cb387185827e587b63fab409e0e218",
+        "contents_checksum": "67e6c5c14d7245616d428d644580cd4b494ec2ba4c25d845e173e43ff87c40ff",
+        "size": 21171932,
+        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20250425151051.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2113,16 +2113,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
-        "version_string": "1.23.1"
+        "build_number": 20250425151051,
+        "version_string": "1.23.2"
       }
     },
     {
       "data": {
-        "checksum": "f14358cbc2bf0fde6eddd9753fb5369bcb790779b210e3e260000ccbf42d5aed",
-        "contents_checksum": "c9ebfffb9153f7d1d08cd20055e8b9681477594f41c2cc23a9acd8ddc6752d97",
-        "size": 18799504,
-        "source": "components/google-cloud-sdk-cbt-linux-arm-20250117151628.tar.gz",
+        "checksum": "debf8cf3f1616f3fd81acf0ef7ada142cc16ae9a521ec5a44069db6a3797d48c",
+        "contents_checksum": "a300c56941402f956a5abd8bfbfaa35be73baf0bb52d32cbf9f904983efa0b64",
+        "size": 19610690,
+        "source": "components/google-cloud-sdk-cbt-linux-arm-20250425151051.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2147,16 +2147,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
-        "version_string": "1.23.1"
+        "build_number": 20250425151051,
+        "version_string": "1.23.2"
       }
     },
     {
       "data": {
-        "checksum": "3cc86d67f67be6c1716d7b3003452e4ed5df53e58d33aff38ce945b0ac6c288d",
-        "contents_checksum": "ac1f6b391a90589be8e1c653628f8d3e098352ae059b64de826e4bd1ad0623de",
-        "size": 18656259,
-        "source": "components/google-cloud-sdk-cbt-linux-x86-20250117151628.tar.gz",
+        "checksum": "12a2d1b2706b3326ffd0d5f5110f7a15d03d11d5cc58fc23e368a3c5c7cb75c1",
+        "contents_checksum": "a12a5eab76fedbd20996e44a42a1aa761a606306c4e5f3d717ca1fd986523bdf",
+        "size": 19629272,
+        "source": "components/google-cloud-sdk-cbt-linux-x86-20250425151051.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2181,16 +2181,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
-        "version_string": "1.23.1"
+        "build_number": 20250425151051,
+        "version_string": "1.23.2"
       }
     },
     {
       "data": {
-        "checksum": "9dc57439756543789d135404db8cc3a2df074e2284ac1ee3e38497cd00d95c87",
-        "contents_checksum": "ae5301bc3779b6d681201a0cf7d6ee27c138fd697b145190bb1f52e388ce8147",
-        "size": 20013036,
-        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20250117151628.tar.gz",
+        "checksum": "e1a42c0656f9b0200cd119813edccc269b5e29027526394909b1154e4ca9bd98",
+        "contents_checksum": "2b375531c2de09f55ff5120084912c6a7795aa0a4f9397b25bb950e24cfc3a9f",
+        "size": 20936702,
+        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20250425151051.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2215,16 +2215,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
-        "version_string": "1.23.1"
+        "build_number": 20250425151051,
+        "version_string": "1.23.2"
       }
     },
     {
       "data": {
-        "checksum": "a55020954d0cee5d92a6e3252ef1d139b44fb06a531fdb910fdbece4d81e8921",
-        "contents_checksum": "a331d0faa42f4e19b6d3d5e493a3c1063accc47abba1c7f22f90deb708d38fd0",
-        "size": 19083269,
-        "source": "components/google-cloud-sdk-cbt-windows-x86-20250117151628.tar.gz",
+        "checksum": "01ccd5adc207c53422f92c7973c4ca85e8d44a387605cd8158649bf90659b5ee",
+        "contents_checksum": "796da6bf7de47d95acdce14ae54b9baafe71142201cd6c28255802832c037339",
+        "size": 20079815,
+        "source": "components/google-cloud-sdk-cbt-windows-x86-20250425151051.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2249,16 +2249,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
-        "version_string": "1.23.1"
+        "build_number": 20250425151051,
+        "version_string": "1.23.2"
       }
     },
     {
       "data": {
-        "checksum": "5b90ad7fc02ac7af9366144515150a7010d7430d14a49abb4f93d558eb6d4e06",
-        "contents_checksum": "198665de7929692721322b1c18300bb4e6a85c5f5bbe965a9adb19ea529d7fd9",
-        "size": 20265341,
-        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20250117151628.tar.gz",
+        "checksum": "0e09d426115715c33c8a0c4b371531e61bd879481aa0e97b6a1fc0feaf218d74",
+        "contents_checksum": "2c0a4090a17705a50003bc39e422854ab1f5889a8823f90f1ccfac5d2dfa3dc3",
+        "size": 21189304,
+        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20250425151051.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2283,8 +2283,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250117151628,
-        "version_string": "1.23.1"
+        "build_number": 20250425151051,
+        "version_string": "1.23.2"
       }
     },
     {
@@ -2775,15 +2775,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.15.1"
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "cc3e24c522f3e1dceeabacb67edb675c7666d0abf5f26371264b09bcc7974eb4",
-        "contents_checksum": "bc73c79eea2813e56c26dfd8c3793c7e5eebd5777667c598358114fddb1129d2",
-        "size": 14864751,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20250307152352.tar.gz",
+        "checksum": "33b5e81feb13982b2f4295a593776c4773335f68061c5d2a5dbb73fb1b39e225",
+        "contents_checksum": "b82e9e694bcdfdda6f8ac5171aad40cd479d352f00b89a50550f5c6f1b6b0f78",
+        "size": 15369091,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2808,16 +2808,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250307152352,
-        "version_string": "2.15.1"
+        "build_number": 20250502143716,
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "0e97dcbc2ea775e0ace2af97db75c97bb085f0b1d078310dc68d1c53b4c69362",
-        "contents_checksum": "c354bef135a94d8d34f174c234b806a397fbdda0c62d4704a7264eee8b6d4030",
-        "size": 15568620,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20250307152352.tar.gz",
+        "checksum": "f591d6b87958a9a5e743a61ca213425e54c96ea12c50478724fb1c01d060cb74",
+        "contents_checksum": "4395ddb77003339755c22e3fc364a05427de63f4dd36a2a0df1752af83625898",
+        "size": 16139468,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2842,16 +2842,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250307152352,
-        "version_string": "2.15.1"
+        "build_number": 20250502143716,
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "c617244f0d8414e8b26289f18dd89ed1e27da600607e7bcb8ab698732ad4581d",
-        "contents_checksum": "af233e8ae0a09d9cce6c82d4af91cf327c4c5d0a9f0f2bc057562f0eb5009716",
-        "size": 14631127,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20250307152352.tar.gz",
+        "checksum": "ca57b22ef9ebd37d4dce9381c9b5af474e79e9fef2c5adb98a8919ea98d6e54f",
+        "contents_checksum": "ed3de84fa623db0d10d4ff9869d523ef4e9c4a3b6a39591f44a0ef8f9aeff541",
+        "size": 15121895,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2876,16 +2876,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250307152352,
-        "version_string": "2.15.1"
+        "build_number": 20250502143716,
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "266de4059fc9aaaee060dbae2be56f8ded202fe3a4205c2b72ac16bf9b701345",
-        "contents_checksum": "627713602a4d47c62aebfb91220f543b454e7f4a109a11ebd9a80745460f95d8",
-        "size": 14675853,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20250307152352.tar.gz",
+        "checksum": "d8c80247548a0a790e1760a1086a7ab5067e21b269714e36778f6ce292448f66",
+        "contents_checksum": "6d79363298e4e1a1b3838d0733b43b7f5b2de26654279e4b98ba3dcf6ce20cf3",
+        "size": 15312811,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2910,16 +2910,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250307152352,
-        "version_string": "2.15.1"
+        "build_number": 20250502143716,
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "98b0b02702b203b93915159d26445e25b5b17fcdaafed09d143906e3757a57a0",
-        "contents_checksum": "de4fe217561188db52489160fb4474c4fa68f69660ce07c7e9592556e813f820",
-        "size": 15628776,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20250307152352.tar.gz",
+        "checksum": "bcacb0a02322b232be903ce7d029352214cea55760308eeeca050de8315aa98e",
+        "contents_checksum": "eb7c331c9cc2161775ebf2b902a1919f4a03eab48d1c414bfd0ec74c56335a68",
+        "size": 16193572,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2944,16 +2944,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250307152352,
-        "version_string": "2.15.1"
+        "build_number": 20250502143716,
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "497cb95ebe2d08b63d95e5f3a9e4c93036679b2bc3cad4a2cc176da8ca071fc6",
-        "contents_checksum": "9e659aa639277d509050f0cd55c1bca74a31bdd12bc8d56c0210d87fb5dc6e4f",
-        "size": 14700741,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20250307152352.tar.gz",
+        "checksum": "dddab77499549605d709c15a6bffd74dbaff95caad25f51b574d1a957d213add",
+        "contents_checksum": "5e707ebab17a7dabd3c17c6f02db07baf26ea10d4d8d624285b86acdd40b257b",
+        "size": 15353897,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2978,16 +2978,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250307152352,
-        "version_string": "2.15.1"
+        "build_number": 20250502143716,
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "ae636a87f12299bc5b6bada45f5cbdfc244930f6c1de7cf6e8053808bef2f4e2",
-        "contents_checksum": "0a2f3d7d99840b2cb912836047963fa3a9593063a657be849b08fa09b8dcca17",
-        "size": 15506371,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20250307152352.tar.gz",
+        "checksum": "4b10e68c7bc5b6d58d9e498916678128a6b203776f180d1f84ff9b2463c9a02b",
+        "contents_checksum": "5dc54295d3de9f6087e239f87210bfdda4abb70e9c373d96f0781ecd84b7f080",
+        "size": 16064956,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3012,8 +3012,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250307152352,
-        "version_string": "2.15.1"
+        "build_number": 20250502143716,
+        "version_string": "2.16.0"
       }
     },
     {
@@ -3497,10 +3497,10 @@
     },
     {
       "data": {
-        "checksum": "d5bc6f49efbfd90846ed8936e081b811b7794e142c483be6e068c352de2e21ea",
-        "contents_checksum": "c5d5a23618780a95ae8288da37b87ab222bb96a14864c841a1d9614e1ad5793d",
-        "size": 22477312,
-        "source": "components/google-cloud-sdk-core-20250418150427.tar.gz",
+        "checksum": "1f4ca21d22dad5d4ae915bef399773a1f9da80078203eb1110f5ca60ecb74ea1",
+        "contents_checksum": "3c51a14acf53fbde6c3fb293e5d53d6181384ea26d783d25604b0fb04242f184",
+        "size": 22857172,
+        "source": "components/google-cloud-sdk-core-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3522,16 +3522,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250418150427,
-        "version_string": "2025.04.18"
+        "build_number": 20250530172306,
+        "version_string": "2025.05.30"
       }
     },
     {
       "data": {
-        "checksum": "197ac1b099e234bdc6e470083357fb6da39359bf43cea591acbb49812650a987",
-        "contents_checksum": "de33f987aac09df44d040f88a497a83c34d5fe5a94af0c8245264e4fdcb95ea6",
-        "size": 2306,
-        "source": "components/google-cloud-sdk-core-nix-20240830134514.tar.gz",
+        "checksum": "9e1b69acf123fd2a9a5bdf17f3a559e96db764b8c32b8d9eb6c949361c1ded2c",
+        "contents_checksum": "1805b5105daf70f8c67e22971c7826eccfcaa955b471294c74cdb15dabb10fc8",
+        "size": 2325,
+        "source": "components/google-cloud-sdk-core-nix-20250523104322.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3559,8 +3559,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "2024.08.30"
+        "build_number": 20250523104322,
+        "version_string": "2025.05.23"
       }
     },
     {
@@ -4609,10 +4609,10 @@
     },
     {
       "data": {
-        "checksum": "c1272b3f2775c0594f3e2380cb24f13062f25ed888103324a5f5686aacafbba8",
-        "contents_checksum": "4f3b44604f4af1115a55ea3e9810320fe471f44653e69568d7606b81bcf23f31",
-        "size": 7997152,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250418150427.tar.gz",
+        "checksum": "5a46d8845fcb1ab2b32ee00f2478778bf3b30f0a50f35bf757ccbf57e470a9db",
+        "contents_checksum": "536b06842157e365e7b0a26424b2c0d90e7074e4eebfa1a1ce8cebe4ccdbb3e1",
+        "size": 8155739,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4638,7 +4638,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250418150427,
+        "build_number": 20250530172306,
         "version_string": ""
       }
     },
@@ -4948,10 +4948,10 @@
     },
     {
       "data": {
-        "checksum": "a896e2401419d2767ad444547bc89e80d08af925b282383035de8cb75ebe6bc0",
-        "contents_checksum": "9fea4d1cb560bfc47fc80d4982fd886b4c283530b79fbd90bc1955003169996c",
-        "size": 1928,
-        "source": "components/google-cloud-sdk-gsutil-nix-20240830134514.tar.gz",
+        "checksum": "df66d977e2a4805bd9186c2beb952dc46908f7d61f3dc7ca49c8156816b5a519",
+        "contents_checksum": "ca0348a8fff5aafa134fa26ec07c00176576fa6d77ff36f91b61350e77259328",
+        "size": 1950,
+        "source": "components/google-cloud-sdk-gsutil-nix-20250523104322.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4977,16 +4977,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "5.30"
+        "build_number": 20250523104322,
+        "version_string": "5.34"
       }
     },
     {
       "data": {
-        "checksum": "5498449c9d5918d70aee2f40072fd493f5b5fcc2f86dccfbf71537e01b8a874b",
-        "contents_checksum": "5a3078a14d39ea2176019f1b6942be3ff8d0cee80501cc30f1ca5065b5069e89",
-        "size": 4050,
-        "source": "components/google-cloud-sdk-gsutil-win-20240830134514.tar.gz",
+        "checksum": "322dab9e02b7830020c064ae6d22e0eaa613c89b7b1d1cb4cbef83378e071975",
+        "contents_checksum": "018c43b01757a32f6ca05f7fc332f07526e899b1e4f46ef8f79ba796d60076eb",
+        "size": 4070,
+        "source": "components/google-cloud-sdk-gsutil-win-20250523104322.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5009,8 +5009,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "5.30"
+        "build_number": 20250523104322,
+        "version_string": "5.34"
       }
     },
     {
@@ -5042,15 +5042,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.825"
+        "version_string": "1.20.837"
       }
     },
     {
       "data": {
-        "checksum": "a2d69d8cdd92cff313bf801a7d2c81ecf1c141a59411aa7a42f3f21355ad7bf0",
-        "contents_checksum": "f7c93c39ed957384a4e9711c17ca48162bcbd040f2b730384d15a4c53eab8af6",
-        "size": 25069537,
-        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20250324162232.tar.gz",
+        "checksum": "61a62449e6ca63747938316082b6c884a7ea98b69d59cc22c517c0bdf8c8814d",
+        "contents_checksum": "c871ed3679ec1746ddf8b20d8aa83301b586fe43c8196f150bd87f7f8aa7c2bc",
+        "size": 26104512,
+        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20250523104322.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5075,16 +5075,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250324162232,
-        "version_string": "1.20.825"
+        "build_number": 20250523104322,
+        "version_string": "1.20.837"
       }
     },
     {
       "data": {
-        "checksum": "b8109553f15032c57bd0570deed2111fa07920ea362ae9930736735ff69b1754",
-        "contents_checksum": "d65363015ac4faec61fb25694179458f09eb37166aceae4225d84695b7938617",
-        "size": 26644097,
-        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20250324162232.tar.gz",
+        "checksum": "c60e582c87d882dc019e2b9eb47eeed8fc719f0e40e8254e3681294928208b89",
+        "contents_checksum": "0840b04bbf156892ac09d38de8f861f41da73da8bed069a59a1e6487590b2422",
+        "size": 27668533,
+        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20250523104322.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5109,16 +5109,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250324162232,
-        "version_string": "1.20.825"
+        "build_number": 20250523104322,
+        "version_string": "1.20.837"
       }
     },
     {
       "data": {
-        "checksum": "a50e74af10be5274f098ef03b5ad49d7c59dbfb66732cf9de37063a966f7b087",
-        "contents_checksum": "e18513c7f394ece33b569788dd30ce460e9c7aab45014e1691bfa91ce2d8a02c",
-        "size": 23659432,
-        "source": "components/google-cloud-sdk-istioctl-linux-arm-20250324162232.tar.gz",
+        "checksum": "015d86d1011c01c51d306625448cdfc42ad52c95a2dcc602b3c9f2e75f3d5a7d",
+        "contents_checksum": "ef4655b9ab532492494f8bb062a0b0da6a43755e96a5401ace059e169b60b797",
+        "size": 24614552,
+        "source": "components/google-cloud-sdk-istioctl-linux-arm-20250523104322.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5143,16 +5143,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250324162232,
-        "version_string": "1.20.825"
+        "build_number": 20250523104322,
+        "version_string": "1.20.837"
       }
     },
     {
       "data": {
-        "checksum": "36642a70042e012798671d42ee5a38dd71d34d03559e1eb840d0b0a4d2104809",
-        "contents_checksum": "e03aec67d0bf5f6cb6bb55fac6045575667ba64eb0e44cc7b314300cd6ccf1bd",
-        "size": 25941974,
-        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20250324162232.tar.gz",
+        "checksum": "e1cbe033b24f860e0113cc6ddd7aa0439907e80c6dbda4d98123b6243d30ed0e",
+        "contents_checksum": "d79876542a175fd5e7878d7d40224f042d6c44905e71570025e4bb6b4fc6f785",
+        "size": 26939221,
+        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20250523104322.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5177,8 +5177,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250324162232,
-        "version_string": "1.20.825"
+        "build_number": 20250523104322,
+        "version_string": "1.20.837"
       }
     },
     {
@@ -5210,15 +5210,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.0-beta.55"
+        "version_string": "1.0.0-beta.56"
       }
     },
     {
       "data": {
-        "checksum": "12466bd606acf151837e299eebbbe0bc85e82f63d0f8793f4f4710de729b5ece",
-        "contents_checksum": "6c7cd9f04e3f0ac68148649e204c91d7c8d43bc7c539ba00f1b033f02d3723f5",
-        "size": 15062248,
-        "source": "components/google-cloud-sdk-kpt-darwin-arm-20240830134514.tar.gz",
+        "checksum": "d8a45f20ead335b5e3aa8fc6c0098907494ca1fb82fa1e85d308039ff0c56c5a",
+        "contents_checksum": "30ad8a9c47700d65297e6ce2dc77aab219f2e4319ca7aee3d9e38d00f26d146a",
+        "size": 15217539,
+        "source": "components/google-cloud-sdk-kpt-darwin-arm-20250425151051.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5243,16 +5243,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "1.0.0-beta.55"
+        "build_number": 20250425151051,
+        "version_string": "1.0.0-beta.56"
       }
     },
     {
       "data": {
-        "checksum": "bb96aec242c9e0f3d8347465e5b5d3e2ef60cec1b07033b54adc9793b67f17c2",
-        "contents_checksum": "8ea274e558d477e1765078ec05300460543be2284e5215297250045637008337",
-        "size": 16143447,
-        "source": "components/google-cloud-sdk-kpt-darwin-x86_64-20240830134514.tar.gz",
+        "checksum": "46b7b6db711b7ad75d949cf6322edc99822ad97b8a02b7f1fa37e311665fcc31",
+        "contents_checksum": "556d5a5714934185ec85c676a28b19566b460ee5bb4ecba329ea09cb090ee5ee",
+        "size": 16318352,
+        "source": "components/google-cloud-sdk-kpt-darwin-x86_64-20250425151051.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5277,16 +5277,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "1.0.0-beta.55"
+        "build_number": 20250425151051,
+        "version_string": "1.0.0-beta.56"
       }
     },
     {
       "data": {
-        "checksum": "e7229a7400d0cab563be434c79dc9a9b329782393d5bc589eeaf7707ee1a4d6e",
-        "contents_checksum": "9294394a5ec967b657a2a93fca6514b9d6c10046212ff0c5ddba5137aa9b6359",
-        "size": 14370245,
-        "source": "components/google-cloud-sdk-kpt-linux-arm-20240830134514.tar.gz",
+        "checksum": "952ebd9d30a97316ab3ce7faccfe442749a75f7e1e4e12288a277505a54edade",
+        "contents_checksum": "36464c4969044c035248fb24b0d5babacfe9e45ca015bdecb6c3e4d03fd356a8",
+        "size": 14524265,
+        "source": "components/google-cloud-sdk-kpt-linux-arm-20250425151051.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5311,16 +5311,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "1.0.0-beta.55"
+        "build_number": 20250425151051,
+        "version_string": "1.0.0-beta.56"
       }
     },
     {
       "data": {
-        "checksum": "e14a80527f5e457b7a1cea93fecc331975021540da2bbdfa41c2fff9a6a89fa9",
-        "contents_checksum": "32f1578bfd060d897070aa309a3c94f4afd7d48bd3b14079a1faedba7d3e78af",
-        "size": 15847524,
-        "source": "components/google-cloud-sdk-kpt-linux-x86_64-20240830134514.tar.gz",
+        "checksum": "172141641f25fc62aa689c773eca66e9f56a2f973bf95c18b20cd950746d80e1",
+        "contents_checksum": "81c0eeabf640b46b2ae1a52dae1a572b2a86d5cbac89eba836a544e3a8832740",
+        "size": 16021782,
+        "source": "components/google-cloud-sdk-kpt-linux-x86_64-20250425151051.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5345,16 +5345,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "1.0.0-beta.55"
+        "build_number": 20250425151051,
+        "version_string": "1.0.0-beta.56"
       }
     },
     {
       "data": {
-        "checksum": "0cc9ada83ff3cb05f92ca91938921f49fe1b88040a1a05b9dc2fd0e63fab7c47",
-        "contents_checksum": "e90927df62e228e8b8468b90d4b1b1f6b33787fa5102b53831947c2337121ca6",
-        "size": 36528,
-        "source": "components/google-cloud-sdk-kubectl-20250228155416.tar.gz",
+        "checksum": "8fd09ca41403368bb9dc8a1a7e04fdb184182f988457899ff8b32dd563319a81",
+        "contents_checksum": "4c90acf4e869c9d3e649dfc341dcb79b0aa02fe8548bb2838d106a4787d16285",
+        "size": 36864,
+        "source": "components/google-cloud-sdk-kubectl-20250502143716.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5379,16 +5379,16 @@
       "platform": {},
       "platform_required": true,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "1.31.6"
+        "build_number": 20250502143716,
+        "version_string": "1.32.4"
       }
     },
     {
       "data": {
-        "checksum": "a223c0f87912747fd0fac35474a50d86918098b2127502c916247fafe99a7a74",
-        "contents_checksum": "9a54db6efb7936c85b78db8a792541141131c4a56c92cf6832479f018afdc863",
-        "size": 107111849,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20250228155416.tar.gz",
+        "checksum": "ada62af1e365a44170ab5d4548e0b908e1070d77df30c74d06bc1d946c531309",
+        "contents_checksum": "cca10719b2395a96a7e17161742be006e696372de274c0652c78506bb39c31ef",
+        "size": 124150134,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20250516153006.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5414,16 +5414,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "1.31.6"
+        "build_number": 20250516153006,
+        "version_string": "1.32.4"
       }
     },
     {
       "data": {
-        "checksum": "2a3d56d8b2b3b36a49876cfb281815e601e49e3c70da60f007fffd0ee5eb987b",
-        "contents_checksum": "c1738e432c5c7a85ff97f58cdf183fa9ea6e40c55d02f715de97af9f51249afe",
-        "size": 114682615,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20250228155416.tar.gz",
+        "checksum": "89253330b616335dd0b5467c23e4e3ab1fde30c9fe65a56527cfaadc810a7821",
+        "contents_checksum": "66a991b24da7e984b3b7a652588e6fc384c064037c8ea683267f98a3b98d1fbf",
+        "size": 132977068,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20250516153006.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5449,16 +5449,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "1.31.6"
+        "build_number": 20250516153006,
+        "version_string": "1.32.4"
       }
     },
     {
       "data": {
-        "checksum": "5db7166d8addf0f766b82d17d8d9ffc6c379b15a717e7c20b7eaf543d9f7dfa0",
-        "contents_checksum": "7f3fac3b6f013480e7bb31cf727d7840c8ad51c61f38d069577c5a68125eb75c",
-        "size": 106479941,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20250228155416.tar.gz",
+        "checksum": "f4836337bb8f2438bafc9f4b54f29112407e00503935d868854d72f09ac3c1ed",
+        "contents_checksum": "92337cee71f5c7bf73b5f63d87f79ea185bf9b599a528786df5da71a44f82aa8",
+        "size": 122773179,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20250516153006.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5484,16 +5484,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "1.31.6"
+        "build_number": 20250516153006,
+        "version_string": "1.32.4"
       }
     },
     {
       "data": {
-        "checksum": "fb61396c3f22e11f16d1ff401cea497dcdeb3c970fcf5ff9c2a9bf8c58225b6a",
-        "contents_checksum": "11c0f144ed34edede8096d21f213f748a51a00bfb566fd03189bc96671c9a2c6",
-        "size": 103837928,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20250228155416.tar.gz",
+        "checksum": "cbb7e43c601bc296884d31808d2b21b7f5e4534319f964a87ecee908f966eb4f",
+        "contents_checksum": "fac8e16b3e35d28be6a3a043e1a4f5732bc9a320bd871154361918989825c7b8",
+        "size": 120479124,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20250516153006.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5519,16 +5519,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "1.31.6"
+        "build_number": 20250516153006,
+        "version_string": "1.32.4"
       }
     },
     {
       "data": {
-        "checksum": "569acffe5445dd04ae35939add580b9fe112541f787ca9ba277fb902171a04ce",
-        "contents_checksum": "68fedf04f1e5956ace7185a46b8d9be3ed821d8ee14e6b2f350ffb2a9834ea07",
-        "size": 112386365,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20250228155416.tar.gz",
+        "checksum": "1beeb68dcbae36d56496618398a364ef139f7c8dfb0a37644af9abaff88e806c",
+        "contents_checksum": "40b655866c317e3f577065e38f5889d83d464fbdc24a13a0105d563bbf760253",
+        "size": 130323919,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20250516153006.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5554,8 +5554,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "1.31.6"
+        "build_number": 20250516153006,
+        "version_string": "1.32.4"
       }
     },
     {
@@ -5764,10 +5764,10 @@
     },
     {
       "data": {
-        "checksum": "4ced2aed9864876f68758ded66eb113bc038d739f7b33d980d6c67048a759d99",
-        "contents_checksum": "d3bf0e6234d476f3982892c4c904be479e1579a75ddc1b93d8797840e959bc5e",
-        "size": 109074204,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20250228155416.tar.gz",
+        "checksum": "220d14b05c431400978f2c852b8a46d5b221ab266209d3323837e5efcf0f0740",
+        "contents_checksum": "3231b68572ed1e40dc0459e7b1b56eae27c50d841e771209d43d3f55f7e1837f",
+        "size": 126544899,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20250516153006.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5795,16 +5795,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "1.31.6"
+        "build_number": 20250516153006,
+        "version_string": "1.32.4"
       }
     },
     {
       "data": {
-        "checksum": "209a9012a8f217867ee83beed0921a74cefd07af73478548ef61322f9a3eef7f",
-        "contents_checksum": "7f682b85a5dc86ac765acab82ce0d0ba730e105f61fa28fdd916bed40f472b1a",
-        "size": 115408997,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20250228155416.tar.gz",
+        "checksum": "df410904bf5570200508bb9f00cd8f667bf906b905b8cd91cabad1f012ba4a10",
+        "contents_checksum": "725b9734079c70712a6c1482f678e5d64ca5bf0e09905860c8fa4292475fdb09",
+        "size": 133831260,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20250516153006.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5832,8 +5832,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "1.31.6"
+        "build_number": 20250516153006,
+        "version_string": "1.32.4"
       }
     },
     {
@@ -6434,15 +6434,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.35.0"
+        "version_string": "1.36.0"
       }
     },
     {
       "data": {
-        "checksum": "ace21ad491e836d930474aab51d001bd0bac865eb05c7ce515b776d316b53e9b",
-        "contents_checksum": "f51ab7823860beb11c1249d0d1170ecdfc8a1067a47892bb8fb310cc5f20f54e",
-        "size": 45658381,
-        "source": "components/google-cloud-sdk-minikube-darwin-arm-20250210213649.tar.gz",
+        "checksum": "3ee9b4712427cd162ee8024947f2bcd7d0361a35ecad48d6df9dfcaa8f85fe2c",
+        "contents_checksum": "1c30206edf8292c393fe25fc381c3283a28908bde26b30090cc570c3e789bb78",
+        "size": 48086454,
+        "source": "components/google-cloud-sdk-minikube-darwin-arm-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6467,16 +6467,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "1.35.0"
+        "build_number": 20250530172306,
+        "version_string": "1.36.0"
       }
     },
     {
       "data": {
-        "checksum": "0377416a7fbd6915c825a577ec81ef3f1a4e7851fb93ccc240f139c674cad2d0",
-        "contents_checksum": "90cbb04413f08113564f60c84af6356de9e4b8486bec5b191e7dad3123bd307f",
-        "size": 47348951,
-        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20250210213649.tar.gz",
+        "checksum": "ae45147244c8f61d085c2cc642642bddb3ea746f17190961fe5fb32d5e82d7e0",
+        "contents_checksum": "d3cc1535d6dfbe3ba73e3ae930f5fa03ec2a3f46e1030a5bed7aec4273d7d8f2",
+        "size": 50017901,
+        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6501,16 +6501,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "1.35.0"
+        "build_number": 20250530172306,
+        "version_string": "1.36.0"
       }
     },
     {
       "data": {
-        "checksum": "c526ba2b4a9d9f293f2cc0bd45ecd6fff3026bc0626af2450d4b03797103e379",
-        "contents_checksum": "ad4bb429c9b358952aaf09f0f32a1ff0865d28eefda928734cefec62394991c5",
-        "size": 44536564,
-        "source": "components/google-cloud-sdk-minikube-linux-arm-20250210213649.tar.gz",
+        "checksum": "44b0e1b639875e2034be06173db7a48ced9c0421979341f02b0b54561a362789",
+        "contents_checksum": "5d3e03adabf6312ad674e8e870c3738fe836e11593794d295607366f16fcabe4",
+        "size": 46840933,
+        "source": "components/google-cloud-sdk-minikube-linux-arm-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6535,16 +6535,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "1.35.0"
+        "build_number": 20250530172306,
+        "version_string": "1.36.0"
       }
     },
     {
       "data": {
-        "checksum": "1d4d53370aa83ecac792b49fae992cee361573584e0e33350779265a929dcb5f",
-        "contents_checksum": "cc8b2a50b8ae9577fbaaf0b90ef7f1c54be07412ae15bef9b33c6cbf436ac8aa",
-        "size": 47423478,
-        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20250210213649.tar.gz",
+        "checksum": "5cbeffcca5b12db64aa0cfb03e82706ae9bbd876765fd75ac5d5c8189b604f10",
+        "contents_checksum": "e942897c19afdc0bfd59ad9db8e868a5c18af23a153bf4a2653c605085d2fba3",
+        "size": 50025838,
+        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6569,16 +6569,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "1.35.0"
+        "build_number": 20250530172306,
+        "version_string": "1.36.0"
       }
     },
     {
       "data": {
-        "checksum": "3c5cfdb3c5d1be9c2f2e08db92270bd94bf74bc1836743b4ee771c65e227d8bd",
-        "contents_checksum": "deeac8c954bcaa2045a2c7b527fc24958b138ae9706f375c9a27ca60d8bad2d9",
-        "size": 47536459,
-        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20250210213649.tar.gz",
+        "checksum": "1c9b6057ffa11dc2797370e16a3a7503f819c1d1513ab8b92570ee3c4f3ecbc6",
+        "contents_checksum": "9f750cd27fbaaae3ec556c1f05f888b250881fd1e8b43eced2eb83307bb855d2",
+        "size": 50165432,
+        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6603,8 +6603,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "1.35.0"
+        "build_number": 20250530172306,
+        "version_string": "1.36.0"
       }
     },
     {
@@ -6633,15 +6633,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.3-rc.1"
+        "version_string": "1.21.1-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "cdf64b1bc6c791630287c4cb937592fceb1b59d2cbb067293e025971f5e8e88d",
-        "contents_checksum": "a65764a5b5780f5b8e4c9f7f7687806f9c214cffbc2dd284a65079e2f5413566",
-        "size": 35126508,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20250329020432.tar.gz",
+        "checksum": "cbb3b63ed4d23dd64ca4a2411b283f24cf63f366c15b0f98991ccc21ffb0b56b",
+        "contents_checksum": "2199cbbe09d896baddf32b81574d92d97fe07e5b8e54c7d6e9ae2edd696d8e2d",
+        "size": 35118248,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6666,16 +6666,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250329020432,
-        "version_string": "1.20.3-rc.1"
+        "build_number": 20250530172306,
+        "version_string": "1.21.1-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "576900471642e3178410792e364492b799861b0b5f6508286b8af9ff7e91e4d8",
-        "contents_checksum": "5fa38d9341db20c5cb4d561283c26f056a9e460a906b845c9ea65db1b47d33c3",
-        "size": 34927100,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20250329020432.tar.gz",
+        "checksum": "835b3525670b633a7bd592d4b5adc9fb8901db68cd0215b80f099770bdf87700",
+        "contents_checksum": "160ffdba6ced3523be35585431b4511d269a39d40c2c59666dce80c9a755150b",
+        "size": 34933337,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6700,8 +6700,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250329020432,
-        "version_string": "1.20.3-rc.1"
+        "build_number": 20250530172306,
+        "version_string": "1.21.1-rc.1"
       }
     },
     {
@@ -7042,6 +7042,281 @@
         "version_string": "0.8.19"
       }
     },
+    {
+      "dependencies": [
+        "run-compose-darwin-arm",
+        "run-compose-darwin-x86_64",
+        "run-compose-linux-arm",
+        "run-compose-linux-x86",
+        "run-compose-linux-x86_64",
+        "run-compose-windows-x86",
+        "run-compose-windows-x86_64"
+      ],
+      "details": {
+        "description": "Provides run-compose executable.",
+        "display_name": "Run Compose"
+      },
+      "gdu_only": false,
+      "id": "run-compose",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm",
+          "x86",
+          "x86_64"
+        ],
+        "operating_systems": [
+          "LINUX",
+          "MACOSX",
+          "WINDOWS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 0,
+        "version_string": "0.1.3"
+      }
+    },
+    {
+      "data": {
+        "checksum": "696db050bab75ab473afbcde3272e8203362906cfc559fb1484b6d43b5a4403f",
+        "contents_checksum": "9f40db821778035824c9e105788881067b4ae3920b4429a3a3b3e75a0f88c0b5",
+        "size": 7532455,
+        "source": "components/google-cloud-sdk-run-compose-darwin-arm-20250530172306.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "run-compose"
+      ],
+      "details": {
+        "description": "Provides run-compose executable.",
+        "display_name": "Run Compose (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "run-compose-darwin-arm",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm"
+        ],
+        "operating_systems": [
+          "MACOSX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250530172306,
+        "version_string": "0.1.3"
+      }
+    },
+    {
+      "data": {
+        "checksum": "74b79939b1dbf6843220bf1a02e22bbf8b25a1069cf2631684e017bc8ebc0475",
+        "contents_checksum": "51fe889cc2743c8688be44ad40225f0b9650781b79b640a097344565c127d3f1",
+        "size": 7981064,
+        "source": "components/google-cloud-sdk-run-compose-darwin-x86_64-20250530172306.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "run-compose"
+      ],
+      "details": {
+        "description": "Provides run-compose executable.",
+        "display_name": "Run Compose (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "run-compose-darwin-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "MACOSX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250530172306,
+        "version_string": "0.1.3"
+      }
+    },
+    {
+      "data": {
+        "checksum": "c84da95bad5f8a8a02934ad56bf1bf703afc3bfda1d9518a0a53cb0f077b1989",
+        "contents_checksum": "c6cb96bf3dd9e7f9d8485a0a963f3634bc4c0274898e76279836fe72f904a01c",
+        "size": 7168080,
+        "source": "components/google-cloud-sdk-run-compose-linux-arm-20250530172306.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "run-compose"
+      ],
+      "details": {
+        "description": "Provides run-compose executable.",
+        "display_name": "Run Compose (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "run-compose-linux-arm",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250530172306,
+        "version_string": "0.1.3"
+      }
+    },
+    {
+      "data": {
+        "checksum": "1364ae05cd44c8087cb50bf0cbc6840752d311ba3ec4c1e653a84ddc2b084dbd",
+        "contents_checksum": "92bbc879f922feaf77a5b8aef0d26cf688079fe965f82629229710896a62b032",
+        "size": 7842562,
+        "source": "components/google-cloud-sdk-run-compose-linux-x86-20250530172306.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "run-compose"
+      ],
+      "details": {
+        "description": "Provides run-compose executable.",
+        "display_name": "Run Compose (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "run-compose-linux-x86",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250530172306,
+        "version_string": "0.1.3"
+      }
+    },
+    {
+      "data": {
+        "checksum": "7b0f52f7e1f958a08b126f6f55f6ea1175f29c1618ca9c406b0893f6b054dc14",
+        "contents_checksum": "63111aecb49763e975b56c34638ead896a15cb7938e0feb29451b1e38c09cb39",
+        "size": 7842575,
+        "source": "components/google-cloud-sdk-run-compose-linux-x86_64-20250530172306.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "run-compose"
+      ],
+      "details": {
+        "description": "Provides run-compose executable.",
+        "display_name": "Run Compose (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "run-compose-linux-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250530172306,
+        "version_string": "0.1.3"
+      }
+    },
+    {
+      "data": {
+        "checksum": "dc61a55df18d889789b403027110b176c4f853616cb254e1b80982d48f36d029",
+        "contents_checksum": "b7b6ee4b5b994760b1c8ffa7c8ecb69baaff0dfa2b6f880669b0166cf795989f",
+        "size": 8045780,
+        "source": "components/google-cloud-sdk-run-compose-windows-x86-20250530172306.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "run-compose"
+      ],
+      "details": {
+        "description": "Provides run-compose executable.",
+        "display_name": "Run Compose (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "run-compose-windows-x86",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86"
+        ],
+        "operating_systems": [
+          "WINDOWS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250530172306,
+        "version_string": "0.1.3"
+      }
+    },
+    {
+      "data": {
+        "checksum": "77d25fa5fb9c68b9db0936391b549744c49cdd3e57348a7c11ada1ff23e6a155",
+        "contents_checksum": "b7b6ee4b5b994760b1c8ffa7c8ecb69baaff0dfa2b6f880669b0166cf795989f",
+        "size": 8045783,
+        "source": "components/google-cloud-sdk-run-compose-windows-x86_64-20250530172306.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "run-compose"
+      ],
+      "details": {
+        "description": "Provides run-compose executable.",
+        "display_name": "Run Compose (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "run-compose-windows-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "WINDOWS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250530172306,
+        "version_string": "0.1.3"
+      }
+    },
     {
       "dependencies": [
         "kubectl",
@@ -7074,15 +7349,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.15.0"
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "5c75cce7f6b694fc4f8b051aa20a24940fd83832e72514a1b86578f5f4168b61",
-        "contents_checksum": "6467f8584170048a5a3bd3fd1ee2b299c743f23d5c19ef9cb9bcc8687613d67c",
-        "size": 34902174,
-        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20250411141747.tar.gz",
+        "checksum": "8079acea13b5fb91e7d178f667df9dde509783ed76495a6056d48a48e74ab802",
+        "contents_checksum": "9a2837b577f58d03304210bc7e49b495aeee1908fafd3e1880a1a9a390fd30e1",
+        "size": 35704325,
+        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20250509144819.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7108,16 +7383,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250411141747,
-        "version_string": "2.15.0"
+        "build_number": 20250509144819,
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "fcf8b328344cdabf1ec7cc9c87036d883978e7f095e186e24085f206a6d46711",
-        "contents_checksum": "15045dcae363785ec4fa4e672646fc381299f9972a8ff95ad4625be15847c124",
-        "size": 37805590,
-        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20250411141747.tar.gz",
+        "checksum": "b1d997174569e7d74495e752a185dc80a951f77785b3844641dd034f22dc80aa",
+        "contents_checksum": "20a384bbce08ba557eff64795541af49d09931383c9f70bde1928459272baaf7",
+        "size": 38676720,
+        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20250509144819.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7143,16 +7418,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250411141747,
-        "version_string": "2.15.0"
+        "build_number": 20250509144819,
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "3659839a796209a011e28fea66f659255fffa86b909cb269c9abc0368270905d",
-        "contents_checksum": "2eceaa88d8c1c31d669cb0fe0fe1d15ed8f854ddfba7ca55c6184fabb6d28539",
-        "size": 31548198,
-        "source": "components/google-cloud-sdk-skaffold-linux-arm-20250411141747.tar.gz",
+        "checksum": "1287cee04a4e6f3234062f7207faa8bf622ef0bff5ed4300852a1b1e8cfc6db4",
+        "contents_checksum": "104680a3b6b10ef9743791a31599040ac1a418b5beaf58f4fdd16cc1fe9deee3",
+        "size": 32248311,
+        "source": "components/google-cloud-sdk-skaffold-linux-arm-20250509144819.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7178,16 +7453,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250411141747,
-        "version_string": "2.15.0"
+        "build_number": 20250509144819,
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "7388637bd8935f2543ace1bcfac4053d133e62fc518bead48e46ee70b821a877",
-        "contents_checksum": "976ec4bfb09d466fa4c3acca64d71c098fc30ce74cf8230e6edec09cfd686d2f",
-        "size": 34540333,
-        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20250411141747.tar.gz",
+        "checksum": "13d81182ba903b2cdfc9245fd003613322fd78662d1753f76b8b694e8427c3d4",
+        "contents_checksum": "27e7faef385b0a1f1e107543ef3a79ce98a7a8814440719394395dcab59b5007",
+        "size": 35320793,
+        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20250509144819.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7213,16 +7488,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250411141747,
-        "version_string": "2.15.0"
+        "build_number": 20250509144819,
+        "version_string": "2.16.0"
       }
     },
     {
       "data": {
-        "checksum": "0d9d0785b7f360b29a2661119196df19bcbf50641f58f39fe4127d377338ccc4",
-        "contents_checksum": "62d953628241714818b7c292a61384095fa18d5e76d8f90266f03ca87d75c69a",
-        "size": 32229610,
-        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20250411141747.tar.gz",
+        "checksum": "dc70dcbbd90301e5a4fa6102bedf0d5648486d11ef6e5cc4a0dba4fedc129d0b",
+        "contents_checksum": "eae78c3cf76bf1a62435fa92b6eba2057d45a36c7481191a08a036e9d056b561",
+        "size": 33029287,
+        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20250509144819.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7248,8 +7523,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250411141747,
-        "version_string": "2.15.0"
+        "build_number": 20250509144819,
+        "version_string": "2.16.0"
       }
     },
     {
@@ -7276,15 +7551,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.7.0"
+        "version_string": "3.9.0"
       }
     },
     {
       "data": {
-        "checksum": "0cf7dc3546966e448d726a7936408d91932f7a99e54c48869ded2851e5cddbcb",
-        "contents_checksum": "6afeafa47c7a78d6c5613971458b65c83f7eb0fe6fc15d4e406a9a215d3757ec",
-        "size": 29451244,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250329020432.tar.gz",
+        "checksum": "b352c9a52a43226442d3af353d31c9e0165174c9e112d45e9846d2a076febb46",
+        "contents_checksum": "4c8ce5c8751404cab2deb1a22057e5b2dedd22d7f8fb937f35e878a5aa68b1b1",
+        "size": 30419587,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250509144819.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7309,8 +7584,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250329020432,
-        "version_string": "3.7.0"
+        "build_number": 20250509144819,
+        "version_string": "3.9.0"
       }
     },
     {
@@ -7574,10 +7849,10 @@
     },
     {
       "data": {
-        "checksum": "b2be28ee32e2f0ab47f9448f45be73c68e59aa02bb83394f980c62019c87a4d2",
-        "contents_checksum": "5622b40cd073b840ad5bf641b3dcff0e54f756fbd44368e6eeb9a0f2e846d645",
-        "size": 59459698,
-        "source": "components/google-cloud-sdk-tests-20250418150427.tar.gz",
+        "checksum": "38dd41f5f68ed32e47945cafc9224d0b8de4e9b869561cdbb82185610311b959",
+        "contents_checksum": "0bedb80a10390995c553ce959ab8eac058e0e4186b9b5ae1896e549705de532a",
+        "size": 59703778,
+        "source": "components/google-cloud-sdk-tests-20250530172306.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7595,8 +7870,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250418150427,
-        "version_string": "2025.04.18"
+        "build_number": 20250530172306,
+        "version_string": "2025.05.30"
       }
     }
   ],
@@ -7615,11 +7890,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20250418150427,
+  "revision": 20250530172306,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "519.0.0"
+  "version": "525.0.0"
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index 5cda2d2e9be9..571b04d6c049 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -1,27 +1,27 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "519.0.0";
+  version = "525.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-519.0.0-linux-x86_64.tar.gz";
-      sha256 = "05ix4a93c407cs4zs4qxc0cm1afqcf233vf602gn49lrsc5csb45";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-525.0.0-linux-x86_64.tar.gz";
+      sha256 = "1d4hf6bs38dngkj6nfhskhvg5jrn54c305bbv1ir6kiywqw570x8";
     };
     x86_64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-519.0.0-darwin-x86_64.tar.gz";
-      sha256 = "1vgi34i8l2d6j69dmz771hn38s6hazly94bkkvb164rykis4a214";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-525.0.0-darwin-x86_64.tar.gz";
+      sha256 = "01gbxs0zddcx6s3xppfiqljffis70x0c6qbbwzap4wv6rd51xahg";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-519.0.0-linux-arm.tar.gz";
-      sha256 = "1vghaci1gqdbhhyr19cmsyfi8j8sg1mjswf5x919rri55h2r0bl8";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-525.0.0-linux-arm.tar.gz";
+      sha256 = "0lfls47gvr6495sfyd6v8aqqllgcx8v3429j39532ajg5x6f2hgk";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-519.0.0-darwin-arm.tar.gz";
-      sha256 = "13b1xcrx9yacg380ywkw4yx7as9ac144h4drj0smn2vhn1y7l93m";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-525.0.0-darwin-arm.tar.gz";
+      sha256 = "0vibm5zs5izjad3szsqmcs0yak6ydibb4gz7aslg31hv6919gic4";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-519.0.0-linux-x86.tar.gz";
-      sha256 = "18yq0y1ribw8kyx81ligfsh5q9k25h8g7kawknvf01p3jx3wzrih";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-525.0.0-linux-x86.tar.gz";
+      sha256 = "1icf4nchbidf5b8qrqxa7jbymrxyc5l8mwikdn3q9a65f32ks87z";
     };
   };
 }
