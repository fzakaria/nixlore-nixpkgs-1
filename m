From: "James Duncan" <james@duncan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 513.0.0 -> 515.0.0
Date: Thu, 20 Mar 2025 16:43:33 +0000
Message-ID: <391609.patch.a55cb1d50598@nixpkgs.nixlore.dev>
In-Reply-To: <391609@nixpkgs.nixlore.dev>
References: <391609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391609/commits/a55cb1d505988a0f28d1791e07eb46e8ac5aea62
X-GitHub-Login: JamesDuncanNz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/google-cloud-sdk/components.json    | 302 +++++++++---------
 pkgs/tools/admin/google-cloud-sdk/data.nix    |  22 +-
 2 files changed, 162 insertions(+), 162 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
index 5b015e026ed8..24f1e744607f 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.json
+++ b/pkgs/tools/admin/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20250228155416.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "2025.02.28"
+        "build_number": 20250314151217,
+        "version_string": "2025.03.14"
       }
     },
     {
@@ -1377,7 +1377,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20250228155416.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1395,8 +1395,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "2025.02.28"
+        "build_number": 20250314151217,
+        "version_string": "2025.03.14"
       }
     },
     {
@@ -2775,15 +2775,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.10.0"
+        "version_string": "2.15.1"
       }
     },
     {
       "data": {
-        "checksum": "12ab4fc64c3c2972e51fd18144b9633e3dcd6a2190dd8484d63f25f4346f46f7",
-        "contents_checksum": "7739e095d51e0ad78c0c801e61ce178700cb5b8490ec65f5fa7bf4322897783e",
-        "size": 13848476,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20240412130805.tar.gz",
+        "checksum": "cc3e24c522f3e1dceeabacb67edb675c7666d0abf5f26371264b09bcc7974eb4",
+        "contents_checksum": "bc73c79eea2813e56c26dfd8c3793c7e5eebd5777667c598358114fddb1129d2",
+        "size": 14864751,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20250307152352.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2808,16 +2808,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.10.0"
+        "build_number": 20250307152352,
+        "version_string": "2.15.1"
       }
     },
     {
       "data": {
-        "checksum": "fdc1ed4057693e802e480353479a553694423b61a23cbafb3ea1a2237e82bb68",
-        "contents_checksum": "87f96d979d238df85b2c2cde4c40d4a5f7869d36b86a0966c38a7c5df6e34d3a",
-        "size": 14482528,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20240412130805.tar.gz",
+        "checksum": "0e97dcbc2ea775e0ace2af97db75c97bb085f0b1d078310dc68d1c53b4c69362",
+        "contents_checksum": "c354bef135a94d8d34f174c234b806a397fbdda0c62d4704a7264eee8b6d4030",
+        "size": 15568620,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20250307152352.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2842,16 +2842,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.10.0"
+        "build_number": 20250307152352,
+        "version_string": "2.15.1"
       }
     },
     {
       "data": {
-        "checksum": "6ec1b56eae8b797f488e02e01f390a7da2136e812cd78e26b31770f6f4f33005",
-        "contents_checksum": "afc9d080ec70126505ccfc1afd385ba3f3d2c81a9a9f7481cd8865439d384117",
-        "size": 13586220,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20240412130805.tar.gz",
+        "checksum": "c617244f0d8414e8b26289f18dd89ed1e27da600607e7bcb8ab698732ad4581d",
+        "contents_checksum": "af233e8ae0a09d9cce6c82d4af91cf327c4c5d0a9f0f2bc057562f0eb5009716",
+        "size": 14631127,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20250307152352.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2876,16 +2876,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.10.0"
+        "build_number": 20250307152352,
+        "version_string": "2.15.1"
       }
     },
     {
       "data": {
-        "checksum": "c876aa706464616c5a2f612f1860b4a6098079a54fe3f579d93b60d0c7c0ce00",
-        "contents_checksum": "d0b6a430d200d210847762ab7b84160aa5196273112d837d97123a45c6864eae",
-        "size": 13629073,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20240412130805.tar.gz",
+        "checksum": "266de4059fc9aaaee060dbae2be56f8ded202fe3a4205c2b72ac16bf9b701345",
+        "contents_checksum": "627713602a4d47c62aebfb91220f543b454e7f4a109a11ebd9a80745460f95d8",
+        "size": 14675853,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20250307152352.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2910,16 +2910,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.10.0"
+        "build_number": 20250307152352,
+        "version_string": "2.15.1"
       }
     },
     {
       "data": {
-        "checksum": "8738b48da32f96d08859045c0dd75f03c7e455fe5cab22278ccb717de4c99270",
-        "contents_checksum": "351c1514a9c63b9d0e730c465c724a84400d91ad45658213f763a51eae6f04bf",
-        "size": 14521265,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20240412130805.tar.gz",
+        "checksum": "98b0b02702b203b93915159d26445e25b5b17fcdaafed09d143906e3757a57a0",
+        "contents_checksum": "de4fe217561188db52489160fb4474c4fa68f69660ce07c7e9592556e813f820",
+        "size": 15628776,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20250307152352.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2944,16 +2944,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.10.0"
+        "build_number": 20250307152352,
+        "version_string": "2.15.1"
       }
     },
     {
       "data": {
-        "checksum": "83628225ad611dabac12a473c532f876992ea5cdcb822183812a6e21003506af",
-        "contents_checksum": "c58a80989336d672aca1b9ea393998fb5bd01339cf561197f14c497a91b84062",
-        "size": 13662947,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20240412130805.tar.gz",
+        "checksum": "497cb95ebe2d08b63d95e5f3a9e4c93036679b2bc3cad4a2cc176da8ca071fc6",
+        "contents_checksum": "9e659aa639277d509050f0cd55c1bca74a31bdd12bc8d56c0210d87fb5dc6e4f",
+        "size": 14700741,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20250307152352.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2978,16 +2978,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.10.0"
+        "build_number": 20250307152352,
+        "version_string": "2.15.1"
       }
     },
     {
       "data": {
-        "checksum": "5f9775a84500409f09cf4dc02d279e306414c4a555356ae7097c785349b9462a",
-        "contents_checksum": "45f653110069a220eec0f70bf65e54470ae1c682ea7a6f5f369fe6a2610192d2",
-        "size": 14417645,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20240412130805.tar.gz",
+        "checksum": "ae636a87f12299bc5b6bada45f5cbdfc244930f6c1de7cf6e8053808bef2f4e2",
+        "contents_checksum": "0a2f3d7d99840b2cb912836047963fa3a9593063a657be849b08fa09b8dcca17",
+        "size": 15506371,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20250307152352.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3012,8 +3012,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.10.0"
+        "build_number": 20250307152352,
+        "version_string": "2.15.1"
       }
     },
     {
@@ -3497,10 +3497,10 @@
     },
     {
       "data": {
-        "checksum": "4b8cf5d22a9cd85846d4fff7a95061ab9b174f65b44d7f4947a9d9d4666ea89b",
-        "contents_checksum": "7788c294c73e851ba3aa8624e1c185317b78b1833614b5185ffae82b1065db58",
-        "size": 22055034,
-        "source": "components/google-cloud-sdk-core-20250228155416.tar.gz",
+        "checksum": "efa47cdb348054920c04009ea32c8dd919ca682e6997c7b54c20004337fe806f",
+        "contents_checksum": "8c7a9405342cba570ef13d1cbd980faf2fc6fae9062529e537339ff1abcdb3bf",
+        "size": 22199856,
+        "source": "components/google-cloud-sdk-core-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3522,8 +3522,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "2025.02.28"
+        "build_number": 20250314151217,
+        "version_string": "2025.03.14"
       }
     },
     {
@@ -3902,15 +3902,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.3.3"
+        "version_string": "0.3.5"
       }
     },
     {
       "data": {
-        "checksum": "d08bffeb4cc07f510132c943dd3c4da5d05ad4348b1b79cc2f13ce77c1a43294",
-        "contents_checksum": "8369d34ed10b49fa49096488b8e9fde343efdeac8ec9662843ceac9a2c72a049",
-        "size": 7538571,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-arm-20240913204132.tar.gz",
+        "checksum": "c64f52a234bddd3ff2459457c2037dc5ba93a27e435f1e548ff5287f2bc1f5ef",
+        "contents_checksum": "d15b929bf2546465d6e729bfda635f27859fd74dd036e7ae3dc237e336cc1912",
+        "size": 7996616,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-arm-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3935,16 +3935,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240913204132,
-        "version_string": "0.3.3"
+        "build_number": 20250314151217,
+        "version_string": "0.3.5"
       }
     },
     {
       "data": {
-        "checksum": "1f2be11ed0d87cfb5377dec7c78a8b48fd211ab1827b43f523c7ac33d6de0b61",
-        "contents_checksum": "27fde9fc542d86f9eb256bc92e8a511c6896e8a419cd9ec089ea2ddc900bd2bd",
-        "size": 8300582,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-x86_64-20240913204132.tar.gz",
+        "checksum": "a4ffcce35ae48c4d559dce7ad212350e2f79928188a32ab811a6fb20c6afead3",
+        "contents_checksum": "dae93cc04a452d0747cf6587d575d3af2818f9932b73658667fcf3fb752ee134",
+        "size": 8788187,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-x86_64-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3969,16 +3969,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240913204132,
-        "version_string": "0.3.3"
+        "build_number": 20250314151217,
+        "version_string": "0.3.5"
       }
     },
     {
       "data": {
-        "checksum": "755dd461d4e781fdde01f9045583b6693828b40711dd4f063943e4a9db2c0ece",
-        "contents_checksum": "e8c8acf997eab9a5298037798725fe486a70bd49a395d61e229e2f41c1f80036",
-        "size": 9024735,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-linux-x86_64-20240913204132.tar.gz",
+        "checksum": "d221cb52ecbff12545f1b4ec255ed409b6ca5ab3d7e900d76c5a41029ef774d9",
+        "contents_checksum": "f4431458664cbf55c1ff8c918ffdff1fbab6ecccaf7fa249a382acfe95472507",
+        "size": 10969861,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-linux-x86_64-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4003,16 +4003,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240913204132,
-        "version_string": "0.3.3"
+        "build_number": 20250314151217,
+        "version_string": "0.3.5"
       }
     },
     {
       "data": {
-        "checksum": "ff4456a198f652f5b4340a94091d64930b5ed3df5adbd90a0633024d2860c07a",
-        "contents_checksum": "16f3c53cf04b266326ce4d64d084ab395d57e3718bb42d1b21d897e0e729bdf7",
-        "size": 6782214,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20240913204132.tar.gz",
+        "checksum": "a409f8942090e43a717cf1633d4563876c6c7ca24e1071e2790aa91a3a5b7052",
+        "contents_checksum": "cc9f91ff2cf2feead85e87ca86c622818516a412dbd0e5eb3c14c2f0e3a4d114",
+        "size": 8463319,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4037,8 +4037,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240913204132,
-        "version_string": "0.3.3"
+        "build_number": 20250314151217,
+        "version_string": "0.3.5"
       }
     },
     {
@@ -4338,10 +4338,10 @@
     },
     {
       "data": {
-        "checksum": "46d0d4e5a4cf7e800dc93589eaa0b724800cddf208c37f248be6ef32ccd31216",
-        "contents_checksum": "c3b4230884a33b8fb600e52749c4488d6a5d3f34ea7fc20873f8eb91b25041da",
-        "size": 17665833,
-        "source": "components/google-cloud-sdk-gcloud-deps-20250228155416.tar.gz",
+        "checksum": "714a68a8b543026f4c6aceb969ad0f77ba15683307cb072068a27ebec97fdfd2",
+        "contents_checksum": "0405a8a00d094cda6cf4cd9a4a9b9fdf89820c343184b3f8a8818a4e3779f42d",
+        "size": 17665835,
+        "source": "components/google-cloud-sdk-gcloud-deps-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4365,8 +4365,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "2025.02.28"
+        "build_number": 20250314151217,
+        "version_string": "2025.03.14"
       }
     },
     {
@@ -4609,10 +4609,10 @@
     },
     {
       "data": {
-        "checksum": "1aaabc871203f7299dec67bd20e06984865025cfe130b4923a706adf06d8b3b1",
-        "contents_checksum": "be9f943556550638e2238a9a3187f6db4224491ff153ffae7875d81047d97b4f",
-        "size": 7823213,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250228155416.tar.gz",
+        "checksum": "554d51670a06796e42c730bb66c768eedf43ba29f4ec280c27b7f6374afc4a1f",
+        "contents_checksum": "2f2d5253e4007884e1097ff93daa0c675cb2e39a34976bbd264ccbff51205b5a",
+        "size": 7863197,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4638,7 +4638,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250228155416,
+        "build_number": 20250314151217,
         "version_string": ""
       }
     },
