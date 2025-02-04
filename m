From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s_1_29: 1.29.12+k3s1 -> 1.29.13+k3s1
Date: Tue, 04 Feb 2025 18:02:29 +0000
Message-ID: <379386.patch.36b022d07d45@nixpkgs.nixlore.dev>
In-Reply-To: <379386@nixpkgs.nixlore.dev>
References: <379386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379386/commits/36b022d07d45092b812413e6fe284d6fef7057aa
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.29.13%2Bk3s1
---
 .../cluster/k3s/1_29/images-versions.json        | 16 ++++++++--------
 .../networking/cluster/k3s/1_29/versions.nix     |  8 ++++----
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_29/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_29/images-versions.json
index f040e078905d..1bd5d51aa36c 100644
--- a/pkgs/applications/networking/cluster/k3s/1_29/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_29/images-versions.json
@@ -1,18 +1,18 @@
 {
   "airgap-images-amd64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.12%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "cbff4797b57d22073d4990a54e23a14c260e335a3b6dd2fa682bffc9c8046d5c"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.13%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "0w5fjx52bjnyimzjc9j5ncqm1ryfhw5p8r4fcid1gcb9iy4h3a1v"
   },
   "airgap-images-arm": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.12%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "5c021427a27e76e26bd3f2ec02d07b28fa6ae5c1a2fbec5e0a830720be942a49"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.13%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "0jpcqalcdcz6iahp78ihfmivg6m0p79lq6wfz80zmy3yq2jq60qf"
   },
   "airgap-images-arm64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.12%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "1cc83d8d04b709f26cab32935b7e9adf0c6ceedb84f5346588b49a909df281f9"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.13%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "02fr96y142k8fnisaqs7qhrmq49kwwvr114fh5aqrcv5qrnvdwjz"
   },
   "images-list": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.12%2Bk3s1/k3s-images.txt",
-    "sha256": "46c9c5393c0e6485e7dd78fa11b4df4800a7a66f6ace7eecd23011eebe5611bf"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.13%2Bk3s1/k3s-images.txt",
+    "sha256": "08qxykq9aylfgm24g8ybki62r2sdzvnmv72pan4i2nn0js93nnk9"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_29/versions.nix b/pkgs/applications/networking/cluster/k3s/1_29/versions.nix
index 4d72e3c1e725..5bdeb8894ced 100644
--- a/pkgs/applications/networking/cluster/k3s/1_29/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_29/versions.nix
@@ -1,8 +1,8 @@
 {
-  k3sVersion = "1.29.12+k3s1";
-  k3sCommit = "ab3818c6169fb022c1fb74b8646d8d724a0f6030";
-  k3sRepoSha256 = "10lmva3wwpzymm5lf65gg7ixbz5vdbpagb1ghbc4r8v50ack0cvf";
-  k3sVendorHash = "sha256-s49GPwMPkF38NTj/aZ1aMliT/Msa1BMS9fmfqcp0//s=";
+  k3sVersion = "1.29.13+k3s1";
+  k3sCommit = "d70d0589c278a77b818c28e6287ab1f95cfce436";
+  k3sRepoSha256 = "148cc066gcbzjqcnp92gfhmjifzgm3p641l5zv6gyw4zhk9lyq22";
+  k3sVendorHash = "sha256-EiaqK20lxa1QcAv6bdTBmuQ/1nNK9t+C09+cvznrtYk=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
   k3sRootVersion = "0.14.1";
