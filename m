From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rke2_1_31: 1.31.7+rke2r1 -> 1.31.8+rke2r1
Date: Mon, 05 May 2025 12:12:58 +0000
Message-ID: <404354.patch.b6103b61b8bf@nixpkgs.nixlore.dev>
In-Reply-To: <404354@nixpkgs.nixlore.dev>
References: <404354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404354/commits/b6103b61b8bf24e2c339df139d0845f439f0316b
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.31.8%2Brke2r1
---
 .../cluster/rke2/1_31/images-versions.json    | 136 +++++++++---------
 .../networking/cluster/rke2/1_31/versions.nix |  14 +-
 2 files changed, 75 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_31/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_31/images-versions.json
index 32a3d7e79b02..ce4ff0451111 100644
--- a/pkgs/applications/networking/cluster/rke2/1_31/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_31/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "6c788fede718e2956300456d0ef613ed6580ed2c23676082abb2afb3684d46d0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "451444f314bc6550f2a82c2d2b47125f9048c347726157cbea7a77b31457e600"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "1ee8177930320a5e5d66a92d22ccff04afad0f096f255023ff927f3e950e94b8"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "f985dc9fffc90d4323b06316ee13ed5fc656fb16fba31a646b6b0ef2cc6a2291"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "e6b2f7f8e21bd5a13058d60b63382227e3f79d721c25be162efca1a09de911cf"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "91d4877bf070b4efd2e308846991977bac5ab127d5e5e0bbcfc10e101f7727f7"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "18be964446d39f08a492823fcb8c0d1a0a4c7c22f8f396ad701580cc9e8a78d3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "8ae9ed7d0066123075ad5d4deb038959bd9ac74ef1f80e850acb077932ffeb8a"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "979c17a92e20bf0f003182529a509b6ac705cd1b4f4d37a9241631d1ca94c711"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "8394c7807be79a19cc667ce51ca394c64666a634dc2474fcfec85cd7388a364e"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "de92213addb8bd49a34a53ad60e740e6d34f728fb82c0e6bc8f0e71669c82b0c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "4bb4f0a46707f6aebea56124d947ee206ded82a83830ab2e4fbc29a42b1ef3bf"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "f3416d8358e466b6bacc7a9a540531a0d17f24e27a96c3d34ea1a4bb8a44a439"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "da56f83950aa6ab185cdb9780795a336dd57ca6981cba9f9cd8ec238afd75cb5"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "bb1342a2d11109f645ea42d98e26d9a916a98aa9935254b12f45eb4156708450"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "a0c0241753c1756e56afa06d91a68d5265cd0efad783365ecb3955c8e43233be"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "c62954631ad1b2f0bb266195f56fbb5f175a33cd8bd6ae1ab31f526bc6f435f6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "e66d1d0e8c7940038b2996c33a7e0ada7071ff98c6e065d52c9a0a733c1e19d1"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "21b00f62e907a17896c32f115faa11e65f49e0bdc22cf589dd5e17880a1481cf"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "68620276c9856b0c6801dd4365656ff0e9b1f5c876693e8d77722ab5f2c13dfc"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "df0fb3a5dd341b7cc62a993fc22bf1e379761a9f50117d064322f61049df1506"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "c6fb30fe00b1563be74a4c99bacd296bc5ebc2a52bdf90165b50e4ac5244bd93"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "aeba65039851a7454670d6645027fcd511f63302da67a07cec1067ac7ec9f070"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "f645f5343d70fdb650a74c65c96628d65caf765f1f3e13faf7863eeb28d112dc"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "47735438a076be0aa2db843d4af903395c0ca542e94b8ef4480fd401f756d596"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "6b8a9714dc8288f5cf35bd3e4d06b7a4fb06337aed5a8ba8a729dceb180569ce"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "b622e068c6102b437b57ffd921b565e8c0edace396e468324263477bdeed54c0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "74a23026d65c334e42a08ced4f98972985c5c1ecf3070fd89a5f36f4af3ed633"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "0e4ab1ff25eb8d3611180be0aef7c3b06294cfae81298dec69629335346d69f0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "60d5012bde3f6e9dbbfe7148c81f5f8206fca04707db602e2c0919cd3fe69378"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "3d94593d3b6cc35f9e723cbfd1540cafb6842d1b7eb66c42785952746def1bc3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "f2aee076747a70a1bd0b6268371d42c7723906081b7dcebedd206ab2408f140b"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "6202ccfeaf210273c87ffcf0bb4ccd2832ba6b5f9ef7c0cb3bd38530d3f379cf"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "7c0bb8bbda24cfcd13e1980ecfb648a68e3443b5a4f1edb868bda7a695d62382"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "204d7d7855fa404cb93c1ed553934edd91876ddf4e8a793ed809be1ffe8a252c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "e9bfdca51068427e1595623fbbb8c7db44145a286c2a315f19974089edf46314"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "72a377849fc0ecd84df2542b2420a18cf4aa1dfbe2e71a4855369bae8bdfc8ad"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "35a451ca64092af0a3f63ed257ba34bdb06b09a3fd4fea2c9f200b61b40792dc"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "eb4bee33ce6dc54c8e8d08e742cfc3f0c34c8774a3f1666fdf3ee01878beff69"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "496d2729033d0a2b662ca30b6a55576c43f25d7f602220252704ebe558a61a74"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "a15bea59d65068ee778557ee5a363e922d3165bda7de092d0ab67e16a21d0202"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "41cc55bfc80b627964fae5556b04dea21efbd0fe89a8547ddfe6cb399a2f085f"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "eee0abfc075c7666c4b736a9cf613652fe8b0cc51c663c1e857219a85ea8f411"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "9f4c2fbde302fc09df96d6e2dee0ef847d9c0366e854d2b6e2e7701ece956c47"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "54dee049476dc85087931639ade92d40ca56268bd7e5ddf75d6864ffb654b081"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "56d56f977a7118dfc4580fe2e8950bdebab4e901de802bd7b5309ea24de359be"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "81fca62544f6bbd3f38b3db704f9136099e3291adae51f2adf050b4516e75a43"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "cbf6832bfe88c39ce14d2f604d27afee4c3a9bcb8705b68d71a182ff51528a3f"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "2fb7b1c3aabf06b976b66964c51abb48a81610de88cfa1bc35363c8051c53251"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "742e8c912dd02bd515c61e1709a3ed4b78e881cc0937aad424a76b6310040cd2"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "92e0f1d15116012f7e3582f49dcd1c405e02f3b701b96c7b9cd185b78802583d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "ecb2cc75e27ed506b7242cbff096015cef0bb33d5edf4b2baf28b168530609a1"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "00e14b3c69e1238ba748ff780920d8250a14f370f1784687dd0a1c7f4cc45cd2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "4d00d1a8cd75eedc3f6635e4c44d538f5cb734710c4176ed14a4166bf6548a5b"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "379744d9011a9090ad950fae557770751b1f0c9927fb8a9a0a4c7aa0d937ce62"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "5d90cf9fba7b44c4e8cfda3e3770f433462cb27b218181bd0699c83567c871a0"
   },
   "images-traefik-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
