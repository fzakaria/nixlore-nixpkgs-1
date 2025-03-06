From: "Justin Bassett" <Bassett.JustinT@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: 2024.2.2.15 -> 2024.3.1.13
Date: Thu, 06 Mar 2025 01:17:28 +0000
Message-ID: <387464.patch.6cf23c1af684@nixpkgs.nixlore.dev>
In-Reply-To: <387464@nixpkgs.nixlore.dev>
References: <387464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387464/commits/6cf23c1af684580628b4e7d9a4e53a12b008df6b
X-GitHub-Login: JBassett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index ed33c568850b..f912327e760a 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -9,8 +9,8 @@ let
     inherit tiling_wm;
   };
   stableVersion = {
-    version = "2024.2.2.15"; # "Android Studio Ladybug Feature Drop | 2024.2.2 Patch 2"
-    sha256Hash = "sha256-WV/kRvEddM3ZpPTa5iJKuYKHiaMYc7h4bXbWqykJThc=";
+    version = "2024.3.1.13"; # "Android Studio Meerkat | 2024.3.1"
+    sha256Hash = "sha256-4zJeoD5Fd4KgCt/oNzxhBwYeHuHBgmmAeFTIfZCElRA=";
   };
   betaVersion = {
     version = "2024.3.1.12"; # "Android Studio Meerkat | 2024.3.1 RC 2"