@@ -6633,15 +6633,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.1-rc.1"
+        "version_string": "1.20.2-rc.2"
       }
     },
     {
       "data": {
-        "checksum": "d77af0f6e39f3348925069138c333fe90b7634132e69a72758f72c3d10275a5d",
-        "contents_checksum": "bf4c0045773aed2d38f7f48d5c3dfa3e57ab53a5b0932af89e66cdf65c56c263",
-        "size": 32853635,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20250210213649.tar.gz",
+        "checksum": "a907949fbaf0e4e75b7797c059ad85a37bd53222cc65e1ae820db333dd2d2cbe",
+        "contents_checksum": "d7c5bdda5a708660112f7efdad48c5780b3807839f0cee6432deb3d6d27f95e1",
+        "size": 35126710,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20250307152352.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6666,16 +6666,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "1.20.1-rc.1"
+        "build_number": 20250307152352,
+        "version_string": "1.20.2-rc.2"
       }
     },
     {
       "data": {
-        "checksum": "a1fb3d9287a3bad45398ab52ae29d4e003d57ad4adeb959ba4bd0242c26aa8db",
-        "contents_checksum": "e6895842c7774b8e61b5f25673ea52018b68c65a6a975aa64467dc8d6ec54620",
-        "size": 32755250,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20250210213649.tar.gz",
+        "checksum": "7b7962e3822712ebfc0c0d16182b01334fdf6e936abd2b72a00d05897a1e5384",
+        "contents_checksum": "432a04679168748dfa9f40eff486aba20e27d3e56d129c98d0de3c94f4a81bd7",
+        "size": 34927295,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20250307152352.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6700,8 +6700,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250210213649,
-        "version_string": "1.20.1-rc.1"
+        "build_number": 20250307152352,
+        "version_string": "1.20.2-rc.2"
       }
     },
     {
@@ -6735,15 +6735,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.4.0"
+        "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "73de0a6693fe577701f15fc44d7de35bef56271f72db6a5bafa905b858ae9058",
-        "contents_checksum": "b2fb220df30a3581aab41f696dff575d458b39f9a615e713e140fdbba829b952",
-        "size": 855211,
-        "source": "components/google-cloud-sdk-package-go-module-darwin-arm-20230609142206.tar.gz",
+        "checksum": "01977096a2970dfed3a2659437dfbfb48360f66cc8c18efb7a3bc96b167b6ac7",
+        "contents_checksum": "51e1c43920ae0ceee3fa5f6638bdca20b3762c09646cb1c292548b8bbb1c96f0",
+        "size": 889138,
+        "source": "components/google-cloud-sdk-package-go-module-darwin-arm-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6768,16 +6768,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20230609142206,
-        "version_string": "0.4.0"
+        "build_number": 20250314151217,
+        "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "1241fd815ec77a808e4e4ccd8c557af0ae8b6ffb49507b28e019e7c2f1a6c559",
-        "contents_checksum": "bf677ba3b82c4b49b1a62a208da3414358a56819f79c77cc67285db7f6611363",
-        "size": 879065,
-        "source": "components/google-cloud-sdk-package-go-module-darwin-x86_64-20230609142206.tar.gz",
+        "checksum": "2d2eb4762203cbd56ee2545bb644b0fdffbdfdaa1396ca7d5af22f1013acf32b",
+        "contents_checksum": "0abc78a3aeed70b847354d28b6afa2cba0a590e6b4e2dc6b12010d4ade913183",
+        "size": 926900,
+        "source": "components/google-cloud-sdk-package-go-module-darwin-x86_64-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6802,16 +6802,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20230609142206,
-        "version_string": "0.4.0"
+        "build_number": 20250314151217,
+        "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "5ee8bbd46c15febe2733cf8410fa8e192ad5d090c09301bff90d2b8b613227ce",
-        "contents_checksum": "8ae696596679350c64ae6641cad2e84000aa871335bb2f30080174e4010599d2",
-        "size": 830484,
-        "source": "components/google-cloud-sdk-package-go-module-linux-arm-20230609142206.tar.gz",
+        "checksum": "066f0f1053243b817c5848778c23e3407cbea72b3582df31dcd95d15fac27029",
+        "contents_checksum": "1e762f63293131c26f61c78eb537229e6d1df27ebcd5d109dbb129b754c22603",
+        "size": 910374,
+        "source": "components/google-cloud-sdk-package-go-module-linux-arm-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6836,16 +6836,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20230609142206,
-        "version_string": "0.4.0"
+        "build_number": 20250314151217,
+        "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "90b55785adc7ed9f88e5432ac9033ffc63df5b4369b5c4f81bebdf0ec2847dd1",
-        "contents_checksum": "aea3b1178d27e85125dc5f2a044e441cd4cc704e760059b03b60459d05ca2c1f",
-        "size": 885860,
-        "source": "components/google-cloud-sdk-package-go-module-linux-x86_64-20230609142206.tar.gz",
+        "checksum": "c579de01aa69ae38bbdaf579de39528ecf26fdb5d5115025761174f3b16dcacb",
+        "contents_checksum": "ae9e609e1c207a5c26527ea9fb5a3a42d82a10d133ee0f2feb89c5d65a13797b",
+        "size": 981820,
+        "source": "components/google-cloud-sdk-package-go-module-linux-x86_64-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6870,16 +6870,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20230609142206,
-        "version_string": "0.4.0"
+        "build_number": 20250314151217,
+        "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "f7a1f1737b12476d554325ef455f72a6e5cdfd9a4297492eeff13a4c480740e8",
-        "contents_checksum": "d90c27eedbee8820aca8e68d3b48e89f7d788e11dd7a1a9a5bd6052bec57d1d1",
-        "size": 885847,
-        "source": "components/google-cloud-sdk-package-go-module-windows-x86_64-20230609142206.tar.gz",
+        "checksum": "3cb772ddebddb8a8058c8ee7232aee210dc4322e96e37d44cb2753cf58b7a0c6",
+        "contents_checksum": "a0959d41bb14452f9e5e3195e13eb3feb0e2699a44a15b407a3ab2dda6f29df1",
+        "size": 975567,
+        "source": "components/google-cloud-sdk-package-go-module-windows-x86_64-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6904,8 +6904,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20230609142206,
-        "version_string": "0.4.0"
+        "build_number": 20250314151217,
+        "version_string": "1.0.0"
       }
     },
     {
@@ -6916,7 +6916,7 @@
         "nomos"
       ],
       "details": {
-        "description": "Kubernetes Resource Model (KRM) package management tools utilites & commands.",
+        "description": "Kubernetes Resource Model (KRM) package management tools utilities & commands.",
         "display_name": "pkg"
       },
       "gdu_only": true,
