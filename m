From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python312Packages.aiosseclient: 0.1.3 -> 0.1.6
Date: Sat, 01 Feb 2025 08:22:28 +0000
Message-ID: <378470.patch.c6e9e411ace4@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/c6e9e411ace433c9296ab79c192b0afefdb6769e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosseclient/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiosseclient/default.nix b/pkgs/development/python-modules/aiosseclient/default.nix
index eddfa0841b48..a4813e465254 100644
--- a/pkgs/development/python-modules/aiosseclient/default.nix
+++ b/pkgs/development/python-modules/aiosseclient/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aiosseclient";
-  version = "0.1.3";
+  version = "0.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ebraminio";
     repo = "aiosseclient";
-    rev = version;
-    hash = "sha256-T97HmO53w1zNpASPU+LRcnqtnQVqPWtlOXycpBw4WmY=";
+    tag = version;
+    hash = "sha256-jXDZPVkCTVwcz1TCiPRGJZkq2KeqOglAZNY//LmLuNg=";
   };
 
   build-system = [ setuptools ];
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   meta = {
     description = "Asynchronous Server Side Events (SSE) client";
     homepage = "https://github.com/ebraminio/aiosseclient";
-    changelog = "https://github.com/ebraminio/aiosseclient/releases/tag/${version}";
+    changelog = "https://github.com/ebraminio/aiosseclient/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
