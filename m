From: "Roshan Kumar" <roshaen09@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.openwisp-controller: init at 1.1.0
Date: Mon, 30 Dec 2024 16:05:41 +0000
Message-ID: <369437.patch.e642126e0dc5@nixpkgs.nixlore.dev>
In-Reply-To: <369437@nixpkgs.nixlore.dev>
References: <369437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369437/commits/e642126e0dc598e6ff23f69ad9c08fe25d32f2c7
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openwisp-controller/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openwisp-controller/default.nix b/pkgs/development/python-modules/openwisp-controller/default.nix
index 4aaf5973fc71..974349b2d71b 100644
--- a/pkgs/development/python-modules/openwisp-controller/default.nix
+++ b/pkgs/development/python-modules/openwisp-controller/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     inherit pname version;
     hash = "sha256-5KJR2b+AxonytE22c7AOC6/CnaPDyT5hhrcIHnpxh8o=";
   };
-  
+
   propagatedBuildInputs = [ django ];
 
   nativeBuildInputs = [
@@ -30,4 +30,4 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ youhaveme9 ];
   };
-}
+}
\ No newline at end of file