@@ -7276,15 +7276,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.6.0"
+        "version_string": "3.6.1"
       }
     },
     {
       "data": {
-        "checksum": "db172b0c62635e47f2390e4c916d181057ffa77f352c2160286481f2c0432016",
-        "contents_checksum": "b8002ea7c753d380f4f8afa4686342689572a7a1ec04f5a5717e69eeabe89d22",
-        "size": 25393373,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250221145621.tar.gz",
+        "checksum": "79a24fb7bf4fa373719e0011c165d3cfb6da373ef53d3a3766c821dad9f470b8",
+        "contents_checksum": "812ddcde516ecc6a278af12b7885d5bba0300bacc0d17193d8725ae2e62715a8",
+        "size": 28820544,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7309,8 +7309,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "3.6.0"
+        "build_number": 20250314151217,
+        "version_string": "3.6.1"
       }
     },
     {
@@ -7574,10 +7574,10 @@
     },
     {
       "data": {
-        "checksum": "c1498809e170d0068b56c6bd517c5baf39429a1d4708638fc18375cda83af57e",
-        "contents_checksum": "09a19ce15948f3f4fb031f319f6e7092ec6c7b050baa7bcb6416ce8d871278ff",
-        "size": 59113789,
-        "source": "components/google-cloud-sdk-tests-20250228155416.tar.gz",
+        "checksum": "79f580f7e439a03db7ef5d237e3dbe9beff29312b339f64b9c3a49d3eba17f44",
+        "contents_checksum": "45c7264d5b144dab89a4b112e0a3fa1b05bf24303113964d955c6ca4f28b3870",
+        "size": 59237855,
+        "source": "components/google-cloud-sdk-tests-20250314151217.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7595,8 +7595,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250228155416,
-        "version_string": "2025.02.28"
+        "build_number": 20250314151217,
+        "version_string": "2025.03.14"
       }
     }
   ],
