From: "Gabor" <gesperon@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 506.0.0 -> 511.0.0
Date: Thu, 20 Feb 2025 14:10:10 +0000
Message-ID: <383657.patch.7d1a1590911c@nixpkgs.nixlore.dev>
In-Reply-To: <383657@nixpkgs.nixlore.dev>
References: <383657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383657/commits/7d1a1590911cb3a8a1d3a906f78235d63b910d62
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/google-cloud-sdk/components.json    | 796 +++++++++---------
 pkgs/tools/admin/google-cloud-sdk/data.nix    |  22 +-
 2 files changed, 409 insertions(+), 409 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
index 7b95e1e55ae0..6c433ed1fe65 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.json
+++ b/pkgs/tools/admin/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20250110133808.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20250218185346.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
-        "version_string": "2025.01.10"
+        "build_number": 20250218185346,
+        "version_string": "2025.02.18"
       }
     },
     {
@@ -266,15 +266,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.2.54"
+        "version_string": "0.2.55"
       }
     },
     {
       "data": {
-        "checksum": "c1fe2a5e5d00c64a7d0276ca3132423f868fa1d286f413487b05ad9ec366c75a",
-        "contents_checksum": "3d705987ce7f6a1c85104d1f3de536a12cf25303338cc2deb6717a7749b6335b",
-        "size": 70801955,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20240927140238.tar.gz",
+        "checksum": "c460266ad806d143a8eb8229e31374417735291f4fed8eff68bb1b60199c3eec",
+        "contents_checksum": "45245f60df9b3eb5f68367daeab12291601a6608718db5f0bc68c1f080e0707e",
+        "size": 70827721,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -299,16 +299,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "0.2.54"
+        "build_number": 20250210213649,
+        "version_string": "0.2.55"
       }
     },
     {
       "data": {
-        "checksum": "5873e7432383eabc15423e58a4a795f0c536bc26ecc2f10f715429365188d20b",
-        "contents_checksum": "76ccbd7acc98a8eb272797a4a73dbb8be9d0162a25d4acc2ac580a4a485c1ad4",
-        "size": 74486182,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20240927140238.tar.gz",
+        "checksum": "4e6c39589799c679d4e51bc24dd9b8966df3274c45245f75385cb891193c1770",
+        "contents_checksum": "7b6e73890b0f9e73aa3e567184ee9c27bac6523e35dc6cb817c1f84ab562bd9c",
+        "size": 74490798,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -333,16 +333,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "0.2.54"
+        "build_number": 20250210213649,
+        "version_string": "0.2.55"
       }
     },
     {
       "data": {
-        "checksum": "559dabafdce37a0e19c3d70b62df842f5640f91edeecc4056b6bea35fe359230",
-        "contents_checksum": "76ccbd7acc98a8eb272797a4a73dbb8be9d0162a25d4acc2ac580a4a485c1ad4",
-        "size": 74486185,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20240927140238.tar.gz",
+        "checksum": "e0c662da99dce08152d42eec5e89dae71b67d2924677674df442815dc2a4f33d",
+        "contents_checksum": "7b6e73890b0f9e73aa3e567184ee9c27bac6523e35dc6cb817c1f84ab562bd9c",
+        "size": 74490801,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -367,16 +367,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "0.2.54"
+        "build_number": 20250210213649,
+        "version_string": "0.2.55"
       }
     },
     {
       "data": {
-        "checksum": "4f1ec4ae22a78d706c667da0ff681033f425ae0366640060d9d40cedb3c36b17",
-        "contents_checksum": "dc18bbdb8c1daee77a20f89a1bfdf250ec17d16dc12d037490ff441045340de7",
-        "size": 68016592,
-        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20240927140238.tar.gz",
+        "checksum": "d6b88eab84ec788ab22426e5a9c7e88914d735e20f1a57b76b9e49ea70b11715",
+        "contents_checksum": "fb12aa55d01b34d621b3aabb07a90f8531eadca61520e1a607eccc917ddaf514",
+        "size": 68036608,
+        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -401,16 +401,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "0.2.54"
+        "build_number": 20250210213649,
+        "version_string": "0.2.55"
       }
     },
     {
       "data": {
-        "checksum": "3e8936b5b0c809a56e528f03828c308bb5dfd68eea58e20f096b2825605bab0c",
-        "contents_checksum": "d79b5d14fa937077291a508f7c50035e4c04ff4f877da8f691c9695e19b1efce",
-        "size": 65681315,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20240927140238.tar.gz",
+        "checksum": "92ce3c9e6117ca0c7c477ca4c235dd76929054ea21ca1d7bc786523f966f37dc",
+        "contents_checksum": "696f3c667a175fde84c1c32e260c3a9c680201e8bd4989df1733d881691eca00",
+        "size": 65692483,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -435,16 +435,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "0.2.54"
+        "build_number": 20250210213649,
+        "version_string": "0.2.55"
       }
     },
     {
       "data": {
-        "checksum": "ab06de9f3ccb83def2fc09467c48b35ce61131178c9676d65511ef19354443d9",
-        "contents_checksum": "28a586e0e5da03aeb042b033543cb1bb3263679724cb45bc88e2c83267090b60",
-        "size": 72735758,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20240927140238.tar.gz",
+        "checksum": "0820f7323cb6e6e32cedec0badae3cbae3f2ad86371b9a7765fbdc0e3ed1e992",
+        "contents_checksum": "0be5fc7d76b72ac5729873bec94463e3cab9cfd8d6d165fcd012ddc6747e2712",
+        "size": 72745550,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -469,16 +469,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "0.2.54"
+        "build_number": 20250210213649,
+        "version_string": "0.2.55"
       }
     },
     {
       "data": {
-        "checksum": "918a6d8da37d9262314bf3ef8acea8a03d0dcec14e5a0d6e7698a86345e74df3",
-        "contents_checksum": "9a3ee5e34d9dc5f563b029976c0cad7a9275b6a0e5a5a5cdf857fdf05f45350f",
-        "size": 67607259,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20240927140238.tar.gz",
+        "checksum": "c1286d3e42bf98bff12d2d9d62248ff1636999dea8713dcf76caeb13ed34358a",
+        "contents_checksum": "44a4a2c08b2efeab8d447f68a21aa002e9a0f045597079dabfeebf606d77c3c4",
+        "size": 67625522,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -503,16 +503,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "0.2.54"
+        "build_number": 20250210213649,
+        "version_string": "0.2.55"
       }
     },
     {
       "data": {
-        "checksum": "2376c090d2441af63974ee2e78026640a0a23c3dfc961f628315eaddb0761b3f",
-        "contents_checksum": "e87f0c388302dfc7efe327e227633390d6ebe8fdf8df8b443b682cf7a91a8ad9",
-        "size": 73377467,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20240927140238.tar.gz",
+        "checksum": "2251ec174a9f8a69c749cc028b9eb3a56a3937a3fdd84c8f2506d1c50b520dc5",
+        "contents_checksum": "66e45ca78d039ca80931ce558253cd040bec12cd884082cf0d9a40533d7fcc52",
+        "size": 73410307,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -537,8 +537,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "0.2.54"
+        "build_number": 20250210213649,
+        "version_string": "0.2.55"
       }
     },
     {
@@ -1050,10 +1050,10 @@
     },
     {
       "data": {
-        "checksum": "f613a643215f7dd86b31db3bdb8abb48f7d5172c73028b5af347619c29135d0f",
-        "contents_checksum": "0d5b6002c58de694b3d5c9c8464ebb19ee8a55b66980d13633ffac7fe9e2e051",
-        "size": 134364551,
-        "source": "components/google-cloud-sdk-app-engine-java-20241025173437.tar.gz",
+        "checksum": "be42b415ddf2f7ccc952179831f6885bcd24a9c8c1e7ba7385cada4d83a22050",
+        "contents_checksum": "f50e01b721d0db2543af7dde6c9fff4a464f70a81141b51c14599d54a7df73b9",
+        "size": 134714162,
+        "source": "components/google-cloud-sdk-app-engine-java-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1072,8 +1072,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241025173437,
-        "version_string": "2.0.31"
+        "build_number": 20250124173157,
+        "version_string": "2.0.32"
       }
     },
     {
@@ -1377,7 +1377,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20250110133808.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20250218185346.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1395,8 +1395,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
-        "version_string": "2025.01.10"
+        "build_number": 20250218185346,
+        "version_string": "2025.02.18"
       }
     },
     {
@@ -1440,10 +1440,10 @@
     },
     {
       "data": {
-        "checksum": "398f3ca68cd59d46e5166dfd8f9f4224d73a1d4588024d06a2fc5e509eede161",
-        "contents_checksum": "749271d55d4110d9ce71cf9bb04bcc247b60086f9d2e3abf9ff9cb2b12788e82",
-        "size": 7696648,
-        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20240920144119.tar.gz",
+        "checksum": "c5ec78c8f3f849406a7e257d6b6b56794f8ec0438aa9b44b2944fa9250162dcd",
+        "contents_checksum": "f7fd562510515e6d8d6a89c4792b78cbbd4996a8b3fa39f1eac3cc3e0aeeb130",
+        "size": 7772349,
+        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1469,7 +1469,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
+        "build_number": 20250117151628,
         "version_string": ""
       }
     },
