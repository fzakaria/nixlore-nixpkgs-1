From: "Justin Bassett" <Bassett.JustinT@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: 2024.3.1.15 -> 2024.3.2.14
Date: Wed, 07 May 2025 00:01:24 +0000
Message-ID: <404791.patch.dec89018e78d@nixpkgs.nixlore.dev>
In-Reply-To: <404791@nixpkgs.nixlore.dev>
References: <404791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404791/commits/dec89018e78d61445cc3c13aaab2a3c899072875
X-GitHub-Login: JBassett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 1c12db33c99e..decbbeaa8687 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -16,16 +16,16 @@ let
       inherit tiling_wm;
     };
   stableVersion = {
-    version = "2024.3.1.15"; # "Android Studio Meerkat | 2024.3.1 Patch 2"
-    sha256Hash = "sha256-Qo5H/fqJ28HigN8iQSIIqavDX9hnYuIDbpJfCgZfxiE=";
+    version = "2024.3.2.14"; # "Android Studio Meerkat Feature Drop | 2024.3.2"
+    sha256Hash = "sha256-LHtPAJe4Zo2FcYwO0j51vt8QUNPQ2Dwf2UT7H72DyKU=";
   };
   betaVersion = {
-    version = "2024.3.2.12"; # "Android Studio Meerkat Feature Drop | 2024.3.2 RC 3"
-    sha256Hash = "sha256-wmCPkYV88/OwuPqm10t3jT1x+cFRK+7Mgy683Au1P3g=";
+    version = "2024.3.2.13"; # "Android Studio Meerkat Feature Drop | 2024.3.2 RC 4"
+    sha256Hash = "sha256-tPRTDFyKGPR1DKuJRBcwjWjNxylS/8Zv/Nd6vBmcujg=";
   };
   latestVersion = {
-    version = "2025.1.1.7"; # "Android Studio Narwhal | 2025.1.1 Canary 7"
-    sha256Hash = "sha256-RQOmTzmk0el8WXE3cnSBCnpginFk0bK45Aij7eil1uM=";
+    version = "2025.1.1.9"; # "Android Studio Narwhal | 2025.1.1 Canary 9"
+    sha256Hash = "sha256-4xgaGqVAK7Lrk6IleeekupApJZVNhNmCzSacHzr47f8=";
   };
 in
 {
