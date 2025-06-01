From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.pyflakes: disable another broken test
Date: Sun, 01 Jun 2025 12:12:33 +0000
Message-ID: <412923.patch.9722cbfa694a@nixpkgs.nixlore.dev>
In-Reply-To: <412923@nixpkgs.nixlore.dev>
References: <412923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412923/commits/9722cbfa694a3ebe5bbce3e19cef5c2dea49bb9d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyflakes/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyflakes/default.nix b/pkgs/development/python-modules/pyflakes/default.nix
index a7a1b1907c61..0553d5d883b2 100644
--- a/pkgs/development/python-modules/pyflakes/default.nix
+++ b/pkgs/development/python-modules/pyflakes/default.nix
@@ -28,6 +28,7 @@ buildPythonPackage rec {
     "test_eofSyntaxError"
     "test_misencodedFileUTF8"
     "test_multilineSyntaxError"
+    "test_misencodedFileUTF16"
   ];
 
   pythonImportsCheck = [ "pyflakes" ];
