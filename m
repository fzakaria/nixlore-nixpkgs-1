From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ultralytics: add lap to dependencies
Date: Fri, 21 Mar 2025 15:32:00 +0000
Message-ID: <391884.patch.9f19e24af9e1@nixpkgs.nixlore.dev>
In-Reply-To: <391884@nixpkgs.nixlore.dev>
References: <391884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391884/commits/9f19e24af9e1e38a8f09eac22b8d22b206800c92
X-GitHub-Login: r-ryantm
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
