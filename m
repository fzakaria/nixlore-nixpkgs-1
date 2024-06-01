From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] sbclPackages.prompter: 20240108-git -> 20240325-git
Date: Sat, 01 Jun 2024 13:39:01 +0000
Message-ID: <316427.patch.e286fa69318f@nixpkgs.nixlore.dev>
In-Reply-To: <316427@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427/commits/e286fa69318fc242610d78e41deea4c08cd72682
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 77d6551c871e..6c3d0a6c924b 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -238,15 +238,15 @@ let
     };
   };
 
-  prompter = build-asdf-system rec {
+  prompter = build-asdf-system {
     pname = "prompter";
-    version = "20240108-git";
+    version = "20240325-git";
 
     src = pkgs.fetchFromGitHub {
       owner = "atlas-engineer";
       repo = "prompter";
-      rev = "7890ed5d02e70aba01ceb964c6ee4f40776e7dc0";
-      hash = "sha256-rRKtpSKAqfzvnlC3NQ4840RrlbBUpI4V6uX6p5hRJWQ=";
+      rev = "1cc03a753f5823df778407288c55e2d941a3fd77";
+      hash = "sha256-9x2ESti8KZ21uQritzJ3NF3lbXG7kFL0w2rFu2quUHs=";
     };
 
     lispLibs = [
