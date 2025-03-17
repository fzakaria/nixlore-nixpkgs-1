From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/36] added new filesystem feature
Date: Mon, 17 Mar 2025 13:58:15 +0000
Message-ID: <390678.patch.ca5c52122370@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/ca5c521223708866f9efdb7e2ebadea6129ff5ce
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index 02ebc3b2cacd..a79fe0767870 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -8,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "isobiscuit";
-  version = "0.2.27.1";
+  version = "0.3.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1vdm2nibncjbxn0q0c66fk8jjf8jw3iwd4ba1b5q6b494kmfrnca";
+    sha256 = "1bdimhz7jzjj1jiz9gvl8vwrm1il1ja08n0j1g22an7s3gx10n32";
   };
 
   propagatedBuildInputs = with python3Packages; [
