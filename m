From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] google-cloud-sdk: 501.0.0 -> 506.0.0
Date: Sun, 19 Jan 2025 20:01:10 +0000
Message-ID: <375140.patch.5eb7333fcae1@nixpkgs.nixlore.dev>
In-Reply-To: <375140@nixpkgs.nixlore.dev>
References: <375140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375140/commits/5eb7333fcae1825a24d21a17e4c264359bf56464
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/google-cloud-sdk/components.json    | 417 ++++++++++--------
 pkgs/tools/admin/google-cloud-sdk/data.nix    |  47 +-
 2 files changed, 248 insertions(+), 216 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
index f70fb57b3f40..7b95e1e55ae0 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.json
+++ b/pkgs/tools/admin/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20241108162203.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "2024.11.08"
+        "build_number": 20250110133808,
+        "version_string": "2025.01.10"
       }
     },
     {
@@ -1377,7 +1377,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20241108162203.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1395,8 +1395,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "2024.11.08"
+        "build_number": 20250110133808,
+        "version_string": "2025.01.10"
       }
     },
     {
@@ -1720,10 +1720,10 @@
     },
     {
       "data": {
-        "checksum": "2f4bc940e6e458166063a8028c87d7d11c31edf5a93ecbc371adf9a9f3d969a7",
-        "contents_checksum": "7d671d12e321363f96c65f72bc2b4ce90bcb0c43d6ecc609f30b9ebd7f21af52",
-        "size": 1831026,
-        "source": "components/google-cloud-sdk-bq-20241011151610.tar.gz",
+        "checksum": "86609c5fa73b8ede9841bf001e0a006d4c11a538d81989f4b876baca7c393af7",
+        "contents_checksum": "695198b8e20e9055f78cb0dd4374e4b7847231a58d3bcddf1b6b4d56b0fee425",
+        "size": 1828274,
+        "source": "components/google-cloud-sdk-bq-20241213184646.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1743,8 +1743,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241011151610,
-        "version_string": "2.1.9"
+        "build_number": 20241213184646,
+        "version_string": "2.1.11"
       }
     },
     {
@@ -2012,15 +2012,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.22.0"
+        "version_string": "1.23.0"
       }
     },
     {
       "data": {
-        "checksum": "161d9918c898e422c4f36838c13e515b92208428e8c4a602d8cb1e492fcdb16e",
-        "contents_checksum": "69ce6ab3b44bb669e61529c82927c17af971148620814edc11162d5255c94654",
-        "size": 18821500,
-        "source": "components/google-cloud-sdk-cbt-darwin-arm-20240823153932.tar.gz",
+        "checksum": "131640052dbb0953b75809531af819fcf1494fc375c54c9c8be47d90d67118ff",
+        "contents_checksum": "b1539555f5e2a052f5755007f7a3bb28d61641c1486c26e5322e4229ef1ded38",
+        "size": 19143243,
+        "source": "components/google-cloud-sdk-cbt-darwin-arm-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2045,8 +2045,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240823153932,
-        "version_string": "1.22.0"
+        "build_number": 20250110133808,
+        "version_string": "1.23.0"
       }
     },
     {
@@ -2085,10 +2085,10 @@
     },
     {
       "data": {
-        "checksum": "0da4f23648181eedb850e055c907812fefc1dfde9cce2dee471050f645171382",
-        "contents_checksum": "0ab6622f1c0045d078cfffc74e035f85c57cefc8f03e455a5b0aba841fe5d517",
-        "size": 19603578,
-        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20240823153932.tar.gz",
+        "checksum": "54b8a43896df005a025df87754e540093706490e32629b064516fcd37dae003d",
+        "contents_checksum": "84f4286b21a52de6b38e7cfb164115445cfadddaf09b0547746ee78b0a8aa5f9",
+        "size": 19960922,
+        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2113,16 +2113,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240823153932,
-        "version_string": "1.22.0"
+        "build_number": 20250110133808,
+        "version_string": "1.23.0"
       }
     },
     {
       "data": {
-        "checksum": "90720349954a12b375f2506d62754f942c788e2fcf5fce9b2e1d3329a1bede0c",
-        "contents_checksum": "224babcc9767c1e4bd974887dc9c961b19dca6fd888b6ad9c73bf5c1886e4d91",
-        "size": 18178427,
-        "source": "components/google-cloud-sdk-cbt-linux-arm-20240823153932.tar.gz",
+        "checksum": "80db96ed6f5e4eb13be11a3b0387c98fb806a28330bd0f1757c47ee5f279955a",
+        "contents_checksum": "505e2cd7149260682c698ea73d6a93cb5250c8e0ef326a3492e38baf748f0258",
+        "size": 18522420,
+        "source": "components/google-cloud-sdk-cbt-linux-arm-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2147,16 +2147,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240823153932,
-        "version_string": "1.22.0"
+        "build_number": 20250110133808,
+        "version_string": "1.23.0"
       }
     },
     {
       "data": {
-        "checksum": "d246c378b7614a7ac7c47bf4d7e11c54869335b7e2d37f27a781e794d23c2824",
-        "contents_checksum": "4d824111595e4b11d0e2533428277cba49663a9e76b18cd6f2d5925223a7721d",
-        "size": 17979307,
-        "source": "components/google-cloud-sdk-cbt-linux-x86-20240823153932.tar.gz",
+        "checksum": "855c5771c4df7aeb48daacb9d877df4b105edb65b5ea4ece9b06ad7619f0265c",
+        "contents_checksum": "3fcde11b4221651e2ba5b44bf813b850502389df3bfb2c3d31060f2c25fece7d",
+        "size": 18396590,
+        "source": "components/google-cloud-sdk-cbt-linux-x86-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2181,16 +2181,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240823153932,
-        "version_string": "1.22.0"
+        "build_number": 20250110133808,
+        "version_string": "1.23.0"
       }
     },
     {
       "data": {
-        "checksum": "b05c7bd1d24a0f60663d1bfc4133096c42beb251f5cfc389ffe72aa807cee025",
-        "contents_checksum": "01c561c96c2eebd9924d161eccc8806b385f047da0369f6e598aca93cd5ea44c",
-        "size": 19333762,
-        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20240823153932.tar.gz",
+        "checksum": "657d839d3f7e57c9d0528a5db6c34320b204e10c05365caf909d878509ee7b25",
+        "contents_checksum": "ef49a291c286b00c0386c0bbe93e9adc28e0f23564db5f07cadd22b852f76497",
+        "size": 19713974,
+        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2215,16 +2215,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240823153932,
-        "version_string": "1.22.0"
+        "build_number": 20250110133808,
+        "version_string": "1.23.0"
       }
     },
     {
       "data": {
-        "checksum": "e85042dc647c143a66d0dcebb827a6ee13f6e00d98dc24d49b6194602d6fdd74",
-        "contents_checksum": "7293621c8b8c3dcf5db0f3885932ca6f8ff0af51ea2c9b594db28bd282fcddca",
-        "size": 18404340,
-        "source": "components/google-cloud-sdk-cbt-windows-x86-20240823153932.tar.gz",
+        "checksum": "7f9dde684fec49f753b6cde5770349f210944c9880ae5142d9fac721e7be0e3d",
+        "contents_checksum": "1cd816397f4b94eabe9ea42e226ab1351c7c6ca5352b033209792c56fd1062d4",
+        "size": 18810461,
+        "source": "components/google-cloud-sdk-cbt-windows-x86-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2249,16 +2249,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240823153932,
-        "version_string": "1.22.0"
+        "build_number": 20250110133808,
+        "version_string": "1.23.0"
       }
     },
     {
       "data": {
-        "checksum": "3254d3680eb76946c43afe61181295864aa3f31f0e94c27c286f4221563a829b",
-        "contents_checksum": "a5fe7eba35090d213a194c34b610c8443778d238e6278ded7119fa350646b7a7",
-        "size": 19605578,
-        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20240823153932.tar.gz",
+        "checksum": "9597fc3dd64947b881b90dd101d9219e3c09392e0be1f5adb931da11edb99565",
+        "contents_checksum": "be6586d717afa1560f37a9b24b6e2079645783e187af3ac14e25144a4ac77019",
+        "size": 19975211,
+        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2283,8 +2283,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240823153932,
-        "version_string": "1.22.0"
+        "build_number": 20250110133808,
+        "version_string": "1.23.0"
       }
     },
     {
@@ -2703,15 +2703,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.5.25"
+        "version_string": "1.5.28"
       }
     },
     {
       "data": {
-        "checksum": "b7090e9566b8e4270a7ce2ec442f248427e01b817829d53f45e5c8fea66eb4b3",
-        "contents_checksum": "7e2711d69eafea9545e4344498ce33bc9b31e53362432dd5066bdca5be83368a",
-        "size": 39430118,
-        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20241108162203.tar.gz",
+        "checksum": "5a6d5859f2948814101677a3e2b2105bf58629e3f75eb3fc8402dc17ca5049f2",
+        "contents_checksum": "35e23887c12bd71dade150b3dc03bbad5599deb84513a31cedb13cce8f5d51e5",
+        "size": 39501839,
+        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20250103155615.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2737,8 +2737,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "1.5.25"
+        "build_number": 20250103155615,
+        "version_string": "1.5.28"
       }
     },
     {
@@ -3497,10 +3497,10 @@
     },
     {
       "data": {
-        "checksum": "04372a3bd7a53028de9a7b03d42f06e5b2b8b5951071f16c3ad54e561473ae47",
-        "contents_checksum": "638d6b0132897c9d0449e1f36ce96a61d243d664b8e31275028aa4b3498a2999",
-        "size": 21371626,
-        "source": "components/google-cloud-sdk-core-20241108162203.tar.gz",
+        "checksum": "b0119e3d1f6b1b2cf88ba7f56f9c0c2cffcba0bece4e364094014b4f0982d0e1",
+        "contents_checksum": "c7c21adf6ecb7c38228e0ea56d6cdc43135db2cae0de6dc606d6c734dc5ecad4",
+        "size": 21654178,
+        "source": "components/google-cloud-sdk-core-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3522,8 +3522,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "2024.11.08"
+        "build_number": 20250110133808,
+        "version_string": "2025.01.10"
       }
     },
     {
@@ -4100,10 +4100,10 @@
     },
     {
       "data": {
-        "checksum": "01619f4c6a7bf2e3e01de81927ce7e5c0b5ee845418e0892758455736514034f",
-        "contents_checksum": "eddf662d79aa713f86069b1d5beb20419795514256037ebd643825fc60cf6950",
-        "size": 1295444,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20240712142834.tar.gz",
+        "checksum": "0046cb15cfde72c923e16cb73557503b277fdfe137f89b5514e6292fb31befc2",
+        "contents_checksum": "85cb89a4844ac1ee81f4190ae28173fa53f39a4303c922daf799d77b73218822",
+        "size": 1406321,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4128,16 +4128,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240712142834,
+        "build_number": 20250110133808,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "8690ee8c426f0a839378d7b3431195dd3b9db25f7ebd618193b2d31221bae1b3",
-        "contents_checksum": "fe0d4da6db75b15d74b75ab1849699ceaec828d94586c016eb939480a3d4aa19",
-        "size": 1348172,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20240712142834.tar.gz",
+        "checksum": "017db34be5d545f89707961bc02a3f9a951bd125e36c5046d804a3d8042aaba4",
+        "contents_checksum": "ec78262bd0f6610db4e280594cc962be34ac75ae4294d2178bedffc53aaab9b7",
+        "size": 1467111,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4162,16 +4162,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240712142834,
+        "build_number": 20250110133808,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "45281a275510e694ec8d7038cdc12440bbf4e8ac99eaf4facadcb9f0970e1dd2",
-        "contents_checksum": "39aa19b5b52f148daeed6c023eae051a3d3a73204f36bb1291e0ed893c0a3a04",
-        "size": 1274880,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20240712142834.tar.gz",
+        "checksum": "fe898d783ac6a0036b15470a0e6639c994a0bdd10ee645fb8d0ea27f42ff4d66",
+        "contents_checksum": "b25a88e22507bf5ff0c81eba98b939769d385f1cce4c1d802de9a6711a29b583",
+        "size": 1394341,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4196,16 +4196,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240712142834,
+        "build_number": 20250110133808,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "80935422cdff13c6f146ce2ceef79df7184e6aedc1962325ec6349de1a40235d",
-        "contents_checksum": "3eb0e658ec47296ba5bd0dc47e639379f8e22cf26c287c855a03129efe81f625",
-        "size": 1277952,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20240712142834.tar.gz",
+        "checksum": "23dbbfd2f178808fd9ed8c294d5ea90b59b0e279a9dca18478c88eefc8dc6ab7",
+        "contents_checksum": "0a92950d1303644a90e01645e99385be869ee391b524f3f159fe72e1385bd4c2",
+        "size": 1404996,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4230,16 +4230,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240712142834,
+        "build_number": 20250110133808,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "14d6d2178f84894c3518fe728bc6ec798efa629b6d2909357d2d917172f738c2",
-        "contents_checksum": "180f28ff98581f9c8a2b87b0323aeef1e387590d80ace7dc8c0628a9e6ad2c6d",
-        "size": 1350263,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20240712142834.tar.gz",
+        "checksum": "3efcf2c00e6611443ae8bf8d848b1e37f62c305ec5bb0fc4cb2a67de24909f31",
+        "contents_checksum": "743df6a3c3a9e30d248a3a412b1b53da8ae2c0409468ec70d2ffe3ea3cf09cd3",
+        "size": 1478989,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4264,16 +4264,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240712142834,
+        "build_number": 20250110133808,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "dac408a36e4852744be49a4e35099b3edfb8a4e5c763b0c2804bb34eb33205d4",
-        "contents_checksum": "04b7b4c62d1890e519484ae22f53071c8109ed3555b288c03861e443490d6c3a",
-        "size": 1297402,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20240712142834.tar.gz",
+        "checksum": "0400673577fd1f33bc76ebb5124d4e44e323e9ed238e92a003a2ab5b6cb8aa88",
+        "contents_checksum": "4d9e012ae0a17b9ccfebc7f7cb39e9fc0a60d3bf657352849a368830cbb2f2e3",
+        "size": 1436096,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4298,16 +4298,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240712142834,
+        "build_number": 20250110133808,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "39f75b70032b44cd5c6300b28457daa8a3530fa944dd0abf8319ebc6297dc173",
-        "contents_checksum": "2f6f233cedbee66aa646c0315d8382405d033671db00d38b247afcd64b97226c",
-        "size": 1376457,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20240712142834.tar.gz",
+        "checksum": "033bdad92adca3f5a7a36d337f98371b04419682265c05139f23d54997e0f0d9",
+        "contents_checksum": "dbb7f23381fdf5a376b9949fb2351564790862c8c63160a59538e6e19dbf939e",
+        "size": 1506156,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4332,16 +4332,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240712142834,
+        "build_number": 20250110133808,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "12c365e73778c8f7c4e4d43d7668dbbd4e925341b9865d945532f4ecc1d05e4b",
-        "contents_checksum": "1e2cfbc8ee83179914207953789b6d5a2cbea0c3ea5f9146c6fa2c5fc6d02f87",
-        "size": 17433069,
-        "source": "components/google-cloud-sdk-gcloud-deps-20241101143516.tar.gz",
+        "checksum": "2eeaeb24c7cb0c3cc9b4326b21c0972e3ab28564405ec31779cc55a0904d4056",
+        "contents_checksum": "13c2d7047d65d8d214b6ca0566882c6ae12e56b91af10ce6a8dba6cfac877fcd",
+        "size": 17452815,
+        "source": "components/google-cloud-sdk-gcloud-deps-20241219230653.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4365,8 +4365,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241101143516,
-        "version_string": "2024.11.01"
+        "build_number": 20241219230653,
+        "version_string": "2024.12.19"
       }
     },
     {
@@ -4609,10 +4609,10 @@
     },
     {
       "data": {
-        "checksum": "e93f1ffda5cdfbd064159f816a71c60a0ad2865dbfa86ef7bc483e60ee992d9b",
-        "contents_checksum": "157b9dd5fc9681c74f1e4061998942dc72e32d102948327fecbf06d87bb80ea7",
-        "size": 7427282,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20241108162203.tar.gz",
+        "checksum": "189cf48f35902b38500b4d69125c987041a48b37d720fa51a39702f9087e9e4a",
+        "contents_checksum": "be393d14f544abfbcdfcf4375e621475dada898bec20f17bbcef989ba4fd1438",
+        "size": 7650430,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4638,7 +4638,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241108162203,
+        "build_number": 20250110133808,
         "version_string": ""
       }
     },
