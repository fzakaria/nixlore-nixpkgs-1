From: "Johan Larsson" <jolars@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! python3Packages.optype: init at 0.10.0
Date: Wed, 11 Jun 2025 07:58:43 +0000
Message-ID: <415783.patch.fe6de10dbf27@nixpkgs.nixlore.dev>
In-Reply-To: <415783@nixpkgs.nixlore.dev>
References: <415783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415783/commits/fe6de10dbf27f3296396716fb3c87c8dc98a1afe
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optype/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/optype/default.nix b/pkgs/development/python-modules/optype/default.nix
index f8fb20661bf3..a6bc03c35523 100644
--- a/pkgs/development/python-modules/optype/default.nix
+++ b/pkgs/development/python-modules/optype/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jorenham";
     repo = "optype";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-F6nkbSSmAHIs2I/Yi1+PPtEsSSTnCO8Hsws7JyleJsM=";
   };
 
