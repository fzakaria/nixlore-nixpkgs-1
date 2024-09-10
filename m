From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frida-tools: 12.5.0 -> 13.6.0
Date: Tue, 10 Sep 2024 08:02:32 +0000
Message-ID: <340950.patch.e4e1e3052b35@nixpkgs.nixlore.dev>
In-Reply-To: <340950@nixpkgs.nixlore.dev>
References: <340950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340950/commits/e4e1e3052b35558e1c60b5ad0e309ec116e436fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/frida-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/frida-tools/default.nix b/pkgs/tools/security/frida-tools/default.nix
index 36abd4ad5c68..77c36ac19040 100644
--- a/pkgs/tools/security/frida-tools/default.nix
+++ b/pkgs/tools/security/frida-tools/default.nix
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
