From: "Radik Islamov" <vizid1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tinysegmenter: 0.3 -> 0.4
Date: Fri, 08 Mar 2024 18:24:56 +0000
Message-ID: <294331.patch.f5ba7fc8079b@nixpkgs.nixlore.dev>
In-Reply-To: <294331@nixpkgs.nixlore.dev>
References: <294331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294331/commits/f5ba7fc8079b4f41d4069ad8e16d54c2d9d39fe5
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinysegmenter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinysegmenter/default.nix b/pkgs/development/python-modules/tinysegmenter/default.nix
index 17b5558e5e23..2b56544061b7 100644
--- a/pkgs/development/python-modules/tinysegmenter/default.nix
+++ b/pkgs/development/python-modules/tinysegmenter/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "tinysegmenter";
-  version = "0.3";
+  version = "0.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7R9tLoBqR1inO+WJdUOEy62tx+GkFMgaFm/JrfLUDG0=";
+    hash = "sha256-ZEWL26VLp0gsAseF+WDPPWz2FZSk2rPWTDJUOQlPwbc=";
   };
 
   build-system = [
