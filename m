From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.halohome: 0.5.0 -> 0.6.0
Date: Sat, 23 Nov 2024 03:47:07 +0000
Message-ID: <358304.patch.c2d06847548e@nixpkgs.nixlore.dev>
In-Reply-To: <358304@nixpkgs.nixlore.dev>
References: <358304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358304/commits/c2d06847548e85386745e5d08bcbd05bd25b3047
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/halohome/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/halohome/default.nix b/pkgs/development/python-modules/halohome/default.nix
index 0b5ac1bf61f0..e96e47eb848f 100644
--- a/pkgs/development/python-modules/halohome/default.nix
+++ b/pkgs/development/python-modules/halohome/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "halohome";
-  version = "0.5.0";
+  version = "0.6.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,8 +18,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "nayaverdier";
     repo = pname;
-    rev = version;
-    hash = "sha256-xnUOObqVg1E7mTDKHZMoC95KI9ZIn0YpkQjoASa5Dds=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-oGwg9frE5LaUxmXjwaD0ZtY6D8D7f8tH0knZDaSm+XI=";
   };
 
   propagatedBuildInputs = [
