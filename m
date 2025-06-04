From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2_1_32: 1.32.3+rke2r1 -> 1.32.5+rke2r1
Date: Wed, 04 Jun 2025 15:31:25 +0000
Message-ID: <413949.patch.7fdf6f11141a@nixpkgs.nixlore.dev>
In-Reply-To: <413949@nixpkgs.nixlore.dev>
References: <413949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413949/commits/7fdf6f11141ac48c225c9800b0c1ca0800241a4f
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.32.5%2Brke2r1
---
 .../cluster/rke2/1_32/images-versions.json    | 136 +++++++++---------
 .../networking/cluster/rke2/1_32/versions.nix |  14 +-
 .../networking/cluster/rke2/default.nix       |   2 +-
 3 files changed, 76 insertions(+), 76 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_32/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_32/images-versions.json
index 9a6f699b98d5..e2e564c8e57e 100644
--- a/pkgs/applications/networking/cluster/rke2/1_32/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_32/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "366067329c363a39a6be97d4c656e99c0635ec6405ee3b646edb5cc8293b112c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "8ecd0ec44b93c6d3713e7921252d35c7c9e66a7683d8db15fe896d86a78e9620"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "7414bd697172e552ab5e9e03c372bda45175830e342894cd9e563f7a97e00b83"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "e44b8240cf9f55d2343859b50136bfafa2bec345e420db9d59270db1c90a06a5"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "382befa013b6c54f3f71da9e605f0e43424571d8fb46345f01d14e0839ea8fee"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "ea485aaae4903aebe3e353a62aa52ea438bca8ee7f66120c9fce5e1a203a414d"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "19456c1a101869d52cdf80e90511f37819dc6e689ef3866cef5a2bcb5dae7b02"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "fa1f3fb1677303f4ea10b87a7825f670d09cd46a71f2aa4bf66055f3c942aafc"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "a40740b169ba7aec34429468514020474a42572bed528f5e1116489d82959055"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "7e8c6d584c6d7601fdcadc78743e951fc8a2e6c10ea9fe147d6f4b56ee547ed5"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "7d7326ccd8fc25005817768fba012e90afc16c7e017931b1305a5545fe3dfad4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "d77c3838ccc34ca6bd03fc899db6bb4bd6a0b4744752d64eae53ccfa43101d92"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "cc4d0f98a24b073927f400baeb6f48465800a95922d9e0a35dd3a2431d3032ca"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "50e14d9f6b5aea5bce088963cea718345896c2f18274242ac9baa4e832b5dfd9"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "75f217b08f716c37e9ae7f44cfd089a055481e9c949e4086496bee4b49c06fc9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "d521e9286cab912d8665ab502a596c14ef2e790e7b229477dacc25c2c8090f2c"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "d0a8c10104ef59304914400d6a1b8db34677277fb36514736a966662ea5398a0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "62387104c43708b41dcf1fbad9e7b97b37bd41831f8cfdd6635a833944bb16a5"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "f65f708ef3c5cca7db10e15981c1151c419ed8685d978b988d73773baae68a48"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "5981a819a3a5f6e34aa9c49fd0a8821d5f5b70019e3bca462a7e105397d2d1b1"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "b53ec98e53a5777f72317abdd4babd9f6b28e42e3e85598cdd464d5527034f64"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "146277dbb1e5b944a4a6fe1f239e9a3d1dd287a638a259f59a5b5a7396e72f12"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "3c9e19a1dc354fbf0d9ec069696acd7948b132b68f426c9a3e0fd4e1a01d2fdf"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "39bed51d3b763d7ca2673f582ea951f9cbb41647566da5f7bdeb3f6f04a4569a"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "e8153376693e466de9601d732487187eea8a1512d11c5a42775f042f940ff791"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "813fd791a2a990f62e95900a1ea312746469d41f89683fced1fda069b72604a0"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "824f2b42e9c67828df7c33d98d518f6d77ecaae82cd7a33a2788b55b54d83a85"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "8cbe4ff5765a2fc35de039e43dd246c48bc8b307e363ecc99e21d6f444eaafcf"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "d10a37ec1573cfd7bb5e201a7e54a2dac66591de7d5b81062d9a75443ab19d8f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "9874bda98fc04c65939d5c32fef1ca6c9a5fe86ae3c2427714e2c3ab61d5db3d"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "b9305118151cefe643c248a314c73e5e89c98cc7d48c072a1e3f8dc0dc45c9b9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "86843bb3d7a88db3c718a8fdf91e148dbe125b920fe6126e1326bb5c71fd5943"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "5d9721ceb39d454315857b04e73494614f53313ccbfc450da504149336040857"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "1f05fd0ba147f04a1cb02f6a37ab62b25000344d309bf84523665449a9bbe0d1"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "972f09eee4d3b235196eb2e5ffb113e575c0e9b3f708b18c9c4e7dad9be13847"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "e81c2eeeaa863827d29f0cd2927e483cf14e20c7d9dc9db5273db8019f64cfe7"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "8d8240574c418cdfeec98f217b1fe265c28fea70b9cb8eb6d14b82aa29f368c3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "51fb4beee80da0986a6f2a8092e02e92f9559219df5677324e5f37a2696fa12f"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "5aa010ddd7213341050662e59bfeb1264fd8c5a73ff05119926e95a81fc11055"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "b242e77d0686d35dd739e1bc2ebc636c018b4e9188232b6b11998e5604332bae"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "64dc08e0cfd53a6c1629360b1b61800c79df5bb73e5c0d338b7b295c768f59dd"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "dd087e797ab03de82e6cfad08ae7855e98582b054c14304250ef9d9149213455"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "6bec961937ddb448e23f2296f19031892ea1511e84f4e55618a223c17d30e41c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "2e62424a47683830ac1dc025fdc84332de137003db43e33ded72e062975672f9"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "cfe1da61b27791b3e539054481caae1348879beb9b8c136d2454efc251772805"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "c692c6c32cdca4b2faffce1f978ceb004133e0b089c0dbbb1dbd41f1db29832f"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "c7b660e9fd0a5f9b72e8bee2046fa56fa96c6619c188ecb5dd6960f7b9e6fcfb"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "0fbc975b1e69569fb0d0645383321890da71ab9ea72347af71e0aff36aa0d2e0"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "3479003417146e9759e12e6182ba89f65049d0cdcf2f8243568f353be8b133ea"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "2501ff652ede366663fbac8370d97767437e38c104f03ebfa659c04bf23f6707"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "773a93fbc333911be9e1d090c4fb2d955cf97d271465038725f999aef3349338"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "c07b199f952e3cc292d1b00f3483f67f5184e116b59f6761effba74758b2381b"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "0bdd2f1d4a50bd5d4f467864d78eaf9949b3959c307723810e0fdfb552dc42ae"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "5f2ae8ec7b105b19a7d3acfdcc17a1b6be063b15572237a3c76006cbd8c441a9"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "279e47d00d114af8ac80dd0fab3723414bd2623939edc4ea57c39a8dab8146b6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "40f0d3b732ada717efb24b9a208b1a99bb79284925d27d9f68dd7742d176a1c6"
   },
   "images-traefik-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
