From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2_1_31: 1.31.7+rke2r1 -> 1.31.9+rke2r1
Date: Wed, 04 Jun 2025 15:31:08 +0000
Message-ID: <413948.patch.be59647fe84e@nixpkgs.nixlore.dev>
In-Reply-To: <413948@nixpkgs.nixlore.dev>
References: <413948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413948/commits/be59647fe84e6285249630e6b4956ef9b74ca3c2
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.31.9%2Brke2r1
---
 .../cluster/rke2/1_31/images-versions.json    | 136 +++++++++---------
 .../networking/cluster/rke2/1_31/versions.nix |  14 +-
 2 files changed, 75 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_31/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_31/images-versions.json
index 32a3d7e79b02..74e15ee26a9c 100644
--- a/pkgs/applications/networking/cluster/rke2/1_31/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_31/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "6c788fede718e2956300456d0ef613ed6580ed2c23676082abb2afb3684d46d0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "f187e280e5ebcb771e556d9108fe8092a24e7f8d1914951a01c7bb86abc6831f"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "1ee8177930320a5e5d66a92d22ccff04afad0f096f255023ff927f3e950e94b8"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "1b9d30288ae88edf5e7d9467d14f02c5f9ab79980db3d9c56d5107587c50c79e"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "e6b2f7f8e21bd5a13058d60b63382227e3f79d721c25be162efca1a09de911cf"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "629107613b124fee704d4649a146b24a397ec1dad6b5645e6103b1a5937f700e"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "18be964446d39f08a492823fcb8c0d1a0a4c7c22f8f396ad701580cc9e8a78d3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "cb6650bdfa1a93e1dca8ef537d709b4afad3ef5f0e2c5a9f8e9c86ae4d7e98d5"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "979c17a92e20bf0f003182529a509b6ac705cd1b4f4d37a9241631d1ca94c711"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "0c80e23192e6a54c62fac9a33208a9ba5d68c3059dda05a70094dbb7417606a8"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "de92213addb8bd49a34a53ad60e740e6d34f728fb82c0e6bc8f0e71669c82b0c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "8549920e8a0094cb693694ec31b8497563775bfa0bd4e8f58e545a94a4aa5ac7"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "f3416d8358e466b6bacc7a9a540531a0d17f24e27a96c3d34ea1a4bb8a44a439"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "f72df8ebf9807e8ff4fb7b2a1905ba3757d4dac97d61a98387ef6a4f38b9d0fa"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "bb1342a2d11109f645ea42d98e26d9a916a98aa9935254b12f45eb4156708450"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "8e04adc6639830ebe6eb6a4e9893612376e5ab1ff5bdaa1fafd1594aa4c5b012"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "c62954631ad1b2f0bb266195f56fbb5f175a33cd8bd6ae1ab31f526bc6f435f6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "93461abcc3fc6ed46174d72e87a087744a7aa6e6cad2dcbf1ffc97c7b2463f4b"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "21b00f62e907a17896c32f115faa11e65f49e0bdc22cf589dd5e17880a1481cf"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "8452d0697869e9e5ab4feada1eea73d04bab53047d5aaf5c404cb76ed9cd741f"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "df0fb3a5dd341b7cc62a993fc22bf1e379761a9f50117d064322f61049df1506"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "243371a123c9e6e1d9ba65606764af80180762982d99e33a904ab5d0f0023386"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "aeba65039851a7454670d6645027fcd511f63302da67a07cec1067ac7ec9f070"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "77bc5b5f21c10ae4335b511c87566aac119085e5034d6e87623ae4c3590e627b"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "47735438a076be0aa2db843d4af903395c0ca542e94b8ef4480fd401f756d596"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "a2ed9e297c122ee1044a763f0293ead57e2e8ba44bb51ae79d26e2f1859e3d56"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "b622e068c6102b437b57ffd921b565e8c0edace396e468324263477bdeed54c0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "e92e8a62239c0e3a4b8e81aadce7df37b3d082a249550e52b549f175058271f9"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "0e4ab1ff25eb8d3611180be0aef7c3b06294cfae81298dec69629335346d69f0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "6f09a0a5895a90802ad78b6e229e67d17c3af2a11e0baaf044aefd1d6e015d17"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "3d94593d3b6cc35f9e723cbfd1540cafb6842d1b7eb66c42785952746def1bc3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "439d6a0eb2d54df228099919b5d7f0047bcdd74e12b74a376ea6816db7060622"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "6202ccfeaf210273c87ffcf0bb4ccd2832ba6b5f9ef7c0cb3bd38530d3f379cf"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "9fb51f71cc5d1dda6082687935386b95158b1d24028f32ab35ea074c851c1cf8"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "204d7d7855fa404cb93c1ed553934edd91876ddf4e8a793ed809be1ffe8a252c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "45ee337788384ec8375602450418e89531a6f520cbf231a2c61d7ceb6807aced"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "72a377849fc0ecd84df2542b2420a18cf4aa1dfbe2e71a4855369bae8bdfc8ad"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "5c1fd58d7889428120736e32f5ad5181d318b71c2267c4644f8b5661ad212d0d"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "eb4bee33ce6dc54c8e8d08e742cfc3f0c34c8774a3f1666fdf3ee01878beff69"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "4613723ceccc29b18768e7dc58aa7d05f8a03a2ff4eccaf473e5c0758698e32e"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "a15bea59d65068ee778557ee5a363e922d3165bda7de092d0ab67e16a21d0202"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "b09cf855a8ee2684086c2e4d70ac522c58ca796b3c1a0487b515b353ae93fe03"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "eee0abfc075c7666c4b736a9cf613652fe8b0cc51c663c1e857219a85ea8f411"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "1679e82d28b014311a36d1f1a2231085e5eb1efa589863662ca0ea6247dadcdb"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "54dee049476dc85087931639ade92d40ca56268bd7e5ddf75d6864ffb654b081"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "cf257b347e18dae9733641bb5b9651162beca57de2e1093f76bb42a41603837b"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "81fca62544f6bbd3f38b3db704f9136099e3291adae51f2adf050b4516e75a43"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "21ba0387345f3cb8e645e1efca79abc139d1960630b574ec5d1d9ed2d73b8451"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "2fb7b1c3aabf06b976b66964c51abb48a81610de88cfa1bc35363c8051c53251"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "08c502ac5721fb69a55a35f52bbf885b2d6b71e1f54cebeedc257b30b63a545a"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "92e0f1d15116012f7e3582f49dcd1c405e02f3b701b96c7b9cd185b78802583d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "0c9d4e6f41cf6f0ab416715bc4e48584b50a720b5e178c0d7ee4b6d2906cfd29"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "00e14b3c69e1238ba748ff780920d8250a14f370f1784687dd0a1c7f4cc45cd2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "67db7a3431a89e35fa480048690d3000aa668a82a93df1d85430e604e311532f"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "379744d9011a9090ad950fae557770751b1f0c9927fb8a9a0a4c7aa0d937ce62"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "2ade2225d3696ba7d9e00b65e61778c98730850da3bed0d5c20af216e40f9510"
   },
   "images-traefik-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
