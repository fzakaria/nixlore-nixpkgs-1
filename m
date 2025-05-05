From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rke2_1_32: 1.32.3+rke2r1 -> 1.32.4+rke2r1
Date: Mon, 05 May 2025 12:12:59 +0000
Message-ID: <404354.patch.7dd53319065e@nixpkgs.nixlore.dev>
In-Reply-To: <404354@nixpkgs.nixlore.dev>
References: <404354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404354/commits/7dd53319065ea3f2924e4e143e5cf742173dfb95
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.32.4%2Brke2r1
---
 .../cluster/rke2/1_32/images-versions.json    | 136 +++++++++---------
 .../networking/cluster/rke2/1_32/versions.nix |  14 +-
 2 files changed, 75 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_32/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_32/images-versions.json
index 9a6f699b98d5..4183a2495eac 100644
--- a/pkgs/applications/networking/cluster/rke2/1_32/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_32/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "366067329c363a39a6be97d4c656e99c0635ec6405ee3b646edb5cc8293b112c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "84e0c2e9276d2d8c29da481668e18094dad50156846a8a602d9c44f71a652ac9"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "7414bd697172e552ab5e9e03c372bda45175830e342894cd9e563f7a97e00b83"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "7623bd4906284db04f03868b962f2992037da856ccca7971cf67f79ab5bbf928"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "382befa013b6c54f3f71da9e605f0e43424571d8fb46345f01d14e0839ea8fee"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "8090c010833131600022631524e92a078d29697a8adba52982cffdbed02e5a09"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "19456c1a101869d52cdf80e90511f37819dc6e689ef3866cef5a2bcb5dae7b02"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "f41f4a82c762a157781ac8a30195b071540acefbe4acc9a46bdcde4778d4d266"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "a40740b169ba7aec34429468514020474a42572bed528f5e1116489d82959055"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "23b4c0d8e83c9b769a9d23968627a33835f3099eaea98b60b8ce5adeac1ea265"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "7d7326ccd8fc25005817768fba012e90afc16c7e017931b1305a5545fe3dfad4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "a67f2fc856fd152375ccdd5617c0fec691851e38f9c9db388a4acfbf2a3081a0"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "cc4d0f98a24b073927f400baeb6f48465800a95922d9e0a35dd3a2431d3032ca"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "671c869b35c4a8d2037315d9cb2e7af5025531df7f2650c2ea97df138f38dd62"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "75f217b08f716c37e9ae7f44cfd089a055481e9c949e4086496bee4b49c06fc9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "f3c1344b7c1014cb3fe6304cfe056ae38cb3f9ac57d5c452abc46ed3af44b31b"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "d0a8c10104ef59304914400d6a1b8db34677277fb36514736a966662ea5398a0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "d20f2b666b2420a6dd27cfa5aa707b23e98c519f8f48f6365ac169640cc308db"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "f65f708ef3c5cca7db10e15981c1151c419ed8685d978b988d73773baae68a48"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "80c1edfea308159a5ce567044aaeae4a11193f1b90f032b90bb202704b30b124"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "b53ec98e53a5777f72317abdd4babd9f6b28e42e3e85598cdd464d5527034f64"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "8d3b91062c421b713a4cea7e2d7ad6b13e63bb12aa2d8133a7cd8f663b5e0a89"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "3c9e19a1dc354fbf0d9ec069696acd7948b132b68f426c9a3e0fd4e1a01d2fdf"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "67d02c18b2d105d423f9015c573bb6760be91f7a6b317f731760983566d05cb3"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "e8153376693e466de9601d732487187eea8a1512d11c5a42775f042f940ff791"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "b99e2577ce9d3deaee6e1d722e792dfcfe4a27bf513eceaf8b2d48a6bf78a0ac"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "824f2b42e9c67828df7c33d98d518f6d77ecaae82cd7a33a2788b55b54d83a85"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "887bdbc188c5ecffb71e3744524261ca28bdb1dc00ca065e5d2fe94c5ee261b8"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "d10a37ec1573cfd7bb5e201a7e54a2dac66591de7d5b81062d9a75443ab19d8f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "9a548fe46a5d6b29fa373ee31d4534d1168b16337450308df631bcdf702d1ee9"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "b9305118151cefe643c248a314c73e5e89c98cc7d48c072a1e3f8dc0dc45c9b9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "0ff37e9eb0001640f843a8acf866a8660d88a6923a6eca80918836d494aa43c2"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "5d9721ceb39d454315857b04e73494614f53313ccbfc450da504149336040857"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "2e71588e11b1acbe1a21c5e961167b59ae2f76f710889d32cc559ce5ef587ed7"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "972f09eee4d3b235196eb2e5ffb113e575c0e9b3f708b18c9c4e7dad9be13847"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "bd321db53a886466ef4adc2aae3cb0077224e50b246d2766ae241dce37ebfeb9"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "8d8240574c418cdfeec98f217b1fe265c28fea70b9cb8eb6d14b82aa29f368c3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "de966e93e89dd54304555ac5ec5d6e21cbe67276eec240fc5db85e6407eae3f6"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "5aa010ddd7213341050662e59bfeb1264fd8c5a73ff05119926e95a81fc11055"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "9bf544ba6d116436c39946ec906703114f40e541ec456220e6f6fb7b6fcb2d0d"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "64dc08e0cfd53a6c1629360b1b61800c79df5bb73e5c0d338b7b295c768f59dd"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "ec7f669e15641f10262288bb08cc6b1474ada8065e962aa90bc225afccf7a702"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "6bec961937ddb448e23f2296f19031892ea1511e84f4e55618a223c17d30e41c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "8147ce22d004ffbe13d7f97fd57f0aa7ed44d0dafcde3f8c9cc491d65bdd2a1b"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "cfe1da61b27791b3e539054481caae1348879beb9b8c136d2454efc251772805"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "52d2eb0406da03461c2be1106795923b451c3355dca56bbc9646d2700031a917"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "c7b660e9fd0a5f9b72e8bee2046fa56fa96c6619c188ecb5dd6960f7b9e6fcfb"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "a60b1e52b0cf2d122807284369c59d1eccf34cdc6d6dd5709df2ecca3a670ced"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "3479003417146e9759e12e6182ba89f65049d0cdcf2f8243568f353be8b133ea"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "7e7bb0caee7ad83285bd564b9efa8f01deea983c464a69c25a8c0c26dc54b9da"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "773a93fbc333911be9e1d090c4fb2d955cf97d271465038725f999aef3349338"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "b2eaf2fb23d14ad1ba1ffd06fca1b2da53986aac7674351dd0afdb3200448a4c"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "0bdd2f1d4a50bd5d4f467864d78eaf9949b3959c307723810e0fdfb552dc42ae"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "44eafb1e09f5ffb8537cb59fde3633d43a85fa25bc1486f34b0cb798869c5066"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "279e47d00d114af8ac80dd0fab3723414bd2623939edc4ea57c39a8dab8146b6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "a623b2e9f2d14d1caf7dd8bc11758ba9ff6f2d95dd7a1849a9174344baf0f5c4"
   },
   "images-traefik-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