@@ -1510,10 +1510,10 @@
     },
     {
       "data": {
-        "checksum": "e2dc76d943395989b50785ecee54aa261ddba5ba8d17a24c504385978271f333",
-        "contents_checksum": "d2e568fbf5c4af408f146fab0ffe80cc40dd634d358a47e4bf2c720942abf4c9",
-        "size": 8019559,
-        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20240920144119.tar.gz",
+        "checksum": "f4ec754399fc06c963a48cfcbc174fc8cf9427e3d14f27e851b23dd12eb61600",
+        "contents_checksum": "6a667b3df84cc5e2d14e6922bf947af02f132402750da8c601f3fc6bcb9c9e1b",
+        "size": 8097057,
+        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1539,16 +1539,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
+        "build_number": 20250117151628,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "54830749a50061c2d123d35bb0f075a6208ac71e03bd0d6dd05b10e16526d250",
-        "contents_checksum": "bb3932e57f44ff1a98b8a7176a5b368b2f55cd4a7c679eb32353b85685cdaac0",
-        "size": 7583487,
-        "source": "components/google-cloud-sdk-bigtable-linux-arm-20240920144119.tar.gz",
+        "checksum": "0613f81feb77171477fd247a160469774d8e2a5ce4bc2759f0855d93ab54a02f",
+        "contents_checksum": "4805ccfd8aad280ab872c4e1aab6d81d6f4b3134dad11692c544350f730a6fc9",
+        "size": 7662270,
+        "source": "components/google-cloud-sdk-bigtable-linux-arm-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1574,16 +1574,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
+        "build_number": 20250117151628,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "ea0c309db700a32cc18c89a5fd6887e5f777277af47451f9d4df6bff7fcf0383",
-        "contents_checksum": "2af9f0ab5704080cc63d2779451b3b24fcd20d8cfa8a8b3d9dd6d1ac06521c97",
-        "size": 7763548,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86-20240920144119.tar.gz",
+        "checksum": "976747f78fe3737f25c1c7b9a4eded317d1610c389cb25e0542cb26e524e62fc",
+        "contents_checksum": "c4c2cd05cd82788d89c01abd0edfe7788bdec3544cd326b8da4b057cdcce5187",
+        "size": 7836736,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1609,16 +1609,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
+        "build_number": 20250117151628,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "d3dfa87cd2f12cbf7358065764158ca981d6afe650de78a3077fc7e348c8f2c8",
-        "contents_checksum": "938cbad478a98442d3de281f957655e8fb45a0d39e2c3ace74b88551b03e52ae",
-        "size": 8045299,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20240920144119.tar.gz",
+        "checksum": "7eaab0ded673ebce9d2b54fe2b736766315efac69d05428c50c95cac533817e8",
+        "contents_checksum": "18562a42ca1650dfaa58aab2bb123d809e3616732bb560738f88be4e9093cfc2",
+        "size": 8132641,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1644,16 +1644,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
+        "build_number": 20250117151628,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "1cb1211ce675026d3e604928e409766044e287eb7e6a068e57aa24c4ee8fce50",
-        "contents_checksum": "14c9f33ec53c466dac584027302b9825f09f915876d91d613f769f22816e0022",
-        "size": 7960310,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86-20240920144119.tar.gz",
+        "checksum": "7e32723092f4221b64aa3bbcbf5c12aca3e26dae29c827486832bcc4cadd183f",
+        "contents_checksum": "1ee0e8169faab2d532c115f69cf56fce960b709d9e070a027f64c0bfb778c0d5",
+        "size": 8034189,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1679,16 +1679,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
+        "build_number": 20250117151628,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "09ef13cc7900d20431ab4f825c41c7ef6eb6685f7d6acef773c50b501d60cade",
-        "contents_checksum": "a0c28f60f50833a79c8c0b034e14921f9fa73780151df7a82eb586cece71a6ad",
-        "size": 8213154,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20240920144119.tar.gz",
+        "checksum": "377ee5b37ba648d835d9e3daa359cdd814333aa7cb59f693c89848549aa2252e",
+        "contents_checksum": "5b64f620662d33315b1ca1633fd8fb0834fd792b0e65a84c64671aa6b5d1ab14",
+        "size": 8291046,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1714,16 +1714,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
+        "build_number": 20250117151628,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "86609c5fa73b8ede9841bf001e0a006d4c11a538d81989f4b876baca7c393af7",
-        "contents_checksum": "695198b8e20e9055f78cb0dd4374e4b7847231a58d3bcddf1b6b4d56b0fee425",
-        "size": 1828274,
-        "source": "components/google-cloud-sdk-bq-20241213184646.tar.gz",
+        "checksum": "c2dba31729c10b2fcd796972c0400d4e259c6180790dd4353b156e8bc8d922d3",
+        "contents_checksum": "222f5dc511a15ebafd4a140c9b81e9e798730285a984406ed8e111e0deb95892",
+        "size": 1840119,
+        "source": "components/google-cloud-sdk-bq-20250218185346.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1743,8 +1743,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241213184646,
-        "version_string": "2.1.11"
+        "build_number": 20250218185346,
+        "version_string": "2.1.13"
       }
     },
     {
@@ -1821,8 +1821,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.11 install.",
-        "display_name": "Bundled Python 3.11"
+        "description": "Provides stand-alone Python 3.12 install.",
+        "display_name": "Bundled Python 3.12"
       },
       "gdu_only": false,
       "id": "bundled-python3",