@@ -4919,10 +4919,10 @@
     },
     {
       "data": {
-        "checksum": "5734a7dbbc88b1cda3a5e8818ae959d97cf1db47161c06a0ab8b9c0d7b363fc6",
-        "contents_checksum": "cf0134d88dd4d02da801cb6c741fb28883c23f58eb48151deef6a34a031a97e8",
-        "size": 11831021,
-        "source": "components/google-cloud-sdk-gsutil-20241011151610.tar.gz",
+        "checksum": "0874e6c1c7daa655add82f8ebba39eb3e531b04bdcee595adc8834cc99821ef8",
+        "contents_checksum": "e390c22f077b01e7e4aeae0fb6d0a4e7dfadff2a969df0587716ad37a9cc371a",
+        "size": 12368759,
+        "source": "components/google-cloud-sdk-gsutil-20241213184646.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4942,8 +4942,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241011151610,
-        "version_string": "5.31"
+        "build_number": 20241213184646,
+        "version_string": "5.33"
       }
     },
     {
@@ -5446,10 +5446,10 @@
     },
     {
       "data": {
-        "checksum": "a497a6fb6dccc1727627673ef149a12ce924ab7676a46588e71b4713143bcc10",
-        "contents_checksum": "b5dd63920724564fa52bb21f477a1f4b0d68182dec35421147e834a7d043a0cd",
-        "size": 90277960,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20241108162203.tar.gz",
+        "checksum": "c6017f071840845f73807fb1e6c261a93ab506a692b3ddd7a40a44104e5019f9",
+        "contents_checksum": "3720353972e382fb0b89d8e6caec7b5a476a8c1b6863a11afce73d2049aaf2a8",
+        "size": 106317691,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20241213184646.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5475,16 +5475,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "1.30.6"
+        "build_number": 20241213184646,
+        "version_string": "1.30.8"
       }
     },
     {
       "data": {
-        "checksum": "2fce10703dcd7dae88b530632a4cf417138d3a76f0fe1bea69f18ae6eec02cfa",
-        "contents_checksum": "2807c7890ffe319619b9e9012b7077ba571743f646ffcade2a1d121918d390a1",
-        "size": 96766046,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20241108162203.tar.gz",
+        "checksum": "d81bb765cccafbcddd08436c59bbf1f02a5462487fa744d5830f2489b294f668",
+        "contents_checksum": "3418fda341bd78438fd330cf2909a88191e0957d070a8a7940ac51350846549c",
+        "size": 113907345,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20241213184646.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5510,16 +5510,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "1.30.6"
+        "build_number": 20241213184646,
+        "version_string": "1.30.8"
       }
     },
     {
       "data": {
-        "checksum": "8aae12b2a39a08508f95e01ea6e06d8d22a1113d24edce746ca191cbad3c363c",
-        "contents_checksum": "41dd2d6a94a13a363109a818f2a64d9c1b61b655da19f7adf0f4fbc2038580a0",
-        "size": 90129992,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20241108162203.tar.gz",
+        "checksum": "fc167cb08e726d8ad58ffd8933880aa5e0c7b77e28f798e5423c054831e33b8c",
+        "contents_checksum": "a23110b3653401fb299aa4395a43ce53bf5985dfe96fa50c3f41e63b6f87f1d8",
+        "size": 105383125,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20241213184646.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5545,16 +5545,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "1.30.6"
+        "build_number": 20241213184646,
+        "version_string": "1.30.8"
       }
     },
     {
       "data": {
-        "checksum": "cf1068a979c25ba4c9b165e8e85650b4957960239bfb62fb709b89d69955fa85",
-        "contents_checksum": "b4cc0659b6d95c619c4ea43334de8db8b34a8429e1a8e6fc05d76ede86d99d7a",
-        "size": 87525128,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20241108162203.tar.gz",
+        "checksum": "a3ddd00f43547ddda49e3fc0a743451b4e4cafd773e1c32be1efbc7d70e2d4d0",
+        "contents_checksum": "55cebaf2745697f14b04e209bd735b99b262cff5e474e88cd5412a04e8c86f56",
+        "size": 103067994,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20241213184646.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5580,16 +5580,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "1.30.6"
+        "build_number": 20241213184646,
+        "version_string": "1.30.8"
       }
     },
     {
       "data": {
-        "checksum": "3383c94ed6ad7c00767ed697303366d13329b505d18b2bd43cd8fe7c444a47c9",
-        "contents_checksum": "09ea41e8048288c50739ba6414b50ac43e68e889f124603701885cdb40b9d9c6",
-        "size": 94857057,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20241108162203.tar.gz",
+        "checksum": "fa314430af9fe625599400a61d2b67bd09db21e0ce0aad20aa786b80ca3d1061",
+        "contents_checksum": "88b9a14ff7dce3daa2c2200eef642d50083a3e3c54033f31046ba7179c823753",
+        "size": 111640446,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20241213184646.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5615,8 +5615,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "1.30.6"
+        "build_number": 20241213184646,
+        "version_string": "1.30.8"
       }
     },
     {
@@ -5825,10 +5825,10 @@
     },
     {
       "data": {
-        "checksum": "ecc830e2feafefd23f1e6ec2bc9811cdff8c3b6f5c5bc45588bd01ac704c8e55",
-        "contents_checksum": "32bd7f787304721c8c3ea7007449bba755d3338fef30679a776cf9fb4a0988c7",
-        "size": 91961406,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20241108162203.tar.gz",
+        "checksum": "0ba43f130a92cca021b893291d2530de0bd0f144d914b0aa32e822b0cd2c22b2",
+        "contents_checksum": "0176b12ef9f7d4b16cde5a5e3067b354895ce0f0dec2308b8bc69cb979af7a31",
+        "size": 108281572,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20241213184646.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5856,16 +5856,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "1.30.6"
+        "build_number": 20241213184646,
+        "version_string": "1.30.8"
       }
     },
     {
       "data": {
-        "checksum": "e5d2c9c4d9cefd9ff146701dae6b0020f96573f9b6b8477a2977a9353e8a892d",
-        "contents_checksum": "1db1baaa55bd38e0c4c80a7a6cdf7c2d289445297550fefbb4c093ac28ff92e7",
-        "size": 97371137,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20241108162203.tar.gz",
+        "checksum": "c153e290cb24b5b2a3a10579c20082a0d8f0c336127b49143e6f33f9764b6e50",
+        "contents_checksum": "9a7e7b4c1c9f60139e89dcce9cf327dbad09f5d77e04e4cdae6622e211fadb19",
+        "size": 114615937,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20241213184646.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5893,8 +5893,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "1.30.6"
+        "build_number": 20241213184646,
+        "version_string": "1.30.8"
       }
     },
     {
@@ -6439,10 +6439,10 @@
     },
     {
       "data": {
-        "checksum": "a90c53d83dfe10216d0aaa6ba234d028eee0fa6959ef8e0fb4c432b358b52ef3",
-        "contents_checksum": "c37e9989bc839d2ca0714d1c78a19832f22b57c999f4c9afcc08a52cb472e833",
-        "size": 401984160,
-        "source": "components/google-cloud-sdk-managed-flink-client-20240913204132.tar.gz",
+        "checksum": "0c7d88c9fa9842b7f4cec0b040a7a17abeafb45821dffa99bbf2d6b93170a9c6",
+        "contents_checksum": "f2a2859d238b3ea7ed9656a063c598e3b5d00c87e996c92a6bdd9d8728828d5c",
+        "size": 401980356,
+        "source": "components/google-cloud-sdk-managed-flink-client-20241115154308.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6460,8 +6460,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240913204132,
-        "version_string": "0.5.1"
+        "build_number": 20241115154308,
+        "version_string": "0.5.2"
       }
     },
     {
@@ -6694,15 +6694,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.19.1-rc.1"
+        "version_string": "1.20.0-rc.3"
       }
     },
     {
       "data": {
-        "checksum": "53b861f3a4717905e580449fac5610a44d1880244d35d9d64c76c62157b64dd8",
-        "contents_checksum": "ad7d6def6c581a20a7a3de0cc8f15a85f487a415b091017443537ecc4e0a9ba2",
-        "size": 32861659,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20241004144944.tar.gz",
+        "checksum": "374e7fc0831398628db21ad86338f58be2ea62127e282500d36f71b8d4a14f4f",
+        "contents_checksum": "ec9657e47c9b39a720226f4fbe5f6e1d4297d5393db978bcfa54d7ed9285bf94",
+        "size": 32861785,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20241206142025.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6727,16 +6727,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241004144944,
-        "version_string": "1.19.1-rc.1"
+        "build_number": 20241206142025,
+        "version_string": "1.20.0-rc.3"
       }
     },
     {
       "data": {
-        "checksum": "8b511b85a519193d9856468d31794487b7b06479262b9166502d828a3fb19a8d",
-        "contents_checksum": "9c654b572e5adc4393b794ac195fb5bbb56ca0306f03a81df954bbc2800bb637",
-        "size": 32743340,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20241004144944.tar.gz",
+        "checksum": "1be9382610b5856adc9e72bb796c798aaaa575ae05fc21b4f7e2579bdca2f160",
+        "contents_checksum": "a0343ccfb8a008716b29239095460861d958a1caea4167cbfe60bdfd076343cb",
+        "size": 32742313,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20241206142025.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6761,8 +6761,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20241004144944,
-        "version_string": "1.19.1-rc.1"
+        "build_number": 20241206142025,
+        "version_string": "1.20.0-rc.3"
       }
     },
     {
@@ -7051,10 +7051,37 @@
     },
     {
       "data": {
-        "checksum": "7935642d9cb599d937055b5595beb64dbebbfc870d6105b07ef434124a0c4b24",
-        "contents_checksum": "1c67165a11d2334220d6c4d8914a27935e9c76e8d078c697a22f43824cf34a74",
-        "size": 65172925,
-        "source": "components/google-cloud-sdk-pubsub-emulator-20241025173437.tar.gz",
+        "checksum": "65f70d7b477fbcb5698489f18d024153ab713153e100e8b0fe93de974887a2a8",
+        "contents_checksum": "586d679aea5588b95fa5aa396db966d52493410c77816d6b65b06df9306bddb3",
+        "size": 823,
+        "source": "components/google-cloud-sdk-preview-20241115154308.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "core"
+      ],
+      "details": {
+        "description": "Preview version of gcloud commands.",
+        "display_name": "gcloud Preview Commands"
+      },
+      "gdu_only": false,
+      "id": "preview",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {},
+      "platform_required": false,
+      "version": {
+        "build_number": 20241115154308,
+        "version_string": ""
+      }
+    },
+    {
+      "data": {
+        "checksum": "299d93a4fe2bd9cdeb82029258ce604e7c7f035f056056b39f8bb5ca6e2fb06a",
+        "contents_checksum": "4a09d1108277089f401bf5b4ddbf571ef7b9fdcc580a91699384aafe8f45fff0",
+        "size": 65223749,
+        "source": "components/google-cloud-sdk-pubsub-emulator-20241206142025.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7072,8 +7099,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241025173437,
-        "version_string": "0.8.16"
+        "build_number": 20241206142025,
+        "version_string": "0.8.17"
       }
     },
     {
@@ -7608,10 +7635,10 @@
     },
     {
       "data": {
-        "checksum": "f329d9e413a08f9f3f011007005a29b3d21bda62d12c28c37d739927773c8fff",
-        "contents_checksum": "7f4459b240e786c0a508116ba84d1ce493bef0375ab8170c1e4fb9ed89d983f5",
-        "size": 58470894,
-        "source": "components/google-cloud-sdk-tests-20241108162203.tar.gz",
+        "checksum": "b98ec483f92863f4f60f0fd5c11fe70b48579f2574066d207f9c2dcfa1f20301",
+        "contents_checksum": "242017da96a3653167dcf7f85f358ccfe686dc691f2548fe964666fcb76f3784",
+        "size": 58792881,
+        "source": "components/google-cloud-sdk-tests-20250110133808.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7629,8 +7656,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20241108162203,
-        "version_string": "2024.11.08"
+        "build_number": 20250110133808,
+        "version_string": "2025.01.10"
       }
     }
   ],
