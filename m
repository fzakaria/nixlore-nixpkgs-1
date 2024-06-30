From: "charB66" <commit.slacked102@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] build: upgrade exegol derivation to version "4.3.4"
Date: Sun, 30 Jun 2024 13:34:00 +0000
Message-ID: <323585.patch.f7ac96a07a02@nixpkgs.nixlore.dev>
In-Reply-To: <323585@nixpkgs.nixlore.dev>
References: <323585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323585/commits/f7ac96a07a02c7f5c9978995cdf97c353f3d77d2
X-GitHub-Login: charB66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 033a46f0467e..72353244cb63 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -4,8 +4,8 @@
   python3,
 }:
 python3.pkgs.buildPythonApplication rec {
-  pname = "Exegol";
-  version = "4.3.1";
+  pname = "exegol";
+  version = "4.3.4";
   format = "setuptools";
 
   # Project has no unit tests
@@ -22,7 +22,7 @@ python3.pkgs.buildPythonApplication rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-cMbMmkG52A104iHVwe+6k1Fazi7fISeU/doWJqw5Whw=";
+    hash = "sha256-SjpzGHW06lyEJ70I7LSMoxcH6FxX3TLAD/BwLEKt34w=";
   };
 
   meta = with lib; {
@@ -39,6 +39,6 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${version}";
     license = licenses.gpl3Only;
     mainProgram = "exegol";
-    maintainers = with maintainers; [ _0b11stan ];
+    maintainers = with maintainers; [ _0b11stan charB66 ];
   };
-}
+}
\ No newline at end of file
