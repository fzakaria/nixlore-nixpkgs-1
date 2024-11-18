From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 494.0.0 -> 501.0.0
Date: Mon, 18 Nov 2024 11:31:26 +0000
Message-ID: <356927.patch.5d56253de0ce@nixpkgs.nixlore.dev>
In-Reply-To: <356927@nixpkgs.nixlore.dev>
References: <356927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356927/commits/5d56253de0ce091003e5f1d26ba3c82ce49ef20a
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/google-cloud-sdk/components.json    | 488 +++++++++---------
 pkgs/tools/admin/google-cloud-sdk/data.nix    |  22 +-
 2 files changed, 255 insertions(+), 255 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
index 185679e3ae36..f70fb57b3f40 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.json
+++ b/pkgs/tools/admin/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20240920144119.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "2024.09.20"
+        "build_number": 20241108162203,
+        "version_string": "2024.11.08"
       }
     },
     {
@@ -266,15 +266,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.2.53"
+        "version_string": "0.2.54"
       }
     },
     {
       "data": {
-        "checksum": "02ba5e29a9e189fca93b60abd88a313aafb7fc7cbaa569edf39f45060df104d5",
-        "contents_checksum": "08db596fe3b62c4b42bc84c1fe5f5ef6b7a0cf6dabc8d81630a127ecad620bfd",
-        "size": 70611092,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20240920144119.tar.gz",
+        "checksum": "c1fe2a5e5d00c64a7d0276ca3132423f868fa1d286f413487b05ad9ec366c75a",
+        "contents_checksum": "3d705987ce7f6a1c85104d1f3de536a12cf25303338cc2deb6717a7749b6335b",
+        "size": 70801955,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -299,16 +299,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "0.2.53"
+        "build_number": 20240927140238,
+        "version_string": "0.2.54"
       }
     },
     {
       "data": {
-        "checksum": "7d08629fc687492f832a0266c5e11b28ee51e2f6a69a58b7a94880fea48d7a54",
-        "contents_checksum": "be3d18f74bbc516c3f74add8fb3d319fe04568c07252b44717e5d78599a2e9ff",
-        "size": 74259971,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20240920144119.tar.gz",
+        "checksum": "5873e7432383eabc15423e58a4a795f0c536bc26ecc2f10f715429365188d20b",
+        "contents_checksum": "76ccbd7acc98a8eb272797a4a73dbb8be9d0162a25d4acc2ac580a4a485c1ad4",
+        "size": 74486182,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -333,16 +333,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "0.2.53"
+        "build_number": 20240927140238,
+        "version_string": "0.2.54"
       }
     },
     {
       "data": {
-        "checksum": "bc4cb34c070cc2e9cea01a859aca3b2468ff78c697f6a6cd425c1b3ab4fe793e",
-        "contents_checksum": "be3d18f74bbc516c3f74add8fb3d319fe04568c07252b44717e5d78599a2e9ff",
-        "size": 74259974,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20240920144119.tar.gz",
+        "checksum": "559dabafdce37a0e19c3d70b62df842f5640f91edeecc4056b6bea35fe359230",
+        "contents_checksum": "76ccbd7acc98a8eb272797a4a73dbb8be9d0162a25d4acc2ac580a4a485c1ad4",
+        "size": 74486185,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -367,16 +367,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "0.2.53"
+        "build_number": 20240927140238,
+        "version_string": "0.2.54"
       }
     },
     {
       "data": {
-        "checksum": "ca197aefd6e3b8f943ffce8a36b8bcf4e9f1d77569f2f5893f09242ddbefa2cc",
-        "contents_checksum": "7bb06f592f4b2adc5de37c4c7fa665a8056d22e141a1e9337ec0e6a14afd1a26",
-        "size": 67805442,
-        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20240920144119.tar.gz",
+        "checksum": "4f1ec4ae22a78d706c667da0ff681033f425ae0366640060d9d40cedb3c36b17",
+        "contents_checksum": "dc18bbdb8c1daee77a20f89a1bfdf250ec17d16dc12d037490ff441045340de7",
+        "size": 68016592,
+        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -401,16 +401,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "0.2.53"
+        "build_number": 20240927140238,
+        "version_string": "0.2.54"
       }
     },
     {
       "data": {
-        "checksum": "219bbf4fc039fc02db00cdc71d3ff84bcd8558d7ec131911a166938b6db8b90c",
-        "contents_checksum": "de4c26da762b91f1e970e6afb26bd97f77c616f69ac92992279df1b2c3e5ae93",
-        "size": 65477613,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20240920144119.tar.gz",
+        "checksum": "3e8936b5b0c809a56e528f03828c308bb5dfd68eea58e20f096b2825605bab0c",
+        "contents_checksum": "d79b5d14fa937077291a508f7c50035e4c04ff4f877da8f691c9695e19b1efce",
+        "size": 65681315,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -435,16 +435,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "0.2.53"
+        "build_number": 20240927140238,
+        "version_string": "0.2.54"
       }
     },
     {
       "data": {
-        "checksum": "000bc1ace0a08fc738db3af6b8fc6b21b18ce7a08a70c6965885f8836f90b970",
-        "contents_checksum": "440b7e164aad403e6685b3e9dd2a1ea5419b012bc207a7f5383c7653d218656a",
-        "size": 72514534,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20240920144119.tar.gz",
+        "checksum": "ab06de9f3ccb83def2fc09467c48b35ce61131178c9676d65511ef19354443d9",
+        "contents_checksum": "28a586e0e5da03aeb042b033543cb1bb3263679724cb45bc88e2c83267090b60",
+        "size": 72735758,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -469,16 +469,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "0.2.53"
+        "build_number": 20240927140238,
+        "version_string": "0.2.54"
       }
     },
     {
       "data": {
-        "checksum": "1b474596746104c3ce64677c4009bd6d67f50ee02c5622653fe399360bfd7016",
-        "contents_checksum": "c01fd4068732ef6856262c08039b2e95c2ff0280e5b9110f0ea1b6a868071298",
-        "size": 67406191,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20240920144119.tar.gz",
+        "checksum": "918a6d8da37d9262314bf3ef8acea8a03d0dcec14e5a0d6e7698a86345e74df3",
+        "contents_checksum": "9a3ee5e34d9dc5f563b029976c0cad7a9275b6a0e5a5a5cdf857fdf05f45350f",
+        "size": 67607259,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -503,16 +503,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "0.2.53"
+        "build_number": 20240927140238,
+        "version_string": "0.2.54"
       }
     },
     {
       "data": {
-        "checksum": "77c7fbc4f81d1ddc09222243de8b017c69a05d2c6a1079d294d6b00709072329",
-        "contents_checksum": "86c3cea0534e1a2e7747ee09cc7ef9641b1897add71ae9537ce447e05e166f05",
-        "size": 73144414,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20240920144119.tar.gz",
+        "checksum": "2376c090d2441af63974ee2e78026640a0a23c3dfc961f628315eaddb0761b3f",
+        "contents_checksum": "e87f0c388302dfc7efe327e227633390d6ebe8fdf8df8b443b682cf7a91a8ad9",
+        "size": 73377467,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -537,8 +537,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "0.2.53"
+        "build_number": 20240927140238,
+        "version_string": "0.2.54"
       }
     },
     {
@@ -1050,10 +1050,10 @@
     },
     {
       "data": {
-        "checksum": "956e282b412d0f80a2f11484196f6279f6e1450f423c510c2ea0f814b625cec4",
-        "contents_checksum": "99df1fb3e1e7dffd61f23d19906c176df4fc64204cefa186168a82707ba3f774",
-        "size": 134269609,
-        "source": "components/google-cloud-sdk-app-engine-java-20240920144119.tar.gz",
+        "checksum": "f613a643215f7dd86b31db3bdb8abb48f7d5172c73028b5af347619c29135d0f",
+        "contents_checksum": "0d5b6002c58de694b3d5c9c8464ebb19ee8a55b66980d13633ffac7fe9e2e051",
+        "size": 134364551,
+        "source": "components/google-cloud-sdk-app-engine-java-20241025173437.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1072,16 +1072,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "2.0.30"
+        "build_number": 20241025173437,
+        "version_string": "2.0.31"
       }
     },
     {
       "data": {
-        "checksum": "64171e6c3e1fae05666a7288020b321a0ffad92f8ae6ed7ba93d764c3b0e4369",
-        "contents_checksum": "f7fbbf70cc88e037e8e2d762d8bcd6dc1546a327a259b98f779f734a66be86a5",
-        "size": 5246358,
-        "source": "components/google-cloud-sdk-app-engine-python-20240412130805.tar.gz",
+        "checksum": "899db947933af58fa74a2fcd374abcb3bd942aabb807c68dd897a7006cb03c9d",
+        "contents_checksum": "4de8fa33b7fb0a4a372c840bd1e112a715311740dc532b1142202d06913c1c8e",
+        "size": 3973536,
+        "source": "components/google-cloud-sdk-app-engine-python-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1101,8 +1101,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "1.9.113"
+        "build_number": 20240927140238,
+        "version_string": "1.9.114"
       }
     },
     {
@@ -1377,7 +1377,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20240920144119.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1395,8 +1395,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "2024.09.20"
+        "build_number": 20241108162203,
+        "version_string": "2024.11.08"
       }
     },
     {
@@ -1720,10 +1720,10 @@
     },
     {
       "data": {
-        "checksum": "c91813747b4cbf22e9c990f63f8b89bd46de6af218d97df44361cee0eebb3b87",
-        "contents_checksum": "e3475baccea8625d97cf47f22fc6a4940db9fb24c72b63e52595ffcf5d26a005",
-        "size": 1818208,
-        "source": "components/google-cloud-sdk-bq-20240816183020.tar.gz",
+        "checksum": "2f4bc940e6e458166063a8028c87d7d11c31edf5a93ecbc371adf9a9f3d969a7",
+        "contents_checksum": "7d671d12e321363f96c65f72bc2b4ce90bcb0c43d6ecc609f30b9ebd7f21af52",
+        "size": 1831026,
+        "source": "components/google-cloud-sdk-bq-20241011151610.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1743,8 +1743,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240816183020,
-        "version_string": "2.1.8"
+        "build_number": 20241011151610,
+        "version_string": "2.1.9"
       }
     },
     {
@@ -1909,10 +1909,10 @@
     },
     {
       "data": {
-        "checksum": "11577b12f66f642f20530a1d14193c32f2942701d20dc52472dae31e555c737e",
-        "contents_checksum": "d42ff2a914095d101dd3009ca855353baf0f9ad9737b07821bc3470c67fd9fb3",
-        "size": 20675117,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20240830134514.tar.gz",
+        "checksum": "9e9006dd8091403d8ffc930cfa697866a45924689e37b7be8a7ff59ab6319482",
+        "contents_checksum": "8fc5eb64a6a799e780e6a4b9c56c70eaf6a706068f879732cc2378282a6e053d",
+        "size": 21534205,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1938,16 +1938,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
+        "build_number": 20241108162203,
         "version_string": "3.11.9"
       }
     },
     {
       "data": {
-        "checksum": "70bf9529f62e655b4560293970920aeeb707496a1fff9b729faefc93b9f7c444",
-        "contents_checksum": "f1f45ca6b66efb29c16a23f8dbbe8496901faac1705a8f3b33bac5a881efe6ec",
-        "size": 23018167,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20240830134514.tar.gz",
+        "checksum": "54923c3ffbce9256f4c76c9c7cc0c6d2d1de72f332d6e169f224ebac6bbed37d",
+        "contents_checksum": "695d3e9e4ba912953ac3077d8507b9e7a92de8809758253aa564591fdb6f70d7",
+        "size": 23897762,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1973,7 +1973,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
+        "build_number": 20241108162203,
         "version_string": "3.11.9"
       }
     },
