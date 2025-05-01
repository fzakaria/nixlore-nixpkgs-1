From: "skittishdev" <42278215+skittishdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update rbtools to the latest version 5.2.1
Date: Thu, 01 May 2025 19:08:18 +0000
Message-ID: <403396.patch.f945f947f7b9@nixpkgs.nixlore.dev>
In-Reply-To: <403396@nixpkgs.nixlore.dev>
References: <403396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403396/commits/f945f947f7b97c53afd1bcaa0e5231c564bf3313
X-GitHub-Login: skittishdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rbtools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rbtools/default.nix b/pkgs/development/python-modules/rbtools/default.nix
index bbab71ec70bb..9b244c769e03 100644
--- a/pkgs/development/python-modules/rbtools/default.nix
+++ b/pkgs/development/python-modules/rbtools/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "rbtools";
-  version = "1.0.2";
+  version = "5.2.1";
   format = "setuptools";
 
   disabled = !isPy3k;
 
   src = fetchurl {
     url = "https://downloads.reviewboard.org/releases/RBTools/${lib.versions.majorMinor version}/RBTools-${version}.tar.gz";
-    sha256 = "577c2f8bbf88f77bda84ee95af0310b59111c156f48a5aab56ca481e2f77eaf4";
+    sha256 = "f2863515ef6ff1cfcd3905d5f409ab8c4d12878b364d6f805ba848dcaecb97f2";
   };
 
   propagatedBuildInputs = [
