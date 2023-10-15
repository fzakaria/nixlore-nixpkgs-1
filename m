From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] Removed not needed package and corrected placement of qt5.qtwayland
Date: Sun, 15 Oct 2023 13:38:26 +0000
Message-ID: <261218.patch.b755e437f352@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/b755e437f3525cc748d743a38d70dfe6da1b5bd4
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comictagger/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
index b91b02bc6d16..be744b0cb3d4 100644
--- a/pkgs/by-name/co/comictagger/package.nix
+++ b/pkgs/by-name/co/comictagger/package.nix
@@ -43,20 +43,19 @@ python3.pkgs.buildPythonApplication rec {
     python3.pkgs.requests
     python3.pkgs.settngs
     python3.pkgs.setuptools
-    python3.pkgs.setuptools_scm
     python3.pkgs.text2digits
     python3.pkgs.typing-extensions
     python3.pkgs.wordninja
     python3.pkgs.unrar-cffi
     python3.pkgs.xcffib
-
+    qt5.qtwayland
   ];
   nativeBuildInputs = [ git
     qt5.wrapQtAppsHook
                       ];
   buildInputs = [
     qt5.qtbase
-    qt5.qtwayland
+
   ];
   meta = with lib; {
     description = "A multi-platform app for writing metadata to digital comics";
