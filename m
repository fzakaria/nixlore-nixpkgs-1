From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] rapid-photo-downloader: add philipdb to maintainers
Date: Fri, 18 Apr 2025 07:57:09 +0000
Message-ID: <399667.patch.f3c2c61fb380@nixpkgs.nixlore.dev>
In-Reply-To: <399667@nixpkgs.nixlore.dev>
References: <399667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399667/commits/f3c2c61fb3807a5ca4c30042d3713bbd45d181de
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/rapid-photo-downloader/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
index 500936379f19..da1e3487a5c1 100644
--- a/pkgs/applications/graphics/rapid-photo-downloader/default.nix
+++ b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
@@ -129,12 +129,12 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
     ignoredVersions = "a.*";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Photo and video importer for cameras, phones, and memory cards";
     mainProgram = "rapid-photo-downloader";
     homepage = "https://www.damonlynch.net/rapid/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = [ ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ philipdb ];
   };
 }
