From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s_1_30: 1.30.9 -> 1.30.10
Date: Fri, 28 Feb 2025 21:10:13 +0000
Message-ID: <385901.patch.eb81b213a54e@nixpkgs.nixlore.dev>
In-Reply-To: <385901@nixpkgs.nixlore.dev>
References: <385901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385901/commits/eb81b213a54ef25e260acb5e500ee29edc5b7001
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.30.10%2Bk3s1
(cherry picked from commit 4c50ac6dfb832e0859b467a47bde3c59dac8cdc7)
---
 .../cluster/k3s/1_30/images-versions.json        | 16 ++++++++--------
 .../networking/cluster/k3s/1_30/versions.nix     |  8 ++++----
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json
index f7642b306631..846df8289f7e 100644
--- a/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json
@@ -1,18 +1,18 @@
 {
   "airgap-images-amd64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.9%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "188l3alldwqmd61130c4kmzz2yipzqcv701cxlixlmma4d5vwr0m"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.10%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "a467622184402c9a59cfcee596237120fb138bb65d781741592164c09ae64618"
   },
   "airgap-images-arm": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.9%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "0jm91s1v30sshp4b4qqk620whx7gv0pis42rgvw4xf7j4c9770rk"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.10%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "8d830cca9fc2afe38580ddb8f7a3051c4b8b3d18e9c5f8ba67edd777097b1312"
   },
   "airgap-images-arm64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.9%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "1xfz7dr6gb8mnkk5mpi8q0b6pqhf9ns2mvcslawagi742fhsml35"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.10%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "c974d269a8f4220ec7cd86a4878bf8b7a66e7f30ff23cd3fbbd6c0662dc26094"
   },
   "images-list": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.9%2Bk3s1/k3s-images.txt",
-    "sha256": "08qxykq9aylfgm24g8ybki62r2sdzvnmv72pan4i2nn0js93nnk9"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.10%2Bk3s1/k3s-images.txt",
+    "sha256": "ca328934c0bb1d2ffb6b416020c689237a65190ad3eb564a300f12bb24d69110"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_30/versions.nix b/pkgs/applications/networking/cluster/k3s/1_30/versions.nix
index 33686c3a1bf5..b7cebb24dfef 100644
--- a/pkgs/applications/networking/cluster/k3s/1_30/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_30/versions.nix
@@ -1,8 +1,8 @@
 {
-  k3sVersion = "1.30.9+k3s1";
-  k3sCommit = "18c072e5952c0c1b76083d80c2c9a85c833a8dbd";
-  k3sRepoSha256 = "0bsh94ns0dkw9vfvvx3max2xlcaw7gzyzbsmlnal1c2xrlcxvg2h";
-  k3sVendorHash = "sha256-bif1TiePDi6cyDB+2vDvqPdAKQomEzle9xXhEfzRcsY=";
+  k3sVersion = "1.30.10+k3s1";
+  k3sCommit = "b86a69470cd71af521a4b71499db74a600049f70";
+  k3sRepoSha256 = "1k6msdfx9c4hwwq766yq99km48ck2p1ga2srrc13g17marn81vsr";
+  k3sVendorHash = "sha256-HTUFv8WBIDiBQ860p3RiROF+kDzBekvgBAr2TJh036E=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
   k3sRootVersion = "0.14.1";
