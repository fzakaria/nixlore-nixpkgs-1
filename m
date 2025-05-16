From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.firebase-messaging: 0.4.4 -> 0.4.5
Date: Fri, 16 May 2025 23:40:18 +0000
Message-ID: <407765.patch.04f0152f8167@nixpkgs.nixlore.dev>
In-Reply-To: <407765@nixpkgs.nixlore.dev>
References: <407765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407765/commits/04f0152f81672c11edf49ca438ed2ee94f3082f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/firebase-messaging/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/firebase-messaging/default.nix b/pkgs/development/python-modules/firebase-messaging/default.nix
index e0f69f7d4e68..9e476450e8b4 100644
--- a/pkgs/development/python-modules/firebase-messaging/default.nix
+++ b/pkgs/development/python-modules/firebase-messaging/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "firebase-messaging";
-  version = "0.4.4";
+  version = "0.4.5";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     owner = "sdb9696";
     repo = "firebase-messaging";
     tag = version;
-    hash = "sha256-duUqDioIBo2QQP/4VGGwklDt4F8pDm/sHrvOx4wcTWQ=";
+    hash = "sha256-O1A+hGEhnNcvdXw5QJx+3zYKB+m36N0Ge0XB6cZ6930=";
   };
 
   outputs = [
@@ -85,7 +85,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library to subscribe to GCM/FCM and receive notifications within a python application";
     homepage = "https://github.com/sdb9696/firebase-messaging";
-    changelog = "https://github.com/sdb9696/firebase-messaging/releases/tag/${version}";
+    changelog = "https://github.com/sdb9696/firebase-messaging/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = [ ];
   };