-    "sha256": "5e0823cfa2dd98005fabfbfc299e453e01f4d2202ddba88df1281dfee2c03673"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
+    "sha256": "612e7d2baa9e2c92520c732de3292203761229eb2f594c9ce2f1c031cd6ea38f"
   },
   "images-traefik-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
-    "sha256": "58c2b4fa7c51e5ed3794fcc44b719b071be0c3909c43eee3262447309da5d631"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
+    "sha256": "9d17f1c94a52b287e59b06d948192399a2f7c38eb6d7834566ddb04e698a0e1f"
   },
   "images-traefik-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
-    "sha256": "5a8bce4b36d32cf3379aced5097c7a518af155a61d382af79d46548f9c3e50cd"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
+    "sha256": "28c202447964aba25a7852f22a543cbc55ecee4720d688ed128ee76651aa1cc2"
   },
   "images-traefik-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
-    "sha256": "c6c6138940350e1cc1e5031fd509956a66f6b3615020a25082489af4c7c0ee5e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
+    "sha256": "3a428c3c9da0641466bc9772376b4247e3fc5e37c408374a17171e82fd5f0e7d"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "ed78e035f96b518e5b4fac85183855c61b969af542c7d0670b1847dd36c8cf6d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "0091322f1aa36b2b55ea486b4a6f1f7b7ec34e5c7f50c98d8c8acd744a42fa88"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.32.3%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "020908204aeb40e64bd7b28281be2c7bb70d2c37d9ecbdbe2d5c01e4e52f77a5"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.32.4%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "18fa21d71124425ed8efd69b3a686931f9932e741a6a295a148a9289eecc9d98"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_32/versions.nix b/pkgs/applications/networking/cluster/rke2/1_32/versions.nix
index 9e7ab6f8d77c..475b85d11c1b 100644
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
+  rke2Version = "1.32.4+rke2r1";
+  rke2Commit = "4e465c0f03edba9a2af3b3c77d09840d3f7681ef";
+  rke2TarballHash = "sha256-xG/x6UjvL7VjLw14k4lduB6ODWUfXs3/z9BWO28BKAM=";
+  rke2VendorHash = "sha256-HYlfM8/X0BFNea1MySoB8JuSCOZW3FVM5FogLfAuj0c=";
+  k8sImageTag = "v1.32.4-rke2r1-build20250423";
+  etcdVersion = "v3.5.21-k3s1-build20250411";
   pauseVersion = "3.6";
   ccmVersion = "v1.32.0-rc3.0.20241220224140-68fbd1a6b543-build20250101";
-  dockerizedVersion = "v1.32.3-rke2r1";
+  dockerizedVersion = "v1.32.4-rke2r1";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
