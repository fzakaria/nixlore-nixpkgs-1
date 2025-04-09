From: "Alice Carroll" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: caralice -> magistau
Date: Wed, 09 Apr 2025 00:14:16 +0000
Message-ID: <397245.patch.34a88239ca1b@nixpkgs.nixlore.dev>
In-Reply-To: <397245@nixpkgs.nixlore.dev>
References: <397245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397245/commits/34a88239ca1b4e78bc72e56d4decbbcfced8dacb
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 20 ++++++++++----------
 pkgs/by-name/ai/aircrack-ng/package.nix    |  2 +-
 pkgs/by-name/re/revolt-desktop/package.nix |  2 +-
 pkgs/by-name/sr/srgn/package.nix           |  2 +-
 4 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 74fec3f9b32a..27c0fa6d552d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3947,16 +3947,6 @@
     github = "CaptainJawZ";
     githubId = 43111068;
   };
-  caralice = {
-    name = "Alice Carroll";
-    email = "nix@alice-carroll.pet";
-    github = "thecaralice";
-    githubId = 43097806;
-    keys = [
-      { fingerprint = "C7EA B182 2AB1 246C 0FB8  DD72 0514 0B67 902C D3AF"; }
-      { fingerprint = "DA77 EDDB 4AF5 244C 665E  9176 A05E A86A 5834 1AA8"; }
-    ];
-  };
   CardboardTurkey = {
     name = "Kiran Ostrolenk";
     email = "kiran@ostrolenk.co.uk";
@@ -14514,6 +14504,16 @@
     githubId = 1809783;
     name = "Marco Maggesi";
   };
+  magistau = {
+    name = "Mg. Tau";
+    email = "nix@alice-carroll.pet";
+    github = "magistau";
+    githubId = 43097806;
+    keys = [
+      { fingerprint = "C7EA B182 2AB1 246C 0FB8  DD72 0514 0B67 902C D3AF"; }
+      { fingerprint = "DA77 EDDB 4AF5 244C 665E  9176 A05E A86A 5834 1AA8"; }
+    ];
+  };
   magneticflux- = {
     email = "skaggsm333@gmail.com";
     github = "magneticflux-";
diff --git a/pkgs/by-name/ai/aircrack-ng/package.nix b/pkgs/by-name/ai/aircrack-ng/package.nix
index fdc2284305e8..b9c42d6cb30b 100644
--- a/pkgs/by-name/ai/aircrack-ng/package.nix
+++ b/pkgs/by-name/ai/aircrack-ng/package.nix
@@ -129,7 +129,7 @@ stdenv.mkDerivation rec {
     description = "WiFi security auditing tools suite";
     homepage = "https://www.aircrack-ng.org/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ caralice ];
+    maintainers = with lib.maintainers; [ magistau ];
     platforms =
       with lib.platforms;
       builtins.concatLists [
diff --git a/pkgs/by-name/re/revolt-desktop/package.nix b/pkgs/by-name/re/revolt-desktop/package.nix
index 0f7d07d0893b..44bd4a551480 100644
--- a/pkgs/by-name/re/revolt-desktop/package.nix
+++ b/pkgs/by-name/re/revolt-desktop/package.nix
@@ -19,7 +19,7 @@
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       heyimnova
-      caralice
+      magistau
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/sr/srgn/package.nix b/pkgs/by-name/sr/srgn/package.nix
index ca6f936051ca..c3d173bd7cb3 100644
--- a/pkgs/by-name/sr/srgn/package.nix
+++ b/pkgs/by-name/sr/srgn/package.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "A code surgeon for precise text and code transplantation";
     license = licenses.mit;
-    maintainers = with maintainers; [ caralice ];
+    maintainers = with maintainers; [ magistau ];
     mainProgram = "srgn";
     homepage = "https://github.com/${src.owner}/${src.repo}/";
     downloadPage = "https://github.com/${src.owner}/${src.repo}/releases/tag/${src.rev}";
