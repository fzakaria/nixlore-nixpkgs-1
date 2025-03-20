From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python312Packages.ultralytics: add lap to dependencies
Date: Thu, 20 Mar 2025 15:26:27 +0000
Message-ID: <391588.patch.e69ea3ad36a8@nixpkgs.nixlore.dev>
In-Reply-To: <391588@nixpkgs.nixlore.dev>
References: <391588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391588/commits/e69ea3ad36a86f740d8ee14edfbb452f1cbbb740
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ultralytics/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index cb55c81d972f..690fd305564e 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -8,6 +8,7 @@
   setuptools,
 
   # dependencies
+  lap,
   matplotlib,
   opencv-python,
   pandas,
@@ -48,6 +49,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    lap
     matplotlib
     opencv-python
     pandas
