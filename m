From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] factorio-demo-experimental: init at 2.0.40
Date: Wed, 12 Mar 2025 21:47:56 +0000
Message-ID: <389365.patch.b0e0d97594e6@nixpkgs.nixlore.dev>
In-Reply-To: <389365@nixpkgs.nixlore.dev>
References: <389365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389365/commits/b0e0d97594e6566e8b30372add6ce7c785928653
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/versions.json | 9 +++++----
 pkgs/top-level/all-packages.nix        | 2 ++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 3b062298d033..c28ecb7d03d3 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -27,13 +27,14 @@
     "demo": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_demo_x64_2.0.27.tar.xz"
+          "factorio-demo_linux_2.0.40.tar.xz"
         ],
-        "name": "factorio_demo_x64-2.0.27.tar.xz",
+        "name": "factorio_demo_x64-2.0.40.tar.xz",
         "needsAuth": false,
+        "sha256": "91ab921f8599c575f6090f5539090fb2eb42eb0d8bc83f366da078d995c639e6",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.27/demo/linux64",
-        "version": "2.0.27"
+        "url": "https://factorio.com/get-download/2.0.40/demo/linux64",
+        "version": "2.0.40"
       },
       "stable": {
         "candidateHashFilenames": [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5e2a2b94421..68119da755de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16140,6 +16140,8 @@ with pkgs;
 
   factorio-demo = factorio.override { releaseType = "demo"; };
 
+  factorio-demo-experimental = factorio.override { releaseType = "demo"; experimental = true; };
+
   factorio-space-age = factorio.override { releaseType = "expansion"; };
 
   factorio-space-age-experimental = factorio.override { releaseType = "expansion"; experimental = true; };