@@ -2703,15 +2703,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.5.23"
+        "version_string": "1.5.25"
       }
     },
     {
       "data": {
-        "checksum": "ac8b8cce33466c5ddd1b73904a9982eb3fba3a138224b4e95d416f7c03af8b39",
-        "contents_checksum": "8b30e0ca4efc137855976e4feaf16e7a720253039c6d95b35e9a8f106cea5cd2",
-        "size": 38917279,
-        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20240830134514.tar.gz",
+        "checksum": "b7090e9566b8e4270a7ce2ec442f248427e01b817829d53f45e5c8fea66eb4b3",
+        "contents_checksum": "7e2711d69eafea9545e4344498ce33bc9b31e53362432dd5066bdca5be83368a",
+        "size": 39430118,
+        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2737,8 +2737,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "1.5.23"
+        "build_number": 20241108162203,
+        "version_string": "1.5.25"
       }
     },
     {
@@ -3497,10 +3497,10 @@
     },
     {
       "data": {
-        "checksum": "07eb73d0e08d63d8c2715df13dcae10561dc8062727f74c65fc698be73ed9442",
-        "contents_checksum": "64887e7f351f00ed95cd5a9d2be9aa72e8ceff4a8f617d626e9bc2e8c0238223",
-        "size": 21004306,
-        "source": "components/google-cloud-sdk-core-20240920144119.tar.gz",
+        "checksum": "04372a3bd7a53028de9a7b03d42f06e5b2b8b5951071f16c3ad54e561473ae47",
+        "contents_checksum": "638d6b0132897c9d0449e1f36ce96a61d243d664b8e31275028aa4b3498a2999",
+        "size": 21371626,
+        "source": "components/google-cloud-sdk-core-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3522,8 +3522,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "2024.09.20"
+        "build_number": 20241108162203,
+        "version_string": "2024.11.08"
       }
     },
     {
@@ -4338,10 +4338,10 @@
     },
     {
       "data": {
-        "checksum": "16131516bb7f7e9c94903abeb19dfb116973b72bb5ae24a1512d232ed7ea58b6",
-        "contents_checksum": "f6b086b59576ff9652483408d3d1bec083f6e3ee98a5e126b48197dda4427380",
-        "size": 17425755,
-        "source": "components/google-cloud-sdk-gcloud-deps-20240920144119.tar.gz",
+        "checksum": "12c365e73778c8f7c4e4d43d7668dbbd4e925341b9865d945532f4ecc1d05e4b",
+        "contents_checksum": "1e2cfbc8ee83179914207953789b6d5a2cbea0c3ea5f9146c6fa2c5fc6d02f87",
+        "size": 17433069,
+        "source": "components/google-cloud-sdk-gcloud-deps-20241101143516.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4365,8 +4365,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "2024.09.20"
+        "build_number": 20241101143516,
+        "version_string": "2024.11.01"
       }
     },
     {
@@ -4609,10 +4609,10 @@
     },
     {
       "data": {
-        "checksum": "55688439aa278229175c18395d14689411c34b088360a2543071ba483cb4cb6c",
-        "contents_checksum": "f18edf3862382326c32e28f898871617775de59c3aa0e73383d5bad4e18cae5f",
-        "size": 7283267,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20240920144119.tar.gz",
+        "checksum": "e93f1ffda5cdfbd064159f816a71c60a0ad2865dbfa86ef7bc483e60ee992d9b",
+        "contents_checksum": "157b9dd5fc9681c74f1e4061998942dc72e32d102948327fecbf06d87bb80ea7",
+        "size": 7427282,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4638,7 +4638,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
+        "build_number": 20241108162203,
         "version_string": ""
       }
     },
