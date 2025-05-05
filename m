From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rke2_1_30: 1.30.11+rke2r1 -> 1.30.12+rke2r1
Date: Mon, 05 May 2025 12:12:57 +0000
Message-ID: <404354.patch.5c03732e385f@nixpkgs.nixlore.dev>
In-Reply-To: <404354@nixpkgs.nixlore.dev>
References: <404354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404354/commits/5c03732e385f6b6661cf529e7f68347b2c17d02a
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.30.12%2Brke2r1
---
 .../cluster/rke2/1_30/images-versions.json    | 136 +++++++++---------
 .../networking/cluster/rke2/1_30/versions.nix |  14 +-
 2 files changed, 75 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_30/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_30/images-versions.json
index f9f2e4641ffb..7031e720f958 100644
--- a/pkgs/applications/networking/cluster/rke2/1_30/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_30/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "7993ac9ba2faead011abdc06ab50842abf124ab260fb666d8e3f02b8e7f127e3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "473371fa43cc4da95ff3aa7249484ed0bd548b60cf98749b49ab59de0142bbd6"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "eecb7dcd5026bbc6e9927fc6c7bf3fc3e882f57006b314e13616fbdb22b6ecca"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "bf99f7a1a6b32ee10cc8e2441649c10cdc06db2ed3700687aca9a4208ad34a87"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "4aeb703f4b4051ca34aa034e933a967e316cc1d061d874ab656c4d6415abebcb"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "abdf8813f73a94236a940709798f9f03de4169bed7b2e8eb07b0e7613c0aae03"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "cd67c5182564ed2db427fa023613a53d84188338760f27efeab8908e4639b13b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "ee01fe358194701a9380c6e40614c500ef80f2ab4a56a728156ce3bccb21ce1b"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "1ba140457141372eaf757cf7a60996343188f53cabb61fc9fd4156a20f2f0245"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "3ffa52d9900be1071f6fbf71235391e3630bfba4b9c3bfbd7ef708ccbf1bd4df"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "ce90fcc460c45a6e3f36d21889c8b658d64dafc51101af86c2e14d0a9f119203"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "f084297507f2e69ffd466ad0a74d11bb0dc3929182d141f9aae26eb7615bc8f8"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "bab5e11c3b5d826fdd494424fda237b15495ffc8383d52c3d35626ef0df6d0d1"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "97f69866d005f7ca6a3c70d3713f77e00b9e2bf69ac087f515b3fdfefb2a3fdb"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "12f1a513d58f7e5f60df5735b77bd950b51413875e3950052f8d35f2c39d5cd2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "da68078d86cdb3e487dc08446482bba4a388f9c7cc591288aee35c806e0e7dd4"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "3c497fccdf586fadba9a737fa430f520448088a770f9f0eaa044bfba332ee06c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "0aa100039ee7cf3836882dd293f46bccedf163a59fd22f3aab973d2a788fddba"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "095d379b88e9b012be66f5f61fd6fc8de9247a9db8d4aed2aa532cf711c67768"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "df748bf465641ab49774985e9d1e4779bb3b6c6c3e20042a20df67151cbf4d1d"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "0adfa32fc377386527bbfa9491538f02e1da8e96cdd53ecf624b99f9776eb817"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "5ec9e697770e0b37fdfb1b07bffdb4eeda361be782346831ceddc10b0ca28336"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "af6c6cd6d3b4171b0df9926f418f15907f63d4ae1447c0c88d214994fd5ae7ce"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "d5fb2a0ae17172e5d70ecd5c4c25bd94eb6bcd19778eb53542243b21b21d5a83"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "55eba7fd7e4d5b30cc4c1702c71776d5e35928a42521cc813672d087af3e66ef"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "4aa1c120fb57947e573a712c6470645c601afd205538f12af4d1f2002c5352b5"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "5b9077b87c28f66e4405d4b9af964d062da7dec9a70c359ca5cd8b74757224fb"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "70f89e6157f1e3f0a13bbe1eff6cf72dc5e2b6a7e8182ea2847cf2b6e5d2dc80"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "5ccfcf9b3842c9ffb8d965e34582b2afdc6004c69f2b134c82a460fd3aa2a113"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "50b17808680945028ec6b3ccb22f3691dcc58407cc32a272293c8bd9089b9a55"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "a023f4d48fb4fbafa91aa3876d676f6ab3abd127fac2304e44685a2400d6d6d7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "32b7e52d642dfe64fddb995ddb0ed04db3d34f79c54c5a3f33ff35b40e25c88c"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "33adefa0c3b50f149aaff7df57a8230b754a603f424169c1542ddfdbbe587120"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "116fc0f810be8cd263c608382eadbfca5ca525a3faf400b4f8c36cd8b5114ce4"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "a2225caa30236c096c65a0c5851e6589f0210fd67869ff28a44e27924473274a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "bac9af7497363984fb23b992dc59653418f4222beab35691a0d96bf26aafd12e"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "20ac728e807a36f2e3f9b36208bb8ad9ef5919e2b8102b03bac08162b40cc777"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "5e69fc9ec529ad903e962d5603b22b7dd6db395a7a90de1d3f80c6cf46a6af59"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "d10f1489a5e0a2e219c4b2f83405e98f28992771394ed462f5c9fe4185361b29"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "31c967cbc54b7e04b8704028fde701d68eaeeabb2f3ce41493eafd26d9d62774"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "5691cd67f3ac5f9335cacaabf94bf5ead3cf7816a46fbc6f2b14817236b7f38e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "6ffebf3f879747c26724c26c9ca93cb77c513772d9fd86a7ad03573a9d9e7687"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "f174710df0079872230f0b69919679767005daad7858c34276ca1bed95c88eb4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "19052e5db5da82dea0045ee1f82a1312edb890ce2d84af24692a6de26465f5eb"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "6f916cb1315ca6e1985e2cd4cc9ea64d5ee667949d693c82c99b8bd242fa57aa"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "0317a9ab279a3b05985abe9034eb2c1447e53ce3d61d005712805c007eb153eb"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "56431730158442f0d78a18c1a481fc0fb2c482e677e296fd45c54a7b16587ae7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "de107a740593f3317769e887d7ca36e6dfcf2ec37797400c439c9fccbedab612"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "880e2ef4894556fedb072eb6b712aafe4a49043a5d32d25a909ccf27e34e544f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "98697062767e398bcb324efe55b2faaee07adf123b21f1d42c9ca445a0592990"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "9fe435e7a1864204b30eb11b7df93c26db96cc818964b150857c8e064140c018"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "b8e255c520c5b5c73aae83b13ce8adf024affb7aa4d2ac66f78544e4386dce37"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "334a1e74320d6784c3b3604c3eadc0639706bf974649f0394a46d0b395bbbd2f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "67f21fbe5ff0afe27b4cc50023904d972b0302fca82713d49cc535a85650952f"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "b8d0c3e00bf59bb1f2207b520c0e52861d6b3b1f10b45d56151b4e5f7dc233ee"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "9714217aea8be26fa54690697072980e100eef5678d66aca4e1b8185cc0e7176"
   },
   "images-traefik-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
