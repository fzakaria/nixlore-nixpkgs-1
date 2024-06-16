From: "Roshan Kumar" <roshaen09@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.python-ffmpeg, python312Packages.python-ffmpeg: init at 2.0.12
Date: Sun, 16 Jun 2024 03:54:33 +0000
Message-ID: <320185.patch.6e98dfa9f877@nixpkgs.nixlore.dev>
In-Reply-To: <320185@nixpkgs.nixlore.dev>
References: <320185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320185/commits/6e98dfa9f8774fb8de099dd10d2cbe368c8bd5d9
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ffmpeg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-ffmpeg/default.nix b/pkgs/development/python-modules/python-ffmpeg/default.nix
index c3208190374b..12b734c37700 100644
--- a/pkgs/development/python-modules/python-ffmpeg/default.nix
+++ b/pkgs/development/python-modules/python-ffmpeg/default.nix
@@ -9,7 +9,7 @@
 buildPythonPackage rec {
   pname = "python_ffmpeg";
   version = "2.0.12";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   pythonImportCheck = [ "ffmpeg" ];
 
   meta = {
-    homepage = " https://github.com/jonghwanhyeon/python-ffmpeg";
-    description = "A python binding for FFmpeg which provides sync and async APIs";
+    homepage = "https://github.com/jonghwanhyeon/python-ffmpeg";
+    description = "Python binding for FFmpeg which provides sync and async APIs";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ roshaen ];
   };
