From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frida-tools: 12.5.0 -> 13.6.0
Date: Fri, 13 Dec 2024 23:46:08 +0000
Message-ID: <365056.patch.6bc4407d3239@nixpkgs.nixlore.dev>
In-Reply-To: <365056@nixpkgs.nixlore.dev>
References: <365056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365056/commits/6bc4407d3239a0eaa0993ca848c5fb8d36c0f577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frida-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frida-tools/package.nix b/pkgs/by-name/fr/frida-tools/package.nix
index 36abd4ad5c68..77c36ac19040 100644
--- a/pkgs/by-name/fr/frida-tools/package.nix
+++ b/pkgs/by-name/fr/frida-tools/package.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "frida-tools";
-  version = "12.5.0";
+  version = "13.6.0";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vlqBN0E+bpfx+TLliZ3hgCaeOEdMRP/rmAfkmjOTqyA=";
+    hash = "sha256-M0S8tZagToIP6Qyr9RWNAGGfWOcOtO0bYKC02IhCpvg=";
   };
 
   propagatedBuildInputs = with python3Packages; [
