From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.i-pi: 2.6.1 -> 3.0
Date: Thu, 15 Aug 2024 02:53:27 +0000
Message-ID: <334758.patch.b7e9d5d6fd95@nixpkgs.nixlore.dev>
In-Reply-To: <334758@nixpkgs.nixlore.dev>
References: <334758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334758/commits/b7e9d5d6fd95789ce35e2970413ced5a118f1ffe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/i-pi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/i-pi/default.nix b/pkgs/development/python-modules/i-pi/default.nix
index 03e1f5dd4613..41a9ba22fd46 100644
--- a/pkgs/development/python-modules/i-pi/default.nix
+++ b/pkgs/development/python-modules/i-pi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "i-pi";
-  version = "2.6.1";
+  version = "3.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "i-pi";
     repo = "i-pi";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-c1bs8ZI/dfDwKx5Df8ndtsDxESQrdbMkvrjfI6b9JTg=";
+    sha256 = "sha256-SJ0qTwwdIOR1nXs9MV6O1oxJPR6/6H86wscDy/sLc/g=";
   };
 
   nativeBuildInputs = [
