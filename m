From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] [Backport release-24.11] k3s_1_29: 1.29.12+k3s1 -> 1.29.13+k3s1
Date: Mon, 03 Mar 2025 09:19:14 +0000
Message-ID: <386652.patch.15d910464645@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/15d910464645b77481d8991fda8ab50437e5dc24
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.29.13%2Bk3s1
(cherry picked from commit 36b022d07d45092b812413e6fe284d6fef7057aa)
---
 .../cluster/k3s/1_29/images-versions.json        | 16 ++++++++--------
 .../networking/cluster/k3s/1_29/versions.nix     |  8 ++++----
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_29/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_29/images-versions.json
index 2a2b97c4345c..1bd5d51aa36c 100644
--- a/pkgs/applications/networking/cluster/k3s/1_29/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_29/images-versions.json
@@ -1,18 +1,18 @@
 {
   "airgap-images-amd64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.12%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "0p3d0k4ckzrbd3xd4v9vb8rhw9jcl4ilx9ch94yhf8kxnnblgzyb"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.13%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "0w5fjx52bjnyimzjc9j5ncqm1ryfhw5p8r4fcid1gcb9iy4h3a1v"
   },
   "airgap-images-arm": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.12%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "0j9ajjz201w319gfryx2q7jnmyi8gg805v7jsdmy4xkyl8ki80jw"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.13%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "0jpcqalcdcz6iahp78ihfmivg6m0p79lq6wfz80zmy3yq2jq60qf"
   },
   "airgap-images-arm64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.12%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "1yc1yafr16mli1jk9xc4vgp6q36zk9z5p4rjmdng42dp0j6kvj0w"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.13%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "02fr96y142k8fnisaqs7qhrmq49kwwvr114fh5aqrcv5qrnvdwjz"
   },
   "images-list": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.29.12%2Bk3s1/k3s-images.txt",
-    "sha256": "1gqiaszfw49hsbn7xkkadykaf028vys13ykqvpkqar0f7hwwbja6"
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
