From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] nixVersions.nix_2_26: 2.26.1 -> 2.26.3
Date: Sun, 16 Mar 2025 20:12:45 +0000
Message-ID: <390479.patch.3bb3367baea8@nixpkgs.nixlore.dev>
In-Reply-To: <390479@nixpkgs.nixlore.dev>
References: <390479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390479/commits/3bb3367baea8811b672b89b81f16724c8689c038
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7be664a75c5ba2f03102965afa3890081456cd51)
---
 pkgs/tools/package-management/nix/default.nix             | 2 +-
 pkgs/tools/package-management/nix/vendor/2_26/.version    | 2 +-
 pkgs/tools/package-management/nix/vendor/2_26/source.json | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 774b264abe1b..3ea05880b31a 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -248,7 +248,7 @@ in lib.makeExtensible (self: ({
     self_attribute_name = "nix_2_25";
   };
 
-  nix_2_26 = addTests "nix_2_26" (callPackage ./2_26/componentized.nix {
+  nix_2_26 = addTests "nix_2_26" (callPackage ./vendor/2_26/componentized.nix {
     inherit libgit2-thin-packfile;
   });
 
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/.version b/pkgs/tools/package-management/nix/vendor/2_26/.version
index 53effa101a05..90f3e72b6118 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/.version
+++ b/pkgs/tools/package-management/nix/vendor/2_26/.version
@@ -1 +1 @@
-2.26.1
\ No newline at end of file
+2.26.3
\ No newline at end of file
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/source.json b/pkgs/tools/package-management/nix/vendor/2_26/source.json
index 09afd9c0640f..e8070d9b0dd1 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/source.json
+++ b/pkgs/tools/package-management/nix/vendor/2_26/source.json
@@ -1,6 +1,6 @@
 {
     "owner": "NixOS",
     "repo": "nix",
-    "rev": "36bd92736faaf81c6af3dff8f560963eb4e76b14",
-    "hash": "sha256-1T7WRNfUMsiiNB77BuHElzjavguL8oJx+wBtfMcobq8="
+    "rev": "42fc03dd1f12df2d9152303f3fb8bf22b746462c",
+    "hash": "sha256-5ZV8YqU8mfFmoAMiUEuBqNwk0T3vUR//x1D12BiYCeY="
 }
