From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] [Backport release-24.11] k3s_1_30: 1.30.8+k3s1 -> 1.30.9+k3s1
Date: Mon, 03 Mar 2025 09:19:15 +0000
Message-ID: <386652.patch.9de80d3f3ac0@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/9de80d3f3ac048b816c0c9effbbe0b91ca03130a
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.30.9%2Bk3s1
(cherry picked from commit d6518111728c1b2059980552e81a132e357e5888)
---
 .../cluster/k3s/1_30/images-versions.json        | 16 ++++++++--------
 .../networking/cluster/k3s/1_30/versions.nix     |  8 ++++----
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json
index 20f45a47ad9f..f7642b306631 100644
--- a/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json
@@ -1,18 +1,18 @@
 {
   "airgap-images-amd64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.8%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "12vvc79jy1nyvcpsr2bi6w1zf28rqx99vh7anjm13snzsk7kzqc2"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.9%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "188l3alldwqmd61130c4kmzz2yipzqcv701cxlixlmma4d5vwr0m"
   },
   "airgap-images-arm": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.8%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "0mhn1ilh830m403yg1y3nqzjcakhs3i6hgdq2s8w2spyz2kdrgv1"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.9%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "0jm91s1v30sshp4b4qqk620whx7gv0pis42rgvw4xf7j4c9770rk"
   },
   "airgap-images-arm64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.8%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "0jdxf36dksypjvgil23wn8ins5rp0achmlavmv12vhijfllkqnn5"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.9%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "1xfz7dr6gb8mnkk5mpi8q0b6pqhf9ns2mvcslawagi742fhsml35"
   },
   "images-list": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.8%2Bk3s1/k3s-images.txt",
-    "sha256": "1gqiaszfw49hsbn7xkkadykaf028vys13ykqvpkqar0f7hwwbja6"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.9%2Bk3s1/k3s-images.txt",
+    "sha256": "08qxykq9aylfgm24g8ybki62r2sdzvnmv72pan4i2nn0js93nnk9"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_30/versions.nix b/pkgs/applications/networking/cluster/k3s/1_30/versions.nix
index 922a97814e08..33686c3a1bf5 100644
--- a/pkgs/applications/networking/cluster/k3s/1_30/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_30/versions.nix
@@ -1,8 +1,8 @@
 {
-  k3sVersion = "1.30.8+k3s1";
-  k3sCommit = "b43a365f27d8372336fea7b0984a571109d742ca";
-  k3sRepoSha256 = "1fkpvx25aw59vvyfq9pbnph3kgyr4ykxg2dkkjdmqjdgwza04c47";
-  k3sVendorHash = "sha256-q/cRKuqXuzPcLEYD+BH82ZAc+ZgGIqKWLsM1E4uQsok=";
+  k3sVersion = "1.30.9+k3s1";
+  k3sCommit = "18c072e5952c0c1b76083d80c2c9a85c833a8dbd";
+  k3sRepoSha256 = "0bsh94ns0dkw9vfvvx3max2xlcaw7gzyzbsmlnal1c2xrlcxvg2h";
+  k3sVendorHash = "sha256-bif1TiePDi6cyDB+2vDvqPdAKQomEzle9xXhEfzRcsY=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
   k3sRootVersion = "0.14.1";