-    "sha256": "a40db73b00ce9644e248a9f6f41c2815cf966540baf56da8c67b3014ccdc571f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
+    "sha256": "46b8e7a37d7c9b53607ae61e76535c3b60468a413fed1b955feb79999ab00a31"
   },
   "images-traefik-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
-    "sha256": "9cf68a34212c9f7b466927fd275bab277eb9d8e7c361228986658d2385050452"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
+    "sha256": "2d94269a59d967d5bb5ea9afcfca84c11894a21892d5ef76b8cda46211ba0520"
   },
   "images-traefik-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
-    "sha256": "f1d2b155a18d67f8ef4a643635f7727c2e2b686cd727582d387d288788b3740b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
+    "sha256": "392052a2155a0872e6dd06b28a5573063d36a2e58090bfa4e7d0056f4106b73a"
   },
   "images-traefik-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
-    "sha256": "4555469992095c312d3de159779d69e4d6d407c4c97f3ae9e991cdd8de506816"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
+    "sha256": "1fb7e331f32e59bc0ea2a303d6b90965f8699d069fd294c86d776a5e65a0dd55"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "e1e22a0b222d9cbbb86f19d7eb6d7aca9991176fd4ab778c56c266d71e208507"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "b486c10479cabafb829ed2093872692546472a151a2d8985f6b176cdac1bed8d"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.30.11%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "1627e7b87b5c69cb8697e7b157615ab9e1c8b1f4a6a31091ea68de39d275beb7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.30.12%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "99eb961e77f0f7392127ad9bfcd787046d537c47d1491e3003c17dd3d216433c"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_30/versions.nix b/pkgs/applications/networking/cluster/rke2/1_30/versions.nix
index b3931b2cf623..e0f3039ea36e 100644
--- a/pkgs/applications/networking/cluster/rke2/1_30/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_30/versions.nix
@@ -1,12 +1,12 @@
 {
-  rke2Version = "1.30.11+rke2r1";
-  rke2Commit = "406a7f6db944b045d8d3ba871b2481b2ebb3f68f";
-  rke2TarballHash = "sha256-j3Pp+YYS3j0noJ7K1Ub2tNL5JfQyvVgYVck1TCvQq/w=";
-  rke2VendorHash = "sha256-RiJd4OS0gPICHzcv5brsxwl6FPqlt+HXYWI4xlFXLNU=";
-  k8sImageTag = "v1.30.11-rke2r1-build20250312";
-  etcdVersion = "v3.5.19-k3s1-build20250306";
+  rke2Version = "1.30.12+rke2r1";
+  rke2Commit = "f885aec181ca47674d94d52376438adb504014fe";
+  rke2TarballHash = "sha256-qOdIrC8M4ZLLzF2GEx9Osl5Qs+HQXt8JRdlkLCqR8rE=";
+  rke2VendorHash = "sha256-GLyifHh+fbncRhsN+u7L5CgoOmUJTPuhsSKvtQUNQdQ=";
+  k8sImageTag = "v1.30.12-rke2r1-build20250423";
+  etcdVersion = "v3.5.21-k3s1-build20250411";
   pauseVersion = "3.6";
   ccmVersion = "v1.30.6-0.20241016053533-5ec454f50e7a-build20241016";
-  dockerizedVersion = "v1.30.11-rke2r1";
+  dockerizedVersion = "v1.30.12-rke2r1";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
