From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nuitka: add drawbu as maintainer
Date: Sun, 23 Mar 2025 11:06:58 +0000
Message-ID: <392341.patch.c693607d1846@nixpkgs.nixlore.dev>
In-Reply-To: <392341@nixpkgs.nixlore.dev>
References: <392341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392341/commits/c693607d18467b24cf0641737dca40e107868a5e
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nuitka/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index 734ea8a7b42c..48a4029cfd77 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -47,7 +47,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python compiler with full language support and CPython compatibility";
-    license = licenses.asl20;
     homepage = "https://nuitka.net/";
+    license = licenses.asl20;
+    changelog = "https://github.com/Nuitka/Nuitka/releases/tag/${version}";
+    maintainers = with lib.maintainers; [ drawbu ];
   };
 }
