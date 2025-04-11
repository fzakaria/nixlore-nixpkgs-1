From: "April Schleck" <april@exclusivelyducks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 515.0.0 -> 517.0.0
Date: Fri, 11 Apr 2025 00:30:12 +0000
Message-ID: <397837.patch.f03f0f4055d1@nixpkgs.nixlore.dev>
In-Reply-To: <397837@nixpkgs.nixlore.dev>
References: <397837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397837/commits/f03f0f4055d14055312d9fa04dd91fd6a445236b
X-GitHub-Login: aschleck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/google-cloud-sdk/components.json    | 326 +++++++++---------
 pkgs/tools/admin/google-cloud-sdk/data.nix    |  22 +-
 2 files changed, 174 insertions(+), 174 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
index 24f1e744607f..4fcaa7ec11b3 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.json
+++ b/pkgs/tools/admin/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20250314151217.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250314151217,
-        "version_string": "2025.03.14"
+        "build_number": 20250329020432,
+        "version_string": "2025.03.29"
       }
     },
     {
@@ -865,15 +865,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.0"
+        "version_string": "1.70.0"
       }
     },
     {
       "data": {
-        "checksum": "ab866ccff1a9da0ea3a8e71c432c2f3c768827971192de9466938bb9e80a632e",
-        "contents_checksum": "e2eb0eec683ba513ac95ffa535cebccff326998033155cfb187eb2677f216e0c",
-        "size": 1957787,
-        "source": "components/google-cloud-sdk-app-engine-grpc-darwin-x86_64-20190426144518.tar.gz",
+        "checksum": "967f4b5bb66156e34f9435f1a16a128e89236452d7260762816e0c4a2ecacbeb",
+        "contents_checksum": "ad7baf813f1222840ebc9906d05e28eabd9bd683a4aad10858c1a5f8011b7049",
+        "size": 260,
+        "source": "components/google-cloud-sdk-app-engine-grpc-darwin-x86_64-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -900,16 +900,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20190426144518,
-        "version_string": "1.20.0"
+        "build_number": 20250329020432,
+        "version_string": "1.70.0"
       }
     },
     {
       "data": {
-        "checksum": "7da7ca03d04b770d96efbbf55a7b0e992328e947215d00ca702aaed8f5a27161",
-        "contents_checksum": "9f1bf2b01845ba427f5c833e3995c8919b98719a89c841269f15c55482012567",
-        "size": 2104919,
-        "source": "components/google-cloud-sdk-app-engine-grpc-linux-x86-20190426144518.tar.gz",
+        "checksum": "e208b70d5424fed71c31abbd898111d81f59bc35d6ceb884670bf100c331bcf9",
+        "contents_checksum": "0234ca0b138f35e454107b20e0c5e54567b5401b65b81db446d8ec7a3b12b8a2",
+        "size": 6237235,
+        "source": "components/google-cloud-sdk-app-engine-grpc-linux-x86-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -936,16 +936,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20190426144518,
-        "version_string": "1.20.0"
+        "build_number": 20250329020432,
+        "version_string": "1.70.0"
       }
     },
     {
       "data": {
-        "checksum": "e6f65a8ec8192f024e59a093279b2be53d36d77862d63a9173a637a4533ad3bb",
-        "contents_checksum": "1b1cfad1979caf370bd308a725e30623f6f65fea5370481b39fe9e3ebe23f6a2",
-        "size": 2153684,
-        "source": "components/google-cloud-sdk-app-engine-grpc-linux-x86_64-20190426144518.tar.gz",
+        "checksum": "30863d67b0e65da39b31d165e5d94196a8b14fd0a73eed04e7914e0b3773e661",
+        "contents_checksum": "e68afafc02d80034e5de3c3917acb594a3fb2c14d58bf9e804694aaaa8ccb265",
+        "size": 5850844,
+        "source": "components/google-cloud-sdk-app-engine-grpc-linux-x86_64-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -972,16 +972,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20190426144518,
-        "version_string": "1.20.0"
+        "build_number": 20250329020432,
+        "version_string": "1.70.0"
       }
     },
     {
       "data": {
-        "checksum": "c0c878b429d2ca9ee5196bb348576547062da65b144aac4bbd8cd4c5a1dde1d6",
-        "contents_checksum": "a3edadedc0287b30caaf1db8c27f85e5c9311de3b555a0dfb7c276b3348ab132",
-        "size": 1615365,
-        "source": "components/google-cloud-sdk-app-engine-grpc-windows-x86-20190426144518.tar.gz",
+        "checksum": "e94ad609925a0e8765f4fef491b391abf283c135d2f8a40db8585c07a1a914dc",
+        "contents_checksum": "a0db11966fb56a70bdb50f0b4fb24193c05ca68eec0201500a27d9590bab7bbf",
+        "size": 3555803,
+        "source": "components/google-cloud-sdk-app-engine-grpc-windows-x86-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1008,16 +1008,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20190426144518,
-        "version_string": "1.20.0"
+        "build_number": 20250329020432,
+        "version_string": "1.70.0"
       }
     },
     {
       "data": {
-        "checksum": "ff3c75c9b459610c33c2dcc4060598bd5edec06ed01d916ded1e429e8defed5d",
-        "contents_checksum": "f6f05b6c3d087ff4e98c1cf9d841319adc30255e08dfff3fa85992238cb0f6a6",
-        "size": 1616022,
-        "source": "components/google-cloud-sdk-app-engine-grpc-windows-x86_64-20190426144518.tar.gz",
+        "checksum": "389ec799e4984da2645e593d75553066cc31489b1d935488e8f6d0f788e3a6f2",
+        "contents_checksum": "ea2b4ba3c02e8a353280175b18b7c2107260c8f62458b6e435b5fa05844b478a",
+        "size": 4245182,
+        "source": "components/google-cloud-sdk-app-engine-grpc-windows-x86_64-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1044,8 +1044,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20190426144518,
-        "version_string": "1.20.0"
+        "build_number": 20250329020432,
+        "version_string": "1.70.0"
       }
     },
     {
@@ -1377,7 +1377,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20250314151217.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1395,8 +1395,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250314151217,
-        "version_string": "2025.03.14"
+        "build_number": 20250329020432,
+        "version_string": "2025.03.29"
       }
     },
     {
@@ -3497,10 +3497,10 @@
     },
     {
       "data": {
-        "checksum": "efa47cdb348054920c04009ea32c8dd919ca682e6997c7b54c20004337fe806f",
-        "contents_checksum": "8c7a9405342cba570ef13d1cbd980faf2fc6fae9062529e537339ff1abcdb3bf",
-        "size": 22199856,
-        "source": "components/google-cloud-sdk-core-20250314151217.tar.gz",
+        "checksum": "8691832e5cc8e847c01bf31fff3af33041125cbd500fc6f058766c76a484019f",
+        "contents_checksum": "ac960c673cfe7c6c259ba2c69f2ed26e24e1a4f8d798b270e7433e247eb59bfa",
+        "size": 22314562,
+        "source": "components/google-cloud-sdk-core-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3522,8 +3522,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250314151217,
-        "version_string": "2025.03.14"
+        "build_number": 20250329020432,
+        "version_string": "2025.03.29"
       }
     },
     {
@@ -3902,15 +3902,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.3.5"
+        "version_string": "0.3.6"
       }
     },
     {
       "data": {
-        "checksum": "c64f52a234bddd3ff2459457c2037dc5ba93a27e435f1e548ff5287f2bc1f5ef",
-        "contents_checksum": "d15b929bf2546465d6e729bfda635f27859fd74dd036e7ae3dc237e336cc1912",
-        "size": 7996616,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-arm-20250314151217.tar.gz",
+        "checksum": "e651a3d31fbfad094bd65867591c48c958609b90bedebfabf872d5b335961f64",
+        "contents_checksum": "7f97aec766f3338f2c161d5c00c1f55ce03641df30938d315be3ef68a8615ae1",
+        "size": 8015809,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-arm-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3935,16 +3935,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250314151217,
-        "version_string": "0.3.5"
+        "build_number": 20250329020432,
+        "version_string": "0.3.6"
       }
     },
     {
       "data": {
-        "checksum": "a4ffcce35ae48c4d559dce7ad212350e2f79928188a32ab811a6fb20c6afead3",
-        "contents_checksum": "dae93cc04a452d0747cf6587d575d3af2818f9932b73658667fcf3fb752ee134",
-        "size": 8788187,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-x86_64-20250314151217.tar.gz",
+        "checksum": "4056953cc922e3774dc3de30acdc26b7886ae1e7979c4727c40a7ca9e67ad486",
+        "contents_checksum": "9b7592799c09636ae4943ac99ce7e720a1fcc517b30948793824f31ccc8d742d",
+        "size": 8815451,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-x86_64-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3969,16 +3969,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250314151217,
-        "version_string": "0.3.5"
+        "build_number": 20250329020432,
+        "version_string": "0.3.6"
       }
     },
     {
       "data": {
-        "checksum": "d221cb52ecbff12545f1b4ec255ed409b6ca5ab3d7e900d76c5a41029ef774d9",
-        "contents_checksum": "f4431458664cbf55c1ff8c918ffdff1fbab6ecccaf7fa249a382acfe95472507",
-        "size": 10969861,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-linux-x86_64-20250314151217.tar.gz",
+        "checksum": "e45589a69f70a4cdedb81f447e4d65a43375c759e0f204b6ea60439aa2a74b25",
+        "contents_checksum": "821bbd9d8e0f8faac0170e7b28d7834cd918768b7a0275991ab9022e08b847ae",
+        "size": 10970257,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-linux-x86_64-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4003,16 +4003,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250314151217,
-        "version_string": "0.3.5"
+        "build_number": 20250329020432,
+        "version_string": "0.3.6"
       }
     },
     {
       "data": {
-        "checksum": "a409f8942090e43a717cf1633d4563876c6c7ca24e1071e2790aa91a3a5b7052",
-        "contents_checksum": "cc9f91ff2cf2feead85e87ca86c622818516a412dbd0e5eb3c14c2f0e3a4d114",
-        "size": 8463319,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20250314151217.tar.gz",
+        "checksum": "7d2852490cf75f88d3dcb5530de5ebb375387dd5af8ae49ebf73e8d2f8b0e3ec",
+        "contents_checksum": "300f637794fc6e93c56c386bc2dcbe7f65c3c97b27387786c6817edbfc219160",
+        "size": 8462999,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4037,8 +4037,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250314151217,
-        "version_string": "0.3.5"
+        "build_number": 20250329020432,
+        "version_string": "0.3.6"
       }
     },
     {
@@ -4338,10 +4338,10 @@
     },
     {
       "data": {
-        "checksum": "714a68a8b543026f4c6aceb969ad0f77ba15683307cb072068a27ebec97fdfd2",
-        "contents_checksum": "0405a8a00d094cda6cf4cd9a4a9b9fdf89820c343184b3f8a8818a4e3779f42d",
-        "size": 17665835,
-        "source": "components/google-cloud-sdk-gcloud-deps-20250314151217.tar.gz",
+        "checksum": "9ed73b8382be87ba47da1b7e47cb380db34c035f2b94f22082d8c3d5fd6a96a9",
+        "contents_checksum": "31e9e24edf308a8a334784652f698596bcdccf3f57d482fe811100c76c8b1379",
+        "size": 17672095,
+        "source": "components/google-cloud-sdk-gcloud-deps-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4365,8 +4365,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250314151217,
-        "version_string": "2025.03.14"
+        "build_number": 20250329020432,
+        "version_string": "2025.03.29"
       }
     },
     {
@@ -4609,10 +4609,10 @@
     },
     {
       "data": {
-        "checksum": "554d51670a06796e42c730bb66c768eedf43ba29f4ec280c27b7f6374afc4a1f",
-        "contents_checksum": "2f2d5253e4007884e1097ff93daa0c675cb2e39a34976bbd264ccbff51205b5a",
-        "size": 7863197,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250314151217.tar.gz",
+        "checksum": "d83d76d30b67f8a472aa55284e03758a5e39c4dfbf95280caf94a874d4827e59",
+        "contents_checksum": "96ed4c9a10c8bd8ae2ffd1872c733066957c34812a0bb6c90b575ebbc9b33c3d",
+        "size": 7936006,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4638,7 +4638,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250314151217,
+        "build_number": 20250329020432,
         "version_string": ""
       }
     },
