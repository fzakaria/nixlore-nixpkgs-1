From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.editables: adopt
Date: Tue, 11 Jun 2024 23:47:33 +0000
Message-ID: <319166.patch.036350272e4b@nixpkgs.nixlore.dev>
In-Reply-To: <319166@nixpkgs.nixlore.dev>
References: <319166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319166/commits/036350272e4b571f53dc4b74f7685d8daf38b8ab
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/editables/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/editables/default.nix b/pkgs/development/python-modules/editables/default.nix
index 06b93554322d..11071ed14b12 100644
--- a/pkgs/development/python-modules/editables/default.nix
+++ b/pkgs/development/python-modules/editables/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Editable installations";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ getchoo ];
     homepage = "https://github.com/pfmoore/editables";
     license = licenses.mit;
   };
