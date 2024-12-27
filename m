From: "DamiDoug" <75175586+damidoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 3.8.3 > 3.9.0
Date: Fri, 27 Dec 2024 13:18:50 +0000
Message-ID: <368544.patch.b4dfc11e9faf@nixpkgs.nixlore.dev>
In-Reply-To: <368544@nixpkgs.nixlore.dev>
References: <368544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368544/commits/b4dfc11e9fafbf64e7b315158d822d970a1f5faf
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotube/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
index 3a06aab24701..ae5ba2eb96b3 100644
--- a/pkgs/by-name/sp/spotube/package.nix
+++ b/pkgs/by-name/sp/spotube/package.nix
@@ -22,7 +22,7 @@
 
 let
   pname = "spotube";
-  version = "3.8.3";
+  version = "3.9.0";
 
   meta = {
     description = "Open source, cross-platform Spotify client compatible across multiple platforms";
@@ -35,7 +35,7 @@ let
     homepage = "https://spotube.krtirtho.dev/";
     license = lib.licenses.bsdOriginal;
     mainProgram = "spotube";
-    maintainers = with lib.maintainers; [ tomasajt ];
+    maintainers = with lib.maintainers; [ tomasajt damidoug ];
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
@@ -56,7 +56,7 @@ let
 
     src = fetchArtifact {
       filename = "Spotube-macos-universal.dmg";
-      hash = "sha256-N1H/Vy5QQi8zAqiqAi5aTnUQcKC/EgL3GUhEfnCkaAQ=";
+      hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
     };
 
     sourceRoot = ".";
@@ -80,7 +80,7 @@ let
 
     src = fetchArtifact {
       filename = "Spotube-linux-x86_64.deb";
-      hash = "sha256-x75ie9FXunClMT+YZVFlvl2VSDl933QYMRpEYjJ8YhY=";
+      hash = "sha256-vzzK3csyKYP6fKKIoysziBsc2tqrg5LXS/6KoXBtNVI=";
     };
 
     nativeBuildInputs = [