@@ -5042,15 +5042,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.24.26"
+        "version_string": "1.20.825"
       }
     },
     {
       "data": {
-        "checksum": "e2aa9e2f5924374d85c201160b3ef3f85b3fdc478c4786f4ee8ff2b3ac2a084b",
-        "contents_checksum": "d3aad7f7ba523163b6a9eafbe7007c002f28dcea90f12d4c2ea5976cfc6b2e53",
-        "size": 28513697,
-        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20250221145621.tar.gz",
+        "checksum": "a2d69d8cdd92cff313bf801a7d2c81ecf1c141a59411aa7a42f3f21355ad7bf0",
+        "contents_checksum": "f7c93c39ed957384a4e9711c17ca48162bcbd040f2b730384d15a4c53eab8af6",
+        "size": 25069537,
+        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20250324162232.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5075,16 +5075,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "1.24.26"
+        "build_number": 20250324162232,
+        "version_string": "1.20.825"
       }
     },
     {
       "data": {
-        "checksum": "01fee4b9064dfe33251487aa5250b2ab19a1baa6c0e0f057b414a2eb432cd8ed",
-        "contents_checksum": "802af2a09642953c581d1261f96d8e0b11f6ad593c278bd3b252536b7aeb3c33",
-        "size": 29830333,
-        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20250221145621.tar.gz",
+        "checksum": "b8109553f15032c57bd0570deed2111fa07920ea362ae9930736735ff69b1754",
+        "contents_checksum": "d65363015ac4faec61fb25694179458f09eb37166aceae4225d84695b7938617",
+        "size": 26644097,
+        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20250324162232.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5109,16 +5109,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "1.24.26"
+        "build_number": 20250324162232,
+        "version_string": "1.20.825"
       }
     },
     {
       "data": {
-        "checksum": "48bbec6968e228cdf3651b70f9ec469656b3afdeb9faa388a847e96f24b9a534",
-        "contents_checksum": "898408ec01d6467dba24001d311ceb1fd4bcaafcbed6329bbb91e3691727e74e",
-        "size": 26868832,
-        "source": "components/google-cloud-sdk-istioctl-linux-arm-20250221145621.tar.gz",
+        "checksum": "a50e74af10be5274f098ef03b5ad49d7c59dbfb66732cf9de37063a966f7b087",
+        "contents_checksum": "e18513c7f394ece33b569788dd30ce460e9c7aab45014e1691bfa91ce2d8a02c",
+        "size": 23659432,
+        "source": "components/google-cloud-sdk-istioctl-linux-arm-20250324162232.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5143,16 +5143,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "1.24.26"
+        "build_number": 20250324162232,
+        "version_string": "1.20.825"
       }
     },
     {
       "data": {
-        "checksum": "e87700845c7ac16f881caf2ce9d57a27f6fb7c0779c1274ec747170737ea9256",
-        "contents_checksum": "06b261db88e44b86fe1489fa86e57e57b5a3d40ca495519f3ae1968dc7c27987",
-        "size": 29142122,
-        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20250221145621.tar.gz",
+        "checksum": "36642a70042e012798671d42ee5a38dd71d34d03559e1eb840d0b0a4d2104809",
+        "contents_checksum": "e03aec67d0bf5f6cb6bb55fac6045575667ba64eb0e44cc7b314300cd6ccf1bd",
+        "size": 25941974,
+        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20250324162232.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5177,8 +5177,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "1.24.26"
+        "build_number": 20250324162232,
+        "version_string": "1.20.825"
       }
     },
     {
@@ -6633,15 +6633,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.2-rc.2"
+        "version_string": "1.20.3-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "a907949fbaf0e4e75b7797c059ad85a37bd53222cc65e1ae820db333dd2d2cbe",
-        "contents_checksum": "d7c5bdda5a708660112f7efdad48c5780b3807839f0cee6432deb3d6d27f95e1",
-        "size": 35126710,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20250307152352.tar.gz",
+        "checksum": "cdf64b1bc6c791630287c4cb937592fceb1b59d2cbb067293e025971f5e8e88d",
+        "contents_checksum": "a65764a5b5780f5b8e4c9f7f7687806f9c214cffbc2dd284a65079e2f5413566",
+        "size": 35126508,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6666,16 +6666,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250307152352,
-        "version_string": "1.20.2-rc.2"
+        "build_number": 20250329020432,
+        "version_string": "1.20.3-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "7b7962e3822712ebfc0c0d16182b01334fdf6e936abd2b72a00d05897a1e5384",
-        "contents_checksum": "432a04679168748dfa9f40eff486aba20e27d3e56d129c98d0de3c94f4a81bd7",
-        "size": 34927295,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20250307152352.tar.gz",
+        "checksum": "576900471642e3178410792e364492b799861b0b5f6508286b8af9ff7e91e4d8",
+        "contents_checksum": "5fa38d9341db20c5cb4d561283c26f056a9e460a906b845c9ea65db1b47d33c3",
+        "size": 34927100,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6700,8 +6700,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250307152352,
-        "version_string": "1.20.2-rc.2"
+        "build_number": 20250329020432,
+        "version_string": "1.20.3-rc.1"
       }
     },
     {
@@ -7074,15 +7074,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.14.1"
+        "version_string": "2.14.2"
       }
     },
     {
       "data": {
-        "checksum": "8d432b23a03f1a001b1ae1505ddf9b82ed1fbc22524e4804f53d66d7f8f2cf05",
-        "contents_checksum": "cd10eb94a831e01250e555c114cb661ae3cfb15b1232bb0c997dedfcf21436f2",
-        "size": 34748006,
-        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20250221145621.tar.gz",
+        "checksum": "788d2b3950f7c27a650a1a1bdf01fd42ec1077ae73ce4253621689ed1cebbd0c",
+        "contents_checksum": "598d9cc09293861b2da8b3f3aa57564762f63f7527db51503e02b98177d75525",
+        "size": 34748017,
+        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20250324162232.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7108,16 +7108,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "2.14.1"
+        "build_number": 20250324162232,
+        "version_string": "2.14.2"
       }
     },
     {
       "data": {
-        "checksum": "b85da5c9f961dd11155b273f9d540d10da4fa8315ff9f42f5edf9eb11cae79c2",
-        "contents_checksum": "8a22ebc5bc292d7478dda3af35fcf1b24b8ffdadf4b04fcec584ace5811e92a8",
-        "size": 37504425,
-        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20250221145621.tar.gz",
+        "checksum": "02fe5482fdba88bb3f63ba67728f373ebec3a0b54490748122fc2e054c2ed6bc",
+        "contents_checksum": "15a3f0ac9cc0cede70d95cbd766233c3f52df7ca44b4bfcab6bbcd9208b9cf65",
+        "size": 37504427,
+        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20250324162232.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7143,16 +7143,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "2.14.1"
+        "build_number": 20250324162232,
+        "version_string": "2.14.2"
       }
     },
     {
       "data": {
-        "checksum": "4d29b50d4f9448e45643360a5c223039c4082a61ceaaa72b50e60119b599cb55",
-        "contents_checksum": "bd362b87993ea185e89bc70b21b845b638cd06f8a57508d4ce4f1576a8ee6f8f",
-        "size": 31307134,
-        "source": "components/google-cloud-sdk-skaffold-linux-arm-20250221145621.tar.gz",
+        "checksum": "a55484af48ae7425f6f6d6a31ad43b2dd563352d7f312ed20229518046a4a5ee",
+        "contents_checksum": "5075e80cccaa1c524de03dac4a899c042bba9a7ea26a1e9fd11866a26e4b3ccf",
+        "size": 31307119,
+        "source": "components/google-cloud-sdk-skaffold-linux-arm-20250324162232.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7178,16 +7178,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "2.14.1"
+        "build_number": 20250324162232,
+        "version_string": "2.14.2"
       }
     },
     {
       "data": {
-        "checksum": "6ade8254808ec2dfdba11c92e9b477f2413d06bda8c4377fe50fe1a9772e0954",
-        "contents_checksum": "36b9ef80c9809eb5904347c9b234e25ac66988e26be5aa3ccb03ca49dedc959c",
-        "size": 34145180,
-        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20250221145621.tar.gz",
+        "checksum": "891001bf3bea10bacb3d9e30772ed2c91645c48ae9bba242c4ca7cc140bb13ef",
+        "contents_checksum": "a179e9cd517bf84f36dd53f1c605380c14901ee08821d5a688681db0a5a78753",
+        "size": 34145218,
+        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20250324162232.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7213,16 +7213,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "2.14.1"
+        "build_number": 20250324162232,
+        "version_string": "2.14.2"
       }
     },
     {
       "data": {
-        "checksum": "cf94c6825dc09080ec868ac4d3509f800397db0c60f7d3b62a2600b5f1b0f4b2",
-        "contents_checksum": "554b9b965ec7bf2bbaeb951b577070bfba686b7ac5a009556f631b6ace6816cd",
-        "size": 31861263,
-        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20250221145621.tar.gz",
+        "checksum": "a71e6f7f380af8b1680403a3309aed5bca0143358c76c37bb5ba8177035addb9",
+        "contents_checksum": "7bd83bb8c37a789f879f8499615e9076bc72ab5b1962180d3fdb189e0b3e0128",
+        "size": 31863681,
+        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20250324162232.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7248,8 +7248,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "2.14.1"
+        "build_number": 20250324162232,
+        "version_string": "2.14.2"
       }
     },
     {
@@ -7276,15 +7276,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.6.1"
+        "version_string": "3.7.0"
       }
     },
     {
       "data": {
-        "checksum": "79a24fb7bf4fa373719e0011c165d3cfb6da373ef53d3a3766c821dad9f470b8",
-        "contents_checksum": "812ddcde516ecc6a278af12b7885d5bba0300bacc0d17193d8725ae2e62715a8",
-        "size": 28820544,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250314151217.tar.gz",
+        "checksum": "0cf7dc3546966e448d726a7936408d91932f7a99e54c48869ded2851e5cddbcb",
+        "contents_checksum": "6afeafa47c7a78d6c5613971458b65c83f7eb0fe6fc15d4e406a9a215d3757ec",
+        "size": 29451244,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7309,8 +7309,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250314151217,
-        "version_string": "3.6.1"
+        "build_number": 20250329020432,
+        "version_string": "3.7.0"
       }
     },
     {
@@ -7574,10 +7574,10 @@
     },
     {
       "data": {
-        "checksum": "79f580f7e439a03db7ef5d237e3dbe9beff29312b339f64b9c3a49d3eba17f44",
-        "contents_checksum": "45c7264d5b144dab89a4b112e0a3fa1b05bf24303113964d955c6ca4f28b3870",
-        "size": 59237855,
-        "source": "components/google-cloud-sdk-tests-20250314151217.tar.gz",
+        "checksum": "e5eb7b15ccaecb0f56b0924895032b10df0affcca260705ede8ea194c8f40a5a",
+        "contents_checksum": "0fe99109d49f07efcaad004f770cab9994342a32873d832af2882f20ecb52692",
+        "size": 59380202,
+        "source": "components/google-cloud-sdk-tests-20250329020432.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7595,8 +7595,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250314151217,
-        "version_string": "2025.03.14"
+        "build_number": 20250329020432,
+        "version_string": "2025.03.29"
       }
     }
   ],
