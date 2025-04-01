From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.microsoft-security-utilities-secret-masker: 1.0.0b3 -> 1.0.0b4
Date: Tue, 01 Apr 2025 06:23:55 +0000
Message-ID: <395080.patch.6a64f899e1a6@nixpkgs.nixlore.dev>
In-Reply-To: <395080@nixpkgs.nixlore.dev>
References: <395080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395080/commits/6a64f899e1a685bbb5e70135bb57452a72eb4f56
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../microsoft-security-utilities-secret-masker/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/microsoft-security-utilities-secret-masker/default.nix b/pkgs/development/python-modules/microsoft-security-utilities-secret-masker/default.nix
index ef2012371dd3..47b82bbac73c 100644
--- a/pkgs/development/python-modules/microsoft-security-utilities-secret-masker/default.nix
+++ b/pkgs/development/python-modules/microsoft-security-utilities-secret-masker/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "microsoft-security-utilities-secret-masker";
-  version = "1.0.0b3";
+  version = "1.0.0b4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "microsoft_security_utilities_secret_masker";
     inherit version;
-    hash = "sha256-0EVIIwxno70stGCyjnH+bKwWj0jwbXapadnKR732c0M=";
+    hash = "sha256-owvTYawYyLUvaEQHa8JkZTNZSeqcegBNlfUZbsb97z4=";
   };
 
   build-system = [