@@ -7615,11 +7615,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20250228155416,
+  "revision": 20250314151217,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "513.0.0"
+  "version": "515.0.0"
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index 6d92115c353b..3e8eeb9958df 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -1,27 +1,27 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "513.0.0";
+  version = "515.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-513.0.0-linux-x86_64.tar.gz";
-      sha256 = "1my76rkbj5lc5rxx8ar2kvzd05m8nrgnqcl81cdwacq05pfk3w8i";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-515.0.0-linux-x86_64.tar.gz";
+      sha256 = "0r7a37px6bsglpx6szhqxaz69xn2yhhypi0vaav7nncqjhsl4kmz";
     };
     x86_64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-513.0.0-darwin-x86_64.tar.gz";
-      sha256 = "19r1hnb6k0gilf428bkr1dh0mcph0hnkx9p1kqnvj4qii8zi6fkk";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-515.0.0-darwin-x86_64.tar.gz";
+      sha256 = "0afjhybynhgd963vw72rxyhb8gkisay78n4xwvcn9910v8dyjkz7";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-513.0.0-linux-arm.tar.gz";
-      sha256 = "1a0l6q4hdjhnbbjc93mlyf8z7xnx5mdlkfkny0157ymbgifzn06r";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-515.0.0-linux-arm.tar.gz";
+      sha256 = "0wmi3lgv2gd55p8ps0vfvqp5vrn84x27agssbych80qm6vlrm7xv";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-513.0.0-darwin-arm.tar.gz";
-      sha256 = "1qdb0qhhmm4xqxwpd0lkgh45lqzvbxqj8rc109174cppai0a0mf5";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-515.0.0-darwin-arm.tar.gz";
+      sha256 = "1x2m84glrz1ccip37kmi9svwmamrjiq000k9jndwfiqxpwyr3c72";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-513.0.0-linux-x86.tar.gz";
-      sha256 = "10rbxviicjdqdy0rbqfrlv5dmzj11way1gnxmj29i0zhv3mh32v6";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-515.0.0-linux-x86.tar.gz";
+      sha256 = "1f7njdffbq16nknkhlpa76ssdpfd3kp2n6g266akiksppwg5hrfb";
     };
   };
 }
