From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openant: 1.3.1 -> 1.3.4
Date: Tue, 13 May 2025 01:26:14 +0000
Message-ID: <406632.patch.c6d91efbba03@nixpkgs.nixlore.dev>
In-Reply-To: <406632@nixpkgs.nixlore.dev>
References: <406632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406632/commits/c6d91efbba035ff0dc9352f34baf67b91b625a01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openant/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openant/default.nix b/pkgs/development/python-modules/openant/default.nix
index e0d8263fbbc2..e8a46eb3b15c 100644
--- a/pkgs/development/python-modules/openant/default.nix
+++ b/pkgs/development/python-modules/openant/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "openant-unstable";
-  version = "1.3.1";
+  version = "1.3.4";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "Tigge";
     repo = "openant";
     tag = "v${version}";
-    hash = "sha256-wDtHlkVyD7mMDXZ4LGMgatr9sSlQKVbgkYsKvHGr9Pc=";
+    hash = "sha256-YIROOAd68sNXRNJp+0qzUKJ9H2XTdhA/XUXP83AQr5U=";
   };
 
   nativeBuildInputs = [
