From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duplicati: update the licenses
Date: Thu, 26 Nov 2026 15:23:29 +0000
Message-ID: <593686.patch.ca02d7046913@nixpkgs.nixlore.dev>
In-Reply-To: <593686@nixpkgs.nixlore.dev>
References: <593686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593686/commits/ca02d70469137409c967b31a6d3424cdf14949c6
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicati/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
index 4c6acd5835b0..f5f8a6f49e6e 100644
--- a/pkgs/by-name/du/duplicati/package.nix
+++ b/pkgs/by-name/du/duplicati/package.nix
@@ -137,7 +137,12 @@ buildDotnetModule {
   meta = {
     description = "Free backup client that securely stores encrypted, incremental, compressed backups on cloud storage services and remote file servers";
     homepage = "https://www.duplicati.com/";
-    license = lib.licenses.lgpl21;
+    license =
+      with lib.licenses;
+      AND [
+        mit
+        unfree
+      ];
     maintainers = with lib.maintainers; [
       nyanloutre
       bot-wxt1221