@@ -1841,7 +1841,7 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.11.9"
+        "version_string": "3.12.8"
       }
     },
     {
@@ -1850,8 +1850,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.11.9 installation for UNIX.",
-        "display_name": "Bundled Python 3.11"
+        "description": "Provides stand-alone Python 3.12.8 installation for UNIX.",
+        "display_name": "Bundled Python 3.12"
       },
       "gdu_only": false,
       "id": "bundled-python3-unix",
@@ -1869,15 +1869,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.11.9"
+        "version_string": "3.12.8"
       }
     },
     {
       "data": {
-        "checksum": "48d35279879c7bc29aafa03983ebcea20971974b8e30656dd95eef527384b5ab",
-        "contents_checksum": "aa88f2a24033468ef86f8f1267b8f1240b2660570367787a8dd02270071004af",
-        "size": 78001783,
-        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20240920144119.tar.gz",
+        "checksum": "fc06e7e366061cb27322c7dcb15d6b3d17952dbdcaf657adae82a8ccec6f2c70",
+        "contents_checksum": "7e549957ccf670289230947f16e44c8d2a4285c8211d4af8b323193422f652c5",
+        "size": 93520256,
+        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20250131143518.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1885,8 +1885,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.11.9 installation for UNIX.",
-        "display_name": "Bundled Python 3.11 (Platform Specific)"
+        "description": "Provides stand-alone Python 3.12.8 installation for UNIX.",
+        "display_name": "Bundled Python 3.12 (Platform Specific)"
       },
       "gdu_only": false,
       "id": "bundled-python3-unix-linux-x86_64",
@@ -1903,16 +1903,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "3.11.9"
+        "build_number": 20250131143518,
+        "version_string": "3.12.8"
       }
     },
     {
       "data": {
-        "checksum": "9e9006dd8091403d8ffc930cfa697866a45924689e37b7be8a7ff59ab6319482",
-        "contents_checksum": "8fc5eb64a6a799e780e6a4b9c56c70eaf6a706068f879732cc2378282a6e053d",
-        "size": 21534205,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20241108162203.tar.gz",
+        "checksum": "f9414aaf484198954e022b0c430347e7f835d838d392c65130b867dcc4ae3940",
+        "contents_checksum": "418cb3917fef9f9aa955b06a1a4d6d9a1a22467d88ea1ce96dfcd7f5618b5194",
+        "size": 19825770,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20250131143518.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1920,8 +1920,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.11 install.",
-        "display_name": "Bundled Python 3.11 (Platform Specific)"
+        "description": "Provides stand-alone Python 3.12 install.",
+        "display_name": "Bundled Python 3.12 (Platform Specific)"
       },
       "gdu_only": false,
       "id": "bundled-python3-windows-x86",
@@ -1938,16 +1938,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "3.11.9"
+        "build_number": 20250131143518,
+        "version_string": "3.12.8"
       }
     },
     {
       "data": {
-        "checksum": "54923c3ffbce9256f4c76c9c7cc0c6d2d1de72f332d6e169f224ebac6bbed37d",
-        "contents_checksum": "695d3e9e4ba912953ac3077d8507b9e7a92de8809758253aa564591fdb6f70d7",
-        "size": 23897762,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20241108162203.tar.gz",
+        "checksum": "bef3a4bc8056118fcaabfa264f0e313cfd03eb7e1ba09bc8aa6ee260abb68789",
+        "contents_checksum": "9976bb26b6ffa4fe24ddafbd7e7546fe7841943e7a1a233d9f06100e9ea3924e",
+        "size": 22161271,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20250131143518.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1955,8 +1955,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.11 install.",
-        "display_name": "Bundled Python 3.11 (Platform Specific)"
+        "description": "Provides stand-alone Python 3.12 install.",
+        "display_name": "Bundled Python 3.12 (Platform Specific)"
       },
       "gdu_only": false,
       "id": "bundled-python3-windows-x86_64",
@@ -1973,8 +1973,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "3.11.9"
+        "build_number": 20250131143518,
+        "version_string": "3.12.8"
       }
     },
     {
@@ -2012,15 +2012,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.23.0"
+        "version_string": "1.23.1"
       }
     },
     {
       "data": {
-        "checksum": "131640052dbb0953b75809531af819fcf1494fc375c54c9c8be47d90d67118ff",
-        "contents_checksum": "b1539555f5e2a052f5755007f7a3bb28d61641c1486c26e5322e4229ef1ded38",
-        "size": 19143243,
-        "source": "components/google-cloud-sdk-cbt-darwin-arm-20250110133808.tar.gz",
+        "checksum": "73818dc14f461353dbd2304e8b2de8ccea511b1842b9ba5407ae5aeaabec1436",
+        "contents_checksum": "8347f936b4ab6de013e40e7d82733c5e0eb7df4d44324b7143674fdfb3a7b8a3",
+        "size": 19418909,
+        "source": "components/google-cloud-sdk-cbt-darwin-arm-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2045,8 +2045,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
-        "version_string": "1.23.0"
+        "build_number": 20250117151628,
+        "version_string": "1.23.1"
       }
     },
     {
@@ -2085,10 +2085,10 @@
     },
     {
       "data": {
-        "checksum": "54b8a43896df005a025df87754e540093706490e32629b064516fcd37dae003d",
-        "contents_checksum": "84f4286b21a52de6b38e7cfb164115445cfadddaf09b0547746ee78b0a8aa5f9",
-        "size": 19960922,
-        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20250110133808.tar.gz",
+        "checksum": "1db750cd8d21f7041deddc4f5c814ff5f470eb3f2fff4b2a8f8039372960b319",
+        "contents_checksum": "c47a1a2876efe67ec24653e082ca184482a7630dff0ccb9ac3953be364505ed8",
+        "size": 20256274,
+        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2113,16 +2113,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
-        "version_string": "1.23.0"
+        "build_number": 20250117151628,
+        "version_string": "1.23.1"
       }
     },
     {
       "data": {
-        "checksum": "80db96ed6f5e4eb13be11a3b0387c98fb806a28330bd0f1757c47ee5f279955a",
-        "contents_checksum": "505e2cd7149260682c698ea73d6a93cb5250c8e0ef326a3492e38baf748f0258",
-        "size": 18522420,
-        "source": "components/google-cloud-sdk-cbt-linux-arm-20250110133808.tar.gz",
+        "checksum": "f14358cbc2bf0fde6eddd9753fb5369bcb790779b210e3e260000ccbf42d5aed",
+        "contents_checksum": "c9ebfffb9153f7d1d08cd20055e8b9681477594f41c2cc23a9acd8ddc6752d97",
+        "size": 18799504,
+        "source": "components/google-cloud-sdk-cbt-linux-arm-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2147,16 +2147,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
-        "version_string": "1.23.0"
+        "build_number": 20250117151628,
+        "version_string": "1.23.1"
       }
     },
     {
       "data": {
-        "checksum": "855c5771c4df7aeb48daacb9d877df4b105edb65b5ea4ece9b06ad7619f0265c",
-        "contents_checksum": "3fcde11b4221651e2ba5b44bf813b850502389df3bfb2c3d31060f2c25fece7d",
-        "size": 18396590,
-        "source": "components/google-cloud-sdk-cbt-linux-x86-20250110133808.tar.gz",
+        "checksum": "3cc86d67f67be6c1716d7b3003452e4ed5df53e58d33aff38ce945b0ac6c288d",
+        "contents_checksum": "ac1f6b391a90589be8e1c653628f8d3e098352ae059b64de826e4bd1ad0623de",
+        "size": 18656259,
+        "source": "components/google-cloud-sdk-cbt-linux-x86-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2181,16 +2181,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
-        "version_string": "1.23.0"
+        "build_number": 20250117151628,
+        "version_string": "1.23.1"
       }
     },
     {
       "data": {
-        "checksum": "657d839d3f7e57c9d0528a5db6c34320b204e10c05365caf909d878509ee7b25",
-        "contents_checksum": "ef49a291c286b00c0386c0bbe93e9adc28e0f23564db5f07cadd22b852f76497",
-        "size": 19713974,
-        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20250110133808.tar.gz",
+        "checksum": "9dc57439756543789d135404db8cc3a2df074e2284ac1ee3e38497cd00d95c87",
+        "contents_checksum": "ae5301bc3779b6d681201a0cf7d6ee27c138fd697b145190bb1f52e388ce8147",
+        "size": 20013036,
+        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2215,16 +2215,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
-        "version_string": "1.23.0"
+        "build_number": 20250117151628,
+        "version_string": "1.23.1"
       }
     },
     {
       "data": {
-        "checksum": "7f9dde684fec49f753b6cde5770349f210944c9880ae5142d9fac721e7be0e3d",
-        "contents_checksum": "1cd816397f4b94eabe9ea42e226ab1351c7c6ca5352b033209792c56fd1062d4",
-        "size": 18810461,
-        "source": "components/google-cloud-sdk-cbt-windows-x86-20250110133808.tar.gz",
+        "checksum": "a55020954d0cee5d92a6e3252ef1d139b44fb06a531fdb910fdbece4d81e8921",
+        "contents_checksum": "a331d0faa42f4e19b6d3d5e493a3c1063accc47abba1c7f22f90deb708d38fd0",
+        "size": 19083269,
+        "source": "components/google-cloud-sdk-cbt-windows-x86-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2249,16 +2249,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
-        "version_string": "1.23.0"
+        "build_number": 20250117151628,
+        "version_string": "1.23.1"
       }
     },
     {
       "data": {
-        "checksum": "9597fc3dd64947b881b90dd101d9219e3c09392e0be1f5adb931da11edb99565",
-        "contents_checksum": "be6586d717afa1560f37a9b24b6e2079645783e187af3ac14e25144a4ac77019",
-        "size": 19975211,
-        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20250110133808.tar.gz",
+        "checksum": "5b90ad7fc02ac7af9366144515150a7010d7430d14a49abb4f93d558eb6d4e06",
+        "contents_checksum": "198665de7929692721322b1c18300bb4e6a85c5f5bbe965a9adb19ea529d7fd9",
+        "size": 20265341,
+        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2283,8 +2283,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
-        "version_string": "1.23.0"
+        "build_number": 20250117151628,
+        "version_string": "1.23.1"
       }
     },
     {
@@ -3497,10 +3497,10 @@
     },
     {
       "data": {
-        "checksum": "b0119e3d1f6b1b2cf88ba7f56f9c0c2cffcba0bece4e364094014b4f0982d0e1",
-        "contents_checksum": "c7c21adf6ecb7c38228e0ea56d6cdc43135db2cae0de6dc606d6c734dc5ecad4",
-        "size": 21654178,
-        "source": "components/google-cloud-sdk-core-20250110133808.tar.gz",
+        "checksum": "ab9506d590a87197e4944b04838ddeddde4a247fa58b37776693d2da9cfd0cb1",
+        "contents_checksum": "3b0d6da38811b68212c37f61818a4a06a8b75b4448b2ba25a7d3d2c09f7f9cc4",
+        "size": 21967405,
+        "source": "components/google-cloud-sdk-core-20250218185346.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3522,8 +3522,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
-        "version_string": "2025.01.10"
+        "build_number": 20250218185346,
+        "version_string": "2025.02.18"
       }
     },
     {
@@ -4338,10 +4338,10 @@
     },
     {
       "data": {
-        "checksum": "2eeaeb24c7cb0c3cc9b4326b21c0972e3ab28564405ec31779cc55a0904d4056",
-        "contents_checksum": "13c2d7047d65d8d214b6ca0566882c6ae12e56b91af10ce6a8dba6cfac877fcd",
-        "size": 17452815,
-        "source": "components/google-cloud-sdk-gcloud-deps-20241219230653.tar.gz",
+        "checksum": "81cc4c58de257b4d5755451e30425788af5c7ad7c4f38bc867f6ff8efc3c703b",
+        "contents_checksum": "f62879169909896a6817b285da18c6869a3bfb1efce4e80efc0e8ad2a6d63a73",
+        "size": 17559257,
+        "source": "components/google-cloud-sdk-gcloud-deps-20250218185346.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4365,8 +4365,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241219230653,
-        "version_string": "2024.12.19"
+        "build_number": 20250218185346,
+        "version_string": "2025.02.18"
       }
     },
     {
@@ -4609,10 +4609,10 @@
     },
     {
       "data": {
-        "checksum": "189cf48f35902b38500b4d69125c987041a48b37d720fa51a39702f9087e9e4a",
-        "contents_checksum": "be393d14f544abfbcdfcf4375e621475dada898bec20f17bbcef989ba4fd1438",
-        "size": 7650430,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250110133808.tar.gz",
+        "checksum": "406e8ef031f7756498d042be2fbc4ac728c09286d9c059a3c7ffe30d730d8112",
+        "contents_checksum": "b1f955010e346125476af2d80e8e7e22cbfc19c3d4e90ede42b6d745ee737a8b",
+        "size": 7777034,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250218185346.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4638,7 +4638,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
+        "build_number": 20250218185346,
         "version_string": ""
       }
     },
