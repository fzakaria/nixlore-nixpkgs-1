From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.spotifyaio: 0.8.11 -> 1.0.0
Date: Tue, 28 Jan 2025 00:28:20 +0000
Message-ID: <377448.patch.873bdd94b7f1@nixpkgs.nixlore.dev>
In-Reply-To: <377448@nixpkgs.nixlore.dev>
References: <377448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377448/commits/873bdd94b7f1814fbc8705693ea788d52b5de5ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spotifyaio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/spotifyaio/default.nix b/pkgs/development/python-modules/spotifyaio/default.nix
index b08260bf1494..5fafd5db1f8f 100644
--- a/pkgs/development/python-modules/spotifyaio/default.nix
+++ b/pkgs/development/python-modules/spotifyaio/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "spotifyaio";
-  version = "0.8.11";
+  version = "1.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "joostlek";
     repo = "python-spotify";
     tag = "v${version}";
-    hash = "sha256-mRv/bsMER+rn4JOSe2EK0ykP5oEydl8QNhtn7yN+ykE=";
+    hash = "sha256-wl8THtmdJ2l6XNDtmmnk/MF+qTZL0UsbL8o6i/Vwf5k=";
   };
 
   build-system = [ poetry-core ];
@@ -54,7 +54,7 @@ buildPythonPackage rec {
   meta = {
     description = "Module for interacting with for Spotify";
     homepage = "https://github.com/joostlek/python-spotify/";
-    changelog = "https://github.com/joostlek/python-spotify/releases/tag/v${version}";
+    changelog = "https://github.com/joostlek/python-spotify/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
