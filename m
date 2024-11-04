From: "pavankumar" <katakampavan.btech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fixed meta.description to comply guideline
Date: Mon, 04 Nov 2024 11:59:56 +0000
Message-ID: <353633.patch.67ccf5a8ae5a@nixpkgs.nixlore.dev>
In-Reply-To: <353633@nixpkgs.nixlore.dev>
References: <353633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353633/commits/67ccf5a8ae5a281637563856d3dd5c9610f12f7a
X-GitHub-Login: knvpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/harlequin-mysql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/harlequin-mysql/default.nix b/pkgs/development/python-modules/harlequin-mysql/default.nix
index 450afc71d46d..b1943b1e7190 100644
--- a/pkgs/development/python-modules/harlequin-mysql/default.nix
+++ b/pkgs/development/python-modules/harlequin-mysql/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    description = "A Harlequin adapter for MySQL";
+    description = "Harlequin adapter for MySQL";
     homepage = "https://pypi.org/project/harlequin-mysql/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ knvpk ];
