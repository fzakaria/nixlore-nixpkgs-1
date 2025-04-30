From: "ilys" <185637611+ilyist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight: 1.3.14 -> 1.3.16
Date: Wed, 30 Apr 2025 19:55:32 +0000
Message-ID: <403145.patch.0de31cfe1b94@nixpkgs.nixlore.dev>
In-Reply-To: <403145@nixpkgs.nixlore.dev>
References: <403145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403145/commits/0de31cfe1b94f99a1ead920648374de56a1a9228
X-GitHub-Login: ilyist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonlight/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
index 290b5baba453..0e0c64946b9c 100644
--- a/pkgs/by-name/mo/moonlight/package.nix
+++ b/pkgs/by-name/mo/moonlight/package.nix
@@ -6,16 +6,15 @@
   fetchFromGitHub,
   nix-update-script,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "moonlight";
-  version = "1.3.14";
+  version = "1.3.16";
 
   src = fetchFromGitHub {
     owner = "moonlight-mod";
     repo = "moonlight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FmQS8DqjgOyfEth8tpUlJoduo6rAv28PwLGv90J3rcM=";
+    hash = "sha256-aLx/HDrnGTgcRZFs5kiiz173yi/RnARERDKIq+p4OJw=";
   };
 
   nativeBuildInputs = [
@@ -28,13 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     buildInputs = [ nodejs_22 ];
 
-    hash = "sha256-I+zRCUqJabpGJRFBGW0NrM9xzyzeCjioF54zlCpynBU=";
+    hash = "sha256-Z/OypVPARLrSfvp9U2sPdgv194nj/f2VBxcxwtvaU5Q=";
   };
 
   env = {
     NODE_ENV = "production";
     MOONLIGHT_BRANCH = "stable";
-    MOONLIGHT_VERSION = "v${finalAttrs.version}";
+    MOONLIGHT_VERSION = "v${finalAttrs.version} (nixpkgs)";
   };
 
   patches = [