@@ -7615,11 +7615,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20250314151217,
+  "revision": 20250329020432,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "515.0.0"
+  "version": "517.0.0"
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index 3e8eeb9958df..cf3afbd89c5b 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -1,27 +1,27 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "515.0.0";
+  version = "517.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-515.0.0-linux-x86_64.tar.gz";
-      sha256 = "0r7a37px6bsglpx6szhqxaz69xn2yhhypi0vaav7nncqjhsl4kmz";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-517.0.0-linux-x86_64.tar.gz";
+      sha256 = "0i3ky92ciy37xxiz9k7n7wfhi66wa380ykk0kpya9ww427wlfh95";
     };
     x86_64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-515.0.0-darwin-x86_64.tar.gz";
-      sha256 = "0afjhybynhgd963vw72rxyhb8gkisay78n4xwvcn9910v8dyjkz7";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-517.0.0-darwin-x86_64.tar.gz";
+      sha256 = "1f7k9yy4vbhgyj1dkm0dk17mcnqgz8kp71fqnqdpwjiwxzn78ppd";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-515.0.0-linux-arm.tar.gz";
-      sha256 = "0wmi3lgv2gd55p8ps0vfvqp5vrn84x27agssbych80qm6vlrm7xv";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-517.0.0-linux-arm.tar.gz";
+      sha256 = "03w5ay0mfzl92n1fpw99ghkspacv5wisah9mh4p0jri08z9qqasl";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-515.0.0-darwin-arm.tar.gz";
-      sha256 = "1x2m84glrz1ccip37kmi9svwmamrjiq000k9jndwfiqxpwyr3c72";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-517.0.0-darwin-arm.tar.gz";
+      sha256 = "1z9z658xkz5dd15jxh9946ahz0rxvb1396vhnnk582dcdj0bsi8i";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-515.0.0-linux-x86.tar.gz";
-      sha256 = "1f7njdffbq16nknkhlpa76ssdpfd3kp2n6g266akiksppwg5hrfb";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-517.0.0-linux-x86.tar.gz";
+      sha256 = "18dh30qad6n6hv0x1zsbg8fmkvw1wiv65b0pz80inrbhsjm67q3l";
     };
   };
 }