@@ -4676,15 +4676,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.5.9"
+        "version_string": "0.5.10"
       }
     },
     {
       "data": {
-        "checksum": "27b741809b10d91841910a7e6dff5f90fe300659f87ac412eb850155faf34ea9",
-        "contents_checksum": "93b2324b7e9d1e74a9c892b720df9b7b88aca216ce747770de4235765f4d8e02",
-        "size": 4148014,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20240628141907.tar.gz",
+        "checksum": "ef0f048e38b665759c3c147f78e436f65e4974c779870aca1cf7473b898a4748",
+        "contents_checksum": "d26a3aa5aa20f2bf0f44deeefa5208f4deee2351d5b561363d7c44a04ca346a3",
+        "size": 3469074,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4709,16 +4709,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240628141907,
-        "version_string": "0.5.9"
+        "build_number": 20250117151628,
+        "version_string": "0.5.10"
       }
     },
     {
       "data": {
-        "checksum": "4def0d9e145c9fe98b0befffc19cd6318fdb3ab26e21f6a300a49d12aca8d84b",
-        "contents_checksum": "59687db899e36af44cf4199c0beb18731080b941324d64892facdef63aace340",
-        "size": 4366885,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20240628141907.tar.gz",
+        "checksum": "9910b17c2ecde0a5ae498ed4f2de10051ebc90d2cbfdc78d4cd94394668f2849",
+        "contents_checksum": "c1934164786737754bc3336c916db4f08af3f47d4a820354645c8c0185f3a9a0",
+        "size": 3660393,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4743,16 +4743,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240628141907,
-        "version_string": "0.5.9"
+        "build_number": 20250117151628,
+        "version_string": "0.5.10"
       }
     },
     {
       "data": {
-        "checksum": "aa080cab16a1224add7d977ff34ac0f926a6935f832fc022e6fec5d779db54d3",
-        "contents_checksum": "0c4706838a3d1272e1b8c179a108b60d6ef3fba64d0c78da29003a0b2ce3d750",
-        "size": 3794917,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20240628141907.tar.gz",
+        "checksum": "c64b26fa47351f1a278f660ab3ae871855f35b52215592e7777afdd5515b9c35",
+        "contents_checksum": "227574bd3a12963a30bc67084b6acc999136f3fc4bf6e5c8e147487d5b8eac29",
+        "size": 3344537,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4777,16 +4777,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240628141907,
-        "version_string": "0.5.9"
+        "build_number": 20250117151628,
+        "version_string": "0.5.10"
       }
     },
     {
       "data": {
-        "checksum": "d47b02021ca2228a162e94b6e49b68130feb2becc933d308718106299e567c95",
-        "contents_checksum": "216050b1e8bc0ee27baaae4444aecca9f894015e6e0d84cf928c0662589bd511",
-        "size": 3938786,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20240628141907.tar.gz",
+        "checksum": "89968bbca26e7e978bc9164e83c5613c373372e88dfe7ee6f4568c0e0402eca5",
+        "contents_checksum": "ac91d7a4fbb730154c800ee1ace4dcf05d339d72337c07f85573b40092630d88",
+        "size": 3432190,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4811,16 +4811,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240628141907,
-        "version_string": "0.5.9"
+        "build_number": 20250117151628,
+        "version_string": "0.5.10"
       }
     },
     {
       "data": {
-        "checksum": "95ecc2880a8a192436bf1f2b2b7d4343ca0a98da745aab201120e362dd96e48f",
-        "contents_checksum": "3a2e4fd48d7956c17417b281305fa53f0113bf30af8a588868d21535f2c700e3",
-        "size": 4178059,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20240628141907.tar.gz",
+        "checksum": "4be17cd481e9153bf5ad23e066628562551a0b9d5e05495b1b625cc49a5e73da",
+        "contents_checksum": "3ab712ee2b704672377642fa124e01f63d8a804caca4a75cdc5da77498df0a73",
+        "size": 3667085,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4845,16 +4845,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240628141907,
-        "version_string": "0.5.9"
+        "build_number": 20250117151628,
+        "version_string": "0.5.10"
       }
     },
     {
       "data": {
-        "checksum": "a0d8a115db6823642b3f6f94e015209bb77cb7f3de2161adb67d0ad54a0e8921",
-        "contents_checksum": "de5357e3abe645a86193162ebb64c28435a1a86ab8a72918056a0fe42b3f0369",
-        "size": 3966177,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20240628141907.tar.gz",
+        "checksum": "33aa0c121591920642fcd72da7a0cabbfafcdd839d8cae671a145a168ce0cd0b",
+        "contents_checksum": "6e7a5ef4ddf65f32a8075552acd1627b483d8164bf13dce39471566415a5a966",
+        "size": 3449011,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4879,16 +4879,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240628141907,
-        "version_string": "0.5.9"
+        "build_number": 20250117151628,
+        "version_string": "0.5.10"
       }
     },
     {
       "data": {
-        "checksum": "ed447809034732f3753eb9ef3d5a045bafe45702e9d5fb98557ae2b5ca08b775",
-        "contents_checksum": "831925f8cf946320a14695fd19e09a016609a000e7f863cf34f85c969e7ee50a",
-        "size": 4280513,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20240628141907.tar.gz",
+        "checksum": "b400dc97e9ed25f1dde25847c89eb08975cb4d9405fcfd078cd85054d931c5b3",
+        "contents_checksum": "72370d25e610ab2dbd29616290c6c334287298af6f6ce266df157120bcf66776",
+        "size": 3741906,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20250117151628.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4913,8 +4913,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240628141907,
-        "version_string": "0.5.9"
+        "build_number": 20250117151628,
+        "version_string": "0.5.10"
       }
     },
     {
@@ -5446,10 +5446,10 @@
     },
     {
       "data": {
-        "checksum": "c6017f071840845f73807fb1e6c261a93ab506a692b3ddd7a40a44104e5019f9",
-        "contents_checksum": "3720353972e382fb0b89d8e6caec7b5a476a8c1b6863a11afce73d2049aaf2a8",
-        "size": 106317691,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20241213184646.tar.gz",
+        "checksum": "b163d12dbec2f1b42a7f7af6acc61faaf44d96c8f96a7238006917abc819169b",
+        "contents_checksum": "c840bdf2ab5e0385e532db3551e84522d4185b729db3066d3d81ab50b8ebb776",
+        "size": 106319840,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5475,16 +5475,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241213184646,
-        "version_string": "1.30.8"
+        "build_number": 20250124173157,
+        "version_string": "1.30.9"
       }
     },
     {
       "data": {
-        "checksum": "d81bb765cccafbcddd08436c59bbf1f02a5462487fa744d5830f2489b294f668",
-        "contents_checksum": "3418fda341bd78438fd330cf2909a88191e0957d070a8a7940ac51350846549c",
-        "size": 113907345,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20241213184646.tar.gz",
+        "checksum": "c0aaa94d82ac9d93f79fbb404583eaa04b6fdfbaadb6c36253cd0dd8aff5f402",
+        "contents_checksum": "85d71599f47c8bb01b85f85ae27033e63ca4cdd0d36fc448a7efbe714b4abced",
+        "size": 113907709,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5510,16 +5510,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241213184646,
-        "version_string": "1.30.8"
+        "build_number": 20250124173157,
+        "version_string": "1.30.9"
       }
     },
     {
       "data": {
-        "checksum": "fc167cb08e726d8ad58ffd8933880aa5e0c7b77e28f798e5423c054831e33b8c",
-        "contents_checksum": "a23110b3653401fb299aa4395a43ce53bf5985dfe96fa50c3f41e63b6f87f1d8",
-        "size": 105383125,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20241213184646.tar.gz",
+        "checksum": "9c563d348f4fcecf27c550d1c266ffa7dd5b029a3bf8e4a5ce778d749e2ea306",
+        "contents_checksum": "51d15ce8a8ee578b24cbe83ae62da6e6234a5b1901a4f44a49c60875cd24214e",
+        "size": 105383575,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5545,16 +5545,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241213184646,
-        "version_string": "1.30.8"
+        "build_number": 20250124173157,
+        "version_string": "1.30.9"
       }
     },
     {
       "data": {
-        "checksum": "a3ddd00f43547ddda49e3fc0a743451b4e4cafd773e1c32be1efbc7d70e2d4d0",
-        "contents_checksum": "55cebaf2745697f14b04e209bd735b99b262cff5e474e88cd5412a04e8c86f56",
-        "size": 103067994,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20241213184646.tar.gz",
+        "checksum": "43d65388b9e26aa2544605ff31024a77f7f74406ed5a249d56b16851c5427c97",
+        "contents_checksum": "4eb9c89a97e84c21e9fe2360053c49c6e0b081188dac9af0be63d1e1c7361430",
+        "size": 103068110,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5580,16 +5580,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241213184646,
-        "version_string": "1.30.8"
+        "build_number": 20250124173157,
+        "version_string": "1.30.9"
       }
     },
     {
       "data": {
-        "checksum": "fa314430af9fe625599400a61d2b67bd09db21e0ce0aad20aa786b80ca3d1061",
-        "contents_checksum": "88b9a14ff7dce3daa2c2200eef642d50083a3e3c54033f31046ba7179c823753",
-        "size": 111640446,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20241213184646.tar.gz",
+        "checksum": "216b29c88769c193fb8b8ade3a9c4818cd8a564e110752f33a787b7f162f29f4",
+        "contents_checksum": "585e564a97ff7bc7141b538ced4991aad81690d117c03d219190d31c84b10a88",
+        "size": 111640604,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5615,8 +5615,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241213184646,
-        "version_string": "1.30.8"
+        "build_number": 20250124173157,
+        "version_string": "1.30.9"
       }
     },
     {
@@ -5825,10 +5825,10 @@
     },
     {
       "data": {
-        "checksum": "0ba43f130a92cca021b893291d2530de0bd0f144d914b0aa32e822b0cd2c22b2",
-        "contents_checksum": "0176b12ef9f7d4b16cde5a5e3067b354895ce0f0dec2308b8bc69cb979af7a31",
-        "size": 108281572,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20241213184646.tar.gz",
+        "checksum": "55cead2020baf44847192751e5b66b2a50a4d0abeeb1f43fe11eeecc61185fa6",
+        "contents_checksum": "ebf4b89ac6e0396e572e8e3a19d2e44d52fa7ad2db6171a410882270cd97dd35",
+        "size": 108286480,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5856,16 +5856,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241213184646,
-        "version_string": "1.30.8"
+        "build_number": 20250124173157,
+        "version_string": "1.30.9"
       }
     },
     {
       "data": {
-        "checksum": "c153e290cb24b5b2a3a10579c20082a0d8f0c336127b49143e6f33f9764b6e50",
-        "contents_checksum": "9a7e7b4c1c9f60139e89dcce9cf327dbad09f5d77e04e4cdae6622e211fadb19",
-        "size": 114615937,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20241213184646.tar.gz",
+        "checksum": "e6d8afc0585a8d2f38065314e3723926d603332a231571101f9e3ee3ba4b94f0",
+        "contents_checksum": "d7c0717c7c5970908aba94914baa57992ae1734535d1b6956893ce933ef30da3",
+        "size": 114615893,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5893,8 +5893,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241213184646,
-        "version_string": "1.30.8"
+        "build_number": 20250124173157,
+        "version_string": "1.30.9"
       }
     },
     {
@@ -6094,15 +6094,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.6.0"
+        "version_string": "1.6.1"
       }
     },
     {
       "data": {
-        "checksum": "88ab2d9caff72f0434ef7dbc0d1a7c1e259c2a36a7749efde4bfa1531d6dc355",
-        "contents_checksum": "2f2231a6f1e624f2cf0f7949a9f95b43561e5c37cdb466a11e300e49494c93f6",
-        "size": 21951313,
-        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20241011151610.tar.gz",
+        "checksum": "7b1fe4dc5b4aeb0802fde8760943ebb688cc796a8235bde0aeb773d82940b79e",
+        "contents_checksum": "34385da8287b8f65a4173ec6134a8751b729af3ce419b457b264e55309138824",
+        "size": 23219577,
+        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6127,16 +6127,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241011151610,
-        "version_string": "1.6.0"
+        "build_number": 20250124173157,
+        "version_string": "1.6.1"
       }
     },
     {
       "data": {
-        "checksum": "f4ad272177c4161786d2fe0110a03578c94c6bd013ed1b9110fc2c25c2a381d8",
-        "contents_checksum": "8a702fdef3b1235c78371e221678d1f7c708a448fe54f96f470cba4b570acdf0",
-        "size": 23441563,
-        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20241011151610.tar.gz",
+        "checksum": "b03c3199e1ad593365030551f2042e9e908aee12ee1b2f6b41cfcedb54e99b60",
+        "contents_checksum": "c424f05cf81f458d8271b2652374b3986a6f130799c4827a3e27cfa2caaa1e05",
+        "size": 24732668,
+        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6161,16 +6161,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241011151610,
-        "version_string": "1.6.0"
+        "build_number": 20250124173157,
+        "version_string": "1.6.1"
       }
     },
     {
       "data": {
-        "checksum": "ace4d7b161267d19b205c5695786ea6eb0e0e99e8ace01f73683527ee58728df",
-        "contents_checksum": "86cb75874497710b6beece4d8becf1914fbfb2927da9709e0d4c9b7283792b32",
-        "size": 28288084,
-        "source": "components/google-cloud-sdk-local-extract-linux-arm-20241011151610.tar.gz",
+        "checksum": "e4fee23e8cff98f9ee21b1303b876c5ccbd8f246eae3eb69f8574c4efee231ea",
+        "contents_checksum": "405f157857140a0fcbd1667b41d967c085582871e74f52b9eb6a87d12bee4561",
+        "size": 30281329,
+        "source": "components/google-cloud-sdk-local-extract-linux-arm-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6195,16 +6195,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241011151610,
-        "version_string": "1.6.0"
+        "build_number": 20250124173157,
+        "version_string": "1.6.1"
       }
     },
     {
       "data": {
-        "checksum": "4efe38b954fefb1b1de13ce80fc6bc55095a51f921488f63c8c94d7dc0adf1cc",
-        "contents_checksum": "e9140b6b77ac0ad4c1acbe9ddf28030603444b905cd78de51ad9a550226c8d59",
-        "size": 30703676,
-        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20241011151610.tar.gz",
+        "checksum": "7f61b381d9a8f39dbaf0f9e95113e97cfbbdcb1e60d2690bb744e26af37bc917",
+        "contents_checksum": "aada9449c9f89f7e48156c2105564962412d42cfe015d3460c307fd8156ca54f",
+        "size": 32844368,
+        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20250124173157.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6229,8 +6229,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241011151610,
-        "version_string": "1.6.0"
+        "build_number": 20250124173157,
+        "version_string": "1.6.1"
       }
     },
     {
@@ -6264,15 +6264,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.3.0"
+        "version_string": "0.3.1"
       }
     },
     {
       "data": {
-        "checksum": "83886c4dac6f005ad60cfb8a75a5be968bf83b1727fcc739d0e93849124237c9",
-        "contents_checksum": "26a0f478b1466cdc82d4a1fb1ba5586abedecccd5a0c3a01ca1dccb653730c74",
-        "size": 12455711,
-        "source": "components/google-cloud-sdk-log-streaming-darwin-arm-20221028134157.tar.gz",
+        "checksum": "34ff02c5e08bb5e05ccbee5eb2530b70b4384e79becfcc6e60f885fcbb97b0a6",
+        "contents_checksum": "b3fe4edd8b4ee5e1628589c520a3b091d2a7eec2dca879b21d2fb73771157f06",
+        "size": 16756318,
+        "source": "components/google-cloud-sdk-log-streaming-darwin-arm-20250131143518.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6297,16 +6297,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
-        "version_string": "0.3.0"
+        "build_number": 20250131143518,
+        "version_string": "0.3.1"
       }
     },
     {
       "data": {
-        "checksum": "c3a19b67efb37245b734fb99a025695d04f64b77db49afbc9f4283620f8569a9",
-        "contents_checksum": "f15e6035ddaa8d1369cacd4bc7e3d6f8d2b5174946e8805b6d9212c902480d2b",
-        "size": 12864820,
-        "source": "components/google-cloud-sdk-log-streaming-darwin-x86_64-20221028134157.tar.gz",
+        "checksum": "8822455914785d6f573dfa3c9cf3c49dcdaa6b76410da7dff7c3160c70d878b3",
+        "contents_checksum": "790cd048847596c3d7e1242f398f230008fef834e333d966684238da48e43611",
+        "size": 17204121,
+        "source": "components/google-cloud-sdk-log-streaming-darwin-x86_64-20250131143518.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6331,16 +6331,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
-        "version_string": "0.3.0"
+        "build_number": 20250131143518,
+        "version_string": "0.3.1"
       }
     },
     {
       "data": {
-        "checksum": "1abdcfc2213ac9a6231eb3e4336276e2a3579b3d2f7a8ac9e8824ef8b9ea0a34",
-        "contents_checksum": "a0e4553891f3c08c4d8f738586e3baf35102f16e8741d5a2e82431a784776d0f",
-        "size": 12319093,
-        "source": "components/google-cloud-sdk-log-streaming-linux-arm-20221028134157.tar.gz",
+        "checksum": "eb6cb3cbd9dbc2671260c61ff80ddc2dc14f0f73b22800385f7da4a0d23d8f35",
+        "contents_checksum": "2c0dec61558f0b309144b2972c51e766f29e9a4386e2ae11aec0e0635d7b9578",
+        "size": 16507670,
+        "source": "components/google-cloud-sdk-log-streaming-linux-arm-20250131143518.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6365,16 +6365,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
-        "version_string": "0.3.0"
+        "build_number": 20250131143518,
+        "version_string": "0.3.1"
       }
     },
     {
       "data": {
-        "checksum": "0ed5c65b0d61fd020d1bd19b4d58cb8480aa39f4633ad8762c2549ebe626c714",
-        "contents_checksum": "38e07df3c7b452ab6174bd674eee5cd7292605de4e52e74bad3de1a220e6c530",
-        "size": 14569514,
-        "source": "components/google-cloud-sdk-log-streaming-linux-x86_64-20221028134157.tar.gz",
+        "checksum": "35c7e93df8d1c80a04ce5337c5a1b77ffeac37abfa8880accd05c5ad6ac89280",
+        "contents_checksum": "364a404d6145795afddbbb00307070bd01a4623249b74d44d5d9f18ec11a2c6e",
+        "size": 19099362,
+        "source": "components/google-cloud-sdk-log-streaming-linux-x86_64-20250131143518.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6399,16 +6399,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
-        "version_string": "0.3.0"
+        "build_number": 20250131143518,
+        "version_string": "0.3.1"
       }
     },
     {
       "data": {
-        "checksum": "28c6614fd674d742cffcee855b2d1d9a214815cbdd3c548d56cb9f3d9e9f618f",
-        "contents_checksum": "a5d0f6e633a5812b3e845877b69d5733d036c14307d74f411e39694e8d2751df",
-        "size": 13016782,
-        "source": "components/google-cloud-sdk-log-streaming-windows-x86_64-20221028134157.tar.gz",
+        "checksum": "0c307951b965390108fca08b4a40426842d620293f3830734e023e2253bbcdc1",
+        "contents_checksum": "d90a1fa59db328e1137834eacce471c0673bd469a6525f2b1ed4f63d5afacb8d",
+        "size": 17516544,
+        "source": "components/google-cloud-sdk-log-streaming-windows-x86_64-20250131143518.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6433,8 +6433,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
-        "version_string": "0.3.0"
+        "build_number": 20250131143518,
+        "version_string": "0.3.1"
       }
     },
     {
@@ -6495,15 +6495,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.34.0"
+        "version_string": "1.35.0"
       }
     },
     {
       "data": {
-        "checksum": "1ae896609a58ea639456c0651a07e6d3fa83693cb90c95a307c16dd835aad9a9",
-        "contents_checksum": "7e7912c807104378eb3266d1a0bc577150d146cad56656cb9ac2e41e4b242fc4",
-        "size": 38981244,
-        "source": "components/google-cloud-sdk-minikube-darwin-arm-20240927140238.tar.gz",
+        "checksum": "ace21ad491e836d930474aab51d001bd0bac865eb05c7ce515b776d316b53e9b",
+        "contents_checksum": "f51ab7823860beb11c1249d0d1170ecdfc8a1067a47892bb8fb310cc5f20f54e",
+        "size": 45658381,
+        "source": "components/google-cloud-sdk-minikube-darwin-arm-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6528,16 +6528,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "1.34.0"
+        "build_number": 20250210213649,
+        "version_string": "1.35.0"
       }
     },
     {
       "data": {
-        "checksum": "ca1b8f19a0f8e9103984a8d01120a4d4263b86f5130addb61e9c5396c542fddf",
-        "contents_checksum": "d0d8f082fd03d4583a47624b8cefb6166f6435e3b44421bd5d607f389d26c772",
-        "size": 40410604,
-        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20240927140238.tar.gz",
+        "checksum": "0377416a7fbd6915c825a577ec81ef3f1a4e7851fb93ccc240f139c674cad2d0",
+        "contents_checksum": "90cbb04413f08113564f60c84af6356de9e4b8486bec5b191e7dad3123bd307f",
+        "size": 47348951,
+        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6562,16 +6562,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "1.34.0"
+        "build_number": 20250210213649,
+        "version_string": "1.35.0"
       }
     },
     {
       "data": {
-        "checksum": "e4d239a1e39358c01b82816ebfde52fce6e13d9244bbd5ebf2c3d5b3952d1933",
-        "contents_checksum": "8753f410a4aeff5aeeae7fcd909bc6a1fd3a5c05df3cbad5fdbf803331036d7d",
-        "size": 38130263,
-        "source": "components/google-cloud-sdk-minikube-linux-arm-20240927140238.tar.gz",
+        "checksum": "c526ba2b4a9d9f293f2cc0bd45ecd6fff3026bc0626af2450d4b03797103e379",
+        "contents_checksum": "ad4bb429c9b358952aaf09f0f32a1ff0865d28eefda928734cefec62394991c5",
+        "size": 44536564,
+        "source": "components/google-cloud-sdk-minikube-linux-arm-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6596,16 +6596,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "1.34.0"
+        "build_number": 20250210213649,
+        "version_string": "1.35.0"
       }
     },
     {
       "data": {
-        "checksum": "a5416cd753365fcf9848e8ced732664cf84b4558ef9739268077017b21eb6213",
-        "contents_checksum": "1f6bdd7949af7643b46857392e634f9f2f133fba23c1bbad6799a74fe90e81bf",
-        "size": 38013596,
-        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20240927140238.tar.gz",
+        "checksum": "1d4d53370aa83ecac792b49fae992cee361573584e0e33350779265a929dcb5f",
+        "contents_checksum": "cc8b2a50b8ae9577fbaaf0b90ef7f1c54be07412ae15bef9b33c6cbf436ac8aa",
+        "size": 47423478,
+        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6630,16 +6630,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "1.34.0"
+        "build_number": 20250210213649,
+        "version_string": "1.35.0"
       }
     },
     {
       "data": {
-        "checksum": "7e0dd7e15b5e0fac9126dc9ce35b96239bdd227d46b2f7af7079fde9a80b00ba",
-        "contents_checksum": "b01c1c1c4f61afae89b957857aacc1f4919c72fe23963bb73ba1074c01f2bca0",
-        "size": 40666062,
-        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20240927140238.tar.gz",
+        "checksum": "3c5cfdb3c5d1be9c2f2e08db92270bd94bf74bc1836743b4ee771c65e227d8bd",
+        "contents_checksum": "deeac8c954bcaa2045a2c7b527fc24958b138ae9706f375c9a27ca60d8bad2d9",
+        "size": 47536459,
+        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6664,8 +6664,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240927140238,
-        "version_string": "1.34.0"
+        "build_number": 20250210213649,
+        "version_string": "1.35.0"
       }
     },
     {
@@ -6694,15 +6694,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.0-rc.3"
+        "version_string": "1.20.1-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "374e7fc0831398628db21ad86338f58be2ea62127e282500d36f71b8d4a14f4f",
-        "contents_checksum": "ec9657e47c9b39a720226f4fbe5f6e1d4297d5393db978bcfa54d7ed9285bf94",
-        "size": 32861785,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20241206142025.tar.gz",
+        "checksum": "d77af0f6e39f3348925069138c333fe90b7634132e69a72758f72c3d10275a5d",
+        "contents_checksum": "bf4c0045773aed2d38f7f48d5c3dfa3e57ab53a5b0932af89e66cdf65c56c263",
+        "size": 32853635,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6727,16 +6727,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241206142025,
-        "version_string": "1.20.0-rc.3"
+        "build_number": 20250210213649,
+        "version_string": "1.20.1-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "1be9382610b5856adc9e72bb796c798aaaa575ae05fc21b4f7e2579bdca2f160",
-        "contents_checksum": "a0343ccfb8a008716b29239095460861d958a1caea4167cbfe60bdfd076343cb",
-        "size": 32742313,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20241206142025.tar.gz",
+        "checksum": "a1fb3d9287a3bad45398ab52ae29d4e003d57ad4adeb959ba4bd0242c26aa8db",
+        "contents_checksum": "e6895842c7774b8e61b5f25673ea52018b68c65a6a975aa64467dc8d6ec54620",
+        "size": 32755250,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20250210213649.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6761,8 +6761,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241206142025,
-        "version_string": "1.20.0-rc.3"
+        "build_number": 20250210213649,
+        "version_string": "1.20.1-rc.1"
       }
     },
     {
@@ -7078,10 +7078,10 @@
     },
     {
       "data": {
-        "checksum": "299d93a4fe2bd9cdeb82029258ce604e7c7f035f056056b39f8bb5ca6e2fb06a",
-        "contents_checksum": "4a09d1108277089f401bf5b4ddbf571ef7b9fdcc580a91699384aafe8f45fff0",
-        "size": 65223749,
-        "source": "components/google-cloud-sdk-pubsub-emulator-20241206142025.tar.gz",
+        "checksum": "5c5cc30bab4416c12e0718980185ac53b0244afad885efef16210f9cb8ec7b76",
+        "contents_checksum": "c1a199b588c0c2266431ec50fc5e8fbdadd17bd50fa220dcefcf8c9b567c8d5d",
+        "size": 65387663,
+        "source": "components/google-cloud-sdk-pubsub-emulator-20250131143518.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7099,8 +7099,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241206142025,
-        "version_string": "0.8.17"
+        "build_number": 20250131143518,
+        "version_string": "0.8.18"
       }
     },
     {
@@ -7337,15 +7337,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.4.0"
+        "version_string": "3.5.1"
       }
     },
     {
       "data": {
-        "checksum": "c8a78c4159e296efc6e314c0850d114a16d3b2c96eb469ffabb88433399abbdc",
-        "contents_checksum": "a8df1dea184fd979baf978cc05b811f95a46e852e27163f472f26328a331ceb0",
-        "size": 25645658,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20240806142304.tar.gz",
+        "checksum": "48c73888b0a255e881a142cdc1672a769ca474ded6653e582ba8fbdc73a3b6ac",
+        "contents_checksum": "ca5bfc2171e43e4353733582b8d1b9cbf3fbf9161972200053b6552355cd95ec",
+        "size": 25142593,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250218185346.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7370,8 +7370,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240806142304,
-        "version_string": "3.4.0"
+        "build_number": 20250218185346,
+        "version_string": "3.5.1"
       }
     },
     {
@@ -7635,10 +7635,10 @@
     },
     {
       "data": {
-        "checksum": "b98ec483f92863f4f60f0fd5c11fe70b48579f2574066d207f9c2dcfa1f20301",
-        "contents_checksum": "242017da96a3653167dcf7f85f358ccfe686dc691f2548fe964666fcb76f3784",
-        "size": 58792881,
-        "source": "components/google-cloud-sdk-tests-20250110133808.tar.gz",
+        "checksum": "fc4b7e526bcd76865c9193d04e2d81eceb84e0b5e709ed7c109d620535cebb89",
+        "contents_checksum": "54824cfa3f3b9d2d65507336bc6ef3c1619e4d030ddba7f9e8cef2ffe22b4e5e",
+        "size": 58946585,
+        "source": "components/google-cloud-sdk-tests-20250218185346.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7656,8 +7656,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
-        "version_string": "2025.01.10"
+        "build_number": 20250218185346,
+        "version_string": "2025.02.18"
       }
     }
   ],
