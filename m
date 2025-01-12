From: "Justin Bassett" <Bassett.JustinT@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio-canary: 2024.3.1.8 -> 2024.3.1.9
Date: Sun, 12 Jan 2025 21:10:26 +0000
Message-ID: <373284.patch.32c77bb9bc01@nixpkgs.nixlore.dev>
In-Reply-To: <373284@nixpkgs.nixlore.dev>
References: <373284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373284/commits/32c77bb9bc017b3b88305af8a922e105e25ac48b
X-GitHub-Login: JBassett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index ded9cbf4699e..7aea9d0d4d0b 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -17,8 +17,8 @@ let
     sha256Hash = "sha256-zfiTjyD2bMIJ+GVQyg7qUT7306roqYsdRkPECZ/Rdnc=";
   };
   latestVersion = {
-    version = "2024.3.1.8"; # "Android Studio Meerkat | 2024.3.1 Canary 8"
-    sha256Hash = "sha256-ujxVxTO7rbCPEjzO2cPwdxipAgPW+urYNFHDGJOfRQg=";
+    version = "2024.3.1.9"; # "Android Studio Meerkat | 2024.3.1 Canary 9"
+    sha256Hash = "sha256-6h10j5siu3uHdb0K+cS2ctKulJ32BfaYWweAyR2DfRE=";
   };
 in {
   # Attributes are named by their corresponding release channels
