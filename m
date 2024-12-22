From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edir: 2.29 -> 2.30
Date: Sun, 22 Dec 2024 07:36:33 +0000
Message-ID: <367314.patch.e2d1e8c08cf7@nixpkgs.nixlore.dev>
In-Reply-To: <367314@nixpkgs.nixlore.dev>
References: <367314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367314/commits/e2d1e8c08cf70551cf5b2b99f9cae949112f1713
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edir/package.nix b/pkgs/by-name/ed/edir/package.nix
index 2402de5127cc..406f6a677e6a 100644
--- a/pkgs/by-name/ed/edir/package.nix
+++ b/pkgs/by-name/ed/edir/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "edir";
-  version = "2.29";
+  version = "2.30";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-5b86/M8xqzwWMCRtsH1qwmooyfOhORgXgctRjzQEmlU=";
+    hash = "sha256-kqFJhPIdinqPBKfNY3lHeMXpzrcnSkFODGBiqGt/whM=";
   };
 
   nativeBuildInputs = with python3Packages; [