-    "sha256": "84baaa5cab336e8d160d1118eb8b9a17dd486d9f62ccffee7ff483d8ecc57b2c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
+    "sha256": "5ff1ec7945944c71c44b279f87a39590f24befc47cb8feb3a9d28c24893e1577"
   },
   "images-traefik-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
-    "sha256": "a976b4ec4d6670ad644dcea521dff5ba0acac5adb4cc5d382575f563a9cda133"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
+    "sha256": "06d977a3c61a160f1183aafeacb0afae8ac09103c8e46407001faa3750a856ac"
   },
   "images-traefik-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
-    "sha256": "7d8e0df702e0cf70cc043e193cc333a6d7751cc6181e8461f79e740ff64b1650"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
+    "sha256": "d34456411cb83537d266b06356f7f43ec6c9e0cc0dd9eae6b5cab039ce6e5e96"
   },
   "images-traefik-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
-    "sha256": "01de699c30c0de147129610f879928d4a395b226191e5e18522b2fe2ae788d38"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
+    "sha256": "98ac387bec77dcf7fa477422a85a437dc69bb9f9ad913a13a8fa66792955efed"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "57278b09ea6bc4d5ca0c159110c26ff45c07da8f4782183e435df5dab37f2717"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "cdffbc8f69d735c6a3786b445c5acbefec48aa74c133e288f4b0946a92e8ebf2"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "889c1d37331c2543e07ef0b8ccf6c2391c48e5c3cff340b63dff5ab3da197cf9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.8%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "6bf700b0398b6639db45f0ef443b476f2303b1091e1b36d0eb4e04a5aa596f0b"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_31/versions.nix b/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
index 5131d0dcbb9e..efed4636bcf1 100644
--- a/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
@@ -1,12 +1,12 @@
 {
-  rke2Version = "1.31.7+rke2r1";
-  rke2Commit = "7b18bda1c5ec1e110cec206f9163f6aba3a2154d";
-  rke2TarballHash = "sha256-u7U5eGLTrm1mxatl3v4iCBzw/Rin8wlndSs/OKLWtiw=";
-  rke2VendorHash = "sha256-UiFpAZHic2GVvdW4RDJxH2j5N2x8ec43YFfvBDR4fyM=";
-  k8sImageTag = "v1.31.7-rke2r1-build20250312";
-  etcdVersion = "v3.5.19-k3s1-build20250306";
+  rke2Version = "1.31.8+rke2r1";
+  rke2Commit = "f598b218a6f58bd566d6d757a352efb8260de42e";
+  rke2TarballHash = "sha256-RwgIE2l0e6WYI6CLYwwdPFzcjKwUpr5NcQ5eFctZBYc=";
+  rke2VendorHash = "sha256-PwNzAA+1qWw8me3SXI+97B/c6qo2QsE/5n+3uPUVLCM=";
+  k8sImageTag = "v1.31.8-rke2r1-build20250423";
+  etcdVersion = "v3.5.21-k3s1-build20250411";
   pauseVersion = "3.6";
   ccmVersion = "v1.31.2-0.20241016053446-0955fa330f90-build20241016";
-  dockerizedVersion = "v1.31.7-rke2r1";
+  dockerizedVersion = "v1.31.8-rke2r1";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