-    "sha256": "5e0823cfa2dd98005fabfbfc299e453e01f4d2202ddba88df1281dfee2c03673"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
+    "sha256": "5ebea046c868dbaeb19c4295f8632f0e182d80c4fc8f1524458321f5fdd5f4bb"
   },
   "images-traefik-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
-    "sha256": "58c2b4fa7c51e5ed3794fcc44b719b071be0c3909c43eee3262447309da5d631"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
+    "sha256": "f49eebf021a0417de9ed0121838823c24d9962969b679756e38152c6e914681b"
   },
   "images-traefik-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
-    "sha256": "5a8bce4b36d32cf3379aced5097c7a518af155a61d382af79d46548f9c3e50cd"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
+    "sha256": "2ac37c22df8a5ad8b5e65af9aba1ceec599d2505b134872eaa14bc579403037d"
   },
   "images-traefik-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
-    "sha256": "c6c6138940350e1cc1e5031fd509956a66f6b3615020a25082489af4c7c0ee5e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
+    "sha256": "6ad3657336be91861a56495d8d4198634b58b606c185123ca1ca5bac52d0b755"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "ed78e035f96b518e5b4fac85183855c61b969af542c7d0670b1847dd36c8cf6d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "b7a81d9e7c89889fd15a733314530635d060f9a312aaa9bad8fbb5c7d7abdd70"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "020908204aeb40e64bd7b28281be2c7bb70d2c37d9ecbdbe2d5c01e4e52f77a5"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.5%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "d303a57ba0c9ca31a9a3034f7fa67ee6fa88414f195d1aaa086606d367be6856"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_32/versions.nix b/pkgs/applications/networking/cluster/rke2/1_32/versions.nix
index 9e7ab6f8d77c..39eb6204a76e 100644
--- a/pkgs/applications/networking/cluster/rke2/1_32/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_32/versions.nix
@@ -1,12 +1,12 @@
 {
-  rke2Version = "1.32.3+rke2r1";
-  rke2Commit = "18005e93ee0b015b78be47cf6515ae6d3a9afd55";
-  rke2TarballHash = "sha256-rDqSq38WoNN+9dMPTg/iteqkfX/pnlRtzt1HmhkAbRI=";
-  rke2VendorHash = "sha256-GwwNXW4JmhvO47V9SysOiKTfK2z55PkWpTDUE2qJgpA=";
-  k8sImageTag = "v1.32.3-rke2r1-build20250312";
-  etcdVersion = "v3.5.19-k3s1-build20250306";
+  rke2Version = "1.32.5+rke2r1";
+  rke2Commit = "96e5d2054ec1ecbe9799514eddbeab58579b93e5";
+  rke2TarballHash = "sha256-GoY1gG5O3F5o6tQFk9RyNhInQwgKQBcyyM3tMZUw2As=";
+  rke2VendorHash = "sha256-d8YTRyFse6ZYLeX2PxL08j4ZNZEh70Czq/Elt6ER234=";
+  k8sImageTag = "v1.32.5-rke2r1-build20250515";
+  etcdVersion = "v3.5.21-k3s1-build20250411";
   pauseVersion = "3.6";
   ccmVersion = "v1.32.0-rc3.0.20241220224140-68fbd1a6b543-build20250101";
-  dockerizedVersion = "v1.32.3-rke2r1";
+  dockerizedVersion = "v1.32.5-rke2r1";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 264770a242af..7b73871400d3 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -46,6 +46,6 @@ rec {
   ) extraArgs;
 
   # Automatically set by update script
-  rke2_stable = rke2_1_31;
+  rke2_stable = rke2_1_32;
   rke2_latest = rke2_1_32;
 }
