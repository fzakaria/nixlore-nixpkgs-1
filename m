From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.canary: 2025.1.1.6 -> 2025.1.1.7
Date: Fri, 25 Apr 2025 07:02:17 +0000
Message-ID: <401653.patch.f4eaf04cfd27@nixpkgs.nixlore.dev>
In-Reply-To: <401653@nixpkgs.nixlore.dev>
References: <401653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401653/commits/f4eaf04cfd278a5e02b67fd2e76c0bf3d8cf4c35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index a42220b34131..e83a19f4350e 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -24,8 +24,8 @@ let
     sha256Hash = "sha256-pE17kbLnsEMRtaQencKqckW3uke9IliLkoHP6q3NrQg=";
   };
   latestVersion = {
-    version = "2025.1.1.6"; # "Android Studio Narwhal | 2025.1.1 Canary 6"
-    sha256Hash = "sha256-FUDb8/kyvO3M/NJp30VZCyNacJ90y/fawrDTFin7g6o=";
+    version = "2025.1.1.7"; # "Android Studio Narwhal | 2025.1.1 Canary 7"
+    sha256Hash = "sha256-RQOmTzmk0el8WXE3cnSBCnpginFk0bK45Aij7eil1uM=";
   };
 in
 {