@@ -7676,11 +7676,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20250110133808,
+  "revision": 20250218185346,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "506.0.0"
+  "version": "511.0.0"
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index 6f9630baec84..e01856659ecb 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -1,27 +1,27 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "506.0.0";
+  version = "511.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-x86_64.tar.gz";
-      sha256 = "0mc8mbqgg3mrid7xvyhhlcmwpi35d887fad3avbbffd4xf9l6spz";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-511.0.0-linux-x86_64.tar.gz";
+      sha256 = "10ylljpr3xqf6n58gknfbhabgvhg97agbvnxbaqmi0jv4aqkqbzx";
     };
     x86_64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-darwin-x86_64.tar.gz";
-      sha256 = "1mvhynl775jv1x59b60ka1bz8jnb3cr96mck678xc03wr8vqb1ds";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-511.0.0-darwin-x86_64.tar.gz";
+      sha256 = "0a3g1ic19843cg79lfalngzxqygvw8m6w5lkp3qzr9gx4pcb8jsn";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-arm.tar.gz";
-      sha256 = "16yg58ijb89hfn5sg7bdayh3dj9xcvv318r9bil3qy2g1h3m8373";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-511.0.0-linux-arm.tar.gz";
+      sha256 = "05k0yqyyfb8ln9l9zq3b3ar83k0dxj5mm47iazrj3lqvjsbk27r7";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-darwin-arm.tar.gz";
-      sha256 = "0hpv0z4hg1rbgac8vpayxfgl2xxlp63yyk78b6qjfnwcnpv0v98m";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-511.0.0-darwin-arm.tar.gz";
+      sha256 = "0kwjfx61v1m5l8b5nxyzbr9igswr8bjbs6sh8az5mhlv9djsisfl";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-x86.tar.gz";
-      sha256 = "1bbjvcg2smnh19985g9zc8cjgm6dnkpg5wvnspz7hvjdr1c5qqc8";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-511.0.0-linux-x86.tar.gz";
+      sha256 = "1rwc7f4mx6chs38jgmcqy726k1bmzxzwki19zbnj2la1mxr6ic34";
     };
   };
 }
