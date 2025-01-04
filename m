From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-image-diff: 0.0.11 -> 0.0.14
Date: Sat, 04 Jan 2025 09:37:32 +0000
Message-ID: <370805.patch.81a2b8f955a2@nixpkgs.nixlore.dev>
In-Reply-To: <370805@nixpkgs.nixlore.dev>
References: <370805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370805/commits/81a2b8f955a2be138e6f6386dad5c67c4bb9fc79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-image-diff/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-image-diff/default.nix b/pkgs/development/python-modules/pytest-image-diff/default.nix
index 59b32c8f1172..3d22b5b46d5a 100644
--- a/pkgs/development/python-modules/pytest-image-diff/default.nix
+++ b/pkgs/development/python-modules/pytest-image-diff/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-image-diff";
-  version = "0.0.11";
+  version = "0.0.14";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Apkawa";
     repo = "pytest-image-diff";
-    rev = "v${version}";
-    hash = "sha256-7GBwxm0YQNN/Gq1yyBIxCEYbM7hmOFa9kUsfbBKQtBQ=";
+    tag = "v${version}";
+    hash = "sha256-BQwEbZBgjnx5becu5dcDx0yiw3Y2qptwyqywFq6lqas=";
   };
 
   propagatedBuildInputs = [