@@ -7649,11 +7676,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20241108162203,
+  "revision": 20250110133808,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "501.0.0"
+  "version": "506.0.0"
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index 7060d52e3bb9..709a9a6d8353 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -1,27 +1,32 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "501.0.0";
+  version = "506.0.0";
   googleCloudSdkPkgs = {
-    x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-501.0.0-linux-x86_64.tar.gz";
-      sha256 = "1naswkfjjmmhb6n3zsma246pang3cnadwqgi683fimznmcc228sa";
-    };
-    x86_64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-501.0.0-darwin-x86_64.tar.gz";
-      sha256 = "1k5is68s6y6bxmq8mhdsd2pfqw0rx9maakqis7wxnzvfpwdmamqc";
-    };
-    aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-501.0.0-linux-arm.tar.gz";
-      sha256 = "1926lc0wbf06qwm0936jj3l98j82d6llljwsly99yrqwyfibi0h0";
-    };
-    aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-501.0.0-darwin-arm.tar.gz";
-      sha256 = "19zjb4l067q81jg4djv4x1l95scdbk4kp3bj3dxm1rxaz3ik0jcl";
-    };
-    i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-501.0.0-linux-x86.tar.gz";
-      sha256 = "03vggxqfml0hl7jyjcmp51c5vw88d5zrsc18782rb533dd586g0n";
-    };
+    x86_64-linux =
+      {
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-x86_64.tar.gz";
+        sha256 = "0mc8mbqgg3mrid7xvyhhlcmwpi35d887fad3avbbffd4xf9l6spz";
+      };
+    x86_64-darwin =
+      {
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-darwin-x86_64.tar.gz";
+        sha256 = "1mvhynl775jv1x59b60ka1bz8jnb3cr96mck678xc03wr8vqb1ds";
+      };
+    aarch64-linux =
+      {
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-arm.tar.gz";
+        sha256 = "16yg58ijb89hfn5sg7bdayh3dj9xcvv318r9bil3qy2g1h3m8373";
+      };
+    aarch64-darwin =
+      {
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-darwin-arm.tar.gz";
+        sha256 = "0hpv0z4hg1rbgac8vpayxfgl2xxlp63yyk78b6qjfnwcnpv0v98m";
+      };
+    i686-linux =
+      {
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-x86.tar.gz";
+        sha256 = "1bbjvcg2smnh19985g9zc8cjgm6dnkpg5wvnspz7hvjdr1c5qqc8";
+      };
   };
 }
