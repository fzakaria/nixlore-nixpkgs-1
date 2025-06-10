From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_memtree:_0-unstable-2025-06-06_=E2=86=92_0-unstable?= =?utf-8?q?-2025-06-10?=
Date: Tue, 10 Jun 2025 13:25:27 +0000
Message-ID: <415575.patch.77739983cc1f@nixpkgs.nixlore.dev>
In-Reply-To: <415575@nixpkgs.nixlore.dev>
References: <415575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415575/commits/77739983cc1fbb1a609ca1f0aff0dd7262820344
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtree/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/memtree/package.nix b/pkgs/by-name/me/memtree/package.nix
index a765976f2f3e..925cb38a020e 100644
--- a/pkgs/by-name/me/memtree/package.nix
+++ b/pkgs/by-name/me/memtree/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "memtree";
-  version = "0-unstable-2025-06-06";
+  version = "0-unstable-2025-06-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nicoonoclaste";
     repo = "memtree";
-    rev = "279f1fa0a811de86c278ce74830bd8aa1b00db58";
-    hash = "sha256-gUULox3QSx68x8lb1ytanY36cw/I9L4HdpR8OPOsxuc=";
+    rev = "ad1a7d1e4fa5f195c2aa1012101d01ab580a05e8";
+    hash = "sha256-UmleB7wr1bh9t7vwt3o8Uwp3LUzAzB5jlPi3OvgECAg=";
   };
 
   build-system = with python3Packages; [
