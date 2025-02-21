From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.weheat: 2025.1.15 -> 2025.2.13
Date: Fri, 21 Feb 2025 21:26:13 +0000
Message-ID: <384048.patch.33ec7bd6e300@nixpkgs.nixlore.dev>
In-Reply-To: <384048@nixpkgs.nixlore.dev>
References: <384048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384048/commits/33ec7bd6e3000d6a4896e4f1a8f452ab7cf00ad5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weheat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weheat/default.nix b/pkgs/development/python-modules/weheat/default.nix
index de58ef636366..c99ebbb8a758 100644
--- a/pkgs/development/python-modules/weheat/default.nix
+++ b/pkgs/development/python-modules/weheat/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "weheat";
-  version = "2025.1.15";
+  version = "2025.2.13";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "wefabricate";
     repo = "wh-python";
     tag = version;
-    hash = "sha256-zt/4d7s4yoLQUQxtsc8Y6htS0PByuYmaecGsjKYo2tc=";
+    hash = "sha256-YXo+pwgCjw2CWUCS9DY9jaLjhj+q+ZqfW3uh1aSXnM0=";
   };
 
   pythonRelaxDeps = [