@@ -4919,10 +4919,10 @@
     },
     {
       "data": {
-        "checksum": "6a095725ca5b67f81f0a39c0d506feac032aab079523a23cef9f99bdbd21c4a1",
-        "contents_checksum": "b9ac406aaff3e4a874760d14844a126dd75b2d69c4dcfaeaf36f8fa02bdfba82",
-        "size": 11883175,
-        "source": "components/google-cloud-sdk-gsutil-20240614142823.tar.gz",
+        "checksum": "5734a7dbbc88b1cda3a5e8818ae959d97cf1db47161c06a0ab8b9c0d7b363fc6",
+        "contents_checksum": "cf0134d88dd4d02da801cb6c741fb28883c23f58eb48151deef6a34a031a97e8",
+        "size": 11831021,
+        "source": "components/google-cloud-sdk-gsutil-20241011151610.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4942,8 +4942,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240614142823,
-        "version_string": "5.30"
+        "build_number": 20241011151610,
+        "version_string": "5.31"
       }
     },
     {
@@ -5412,10 +5412,10 @@
     },
     {
       "data": {
-        "checksum": "50be8a89de9beb056eb1cfa1dcf3be6f5d4481c9835cecd1a544892431fb18ba",
-        "contents_checksum": "da6c76d1c9106266d9c671daec55382f363073c50df1aa8fc4ab8359313e8df9",
-        "size": 36077,
-        "source": "components/google-cloud-sdk-kubectl-20240906153039.tar.gz",
+        "checksum": "3b4f63a42e2f4b1cc1fffe02c420eb65d028f2fa4540a7eafe1efa87cbbc85a3",
+        "contents_checksum": "96af8355511094f8d60a3fe10de96bd0eeb8428164e5bcb09cf8ecf7f4ac041b",
+        "size": 36206,
+        "source": "components/google-cloud-sdk-kubectl-20241004144944.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5440,16 +5440,16 @@
       "platform": {},
       "platform_required": true,
       "version": {
-        "build_number": 20240906153039,
-        "version_string": "1.29.8"
+        "build_number": 20241004144944,
+        "version_string": "1.30.5"
       }
     },
     {
       "data": {
-        "checksum": "d6cef1c5037200c59575bc4d754697516ab724b2a1ffd2ae69d48b6d2815748c",
-        "contents_checksum": "1c5f8dc2dcd52e87029b548dca4fbefcf0b479928db492989a68de7356d1e373",
-        "size": 89999194,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20240906153039.tar.gz",
+        "checksum": "a497a6fb6dccc1727627673ef149a12ce924ab7676a46588e71b4713143bcc10",
+        "contents_checksum": "b5dd63920724564fa52bb21f477a1f4b0d68182dec35421147e834a7d043a0cd",
+        "size": 90277960,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5475,16 +5475,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240906153039,
-        "version_string": "1.29.8"
+        "build_number": 20241108162203,
+        "version_string": "1.30.6"
       }
     },
     {
       "data": {
-        "checksum": "8ec00d2aaa807e7f0e82d71f854eb580c9a258ab8d4f93ee9a37ee0e46a54a89",
-        "contents_checksum": "99c0104f597b97d7c4dd2980e26012a8dca357d2c0635fa33032130b6ab6eba2",
-        "size": 96458011,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20240906153039.tar.gz",
+        "checksum": "2fce10703dcd7dae88b530632a4cf417138d3a76f0fe1bea69f18ae6eec02cfa",
+        "contents_checksum": "2807c7890ffe319619b9e9012b7077ba571743f646ffcade2a1d121918d390a1",
+        "size": 96766046,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5510,16 +5510,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240906153039,
-        "version_string": "1.29.8"
+        "build_number": 20241108162203,
+        "version_string": "1.30.6"
       }
     },
     {
       "data": {
-        "checksum": "c7ccd999f9460f86d082a8184008dba4d0c214b6e36a54971416ad42aa2fd818",
-        "contents_checksum": "2069a0a95ba5f5dace729eab30cd9e5cec04471b6f11e45054149e4c707cf246",
-        "size": 89797670,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20240906153039.tar.gz",
+        "checksum": "8aae12b2a39a08508f95e01ea6e06d8d22a1113d24edce746ca191cbad3c363c",
+        "contents_checksum": "41dd2d6a94a13a363109a818f2a64d9c1b61b655da19f7adf0f4fbc2038580a0",
+        "size": 90129992,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5545,16 +5545,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240906153039,
-        "version_string": "1.29.8"
+        "build_number": 20241108162203,
+        "version_string": "1.30.6"
       }
     },
     {
       "data": {
-        "checksum": "919e327769b9d64fad073cd1247361e09ef122d68668f25c13374eca8b542591",
-        "contents_checksum": "ff23c2f812e986e587268c16978a5cf895527d410126014c8c71a65504da6aae",
-        "size": 87267435,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20240906153039.tar.gz",
+        "checksum": "cf1068a979c25ba4c9b165e8e85650b4957960239bfb62fb709b89d69955fa85",
+        "contents_checksum": "b4cc0659b6d95c619c4ea43334de8db8b34a8429e1a8e6fc05d76ede86d99d7a",
+        "size": 87525128,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5580,16 +5580,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240906153039,
-        "version_string": "1.29.8"
+        "build_number": 20241108162203,
+        "version_string": "1.30.6"
       }
     },
     {
       "data": {
-        "checksum": "acd8e6c36f56c935677e33376836d2469f59ddc546bfa235f6441818b4986719",
-        "contents_checksum": "02d9faf3daf528f37465d9c598ea74cc63c44b794bf8e73be21bc7976ee2add3",
-        "size": 94553450,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20240906153039.tar.gz",
+        "checksum": "3383c94ed6ad7c00767ed697303366d13329b505d18b2bd43cd8fe7c444a47c9",
+        "contents_checksum": "09ea41e8048288c50739ba6414b50ac43e68e889f124603701885cdb40b9d9c6",
+        "size": 94857057,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5615,8 +5615,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240906153039,
-        "version_string": "1.29.8"
+        "build_number": 20241108162203,
+        "version_string": "1.30.6"
       }
     },
     {
@@ -5825,10 +5825,10 @@
     },
     {
       "data": {
-        "checksum": "c552401d07580f144bb88cf124efef640952bd0d3b999268bef4b51b60ce2a72",
-        "contents_checksum": "97784429e8310675e3646fcc8ee828e5acccdc6e91ab41ad8266367afc8abb2d",
-        "size": 91686040,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20240906153039.tar.gz",
+        "checksum": "ecc830e2feafefd23f1e6ec2bc9811cdff8c3b6f5c5bc45588bd01ac704c8e55",
+        "contents_checksum": "32bd7f787304721c8c3ea7007449bba755d3338fef30679a776cf9fb4a0988c7",
+        "size": 91961406,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5856,16 +5856,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240906153039,
-        "version_string": "1.29.8"
+        "build_number": 20241108162203,
+        "version_string": "1.30.6"
       }
     },
     {
       "data": {
-        "checksum": "9f671bbf981cea2e789521bd9f1b961da83faa15cd1e8de48df71677c57c62cd",
-        "contents_checksum": "d621d95d0ca9c2a129921bfed462fe23673d13582d1215428c6fe3b5220899e2",
-        "size": 97077963,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20240906153039.tar.gz",
+        "checksum": "e5d2c9c4d9cefd9ff146701dae6b0020f96573f9b6b8477a2977a9353e8a892d",
+        "contents_checksum": "1db1baaa55bd38e0c4c80a7a6cdf7c2d289445297550fefbb4c093ac28ff92e7",
+        "size": 97371137,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5893,8 +5893,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240906153039,
-        "version_string": "1.29.8"
+        "build_number": 20241108162203,
+        "version_string": "1.30.6"
       }
     },
     {
@@ -6094,15 +6094,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.5.10"
+        "version_string": "1.6.0"
       }
     },
     {
       "data": {
-        "checksum": "c8799272d05b6ce12c720930ef36d31d39614fd67d7cf3941ddf4a12728e403a",
-        "contents_checksum": "cc395271db8f50967615252a23c4e4048b6b212deef3107a426a929a871a56b0",
-        "size": 20826459,
-        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20240806142304.tar.gz",
+        "checksum": "88ab2d9caff72f0434ef7dbc0d1a7c1e259c2a36a7749efde4bfa1531d6dc355",
+        "contents_checksum": "2f2231a6f1e624f2cf0f7949a9f95b43561e5c37cdb466a11e300e49494c93f6",
+        "size": 21951313,
+        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20241011151610.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6127,16 +6127,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240806142304,
-        "version_string": "1.5.10"
+        "build_number": 20241011151610,
+        "version_string": "1.6.0"
       }
     },
     {
       "data": {
-        "checksum": "a4691be369a9934a6bb931dcac1960e29f0cd90c151e5217dc6418d1265d87ba",
-        "contents_checksum": "0683c4693a7a0247162b974d10a918730d0f29335b43a3f2517e3dde3903d38c",
-        "size": 22218924,
-        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20240806142304.tar.gz",
+        "checksum": "f4ad272177c4161786d2fe0110a03578c94c6bd013ed1b9110fc2c25c2a381d8",
+        "contents_checksum": "8a702fdef3b1235c78371e221678d1f7c708a448fe54f96f470cba4b570acdf0",
+        "size": 23441563,
+        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20241011151610.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6161,16 +6161,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240806142304,
-        "version_string": "1.5.10"
+        "build_number": 20241011151610,
+        "version_string": "1.6.0"
       }
     },
     {
       "data": {
-        "checksum": "6276cfd32895ac4c35f74b4de91a0db22d2e00895ee1845ea5e0aacf261d3c8e",
-        "contents_checksum": "e9e37b4e1c05b9ba02e5b4c753fa0d62d0ae0687476ec673d8bcf4ecacd2ff1e",
-        "size": 24267243,
-        "source": "components/google-cloud-sdk-local-extract-linux-arm-20240806142304.tar.gz",
+        "checksum": "ace4d7b161267d19b205c5695786ea6eb0e0e99e8ace01f73683527ee58728df",
+        "contents_checksum": "86cb75874497710b6beece4d8becf1914fbfb2927da9709e0d4c9b7283792b32",
+        "size": 28288084,
+        "source": "components/google-cloud-sdk-local-extract-linux-arm-20241011151610.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6195,16 +6195,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240806142304,
-        "version_string": "1.5.10"
+        "build_number": 20241011151610,
+        "version_string": "1.6.0"
       }
     },
     {
       "data": {
-        "checksum": "7b24b0e38088808f36a3816002a0c64f2f324e3e52ee0a15f3dba6a5be9e2365",
-        "contents_checksum": "338812d02a01b26ed57d789dd8e03c406f031939fa7f99813e285340ad6bb950",
-        "size": 25822714,
-        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20240806142304.tar.gz",
+        "checksum": "4efe38b954fefb1b1de13ce80fc6bc55095a51f921488f63c8c94d7dc0adf1cc",
+        "contents_checksum": "e9140b6b77ac0ad4c1acbe9ddf28030603444b905cd78de51ad9a550226c8d59",
+        "size": 30703676,
+        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20241011151610.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6229,8 +6229,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240806142304,
-        "version_string": "1.5.10"
+        "build_number": 20241011151610,
+        "version_string": "1.6.0"
       }
     },
     {
@@ -6495,15 +6495,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.33.1"
+        "version_string": "1.34.0"
       }
     },
     {
       "data": {
-        "checksum": "9a786ac2caf5f10da8c81e013b4c2356aaf219518c30f5b71ee2a695b0caf540",
-        "contents_checksum": "35e0ed7d0c227ebeaa12ce1577086f0d2a90488099c31656c80a7fb85a63c1cd",
-        "size": 36470728,
-        "source": "components/google-cloud-sdk-minikube-darwin-arm-20240524155722.tar.gz",
+        "checksum": "1ae896609a58ea639456c0651a07e6d3fa83693cb90c95a307c16dd835aad9a9",
+        "contents_checksum": "7e7912c807104378eb3266d1a0bc577150d146cad56656cb9ac2e41e4b242fc4",
+        "size": 38981244,
+        "source": "components/google-cloud-sdk-minikube-darwin-arm-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6528,16 +6528,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240524155722,
-        "version_string": "1.33.1"
+        "build_number": 20240927140238,
+        "version_string": "1.34.0"
       }
     },
     {
       "data": {
-        "checksum": "05b2b1c945118485c245cf54fab1f34b8511a15523ce98cae552fffc53376ba4",
-        "contents_checksum": "bbee348ae4cfca17b25da2b53a3f56f38717db3a5f0062f2dcc2882042bc32a4",
-        "size": 38183819,
-        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20240524155722.tar.gz",
+        "checksum": "ca1b8f19a0f8e9103984a8d01120a4d4263b86f5130addb61e9c5396c542fddf",
+        "contents_checksum": "d0d8f082fd03d4583a47624b8cefb6166f6435e3b44421bd5d607f389d26c772",
+        "size": 40410604,
+        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6562,16 +6562,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240524155722,
-        "version_string": "1.33.1"
+        "build_number": 20240927140238,
+        "version_string": "1.34.0"
       }
     },
     {
       "data": {
-        "checksum": "1e606715175e67b6668ad0c93d34a0748fa31df905377def5c0f0a67417eec15",
-        "contents_checksum": "3e1cbed6062ff69dde78ef5d0c1b0a1202a2b97a24e3749beb887be196dbb644",
-        "size": 35836316,
-        "source": "components/google-cloud-sdk-minikube-linux-arm-20240524155722.tar.gz",
+        "checksum": "e4d239a1e39358c01b82816ebfde52fce6e13d9244bbd5ebf2c3d5b3952d1933",
+        "contents_checksum": "8753f410a4aeff5aeeae7fcd909bc6a1fd3a5c05df3cbad5fdbf803331036d7d",
+        "size": 38130263,
+        "source": "components/google-cloud-sdk-minikube-linux-arm-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6596,16 +6596,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240524155722,
-        "version_string": "1.33.1"
+        "build_number": 20240927140238,
+        "version_string": "1.34.0"
       }
     },
     {
       "data": {
-        "checksum": "fbe9eed12c7b49767778b7a7e0aba68b1eb627e95835151aa6412d27fd609b58",
-        "contents_checksum": "d2a2cd4237e2b9c45cee53ad07ad30d4e3523fdc814df0947abcccf5a3775784",
-        "size": 36038651,
-        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20240524155722.tar.gz",
+        "checksum": "a5416cd753365fcf9848e8ced732664cf84b4558ef9739268077017b21eb6213",
+        "contents_checksum": "1f6bdd7949af7643b46857392e634f9f2f133fba23c1bbad6799a74fe90e81bf",
+        "size": 38013596,
+        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6630,16 +6630,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240524155722,
-        "version_string": "1.33.1"
+        "build_number": 20240927140238,
+        "version_string": "1.34.0"
       }
     },
     {
       "data": {
-        "checksum": "ce9537f1d9706122778e78536a630727067879480ee998172dbd1b79880f303b",
-        "contents_checksum": "e6fb6538cd3967e201d933e73b37e574b00eab9c3dbe6681ebc779a703865a86",
-        "size": 38517955,
-        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20240524155722.tar.gz",
+        "checksum": "7e0dd7e15b5e0fac9126dc9ce35b96239bdd227d46b2f7af7079fde9a80b00ba",
+        "contents_checksum": "b01c1c1c4f61afae89b957857aacc1f4919c72fe23963bb73ba1074c01f2bca0",
+        "size": 40666062,
+        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20240927140238.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6664,8 +6664,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240524155722,
-        "version_string": "1.33.1"
+        "build_number": 20240927140238,
+        "version_string": "1.34.0"
       }
     },
     {
@@ -6694,15 +6694,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.19.0-rc.2"
+        "version_string": "1.19.1-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "7205bfba3075a21470186c514f6c50cb23f11f103bf183ec2b1f464d368bf4a6",
-        "contents_checksum": "661eae8fea9a42c5349bb1f854152826ac92ee3417cf3bc93be1bd0cf73c5397",
-        "size": 32860717,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20240830134514.tar.gz",
+        "checksum": "53b861f3a4717905e580449fac5610a44d1880244d35d9d64c76c62157b64dd8",
+        "contents_checksum": "ad7d6def6c581a20a7a3de0cc8f15a85f487a415b091017443537ecc4e0a9ba2",
+        "size": 32861659,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20241004144944.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6727,16 +6727,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "1.19.0-rc.2"
+        "build_number": 20241004144944,
+        "version_string": "1.19.1-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "2cf330716594c16056ac1ec05ab35332916246049deac4a3f1ecfbc79372a5c0",
-        "contents_checksum": "caf842840469999dbaa20826097e49cb99f1361c8f626442f0a5c5cc049dc3d4",
-        "size": 32725719,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20240830134514.tar.gz",
+        "checksum": "8b511b85a519193d9856468d31794487b7b06479262b9166502d828a3fb19a8d",
+        "contents_checksum": "9c654b572e5adc4393b794ac195fb5bbb56ca0306f03a81df954bbc2800bb637",
+        "size": 32743340,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20241004144944.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6761,8 +6761,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240830134514,
-        "version_string": "1.19.0-rc.2"
+        "build_number": 20241004144944,
+        "version_string": "1.19.1-rc.1"
       }
     },
     {
@@ -7051,10 +7051,10 @@
     },
     {
       "data": {
-        "checksum": "3bafcd5a4ec4e65c540640a97737e4a5e596795e73ead6f4fd75591879c9e529",
-        "contents_checksum": "956782b7d4b6b2057f339a7978728426fef50f7a99c888e1b1342eaf2f9ee8d9",
-        "size": 66777134,
-        "source": "components/google-cloud-sdk-pubsub-emulator-20240419141706.tar.gz",
+        "checksum": "7935642d9cb599d937055b5595beb64dbebbfc870d6105b07ef434124a0c4b24",
+        "contents_checksum": "1c67165a11d2334220d6c4d8914a27935e9c76e8d078c697a22f43824cf34a74",
+        "size": 65172925,
+        "source": "components/google-cloud-sdk-pubsub-emulator-20241025173437.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7072,8 +7072,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240419141706,
-        "version_string": "0.8.14"
+        "build_number": 20241025173437,
+        "version_string": "0.8.16"
       }
     },
     {
@@ -7608,10 +7608,10 @@
     },
     {
       "data": {
-        "checksum": "a4bb42ec496f935b19acf4e5e4b48260dcf428c6909cd4a2c948cfd763c0e0e6",
-        "contents_checksum": "8814c920e3ceee53b2dd6dc5e3d727e519273bf2a58663c11e51fb48e53fc23d",
-        "size": 58197479,
-        "source": "components/google-cloud-sdk-tests-20240920144119.tar.gz",
+        "checksum": "f329d9e413a08f9f3f011007005a29b3d21bda62d12c28c37d739927773c8fff",
+        "contents_checksum": "7f4459b240e786c0a508116ba84d1ce493bef0375ab8170c1e4fb9ed89d983f5",
+        "size": 58470894,
+        "source": "components/google-cloud-sdk-tests-20241108162203.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7629,8 +7629,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240920144119,
-        "version_string": "2024.09.20"
+        "build_number": 20241108162203,
+        "version_string": "2024.11.08"
       }
     }
   ],
