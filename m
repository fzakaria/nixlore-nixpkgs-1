From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] py7zr: init at 0.20.6
Date: Sun, 15 Oct 2023 13:38:33 +0000
Message-ID: <261218.patch.ce0e07e9c9be@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/ce0e07e9c9be403f156a40a7087e438aa1b478e1
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

py7zr -- a 7z library on python - py7zr is a library and utility to support 7zip archive compression, decompression, encryption and decryption written by Python programming language.
---
 pkgs/development/python-modules/py7zr/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
index 8db4103a3d29..a892871f10bb 100644
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -4,17 +4,12 @@
 , brotli
 , brotlicffi
 , importlib-metadata
-#, inflate64
-#, multivolumefile
 , psutil
-#, pybcj
 , pycryptodomex
-#, pyppmd
-#, pyzstd
 , texttable
 , poetry-core
 , setuptools
-,setuptools-scm
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
@@ -48,8 +43,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Pure python 7-zip library";
-    homepage = "";
+    homepage = "https://github.com/miurahr/py7zr";
     license = licenses.lgpl2;
-    maintainers = with maintainers; [  ];
+    maintainers = with maintainers; [ provenzano ];
   };
 }
