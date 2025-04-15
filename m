From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] frida-tools: 13.6.1 -> 13.7.1
Date: Tue, 15 Apr 2025 12:48:27 +0000
Message-ID: <398855.patch.4e4b6efd4d93@nixpkgs.nixlore.dev>
In-Reply-To: <398855@nixpkgs.nixlore.dev>
References: <398855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398855/commits/4e4b6efd4d93b68b67b8248f4a68aba09b86e3f7
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frida-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frida-tools/package.nix b/pkgs/by-name/fr/frida-tools/package.nix
index 9cd64d846448..ab5fe8501a2b 100644
--- a/pkgs/by-name/fr/frida-tools/package.nix
+++ b/pkgs/by-name/fr/frida-tools/package.nix
@@ -6,11 +6,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "frida-tools";
-  version = "13.6.1";
+  version = "13.7.1";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-imNW0vorY90lp2OkhYLYwgpyW+Vxd1kdq3Lvd4/iNVA=";
+    hash = "sha256-c0Gq1ep75WAvTGIj4c7xSy0NjCGK5wrRPYzeYyFHDgU=";
   };
 
   propagatedBuildInputs = with python3Packages; [