@@ -7649,11 +7649,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20240920144119,
+  "revision": 20241108162203,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "494.0.0"
+  "version": "501.0.0"
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index 428685fa4347..5e695041c01f 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -1,32 +1,32 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "494.0.0";
+  version = "501.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-494.0.0-linux-x86_64.tar.gz";
-        sha256 = "0liyi2r1zgzjkfyjdfs5q7gjv31q2invxxh6j8bw8q2khy0varyp";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-501.0.0-linux-x86_64.tar.gz";
+        sha256 = "1naswkfjjmmhb6n3zsma246pang3cnadwqgi683fimznmcc228sa";
       };
     x86_64-darwin =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-494.0.0-darwin-x86_64.tar.gz";
-        sha256 = "0dpy85b3c2rd3ndwaczxdm4kdjdx1hz7xwva590j2jbabrx0shqz";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-501.0.0-darwin-x86_64.tar.gz";
+        sha256 = "1k5is68s6y6bxmq8mhdsd2pfqw0rx9maakqis7wxnzvfpwdmamqc";
       };
     aarch64-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-494.0.0-linux-arm.tar.gz";
-        sha256 = "0nzb1wzcqds72s5fam9wzzq8y2bs247ihkv8lib4i2652ampxfp8";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-501.0.0-linux-arm.tar.gz";
+        sha256 = "1926lc0wbf06qwm0936jj3l98j82d6llljwsly99yrqwyfibi0h0";
       };
     aarch64-darwin =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-494.0.0-darwin-arm.tar.gz";
-        sha256 = "026qgsah4nhr17kh1gb2ldwi8far38ai8lq0c274vkq4h7pfxjir";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-501.0.0-darwin-arm.tar.gz";
+        sha256 = "19zjb4l067q81jg4djv4x1l95scdbk4kp3bj3dxm1rxaz3ik0jcl";
       };
     i686-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-494.0.0-linux-x86.tar.gz";
-        sha256 = "1nyx7ikarb8c08p4nshdyv0qj0rs0d1hhhpxrc96cmwp76jvhg0n";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-501.0.0-linux-x86.tar.gz";
+        sha256 = "03vggxqfml0hl7jyjcmp51c5vw88d5zrsc18782rb533dd586g0n";
       };
   };
 }
