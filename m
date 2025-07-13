From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karlyriceditor: 3.3 -> 4.1.2
Date: Sun, 13 Jul 2025 07:29:30 +0000
Message-ID: <424759.patch.01803f657cac@nixpkgs.nixlore.dev>
In-Reply-To: <424759@nixpkgs.nixlore.dev>
References: <424759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424759/commits/01803f657cac819813dff79fa090af2c97de7356
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karlyriceditor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karlyriceditor/package.nix b/pkgs/by-name/ka/karlyriceditor/package.nix
index 399af098af05..84cfbc99a28e 100644
--- a/pkgs/by-name/ka/karlyriceditor/package.nix
+++ b/pkgs/by-name/ka/karlyriceditor/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "karlyriceditor";
-  version = "3.3";
+  version = "4.1.2";
 
   src = fetchFromGitHub {
     owner = "gyunaev";
     repo = "karlyriceditor";
     rev = finalAttrs.version;
-    hash = "sha256-i4uZtHxnreow7a5ZX6WCXMUSwgkUJS/1oDCJOgfFjHw=";
+    hash = "sha256-eW5sO1gjuwIighnlylJQd9QC+07s1MZX/oPyaHIi/Qs=";
   };
 
   nativeBuildInputs = [