-    "sha256": "84baaa5cab336e8d160d1118eb8b9a17dd486d9f62ccffee7ff483d8ecc57b2c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
+    "sha256": "24b739bd44a3a46c643ba6f912684de04348a851627959c2e9da07e1d1dea9bb"
   },
   "images-traefik-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
-    "sha256": "a976b4ec4d6670ad644dcea521dff5ba0acac5adb4cc5d382575f563a9cda133"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
+    "sha256": "291d2da1048d4be0f30e223e4125a557705a511c99a7f69f1f0dd41f24599830"
   },
   "images-traefik-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
-    "sha256": "7d8e0df702e0cf70cc043e193cc333a6d7751cc6181e8461f79e740ff64b1650"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
+    "sha256": "bc3911e9288ae7dc6bf37a13c125bc811ade3769c07b757c758f15362f2e6fea"
   },
   "images-traefik-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
-    "sha256": "01de699c30c0de147129610f879928d4a395b226191e5e18522b2fe2ae788d38"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
+    "sha256": "7c4f0edf5079219875170017f99f4950a2e5bc6ebfa03e9760adfd406e4ae1f4"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "57278b09ea6bc4d5ca0c159110c26ff45c07da8f4782183e435df5dab37f2717"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "d4a6bd0eaf9028e92f32d40a0d0d767e8c386cf8c04cf5c5b430df643907dd2a"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.31.7%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "889c1d37331c2543e07ef0b8ccf6c2391c48e5c3cff340b63dff5ab3da197cf9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.31.9%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "74b9297378fbb3542366f50656fa1f6923c27ef69ce0b16391b316dd06dbd013"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_31/versions.nix b/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
index 5131d0dcbb9e..e70a67c5f760 100644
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
+  rke2Version = "1.31.9+rke2r1";
+  rke2Commit = "bfd6faa5c0423e3260e2f8b99d59c07b0982a74d";
+  rke2TarballHash = "sha256-9XbOAFkmQ2UnADAZ0onu7molUlXxPt+FejbEo9qokOE=";
+  rke2VendorHash = "sha256-XkMran1JjgUp6dtvN/XrruMrawPnS5USf+hc5dKeRc0=";
+  k8sImageTag = "v1.31.9-rke2r1-build20250515";
+  etcdVersion = "v3.5.21-k3s1-build20250411";
   pauseVersion = "3.6";
   ccmVersion = "v1.31.2-0.20241016053446-0955fa330f90-build20241016";
-  dockerizedVersion = "v1.31.7-rke2r1";
+  dockerizedVersion = "v1.31.9-rke2r1";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
