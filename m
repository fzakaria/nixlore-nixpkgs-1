From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] python312Packages.should-dsl: update homepage
Date: Sat, 04 Jan 2025 18:27:08 +0000
Message-ID: <370930.patch.aba04b93fb40@nixpkgs.nixlore.dev>
In-Reply-To: <370930@nixpkgs.nixlore.dev>
References: <370930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370930/commits/aba04b93fb4033605ae3d13cbbc43147d9fe935a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/should-dsl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/should-dsl/default.nix b/pkgs/development/python-modules/should-dsl/default.nix
index 5ff8faa1b862..1760ed454397 100644
--- a/pkgs/development/python-modules/should-dsl/default.nix
+++ b/pkgs/development/python-modules/should-dsl/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Should assertions in Python as clear and readable as possible";
-    homepage = "http://www.should-dsl.info/";
+    homepage = "https://github.com/nsi-iff/should-dsl";
     license = licenses.mit;
     maintainers = with maintainers; [ jluttine ];
   };
