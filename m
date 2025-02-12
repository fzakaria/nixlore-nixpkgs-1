From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kakoune-cr: modernize
Date: Wed, 12 Feb 2025 23:23:22 +0000
Message-ID: <381592.patch.227efd6c025a@nixpkgs.nixlore.dev>
In-Reply-To: <381592@nixpkgs.nixlore.dev>
References: <381592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381592/commits/227efd6c025a4267c92dc630539eb83972648fdc
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/kakoune-cr/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/kakoune-cr/default.nix b/pkgs/tools/misc/kakoune-cr/default.nix
index 8a59b6757c6e..01b3b04e2646 100644
--- a/pkgs/tools/misc/kakoune-cr/default.nix
+++ b/pkgs/tools/misc/kakoune-cr/default.nix
@@ -47,14 +47,14 @@ crystal.buildCrystalPackage rec {
     $out/bin/kcr --help
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/alexherbo2/kakoune.cr";
     description = "Command-line tool for Kakoune";
-    license = licenses.unlicense;
-    maintainers = with maintainers; [
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [
       philiptaron
       malte-v
     ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 }
