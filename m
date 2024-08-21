From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frida-tools: 12.3.0 -> 12.5.0
Date: Wed, 21 Aug 2024 23:09:37 +0000
Message-ID: <336422.patch.6f17a88bb19c@nixpkgs.nixlore.dev>
In-Reply-To: <336422@nixpkgs.nixlore.dev>
References: <336422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336422/commits/6f17a88bb19c940d9f4e0e4b4496adbf3ad096d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/frida-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/frida-tools/default.nix b/pkgs/tools/security/frida-tools/default.nix
index 9a3bdee5dae2..36abd4ad5c68 100644
--- a/pkgs/tools/security/frida-tools/default.nix
+++ b/pkgs/tools/security/frida-tools/default.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "frida-tools";
-  version = "12.3.0";
+  version = "12.5.0";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jtxn0a43kv9bLcY1CM3k0kf5K30Ne/FT10ohptWNwEU=";
+    hash = "sha256-vlqBN0E+bpfx+TLliZ3hgCaeOEdMRP/rmAfkmjOTqyA=";
   };
 
   propagatedBuildInputs = with python3Packages; [
