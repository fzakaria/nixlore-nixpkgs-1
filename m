From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.canary: 2025.1.1.4 -> 2025.1.1.6
Date: Wed, 16 Apr 2025 02:19:40 +0000
Message-ID: <399041.patch.5fd2a72b97e8@nixpkgs.nixlore.dev>
In-Reply-To: <399041@nixpkgs.nixlore.dev>
References: <399041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399041/commits/5fd2a72b97e88b10c53c595e0d069715f5b23afb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 09fceb7435e5..73c35d0d5b66 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -24,8 +24,8 @@ let
     sha256Hash = "sha256-r5YBpACLzfmChY9ORyvDUNl4j8r32dsqj3W7fbSWZU8=";
   };
   latestVersion = {
-    version = "2025.1.1.4"; # "Android Studio Narwhal | 2025.1.1 Canary 4"
-    sha256Hash = "sha256-PQe9JEi9Ogoo1hUgPVnCustFgg10v89gTMF7QGi4s1I=";
+    version = "2025.1.1.6"; # "Android Studio Narwhal | 2025.1.1 Canary 6"
+    sha256Hash = "sha256-FUDb8/kyvO3M/NJp30VZCyNacJ90y/fawrDTFin7g6o=";
   };
 in
 {
